open Vuna_runtime
type t_CliOpts = { f_CliOpts_optDiagFormat : string; f_CliOpts_optDiagLang : string; f_CliOpts_optLangExplicit : bool; f_CliOpts_optDenyWarnings : bool; f_CliOpts_optShowWarnings : bool; f_CliOpts_optFormatExplicit : bool; f_CliOpts_optWarningsExplicit : bool; f_CliOpts_optDenyExplicit : bool; f_CliOpts_optMaxErrors : int; f_CliOpts_optContinueOnError : bool; f_CliOpts_optSarifItems : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List; f_CliOpts_optRelease : bool; f_CliOpts_optShowCascade : bool; f_CliOpts_optWithSources : bool; f_CliOpts_optFailFast : bool; f_CliOpts_optTarget : string; f_CliOpts_optWasmOpt : int; f_CliOpts_optExplain : bool; f_CliOpts_optFix : bool; f_CliOpts_optCheckScopes : Driver_dCompile.t_CheckScopes B_dData_dMaybe.t_Maybe }
and t_RangeEdit = { f_RangeEdit_reStart : int; f_RangeEdit_reEnd : int; f_RangeEdit_reText : string }
and t_PreparedFix = { f_PreparedFix_pfPath : string; f_PreparedFix_pfText : string; f_PreparedFix_pfCount : int }

# 47 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compilerUsageLines = (fun (prog : string) -> (String.concat "" ["  "; prog; " compile [--no-print] [--release] [--target ocaml|wasm|native] (<entry.vuna> | <package-dir>) <out-dir>\n  "; prog; " check [--release] [--continue-on-error] [--fix] [--lib|--app|--tests|--all] (<file.vuna> | <package-dir>)\n  <file.vuna>            \229\184\166 module \229\164\180\230\151\182\230\140\137\229\186\147\230\168\161\229\157\151\230\163\128\230\159\165\239\188\136\229\140\133\228\184\138\228\184\139\230\150\135\239\188\137\239\188\140\229\144\166\229\136\153\230\140\137\229\133\165\229\143\163\230\150\135\228\187\182\n  --lib                  \230\163\128\230\159\165\229\186\147\233\157\162\239\188\136[export].modules\239\188\155\230\151\160 [export] \231\154\132\229\133\165\229\143\163\229\140\133\230\163\128\230\159\165 lib/ \229\133\168\233\131\168\230\168\161\229\157\151\239\188\155\233\187\152\232\174\164\239\188\155\231\186\175\229\133\165\229\143\163\229\140\133\230\151\160 lib \230\151\182\233\187\152\232\174\164\229\155\158\233\128\128 --app\239\188\137\n  --app                  \230\163\128\230\159\165 app/Main.vuna \229\133\165\229\143\163\n  --tests                \230\163\128\230\159\165 test/ \231\148\168\228\190\139\239\188\136\228\184\142 vuna test \229\144\140\228\184\128\229\143\145\231\142\176\229\143\163\229\190\132\239\188\140\228\189\191\231\148\168\230\181\139\232\175\149\228\184\138\228\184\139\230\150\135\239\188\137\n  --all                  \231\173\137\228\187\183\228\186\142 --lib --app --tests\239\188\155\229\164\154\228\184\170 scope flag \229\143\175\229\143\160\229\138\160\n  --fix                  \229\186\148\231\148\168\229\143\175\229\174\137\229\133\168\232\135\170\229\138\168\228\191\174\229\164\141\231\154\132 warning suggestion\239\188\136\229\189\147\229\137\141\239\188\154\230\156\170\228\189\191\231\148\168 import\239\188\137\n  "; prog; " build [--release] [--continue-on-error] (<file.vuna> | <package-dir>)\n  "; prog; " pack [--release] [--no-compile] [--out DIR] [--package NAME] [--target ocaml|wasm|native] [--wasm-opt N] [DIR]\n  --no-print             \231\188\150\232\175\145\231\148\159\230\136\144\231\154\132\231\168\139\229\186\143\228\184\141\230\137\147\229\141\176 main \231\187\147\230\158\156\239\188\136\233\187\152\232\174\164\230\137\147\229\141\176\239\188\137\n  --release              \229\143\145\229\184\131\230\158\132\229\187\186\239\188\154\230\139\146\231\187\157 assert / todo \231\173\137\232\176\131\232\175\149\228\184\147\231\148\168\230\158\132\233\128\160\n  --wasm-opt N           wasm \228\186\167\231\137\169\231\154\132 binaryen \228\188\152\229\140\150\231\186\167\229\136\171\239\188\1360\226\128\1473\239\188\140\233\187\152\232\174\164 3\239\188\1550 = \228\184\141\228\188\152\229\140\150\239\188\137\n  --continue-on-error    \229\164\154\233\148\153\232\175\175\239\188\154\233\128\144\228\184\170\229\174\154\228\185\137\230\148\182\233\155\134\239\188\136\229\164\177\232\180\165\229\174\154\228\185\137\229\155\158\230\187\154\229\144\142\232\183\179\232\191\135\239\188\155\228\187\133\229\133\165\229\143\163\230\150\135\228\187\182\230\136\150\229\186\147\229\140\133\239\188\137\n  "; prog; " version, --version  \230\152\190\231\164\186\231\137\136\230\156\172\n  "; prog; " help, -h\n"]))

# 66 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compilerUsage = (fun (prog : string) -> ("usage:\n" ^ (v_compilerUsageLines prog)))

# 100 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markRelease = (fun (o : t_CliOpts) -> { o with f_CliOpts_optRelease = true })

# 104 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markExplain = (fun (o : t_CliOpts) -> { o with f_CliOpts_optExplain = true })

# 108 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markFix = (fun (o : t_CliOpts) -> { o with f_CliOpts_optFix = true })

# 112 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markCheckScope = (fun (s : Driver_dCompile.t_CheckScopes) (o : t_CliOpts) -> (match (o).f_CliOpts_optCheckScopes with
  | B_dData_dMaybe.C_Maybe_Nothing -> { o with f_CliOpts_optCheckScopes = (B_dData_dMaybe.C_Maybe_Just (s)) }
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> { o with f_CliOpts_optCheckScopes = (B_dData_dMaybe.C_Maybe_Just (((Driver_dCompile.v_checkScopesMerge dtb__0) s))) }
  | _ -> failwith "DT: impossible branch"
))

# 119 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markCheckAll = (fun (o : t_CliOpts) -> { o with f_CliOpts_optCheckScopes = (B_dData_dMaybe.C_Maybe_Just (Driver_dCompile.v_checkScopesAll)) })

# 123 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markWasmOpt = (fun (n : int) (o : t_CliOpts) -> { o with f_CliOpts_optWasmOpt = n })

# 127 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markTarget = (fun (t : string) (o : t_CliOpts) -> { f_CliOpts_optDiagFormat = (o).f_CliOpts_optDiagFormat; f_CliOpts_optDiagLang = (o).f_CliOpts_optDiagLang; f_CliOpts_optLangExplicit = (o).f_CliOpts_optLangExplicit; f_CliOpts_optDenyWarnings = (o).f_CliOpts_optDenyWarnings; f_CliOpts_optShowWarnings = (o).f_CliOpts_optShowWarnings; f_CliOpts_optFormatExplicit = (o).f_CliOpts_optFormatExplicit; f_CliOpts_optWarningsExplicit = (o).f_CliOpts_optWarningsExplicit; f_CliOpts_optDenyExplicit = (o).f_CliOpts_optDenyExplicit; f_CliOpts_optMaxErrors = (o).f_CliOpts_optMaxErrors; f_CliOpts_optContinueOnError = (o).f_CliOpts_optContinueOnError; f_CliOpts_optSarifItems = (o).f_CliOpts_optSarifItems; f_CliOpts_optRelease = (o).f_CliOpts_optRelease; f_CliOpts_optShowCascade = (o).f_CliOpts_optShowCascade; f_CliOpts_optWithSources = (o).f_CliOpts_optWithSources; f_CliOpts_optFailFast = (o).f_CliOpts_optFailFast; f_CliOpts_optTarget = t; f_CliOpts_optWasmOpt = (o).f_CliOpts_optWasmOpt; f_CliOpts_optExplain = (o).f_CliOpts_optExplain; f_CliOpts_optFix = (o).f_CliOpts_optFix; f_CliOpts_optCheckScopes = (o).f_CliOpts_optCheckScopes })

# 153 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markFormatExplicit = (fun (o : t_CliOpts) -> { f_CliOpts_optDiagFormat = (o).f_CliOpts_optDiagFormat; f_CliOpts_optDiagLang = (o).f_CliOpts_optDiagLang; f_CliOpts_optLangExplicit = (o).f_CliOpts_optLangExplicit; f_CliOpts_optDenyWarnings = (o).f_CliOpts_optDenyWarnings; f_CliOpts_optShowWarnings = (o).f_CliOpts_optShowWarnings; f_CliOpts_optFormatExplicit = true; f_CliOpts_optWarningsExplicit = (o).f_CliOpts_optWarningsExplicit; f_CliOpts_optDenyExplicit = (o).f_CliOpts_optDenyExplicit; f_CliOpts_optMaxErrors = (o).f_CliOpts_optMaxErrors; f_CliOpts_optContinueOnError = (o).f_CliOpts_optContinueOnError; f_CliOpts_optSarifItems = (o).f_CliOpts_optSarifItems; f_CliOpts_optRelease = (o).f_CliOpts_optRelease; f_CliOpts_optShowCascade = (o).f_CliOpts_optShowCascade; f_CliOpts_optWithSources = (o).f_CliOpts_optWithSources; f_CliOpts_optFailFast = (o).f_CliOpts_optFailFast; f_CliOpts_optTarget = (o).f_CliOpts_optTarget; f_CliOpts_optWasmOpt = (o).f_CliOpts_optWasmOpt; f_CliOpts_optExplain = (o).f_CliOpts_optExplain; f_CliOpts_optFix = (o).f_CliOpts_optFix; f_CliOpts_optCheckScopes = (o).f_CliOpts_optCheckScopes })

# 178 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_withOpts = (fun (dtb_u_u16 : t_CliOpts) (dtb_u_u17 : int B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u22 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u23 = Obj.obj (dtb_u_u17) in (let dtb_u_u25 = (dtb_u_u23 dtb_u_u22) in (let dtb_u_u27 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u25; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u16 } in dtb_u_u27)))))))

# 178 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_withOpts_u_udirect = (fun (o : t_CliOpts) (m : int B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u23 = Obj.obj (m) in (let dtb_u_u25 = (dtb_u_u23 _u_ueffTok) in (let dtb_u_u27 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u25; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u27))))

# 184 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_diagExitFor = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (if (d).Base_dDiagnostic.f_Diagnostic_diagInternal then 70 else (match (d).Base_dDiagnostic.f_Diagnostic_diagSeverity with
  | Base_dDiagnostic.C_Severity_SevError -> 1
  | _ -> 0
)))

# 220 "Vuna/Compiler/Driver/CompilerCli.vuna"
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

# 217 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_applyDiagConfig = (fun (m : Frontend_dPackages_dPkg.t_Package B_dData_dMaybe.t_Maybe) (o : t_CliOpts) -> ((v_applyManifestOpts m) o))

# 284 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_maxErrorsOf = (fun (o : t_CliOpts) -> (if (o).f_CliOpts_optFailFast then 1 else (o).f_CliOpts_optMaxErrors))

# 292 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_takeDiagsGo = (fun (mc0 : int) (mc1 : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__9, dtb__10) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (dtb__9, ((v_takeDiagsGo (mc0 - 1)) dtb__10))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 288 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_takeDiags = (fun (n : int) (ds : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) -> (if (n <= 0) then ds else ((v_takeDiagsGo n) ds)))

# 309 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isErrorDiag = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagSeverity with
  | Base_dDiagnostic.C_Severity_SevError -> true
  | _ -> false
))

# 301 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_takeErrorDiagsGo = (fun (mc0 : int) (mc1 : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__11, dtb__12) -> (if (v_isErrorDiag dtb__11) then (if (mc0 <= 0) then ((v_takeErrorDiagsGo 0) dtb__12) else (B_dData_dList.C_List__x58__x58_ (dtb__11, ((v_takeErrorDiagsGo (mc0 - 1)) dtb__12)))) else (B_dData_dList.C_List__x58__x58_ (dtb__11, ((v_takeErrorDiagsGo mc0) dtb__12))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 297 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_takeErrorDiags = (fun (n : int) (ds : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) -> (if (n <= 0) then ds else ((v_takeErrorDiagsGo n) ds)))

# 316 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripDenyWarnings = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__13, dtb__14) -> (if (if (if (dtb__13 = "--deny-warnings") then true else (dtb__13 = "--warnings")) then true else (dtb__13 = "-W")) then (v_stripDenyWarnings dtb__14) else (B_dData_dList.C_List__x58__x58_ (dtb__13, (v_stripDenyWarnings dtb__14))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 325 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasDenyWarnings = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__15, dtb__16) -> (if (dtb__15 = "--deny-warnings") then true else (v_hasDenyWarnings dtb__16))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 330 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasShowCascade = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__17, dtb__18) -> (if (dtb__17 = "--show-cascade") then true else (v_hasShowCascade dtb__18))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 334 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripShowCascade = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__19, dtb__20) -> (if (dtb__19 = "--show-cascade") then (v_stripShowCascade dtb__20) else (B_dData_dList.C_List__x58__x58_ (dtb__19, (v_stripShowCascade dtb__20))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 339 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasWithSources = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__21, dtb__22) -> (if (dtb__21 = "--with-sources") then true else (v_hasWithSources dtb__22))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 343 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasFailFast = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__23, dtb__24) -> (if (dtb__23 = "--fail-fast") then true else (v_hasFailFast dtb__24))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 347 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripFailFast = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__25, dtb__26) -> (if (dtb__25 = "--fail-fast") then (v_stripFailFast dtb__26) else (B_dData_dList.C_List__x58__x58_ (dtb__25, (v_stripFailFast dtb__26))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 352 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripWithSources = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__27, dtb__28) -> (if (dtb__27 = "--with-sources") then (v_stripWithSources dtb__28) else (B_dData_dList.C_List__x58__x58_ (dtb__27, (v_stripWithSources dtb__28))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 371 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_memStr = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__29, dtb__30) -> (if (mc0 = dtb__29) then true else ((v_memStr mc0) dtb__30))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 362 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_labelFiles = (fun (mc0 : Base_dDiagnostic.t_Label B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__31, dtb__32) -> ((v_labelFiles dtb__32) (match (dtb__31).Base_dDiagnostic.f_Label_labelSpan with
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | B_dData_dMaybe.C_Maybe_Just (dtb__33) -> (if (if ((dtb__33).Base_dLoc.f_Span_spanFile = "") then true else ((v_memStr (dtb__33).Base_dLoc.f_Span_spanFile) mc1)) then mc1 else (B_dData_dList.C_List__x58__x58_ ((dtb__33).Base_dLoc.f_Span_spanFile, mc1)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 358 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_collectLabelFiles = (fun (mc0 : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__34, dtb__35) -> ((v_collectLabelFiles dtb__35) ((v_labelFiles (dtb__34).Base_dDiagnostic.f_Diagnostic_diagLabels) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 376 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_lastSlashGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__36, dtb__37) -> (((v_lastSlashGo dtb__37) (mc1 + 1)) (if (dtb__36 = 47) then mc1 else mc2))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 380 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_lastSlashIndexOf = (fun (s : string) -> (((v_lastSlashGo (B_dData_dList.dtp_unpack s)) 0) (0 - 1)))

# 383 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_dirOf = (fun (path : string) -> (let n = (v_lastSlashIndexOf path) in (if (n < 0) then "." else (if (n = 0) then "/" else (((B_dData_dString.v_substring 0) (bi_natFromInt n)) path)))))

# 389 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripPathPrefix = (fun (base : string) (file : string) -> (if ((B_dData_dString.v_startsWith (base ^ "/")) file) then (((B_dData_dString.v_substring (bi_natFromInt ((String.length base) + 1))) (bi_natFromInt (((String.length file) - (String.length base)) - 1))) file) else file))

# 402 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_splitSlashGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__38, dtb__39) -> (if (dtb__38 = 47) then (((v_splitSlashGo dtb__39) B_dData_dList.C_List_Nil) (B_dData_dList.C_List__x58__x58_ ((B_dData_dList.dtp_pack (B_dData_dList.v_reverse mc1)), mc2))) else (((v_splitSlashGo dtb__39) (B_dData_dList.C_List__x58__x58_ (dtb__38, mc1))) mc2))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ ((B_dData_dList.dtp_pack (B_dData_dList.v_reverse mc1)), mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 399 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_splitSlash = (fun (s : string) -> (((v_splitSlashGo (B_dData_dList.dtp_unpack s)) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil))

# 410 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_moduleOfRel = (fun (rel : string) -> (let rel1 = (if ((B_dData_dString.v_startsWith "lib/") rel) then (((B_dData_dString.v_substring (bi_natFromInt 4)) (bi_natFromInt ((String.length rel) - 4))) rel) else (if ((B_dData_dString.v_startsWith "app/") rel) then (((B_dData_dString.v_substring (bi_natFromInt 4)) (bi_natFromInt ((String.length rel) - 4))) rel) else rel)) in (let rel2 = (if ((B_dData_dString.v_endsWith ".vuna") rel1) then (((B_dData_dString.v_substring 0) (bi_natFromInt ((String.length rel1) - 5))) rel1) else rel1) in ((B_dData_dString.v_join ".") (v_splitSlash rel2)))))

# 424 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_findPkgRootGo = (fun (dtb_u_u118 : string) (dtb_u_u121 : int) (dtb_u_u122 : string) -> (if (dtb_u_u121 <= 0) then (let dtb_u_u124 = { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = "" } in (Obj.repr ((fun (dtb_u_u125 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u124)))) else (let dtb_u_u126 = (if (dtb_u_u122 = "/") then "/vuna.toml" else (dtb_u_u122 ^ "/vuna.toml")) in (Obj.repr ((fun (dtb_u_u131 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u134 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u118) dtb_u_u126) dtb_u_u131) in (if dtb_u_u134 then (let dtb_u_u142 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u118) dtb_u_u126) dtb_u_u131) in (let dtb_u_u143 = (match ((Frontend_dManifest.v_parseManifest dtb_u_u126) dtb_u_u142) with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u147) -> (match (dtb_u_u147).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u148) -> dtb_u_u148
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u149) -> ""
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u145 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u122; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u143 } in dtb_u_u145))) else (if (if (dtb_u_u122 = "/") then true else (dtb_u_u122 = ".")) then (let dtb_u_u151 = { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = "" } in dtb_u_u151) else ((((v_findPkgRootGo_u_udirect dtb_u_u118) (dtb_u_u121 - 1)) (v_dirOf dtb_u_u122)) dtb_u_u131))))))))))
# 424 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_findPkgRootGo_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u124 = { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = "" } in dtb_u_u124) else (let dtb_u_u126 = (if (dir = "/") then "/vuna.toml" else (dir ^ "/vuna.toml")) in (let dtb_u_u134 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u126) _u_ueffTok) in (if dtb_u_u134 then (let dtb_u_u142 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u126) _u_ueffTok) in (let dtb_u_u143 = (match ((Frontend_dManifest.v_parseManifest dtb_u_u126) dtb_u_u142) with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u147) -> (match (dtb_u_u147).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u148) -> dtb_u_u148
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u149) -> ""
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u145 = { B_dData_dTuple.f_Tuple2_t2_u0 = dir; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u143 } in dtb_u_u145))) else (if (if (dir = "/") then true else (dir = ".")) then (let dtb_u_u151 = { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = "" } in dtb_u_u151) else ((((v_findPkgRootGo_u_udirect nFs) (fuel - 1)) (v_dirOf dir)) _u_ueffTok)))))))

# 447 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_sourceRefEff = (fun (dtb_u_u153 : string) (dtb_u_u154 : string) (dtb_u_u158 : string) -> (Obj.repr ((fun (dtb_u_u163 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u166 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u154) dtb_u_u158) dtb_u_u163) in (let dtb_u_u174 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u153) dtb_u_u166) dtb_u_u163) in (let dtb_u_u180 = Obj.obj ((if dtb_u_u174 then (Obj.repr ((fun (dtb_u_u186 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u189 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u153) dtb_u_u166) dtb_u_u186) in (let dtb_u_u191 = (string_of_int (Loader_dCompilerId.v_textHashOf dtb_u_u189)) in dtb_u_u191))))) else (let dtb_u_u194 = "" in (Obj.repr ((fun (dtb_u_u195 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u194)))))) in (let dtb_u_u196 = (dtb_u_u180 dtb_u_u163) in (let dtb_u_u204 = ((((v_findPkgRootGo_u_udirect dtb_u_u153) 12) (v_dirOf dtb_u_u166)) dtb_u_u163) in (let dtb_u_u205 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u204) in (let dtb_u_u206 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u204) in (let dtb_u_u207 = (if (dtb_u_u205 = "") then dtb_u_u158 else ((v_stripPathPrefix dtb_u_u205) dtb_u_u166)) in (let dtb_u_u209 = { Base_dDiagnostic_dRender.f_SourceRef_srcFile = dtb_u_u158; Base_dDiagnostic_dRender.f_SourceRef_srcDigest = dtb_u_u196; Base_dDiagnostic_dRender.f_SourceRef_srcPackage = dtb_u_u206; Base_dDiagnostic_dRender.f_SourceRef_srcModule = (v_moduleOfRel dtb_u_u207); Base_dDiagnostic_dRender.f_SourceRef_srcRelPath = dtb_u_u207 } in dtb_u_u209)))))))))))))

# 447 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_sourceRefEff_u_udirect = (fun (nFs : string) (nEnv : string) (file : string) _u_ueffTok -> (let dtb_u_u166 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) file) _u_ueffTok) in (let dtb_u_u174 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u166) _u_ueffTok) in (let dtb_u_u180 = Obj.obj ((if dtb_u_u174 then (Obj.repr ((fun (dtb_u_u186 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u189 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u166) dtb_u_u186) in (let dtb_u_u191 = (string_of_int (Loader_dCompilerId.v_textHashOf dtb_u_u189)) in dtb_u_u191))))) else (let dtb_u_u194 = "" in (Obj.repr ((fun (dtb_u_u195 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u194)))))) in (let dtb_u_u196 = (dtb_u_u180 _u_ueffTok) in (let dtb_u_u204 = ((((v_findPkgRootGo_u_udirect nFs) 12) (v_dirOf dtb_u_u166)) _u_ueffTok) in (let dtb_u_u205 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u204) in (let dtb_u_u206 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u204) in (let dtb_u_u207 = (if (dtb_u_u205 = "") then file else ((v_stripPathPrefix dtb_u_u205) dtb_u_u166)) in (let dtb_u_u209 = { Base_dDiagnostic_dRender.f_SourceRef_srcFile = file; Base_dDiagnostic_dRender.f_SourceRef_srcDigest = dtb_u_u196; Base_dDiagnostic_dRender.f_SourceRef_srcPackage = dtb_u_u206; Base_dDiagnostic_dRender.f_SourceRef_srcModule = (v_moduleOfRel dtb_u_u207); Base_dDiagnostic_dRender.f_SourceRef_srcRelPath = dtb_u_u207 } in dtb_u_u209))))))))))

# 466 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_sourcePairsEff = (fun (dtb_u_u211 : string) (dtb_u_u212 : string) (dtb_u_u216 : string B_dData_dList.t_List) -> (match dtb_u_u216 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u217, dtb_u_u218) -> (Obj.repr ((fun (dtb_u_u223 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u226 = ((((v_sourcePairsEff_u_udirect dtb_u_u211) dtb_u_u212) dtb_u_u218) dtb_u_u223) in (let dtb_u_u234 = ((((v_sourceRefEff_u_udirect dtb_u_u211) dtb_u_u212) dtb_u_u217) dtb_u_u223) in (let dtb_u_u236 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u234, dtb_u_u226)) in dtb_u_u236))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u239 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u240 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u239))))
  | _ -> failwith "DT: impossible branch"
))
# 466 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_sourcePairsEff_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : string B_dData_dList.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u217, dtb_u_u218) -> (let dtb_u_u226 = ((((v_sourcePairsEff_u_udirect nFs) nEnv) dtb_u_u218) _u_ueffTok) in (let dtb_u_u234 = ((((v_sourceRefEff_u_udirect nFs) nEnv) dtb_u_u217) _u_ueffTok) in (let dtb_u_u236 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u234, dtb_u_u226)) in dtb_u_u236)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u239 = B_dData_dList.C_List_Nil in dtb_u_u239)
  | _ -> failwith "DT: impossible branch"
))

# 194 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_flushSarif = (fun (dtb_u_u241 : string) (dtb_u_u242 : string) (dtb_u_u243 : string) (dtb_u_u248 : int) (dtb_u_u249 : t_CliOpts) -> (let dtb_u_u250 = ((v_takeErrorDiags (dtb_u_u249).f_CliOpts_optMaxErrors) (dtb_u_u249).f_CliOpts_optSarifItems) in (if ((dtb_u_u249).f_CliOpts_optDiagFormat = "sarif") then (Obj.repr ((fun (dtb_u_u255 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u258 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u242) ((Base_dDiagnostic_dRender.v_renderSarif dtb_u_u250) ^ "\n")) dtb_u_u255) in (let dtb_u_u260 = dtb_u_u248 in dtb_u_u260))))) else (if ((dtb_u_u249).f_CliOpts_optDiagFormat = "json") then (if (dtb_u_u249).f_CliOpts_optWithSources then (Obj.repr ((fun (dtb_u_u266 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u269 = ((((v_sourcePairsEff_u_udirect dtb_u_u241) dtb_u_u243) (B_dData_dList.v_reverse ((v_collectLabelFiles dtb_u_u250) B_dData_dList.C_List_Nil))) dtb_u_u266) in (let dtb_u_u277 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u242) ((((Base_dDiagnostic_dRender.v_renderJsonListWithSources (dtb_u_u249).f_CliOpts_optDiagLang) dtb_u_u250) dtb_u_u269) ^ "\n")) dtb_u_u266) in (let dtb_u_u279 = dtb_u_u248 in dtb_u_u279)))))) else (Obj.repr ((fun (dtb_u_u285 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u288 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u242) (((Base_dDiagnostic_dRender.v_renderJsonList (dtb_u_u249).f_CliOpts_optDiagLang) dtb_u_u250) ^ "\n")) dtb_u_u285) in (let dtb_u_u290 = dtb_u_u248 in dtb_u_u290)))))) else (let dtb_u_u293 = dtb_u_u248 in (Obj.repr ((fun (dtb_u_u294 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u293))))))))

# 194 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_flushSarif_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (code : int) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u250 = ((v_takeErrorDiags (o).f_CliOpts_optMaxErrors) (o).f_CliOpts_optSarifItems) in (if ((o).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u258 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) ((Base_dDiagnostic_dRender.v_renderSarif dtb_u_u250) ^ "\n")) _u_ueffTok) in (let dtb_u_u260 = code in dtb_u_u260)) else (if ((o).f_CliOpts_optDiagFormat = "json") then (if (o).f_CliOpts_optWithSources then (let dtb_u_u269 = ((((v_sourcePairsEff_u_udirect nFs) nEnv) (B_dData_dList.v_reverse ((v_collectLabelFiles dtb_u_u250) B_dData_dList.C_List_Nil))) _u_ueffTok) in (let dtb_u_u277 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) ((((Base_dDiagnostic_dRender.v_renderJsonListWithSources (o).f_CliOpts_optDiagLang) dtb_u_u250) dtb_u_u269) ^ "\n")) _u_ueffTok) in (let dtb_u_u279 = code in dtb_u_u279))) else (let dtb_u_u288 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (((Base_dDiagnostic_dRender.v_renderJsonList (o).f_CliOpts_optDiagLang) dtb_u_u250) ^ "\n")) _u_ueffTok) in (let dtb_u_u290 = code in dtb_u_u290))) else (let dtb_u_u293 = code in dtb_u_u293)))))

# 474 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isCascadeDiag = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagOrigin with
  | Base_dDiagnostic.C_Origin_OriginCascade (dtb__71) -> true
  | Base_dDiagnostic.C_Origin_OriginDirect -> false
  | _ -> failwith "DT: impossible branch"
))

# 481 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isTextDiagFormat = (fun (f : string) -> (if (f = "short") then true else (f = "human")))

# 484 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_visibleDiags = (fun (o : t_CliOpts) (ds : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) -> (if (if (o).f_CliOpts_optShowCascade then true else (B_dData_dBool.v_not (v_isTextDiagFormat (o).f_CliOpts_optDiagFormat))) then ds else (let kept = ((B_dData_dList.v_filter (fun (d : Base_dDiagnostic.t_Diagnostic) -> (B_dData_dBool.v_not (v_isCascadeDiag d)))) ds) in (if (if ((B_dData_dList.v_length kept) = 0) then ((B_dData_dList.v_length ds) > 0) else false) then ds else kept))))

# 494 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasShowWarnings = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__72, dtb__73) -> (if (if (dtb__72 = "--warnings") then true else (dtb__72 = "-W")) then true else (v_hasShowWarnings dtb__73))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 500 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasFormatFlag = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__74, dtb__75) -> (if (if (if (dtb__74 = "--json") then true else ((B_dData_dString.v_startsWith "--error-format") dtb__74)) then true else ((B_dData_dString.v_startsWith "--message-format") dtb__74)) then true else (v_hasFormatFlag dtb__75))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 513 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_stripDiagFormatGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__76, dtb__77) -> (if (dtb__76 = "--json") then (((v_stripDiagFormatGo dtb__77) mc1) (B_dData_dMaybe.C_Maybe_Just ("json"))) else (if (dtb__76 = "--error-format") then (match dtb__77 with
  | B_dData_dList.C_List__x58__x58_ (dtb__78, dtb__79) -> (((v_stripDiagFormatGo dtb__79) mc1) (B_dData_dMaybe.C_Maybe_Just (dtb__78)))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dMaybe.C_Maybe_Just ("short")) }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--error-format=") dtb__76) then (((v_stripDiagFormatGo dtb__77) mc1) (B_dData_dMaybe.C_Maybe_Just ((((B_dData_dString.v_substring (bi_natFromInt 15)) (bi_natFromInt ((String.length dtb__76) - 15))) dtb__76)))) else (if ((B_dData_dString.v_startsWith "--message-format=") dtb__76) then (((v_stripDiagFormatGo dtb__77) mc1) (B_dData_dMaybe.C_Maybe_Just ((((B_dData_dString.v_substring (bi_natFromInt 17)) (bi_natFromInt ((String.length dtb__76) - 17))) dtb__76)))) else (((v_stripDiagFormatGo dtb__77) (B_dData_dList.C_List__x58__x58_ (dtb__76, mc1))) mc2)))))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 509 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripDiagFormat = (fun (args : string B_dData_dList.t_List) -> (((v_stripDiagFormatGo args) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing))

# 565 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_parseIntChars = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) (mc2 : int) (mc3 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__80, dtb__81) -> (if (if (dtb__80 >= 48) then (dtb__80 <= 57) else false) then ((((v_parseIntChars dtb__81) ((mc1 * 10) + (dtb__80 - 48))) (mc2 + 1)) mc3) else (if (mc2 = 0) then mc3 else mc1))
  | B_dData_dList.C_List_Nil -> (if (mc2 = 0) then mc3 else mc1)
  | _ -> failwith "DT: impossible branch"
))

# 561 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_parseIntOr = (fun (s : string) (fallback : int) -> ((((v_parseIntChars (B_dData_dList.dtp_unpack s)) 0) 0) fallback))

# 573 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_parseWasmOptLevel = (fun (s : string) -> (let n = ((v_parseIntOr s) (0 - 1)) in (if (if (n >= 0) then (n <= 3) else false) then (B_dData_dMaybe.C_Maybe_Just (n)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 584 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_stripMaxErrorsGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__82, dtb__83) -> (if (dtb__82 = "--max-errors") then (match dtb__83 with
  | B_dData_dList.C_List__x58__x58_ (dtb__84, dtb__85) -> (((v_stripMaxErrorsGo dtb__85) mc1) ((v_parseIntOr dtb__84) mc2))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--max-errors=") dtb__82) then (((v_stripMaxErrorsGo dtb__83) mc1) ((v_parseIntOr (((B_dData_dString.v_substring (bi_natFromInt 13)) (bi_natFromInt ((String.length dtb__82) - 13))) dtb__82)) mc2)) else (((v_stripMaxErrorsGo dtb__83) (B_dData_dList.C_List__x58__x58_ (dtb__82, mc1))) mc2)))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 580 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripMaxErrors = (fun (args : string B_dData_dList.t_List) -> (((v_stripMaxErrorsGo args) B_dData_dList.C_List_Nil) 20))

# 621 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printVersion = (fun (dtb_u_u334 : string) (dtb_u_u337 : int) -> (Obj.repr ((fun (dtb_u_u342 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u345 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u334) (String.concat "" ["vuna-compiler "; Base_dVersion.v_vunaVersion; "\n"])) dtb_u_u342) in (let dtb_u_u347 = 0 in dtb_u_u347))))))

# 621 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printVersion_u_udirect = (fun (nConsole : string) (_u : int) _u_ueffTok -> (let dtb_u_u345 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["vuna-compiler "; Base_dVersion.v_vunaVersion; "\n"])) _u_ueffTok) in (let dtb_u_u347 = 0 in dtb_u_u347)))

# 628 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_anyHelp = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__88, dtb__89) -> (if (if (dtb__88 = "-h") then true else (dtb__88 = "--help")) then true else (v_anyHelp dtb__89))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 633 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_helpFor = (fun (dtb_u_u352 : string) (dtb_u_u355 : string) -> (Obj.repr ((fun (dtb_u_u360 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u363 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u352) (v_compilerUsage dtb_u_u355)) dtb_u_u360) in (let dtb_u_u365 = 0 in dtb_u_u365))))))

# 633 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_helpFor_u_udirect = (fun (nConsole : string) (prog : string) _u_ueffTok -> (let dtb_u_u363 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (v_compilerUsage prog)) _u_ueffTok) in (let dtb_u_u365 = 0 in dtb_u_u365)))

# 640 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_usageErr = (fun (dtb_u_u367 : string) (dtb_u_u370 : string) -> (Obj.repr ((fun (dtb_u_u375 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u378 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u367) (v_compilerUsage dtb_u_u370)) dtb_u_u375) in (let dtb_u_u380 = 2 in dtb_u_u380))))))

# 640 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_usageErr_u_udirect = (fun (nConsole : string) (prog : string) _u_ueffTok -> (let dtb_u_u378 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (v_compilerUsage prog)) _u_ueffTok) in (let dtb_u_u380 = 2 in dtb_u_u380)))

# 647 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_unknownCommand = (fun (dtb_u_u382 : string) (dtb_u_u385 : string) (dtb_u_u386 : string) -> (Obj.repr ((fun (dtb_u_u391 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u394 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u382) (String.concat "" ["error: unknown command "; dtb_u_u386; "\nrun "; dtb_u_u385; " help for the command list\n"])) dtb_u_u391) in (let dtb_u_u396 = 2 in dtb_u_u396))))))

# 647 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_unknownCommand_u_udirect = (fun (nConsole : string) (prog : string) (arg : string) _u_ueffTok -> (let dtb_u_u394 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: unknown command "; arg; "\nrun "; prog; " help for the command list\n"])) _u_ueffTok) in (let dtb_u_u396 = 2 in dtb_u_u396)))

# 653 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_removedCommand = (fun (dtb_u_u398 : string) (dtb_u_u401 : string) (dtb_u_u402 : string) (dtb_u_u403 : string) -> (Obj.repr ((fun (dtb_u_u408 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u411 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u398) (String.concat "" ["error: "; dtb_u_u402; " has been removed; "; dtb_u_u403; "\n"])) dtb_u_u408) in (let dtb_u_u413 = 2 in dtb_u_u413))))))

# 653 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_removedCommand_u_udirect = (fun (nConsole : string) (_uprog : string) (cmd : string) (hint : string) _u_ueffTok -> (let dtb_u_u411 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: "; cmd; " has been removed; "; hint; "\n"])) _u_ueffTok) in (let dtb_u_u413 = 2 in dtb_u_u413)))

# 661 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_dashFlag = (fun (name : string) -> ("--" ^ name))

# 664 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_removedFlagHint = (fun (flag : string) -> (if (flag = (v_dashFlag "dt")) then (B_dData_dMaybe.C_Maybe_Just ("DT is the only path; drop the flag")) else (if (flag = (v_dashFlag "package")) then (B_dData_dMaybe.C_Maybe_Just ("use build or compile")) else (if (flag = (v_dashFlag "split")) then (B_dData_dMaybe.C_Maybe_Just ("split is the only output model; use build --out OUT [DIR] or compile <pkg-dir> OUT")) else (if (flag = (v_dashFlag "root")) then (B_dData_dMaybe.C_Maybe_Just ("module resolution is decided by the nearest vuna.toml; set VUNA_BASE for standalone files")) else (if (flag = (v_dashFlag "out")) then (B_dData_dMaybe.C_Maybe_Just ("pass OUTDIR positionally to compile; build accepts --out DIR")) else (if (flag = (v_dashFlag "no-typecheck")) then (B_dData_dMaybe.C_Maybe_Just ("checking is always enabled")) else (if (flag = (v_dashFlag "typecheck")) then (B_dData_dMaybe.C_Maybe_Just ("checking is always enabled")) else (if (flag = (v_dashFlag "typed")) then (B_dData_dMaybe.C_Maybe_Just ("DT is the only path")) else B_dData_dMaybe.C_Maybe_Nothing)))))))))

# 683 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_removedFlag = (fun (dtb_u_u417 : string) (dtb_u_u420 : string) (dtb_u_u421 : string) -> (match (v_removedFlagHint dtb_u_u421) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_usageErr dtb_u_u417) dtb_u_u420)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u422) -> (Obj.repr ((fun (dtb_u_u427 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u430 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u417) (String.concat "" ["error: "; dtb_u_u421; " has been removed; "; dtb_u_u422; "\n"])) dtb_u_u427) in (let dtb_u_u432 = 2 in dtb_u_u432)))))
  | _ -> failwith "DT: impossible branch"
))

# 683 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_removedFlag_u_udirect = (fun (nConsole : string) (prog : string) (flag : string) _u_ueffTok -> (match (v_removedFlagHint flag) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_usageErr_u_udirect nConsole) prog) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u422) -> (let dtb_u_u430 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: "; flag; " has been removed; "; dtb_u_u422; "\n"])) _u_ueffTok) in (let dtb_u_u432 = 2 in dtb_u_u432))
  | _ -> failwith "DT: impossible branch"
))

# 695 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printErrText = (fun (dtb_u_u434 : string) (dtb_u_u437 : string) -> (Obj.repr ((fun (dtb_u_u442 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u445 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u434) dtb_u_u437) dtb_u_u442) in (let dtb_u_u447 = 1 in dtb_u_u447))))))

# 695 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printErrText_u_udirect = (fun (nConsole : string) (e : string) _u_ueffTok -> (let dtb_u_u445 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) e) _u_ueffTok) in (let dtb_u_u447 = 1 in dtb_u_u447)))

# 702 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_severityLabelOf = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagSeverity with
  | Base_dDiagnostic.C_Severity_SevError -> "error"
  | Base_dDiagnostic.C_Severity_SevWarning -> "warning"
  | Base_dDiagnostic.C_Severity_SevNote -> "note"
  | Base_dDiagnostic.C_Severity_SevHelp -> "help"
  | _ -> failwith "DT: impossible branch"
))

# 735 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_collectSarifIn = (fun (o : t_CliOpts) (d : Base_dDiagnostic.t_Diagnostic) -> { o with f_CliOpts_optSarifItems = ((B_dData_dList.v_append (o).f_CliOpts_optSarifItems) (B_dData_dList.C_List__x58__x58_ (d, B_dData_dList.C_List_Nil))) })

# 711 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_emitDiag = (fun (dtb_u_u452 : string) (dtb_u_u453 : string) (dtb_u_u457 : t_CliOpts) (dtb_u_u458 : string) (dtb_u_u459 : Base_dDiagnostic.t_Diagnostic) -> (if ((dtb_u_u457).f_CliOpts_optDiagFormat = "json") then (let dtb_u_u461 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u459); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn dtb_u_u457) dtb_u_u459) } in (Obj.repr ((fun (dtb_u_u462 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u461)))) else (if ((dtb_u_u457).f_CliOpts_optDiagFormat = "human") then (Obj.repr ((fun (dtb_u_u467 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u470 = ((((Base_dDiagnostic_dRender.v_renderHuman_u_udirect dtb_u_u452) (dtb_u_u457).f_CliOpts_optDiagLang) dtb_u_u459) dtb_u_u467) in (let dtb_u_u478 = (((v_printErrText_u_udirect dtb_u_u453) (dtb_u_u470 ^ "\n")) dtb_u_u467) in (let dtb_u_u480 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u459); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u457 } in dtb_u_u480)))))) else (if ((dtb_u_u457).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u483 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u459); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn dtb_u_u457) dtb_u_u459) } in (Obj.repr ((fun (dtb_u_u484 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u483)))) else (if ((dtb_u_u457).f_CliOpts_optDiagFormat = "github") then (Obj.repr ((fun (dtb_u_u489 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u492 = (((v_printErrText_u_udirect dtb_u_u453) ((Base_dDiagnostic_dRender.v_renderGithub dtb_u_u459) ^ "\n")) dtb_u_u489) in (let dtb_u_u494 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u459); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u457 } in dtb_u_u494))))) else (Obj.repr ((fun (dtb_u_u500 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u503 = (((Base_dDiagnostic_dRender.v_renderShortSnippetEff_u_udirect dtb_u_u452) dtb_u_u459) dtb_u_u500) in (let dtb_u_u511 = (((v_printErrText_u_udirect dtb_u_u453) (String.concat "" [(v_severityLabelOf dtb_u_u459); ": "; dtb_u_u458; (Base_dDiagnostic_dRender.v_renderShort dtb_u_u459); dtb_u_u503; (Base_dDiagnostic_dRender.v_callFieldSuffix (dtb_u_u459).Base_dDiagnostic.f_Diagnostic_diagFields); "\n"])) dtb_u_u500) in (let dtb_u_u513 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u459); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u457 } in dtb_u_u513)))))))))))

# 711 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_emitDiag_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (d : Base_dDiagnostic.t_Diagnostic) _u_ueffTok -> (if ((o).f_CliOpts_optDiagFormat = "json") then (let dtb_u_u461 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn o) d) } in dtb_u_u461) else (if ((o).f_CliOpts_optDiagFormat = "human") then (let dtb_u_u470 = ((((Base_dDiagnostic_dRender.v_renderHuman_u_udirect nFs) (o).f_CliOpts_optDiagLang) d) _u_ueffTok) in (let dtb_u_u478 = (((v_printErrText_u_udirect nConsole) (dtb_u_u470 ^ "\n")) _u_ueffTok) in (let dtb_u_u480 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u480))) else (if ((o).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u483 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn o) d) } in dtb_u_u483) else (if ((o).f_CliOpts_optDiagFormat = "github") then (let dtb_u_u492 = (((v_printErrText_u_udirect nConsole) ((Base_dDiagnostic_dRender.v_renderGithub d) ^ "\n")) _u_ueffTok) in (let dtb_u_u494 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u494)) else (let dtb_u_u503 = (((Base_dDiagnostic_dRender.v_renderShortSnippetEff_u_udirect nFs) d) _u_ueffTok) in (let dtb_u_u511 = (((v_printErrText_u_udirect nConsole) (String.concat "" [(v_severityLabelOf d); ": "; extra; (Base_dDiagnostic_dRender.v_renderShort d); dtb_u_u503; (Base_dDiagnostic_dRender.v_callFieldSuffix (d).Base_dDiagnostic.f_Diagnostic_diagFields); "\n"])) _u_ueffTok) in (let dtb_u_u513 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u513))))))))

# 742 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_emitDiagSeq = (fun (dtb_u_u515 : string) (dtb_u_u516 : string) (dtb_u_u520 : t_CliOpts) (dtb_u_u521 : string) (dtb_u_u522 : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) -> (match dtb_u_u522 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u523, dtb_u_u524) -> (Obj.repr ((fun (dtb_u_u529 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u532 = ((((((v_emitDiag_u_udirect dtb_u_u515) dtb_u_u516) dtb_u_u520) dtb_u_u521) dtb_u_u523) dtb_u_u529) in ((((((v_emitDiagSeq_u_udirect dtb_u_u515) dtb_u_u516) (B_dData_dTuple_dOps.v_secondOf dtb_u_u532)) dtb_u_u521) dtb_u_u524) dtb_u_u529)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u534 = dtb_u_u520 in (Obj.repr ((fun (dtb_u_u535 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u534))))
  | _ -> failwith "DT: impossible branch"
))
# 742 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_emitDiagSeq_u_udirect = (fun (nFs : string) (nConsole : string) (mc0 : t_CliOpts) (mc1 : string) (mc2 : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) _u_ueffTok -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u523, dtb_u_u524) -> (let dtb_u_u532 = ((((((v_emitDiag_u_udirect nFs) nConsole) mc0) mc1) dtb_u_u523) _u_ueffTok) in ((((((v_emitDiagSeq_u_udirect nFs) nConsole) (B_dData_dTuple_dOps.v_secondOf dtb_u_u532)) mc1) dtb_u_u524) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u534 = mc0 in dtb_u_u534)
  | _ -> failwith "DT: impossible branch"
))

# 739 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_emitDiagRevSeq = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) -> (((((v_emitDiagSeq nFs) nConsole) o) extra) (B_dData_dList.v_reverse ds)))

# 739 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_emitDiagRevSeq_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) _u_ueffTok -> ((((((v_emitDiagSeq_u_udirect nFs) nConsole) o) extra) (B_dData_dList.v_reverse ds)) _u_ueffTok))

# 749 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiagWithPrefix = (fun (dtb_u_u544 : string) (dtb_u_u545 : string) (dtb_u_u549 : t_CliOpts) (dtb_u_u550 : string) (dtb_u_u551 : Base_dDiagnostic.t_Diagnostic) -> (match (dtb_u_u551).Base_dDiagnostic.f_Diagnostic_diagChildren with
  | B_dData_dList.C_List_Nil -> (((((v_emitDiag dtb_u_u544) dtb_u_u545) dtb_u_u549) dtb_u_u550) dtb_u_u551)
  | _ -> (let dtb_u_u552 = ((v_takeErrorDiags (v_maxErrorsOf dtb_u_u549)) (B_dData_dList.C_List__x58__x58_ (dtb_u_u551, ((v_visibleDiags dtb_u_u549) (dtb_u_u551).Base_dDiagnostic.f_Diagnostic_diagChildren)))) in (Obj.repr ((fun (dtb_u_u557 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u560 = ((((((v_emitDiagRevSeq_u_udirect dtb_u_u544) dtb_u_u545) dtb_u_u549) dtb_u_u550) dtb_u_u552) dtb_u_u557) in (let dtb_u_u562 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u551); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u560 } in dtb_u_u562))))))
))

# 749 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiagWithPrefix_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (d : Base_dDiagnostic.t_Diagnostic) _u_ueffTok -> (match (d).Base_dDiagnostic.f_Diagnostic_diagChildren with
  | B_dData_dList.C_List_Nil -> ((((((v_emitDiag_u_udirect nFs) nConsole) o) extra) d) _u_ueffTok)
  | _ -> (let dtb_u_u552 = ((v_takeErrorDiags (v_maxErrorsOf o)) (B_dData_dList.C_List__x58__x58_ (d, ((v_visibleDiags o) (d).Base_dDiagnostic.f_Diagnostic_diagChildren)))) in (let dtb_u_u560 = ((((((v_emitDiagRevSeq_u_udirect nFs) nConsole) o) extra) dtb_u_u552) _u_ueffTok) in (let dtb_u_u562 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u560 } in dtb_u_u562)))
))

# 761 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiag = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (d : Base_dDiagnostic.t_Diagnostic) -> (((((v_printDiagWithPrefix nFs) nConsole) o) "") d))

# 761 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiag_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (d : Base_dDiagnostic.t_Diagnostic) _u_ueffTok -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) "") d) _u_ueffTok))

# 765 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printErr = (fun (nConsole : string) (e : string) -> ((v_printErrText nConsole) (String.concat "" ["error: "; e; "\n"])))

# 765 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printErr_u_udirect = (fun (nConsole : string) (e : string) _u_ueffTok -> (((v_printErrText_u_udirect nConsole) (String.concat "" ["error: "; e; "\n"])) _u_ueffTok))

# 769 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiagList = (fun (dtb_u_u575 : string) (dtb_u_u576 : string) (dtb_u_u580 : t_CliOpts) (dtb_u_u581 : string) (dtb_u_u582 : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) -> (let dtb_u_u583 = ((v_takeErrorDiags (v_maxErrorsOf dtb_u_u580)) ((v_visibleDiags dtb_u_u580) dtb_u_u582)) in (Obj.repr ((fun (dtb_u_u588 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u591 = ((((((v_emitDiagRevSeq_u_udirect dtb_u_u575) dtb_u_u576) dtb_u_u580) dtb_u_u581) dtb_u_u583) dtb_u_u588) in (let dtb_u_u593 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u591 } in dtb_u_u593)))))))

# 769 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiagList_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u583 = ((v_takeErrorDiags (v_maxErrorsOf o)) ((v_visibleDiags o) ds)) in (let dtb_u_u591 = ((((((v_emitDiagRevSeq_u_udirect nFs) nConsole) o) extra) dtb_u_u583) _u_ueffTok) in (let dtb_u_u593 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u591 } in dtb_u_u593))))

# 777 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_defaultDir = (fun (mc0 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> "."
  | B_dData_dMaybe.C_Maybe_Just (dtb__121) -> dtb__121
  | _ -> failwith "DT: impossible branch"
))

# 784 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_dtPathErr = (fun (nConsole : string) (path : string) -> ((v_printErr nConsole) ("no such file or package directory: " ^ path)))

# 784 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_dtPathErr_u_udirect = (fun (nConsole : string) (path : string) _u_ueffTok -> (((v_printErr_u_udirect nConsole) ("no such file or package directory: " ^ path)) _u_ueffTok))

# 799 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_executablePackageAt = (fun (dtb_u_u601 : string) (dtb_u_u602 : string) (dtb_u_u606 : string) (dtb_u_u607 : string) -> (Obj.repr ((fun (dtb_u_u612 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u615 = ((((Frontend_dPackages_dPkg.v_loadPackage_u_udirect dtb_u_u601) dtb_u_u602) dtb_u_u607) dtb_u_u612) in (match dtb_u_u615 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u616) -> (let dtb_u_u618 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u616)) in dtb_u_u618)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u620) -> (let dtb_u_u628 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u601) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u620)) dtb_u_u612) in (if dtb_u_u628 then (let dtb_u_u630 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u620)) in dtb_u_u630) else (let dtb_u_u633 = (Base_dDiagnostic.v_err (String.concat "" [dtb_u_u606; ": library package "; (Frontend_dPackages_dPkg.v_packageName dtb_u_u620); " has no app/Main.vuna (an executable package is required)"])) in dtb_u_u633)))
  | _ -> failwith "DT: impossible branch"
))))))

# 799 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_executablePackageAt_u_udirect = (fun (nFs : string) (nEnv : string) (label : string) (dir : string) _u_ueffTok -> (let dtb_u_u615 = ((((Frontend_dPackages_dPkg.v_loadPackage_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u615 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u616) -> (let dtb_u_u618 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u616)) in dtb_u_u618)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u620) -> (let dtb_u_u628 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u620)) _u_ueffTok) in (if dtb_u_u628 then (let dtb_u_u630 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u620)) in dtb_u_u630) else (let dtb_u_u633 = (Base_dDiagnostic.v_err (String.concat "" [label; ": library package "; (Frontend_dPackages_dPkg.v_packageName dtb_u_u620); " has no app/Main.vuna (an executable package is required)"])) in dtb_u_u633)))
  | _ -> failwith "DT: impossible branch"
)))

# 788 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_executablePackage = (fun (dtb_u_u635 : string) (dtb_u_u636 : string) (dtb_u_u640 : string) (dtb_u_u641 : string) -> (Obj.repr ((fun (dtb_u_u646 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u649 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u635) dtb_u_u641) dtb_u_u646) in (if dtb_u_u649 then (let dtb_u_u657 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u635) dtb_u_u641) dtb_u_u646) in (if dtb_u_u657 then (((((v_executablePackageAt_u_udirect dtb_u_u635) dtb_u_u636) dtb_u_u640) dtb_u_u641) dtb_u_u646) else (let dtb_u_u659 = (Base_dDiagnostic.v_err (String.concat "" [dtb_u_u640; ": expected a package directory, not a file: "; dtb_u_u641])) in dtb_u_u659))) else (let dtb_u_u662 = (Base_dDiagnostic.v_err ("no such file or package directory: " ^ dtb_u_u641)) in dtb_u_u662)))))))

# 788 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_executablePackage_u_udirect = (fun (nFs : string) (nEnv : string) (label : string) (dir : string) _u_ueffTok -> (let dtb_u_u649 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dir) _u_ueffTok) in (if dtb_u_u649 then (let dtb_u_u657 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) dir) _u_ueffTok) in (if dtb_u_u657 then (((((v_executablePackageAt_u_udirect nFs) nEnv) label) dir) _u_ueffTok) else (let dtb_u_u659 = (Base_dDiagnostic.v_err (String.concat "" [label; ": expected a package directory, not a file: "; dir])) in dtb_u_u659))) else (let dtb_u_u662 = (Base_dDiagnostic.v_err ("no such file or package directory: " ^ dir)) in dtb_u_u662))))

# 841 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isKnownTarget = (fun (t : string) -> (if (if (t = "ocaml") then true else (t = "wasm")) then true else (t = "native")))

# 863 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileToTarget = (fun (dtb_u_u665 : string) (dtb_u_u666 : string) (dtb_u_u667 : string) (dtb_u_u668 : string) (dtb_u_u669 : string) (dtb_u_u676 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u677 : string) (dtb_u_u678 : bool) (dtb_u_u679 : string) (dtb_u_u680 : string) -> (if (dtb_u_u680 = "ocaml") then (Obj.repr ((fun (dtb_u_u685 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u688 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u665) dtb_u_u666) dtb_u_u667) dtb_u_u668) dtb_u_u669) dtb_u_u676) dtb_u_u677) dtb_u_u678) dtb_u_u679) dtb_u_u685) in (let dtb_u_u690 = (match dtb_u_u688 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u692) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u692))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u693) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u693) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u690))))) else ((((((((Driver_dTarget.v_compileBackend dtb_u_u665) dtb_u_u668) dtb_u_u669) dtb_u_u676) dtb_u_u680) dtb_u_u677) dtb_u_u678) dtb_u_u679)))

# 863 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileToTarget_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) (target : string) _u_ueffTok -> (if (target = "ocaml") then (let dtb_u_u688 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) entry) printResult) outDir) _u_ueffTok) in (let dtb_u_u690 = (match dtb_u_u688 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u692) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u692))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u693) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u693) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u690)) else (((((((((Driver_dTarget.v_compileBackend_u_udirect nFs) nEnv) nProcess) ctx) target) entry) printResult) outDir) _u_ueffTok)))

# 960 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkScopeArgs = (fun (mc0 : Driver_dCompile.t_CheckScopes B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__136) -> ((B_dData_dList.v_append (if (dtb__136).Driver_dCompile.f_CheckScopes_csLib then (B_dData_dList.C_List__x58__x58_ ("--lib", B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil)) ((B_dData_dList.v_append (if (dtb__136).Driver_dCompile.f_CheckScopes_csApp then (B_dData_dList.C_List__x58__x58_ ("--app", B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil)) (if (dtb__136).Driver_dCompile.f_CheckScopes_csTests then (B_dData_dList.C_List__x58__x58_ ("--tests", B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 967 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkSpawnArgs = (fun (o : t_CliOpts) (dir : string) -> (let head0 = (if (o).f_CliOpts_optRelease then (B_dData_dList.C_List__x58__x58_ ("check", (B_dData_dList.C_List__x58__x58_ ("--release", B_dData_dList.C_List_Nil)))) else (B_dData_dList.C_List__x58__x58_ ("check", B_dData_dList.C_List_Nil))) in (let head1 = (if (o).f_CliOpts_optFix then ((B_dData_dList.v_append head0) (B_dData_dList.C_List__x58__x58_ ("--fix", B_dData_dList.C_List_Nil))) else head0) in (let base0 = ((B_dData_dList.v_append head1) (v_checkScopeArgs (o).f_CliOpts_optCheckScopes)) in (let base = (if ((o).f_CliOpts_optDiagFormat = "short") then ((B_dData_dList.v_append base0) (B_dData_dList.C_List__x58__x58_ (dir, B_dData_dList.C_List_Nil))) else ((B_dData_dList.v_append base0) (B_dData_dList.C_List__x58__x58_ ("--error-format", (B_dData_dList.C_List__x58__x58_ ((o).f_CliOpts_optDiagFormat, (B_dData_dList.C_List__x58__x58_ (dir, B_dData_dList.C_List_Nil)))))))) in (let base2 = (if (o).f_CliOpts_optShowWarnings then ((B_dData_dList.v_append base) (B_dData_dList.C_List__x58__x58_ ("--warnings", B_dData_dList.C_List_Nil))) else base) in (let base3 = (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_append base2) (B_dData_dList.C_List__x58__x58_ ("--deny-warnings", B_dData_dList.C_List_Nil))) else base2) in (let langArgs = (if (o).f_CliOpts_optLangExplicit then (B_dData_dList.C_List__x58__x58_ ("--lang", (B_dData_dList.C_List__x58__x58_ ((o).f_CliOpts_optDiagLang, B_dData_dList.C_List_Nil)))) else B_dData_dList.C_List_Nil) in (let cascadeArgs = (if (o).f_CliOpts_optShowCascade then (B_dData_dList.C_List__x58__x58_ ("--show-cascade", B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil) in (let sourceArgs = (if (o).f_CliOpts_optWithSources then (B_dData_dList.C_List__x58__x58_ ("--with-sources", B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil) in (let failFastArgs = (if (o).f_CliOpts_optFailFast then (B_dData_dList.C_List__x58__x58_ ("--fail-fast", B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil) in (let explainArgs = (if (o).f_CliOpts_optExplain then (B_dData_dList.C_List__x58__x58_ ("--explain", B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil) in (let maxArgs = (if ((o).f_CliOpts_optMaxErrors > 0) then (B_dData_dList.C_List__x58__x58_ ("--max-errors", (B_dData_dList.C_List__x58__x58_ ((string_of_int (o).f_CliOpts_optMaxErrors), B_dData_dList.C_List_Nil)))) else B_dData_dList.C_List_Nil) in ((B_dData_dList.v_append base3) ((B_dData_dList.v_append langArgs) ((B_dData_dList.v_append maxArgs) ((B_dData_dList.v_append cascadeArgs) ((B_dData_dList.v_append sourceArgs) ((B_dData_dList.v_append failFastArgs) explainArgs)))))))))))))))))))

# 992 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isMachineFormat = (fun (f : string) -> (if (f = "json") then true else (f = "sarif")))

# 1028 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_memberCycleError = (fun (dtb_u_u711 : string) (dtb_u_u714 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u719 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u722 = (((B_dEffect_dConsole.v_consoleEprint_u_udirect dtb_u_u711) "error: workspace member dependency cycle: no runnable level\n") dtb_u_u719) in (let dtb_u_u724 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u714 } in dtb_u_u724))))))

# 1028 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_memberCycleError_u_udirect = (fun (nConsole : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u722 = (((B_dEffect_dConsole.v_consoleEprint_u_udirect nConsole) "error: workspace member dependency cycle: no runnable level\n") _u_ueffTok) in (let dtb_u_u724 = { B_dData_dTuple.f_Tuple2_t2_u0 = 2; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u724)))

# 1048 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageNameOf = (fun (p : Frontend_dPackages_dPkg.t_Package) -> (Frontend_dPackages_dPkg.v_packageName p))

# 1051 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageDepsOf = (fun (p : Frontend_dPackages_dPkg.t_Package) -> ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) (p).Frontend_dPackages_dPkg.f_Package_packageDependencies))

# 1079 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isWorkspaceRoot = (fun (pkg : Frontend_dPackages_dPkg.t_Package) -> ((pkg).Frontend_dPackages_dPkg.f_Package_packageManifest).Frontend_dManifest.f_Manifest_manifestIsWorkspace)

# 1102 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_printExplainLines = (fun (dtb_u_u729 : string) (dtb_u_u732 : string B_dData_dList.t_List) -> (match dtb_u_u732 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u733, dtb_u_u734) -> (Obj.repr ((fun (dtb_u_u739 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u742 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u729) (dtb_u_u733 ^ "\n")) dtb_u_u739) in (((v_printExplainLines_u_udirect dtb_u_u729) dtb_u_u734) dtb_u_u739)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u744 = 0 in (Obj.repr ((fun (dtb_u_u745 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u744))))
  | _ -> failwith "DT: impossible branch"
))
# 1102 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_printExplainLines_u_udirect = (fun (nConsole : string) (mc0 : string B_dData_dList.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u733, dtb_u_u734) -> (let dtb_u_u742 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (dtb_u_u733 ^ "\n")) _u_ueffTok) in (((v_printExplainLines_u_udirect nConsole) dtb_u_u734) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u744 = 0 in dtb_u_u744)
  | _ -> failwith "DT: impossible branch"
))

# 1109 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printExplainEff = (fun (dtb_u_u746 : string) (dtb_u_u747 : string) (dtb_u_u748 : string) (dtb_u_u749 : string) (dtb_u_u750 : string) (dtb_u_u757 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u762 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u765 = ((((((Driver_dCompile.v_explainPackageEff_u_udirect dtb_u_u746) dtb_u_u748) dtb_u_u749) dtb_u_u750) dtb_u_u757) dtb_u_u762) in (((v_printExplainLines_u_udirect dtb_u_u747) dtb_u_u765) dtb_u_u762))))))

# 1109 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printExplainEff_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u765 = ((((((Driver_dCompile.v_explainPackageEff_u_udirect nFs) nClock) nEnv) nProcess) pkg) _u_ueffTok) in (((v_printExplainLines_u_udirect nConsole) dtb_u_u765) _u_ueffTok)))

# 1121 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_fixableWarningCodes = (B_dData_dList.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_UnusedImport (""))), (B_dData_dList.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_UnusedBinder (""))), (B_dData_dList.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_WarnRedundantCtorBranch (""))), (B_dData_dList.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_WarnRedundantLiteralBranch (""))), (B_dData_dList.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode Base_dErrorCatalog_dUsage.C_WarnError_WarnBranchAfterCatchAll), B_dData_dList.C_List_Nil))))))))))

# 1139 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_memCodeOf = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__145, dtb__146) -> (if (mc0 = dtb__145) then true else ((v_memCodeOf mc0) dtb__146))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1131 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_fixableWarning = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagSeverity with
  | Base_dDiagnostic.C_Severity_SevWarning -> (let c = (d).Base_dDiagnostic.f_Diagnostic_diagCode in ((v_memCodeOf c) v_fixableWarningCodes))
  | _ -> false
))

# 1143 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_applicableEdits = (fun (s : Base_dDiagnostic.t_Suggestion) -> (match (s).Base_dDiagnostic.f_Suggestion_suggestionApplicability with
  | Base_dDiagnostic.C_Applicability_MachineApplicable -> (s).Base_dDiagnostic.f_Suggestion_suggestionEdits
  | _ -> B_dData_dList.C_List_Nil
))

# 1149 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_fixableEditsOf = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (if (v_fixableWarning d) then ((B_dData_dList.v_concatMap v_applicableEdits) (d).Base_dDiagnostic.f_Diagnostic_diagSuggestions) else B_dData_dList.C_List_Nil))

# 1152 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_collectFixableEdits = (fun (mc0 : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__147, dtb__148) -> ((B_dData_dList.v_append (v_fixableEditsOf dtb__147)) (v_collectFixableEdits dtb__148))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1160 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_addEditByFile = (fun (mc0 : string) (mc1 : Base_dDiagnostic.t_DiagEdit) (mc2 : (string, Base_dDiagnostic.t_DiagEdit B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__149, dtb__150) -> (match dtb__149 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__151; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__152 } -> (if (dtb__151 = mc0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__151; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.C_List__x58__x58_ (mc1, dtb__152)) }, dtb__150)) else (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__151; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__152 }, (((v_addEditByFile mc0) mc1) dtb__150))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.C_List__x58__x58_ (mc1, B_dData_dList.C_List_Nil)) }, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1156 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_groupEditsByFile = (fun (mc0 : Base_dDiagnostic.t_DiagEdit B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__153, dtb__154) -> (((v_addEditByFile ((dtb__153).Base_dDiagnostic.f_DiagEdit_editSpan).Base_dLoc.f_Span_spanFile) dtb__153) (v_groupEditsByFile dtb__154))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1172 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isLineSpace = (fun (c : int) -> (if (c = 32) then true else (c = 9)))

# 1175 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_allLineSpaceChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__155, dtb__156) -> (if (v_isLineSpace dtb__155) then (v_allLineSpaceChars dtb__156) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1179 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_allLineSpace = (fun (s : string) -> (v_allLineSpaceChars (B_dData_dList.dtp_unpack s)))

# 1186 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_lineStartBeforeGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) (mc2 : int) (mc3 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__157, dtb__158) -> (if (mc1 >= mc3) then mc2 else (if (dtb__157 = 10) then ((((v_lineStartBeforeGo dtb__158) (mc1 + 1)) (mc1 + 1)) mc3) else ((((v_lineStartBeforeGo dtb__158) (mc1 + 1)) mc2) mc3)))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1183 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_lineStartBefore = (fun (text : string) (off : int) -> ((((v_lineStartBeforeGo (B_dData_dList.dtp_unpack text)) 0) 0) off))

# 1200 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_lineEndAfterGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__159, dtb__160) -> (if (if (mc1 >= mc2) then (dtb__159 = 10) else false) then mc1 else (((v_lineEndAfterGo dtb__160) (mc1 + 1)) mc2))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1197 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_lineEndAfter = (fun (text : string) (off : int) -> (((v_lineEndAfterGo (B_dData_dList.dtp_unpack text)) 0) off))

# 1209 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_offsetAtLineColGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) (mc2 : int) (mc3 : int) (mc4 : int) (mc5 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__161, dtb__162) -> (if (if (mc1 = mc3) then (mc2 = mc4) else false) then mc5 else (if (dtb__161 = 10) then ((((((v_offsetAtLineColGo dtb__162) (mc1 + 1)) 1) mc3) mc4) (mc5 + 1)) else ((((((v_offsetAtLineColGo dtb__162) mc1) (mc2 + 1)) mc3) mc4) (mc5 + 1))))
  | B_dData_dList.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))

# 1206 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_offsetAtLineCol = (fun (text : string) (line : int) (col : int) -> ((((((v_offsetAtLineColGo (B_dData_dList.dtp_unpack text)) 1) 1) line) col) 0))

# 1221 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_editStartOffset = (fun (text : string) (sp : Base_dLoc.t_Span) -> (if ((sp).Base_dLoc.f_Span_spanStartLine > 0) then (((v_offsetAtLineCol text) (sp).Base_dLoc.f_Span_spanStartLine) (sp).Base_dLoc.f_Span_spanStartCol) else (sp).Base_dLoc.f_Span_spanStartOffset))

# 1228 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_editEndOffset = (fun (text : string) (sp : Base_dLoc.t_Span) -> (if ((sp).Base_dLoc.f_Span_spanEndLine > 0) then (((v_offsetAtLineCol text) (sp).Base_dLoc.f_Span_spanEndLine) (sp).Base_dLoc.f_Span_spanEndCol) else (sp).Base_dLoc.f_Span_spanEndOffset))

# 1233 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_rangeEditOf = (fun (text : string) (e : Base_dDiagnostic.t_DiagEdit) -> (let sp = (e).Base_dDiagnostic.f_DiagEdit_editSpan in (let start = ((v_editStartOffset text) sp) in (let end_ = ((v_editEndOffset text) sp) in (if (if (if (if ((e).Base_dDiagnostic.f_DiagEdit_editNewText = "") then (start >= 0) else false) then (end_ >= start) else false) then (end_ <= (String.length text)) else false) then (let lineStart = ((v_lineStartBefore text) start) in (let lineEnd = ((v_lineEndAfter text) end_) in (let before = (((dtp_substring lineStart) (start - lineStart)) text) in (let after = (((dtp_substring end_) (lineEnd - end_)) text) in (if (if (v_allLineSpace before) then (v_allLineSpace after) else false) then (let stop = (if (if (lineEnd < (String.length text)) then ((((dtp_substring lineEnd) 1) text) = "\n") else false) then (lineEnd + 1) else lineEnd) in { f_RangeEdit_reStart = lineStart; f_RangeEdit_reEnd = stop; f_RangeEdit_reText = "" }) else { f_RangeEdit_reStart = start; f_RangeEdit_reEnd = end_; f_RangeEdit_reText = (e).Base_dDiagnostic.f_DiagEdit_editNewText }))))) else { f_RangeEdit_reStart = start; f_RangeEdit_reEnd = end_; f_RangeEdit_reText = (e).Base_dDiagnostic.f_DiagEdit_editNewText })))))

# 1258 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_insertRangeDesc = (fun (mc0 : t_RangeEdit) (mc1 : t_RangeEdit B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__163, dtb__164) -> (if ((mc0).f_RangeEdit_reStart > (dtb__163).f_RangeEdit_reStart) then (B_dData_dList.C_List__x58__x58_ (mc0, (B_dData_dList.C_List__x58__x58_ (dtb__163, dtb__164)))) else (B_dData_dList.C_List__x58__x58_ (dtb__163, ((v_insertRangeDesc mc0) dtb__164))))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ (mc0, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1254 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_sortRangesDesc = (fun (mc0 : t_RangeEdit B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__165, dtb__166) -> ((v_insertRangeDesc dtb__165) (v_sortRangesDesc dtb__166))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1271 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_applyRangesGo = (fun (mc0 : int) (mc1 : string) (mc2 : t_RangeEdit B_dData_dList.t_List) (mc3 : int) (mc4 : int) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__167, dtb__168) -> (if (if (if (if ((dtb__167).f_RangeEdit_reStart < 0) then true else ((dtb__167).f_RangeEdit_reEnd < (dtb__167).f_RangeEdit_reStart)) then true else ((dtb__167).f_RangeEdit_reEnd > mc3)) then true else ((dtb__167).f_RangeEdit_reEnd > mc0)) then (((((v_applyRangesGo mc0) mc1) dtb__168) mc3) mc4) else (let prefix = (((dtp_substring 0) (dtb__167).f_RangeEdit_reStart) mc1) in (let suffix = (((dtp_substring (dtb__167).f_RangeEdit_reEnd) ((String.length mc1) - (dtb__167).f_RangeEdit_reEnd)) mc1) in (((((v_applyRangesGo mc0) (String.concat "" [prefix; (dtb__167).f_RangeEdit_reText; suffix])) dtb__168) (dtb__167).f_RangeEdit_reStart) (mc4 + 1)))))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 1265 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_applyEditsText = (fun (text : string) (edits : Base_dDiagnostic.t_DiagEdit B_dData_dList.t_List) -> (let ranges = (v_sortRangesDesc ((B_dData_dList.v_map (v_rangeEditOf text)) edits)) in (((((v_applyRangesGo (String.length text)) text) ranges) (String.length text)) 0)))

# 1287 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_preparedPath = (fun (p : t_PreparedFix) -> (p).f_PreparedFix_pfPath)

# 1290 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_prepareFileFix = (fun (dtb_u_u852 : string) (dtb_u_u855 : string) (dtb_u_u856 : Base_dDiagnostic.t_DiagEdit B_dData_dList.t_List) -> (if (dtb_u_u855 = "") then (let dtb_u_u858 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u859 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u858)))) else (Obj.repr ((fun (dtb_u_u864 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u867 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u852) dtb_u_u855) dtb_u_u864) in (let dtb_u_u868 = ((v_applyEditsText dtb_u_u867) dtb_u_u856) in (match dtb_u_u868 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u869; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u870 } -> (if (dtb_u_u869 = 0) then (let dtb_u_u872 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u872) else (match ((Frontend_dParser.v_parseSource dtb_u_u855) dtb_u_u870) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u874) -> (let dtb_u_u876 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u874)) in dtb_u_u876)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u878) -> (let dtb_u_u880 = (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ f_PreparedFix_pfPath = dtb_u_u855; f_PreparedFix_pfText = dtb_u_u870; f_PreparedFix_pfCount = dtb_u_u869 }, B_dData_dList.C_List_Nil)))) in dtb_u_u880)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))))

# 1290 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_prepareFileFix_u_udirect = (fun (nFs : string) (path : string) (edits : Base_dDiagnostic.t_DiagEdit B_dData_dList.t_List) _u_ueffTok -> (if (path = "") then (let dtb_u_u858 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u858) else (let dtb_u_u867 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u868 = ((v_applyEditsText dtb_u_u867) edits) in (match dtb_u_u868 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u869; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u870 } -> (if (dtb_u_u869 = 0) then (let dtb_u_u872 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u872) else (match ((Frontend_dParser.v_parseSource path) dtb_u_u870) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u874) -> (let dtb_u_u876 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u874)) in dtb_u_u876)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u878) -> (let dtb_u_u880 = (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ f_PreparedFix_pfPath = path; f_PreparedFix_pfText = dtb_u_u870; f_PreparedFix_pfCount = dtb_u_u869 }, B_dData_dList.C_List_Nil)))) in dtb_u_u880)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))

# 1304 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_prepareGroups = (fun (dtb_u_u882 : string) (dtb_u_u885 : (string, Base_dDiagnostic.t_DiagEdit B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (dtb_u_u886 : t_PreparedFix B_dData_dList.t_List) -> (match dtb_u_u885 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u887, dtb_u_u888) -> (match dtb_u_u887 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u889; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u890 } -> (Obj.repr ((fun (dtb_u_u895 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u898 = ((((v_prepareFileFix_u_udirect dtb_u_u882) dtb_u_u889) dtb_u_u890) dtb_u_u895) in (match dtb_u_u898 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u899) -> (let dtb_u_u901 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u899)) in dtb_u_u901)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u903) -> ((((v_prepareGroups_u_udirect dtb_u_u882) dtb_u_u888) ((B_dData_dList.v_append dtb_u_u886) dtb_u_u903)) dtb_u_u895)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u905 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u886)) in (Obj.repr ((fun (dtb_u_u906 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u905))))
  | _ -> failwith "DT: impossible branch"
))
# 1304 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_prepareGroups_u_udirect = (fun (nFs : string) (mc0 : (string, Base_dDiagnostic.t_DiagEdit B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : t_PreparedFix B_dData_dList.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u887, dtb_u_u888) -> (match dtb_u_u887 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u889; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u890 } -> (let dtb_u_u898 = ((((v_prepareFileFix_u_udirect nFs) dtb_u_u889) dtb_u_u890) _u_ueffTok) in (match dtb_u_u898 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u899) -> (let dtb_u_u901 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u899)) in dtb_u_u901)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u903) -> ((((v_prepareGroups_u_udirect nFs) dtb_u_u888) ((B_dData_dList.v_append mc1) dtb_u_u903)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u905 = (Base_dDiagnostic.C_Check_OkC (mc1)) in dtb_u_u905)
  | _ -> failwith "DT: impossible branch"
))

# 1313 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_writePrepared = (fun (dtb_u_u907 : string) (dtb_u_u910 : t_PreparedFix B_dData_dList.t_List) (dtb_u_u911 : int) -> (match dtb_u_u910 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u912, dtb_u_u913) -> (Obj.repr ((fun (dtb_u_u918 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u921 = ((((B_dEffect_dFs.v_fsWriteFileAtomic_u_udirect dtb_u_u907) (dtb_u_u912).f_PreparedFix_pfPath) (dtb_u_u912).f_PreparedFix_pfText) dtb_u_u918) in ((((v_writePrepared_u_udirect dtb_u_u907) dtb_u_u913) (dtb_u_u911 + (dtb_u_u912).f_PreparedFix_pfCount)) dtb_u_u918)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u923 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u911)) in (Obj.repr ((fun (dtb_u_u924 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u923))))
  | _ -> failwith "DT: impossible branch"
))
# 1313 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_writePrepared_u_udirect = (fun (nFs : string) (mc0 : t_PreparedFix B_dData_dList.t_List) (mc1 : int) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u912, dtb_u_u913) -> (let dtb_u_u921 = ((((B_dEffect_dFs.v_fsWriteFileAtomic_u_udirect nFs) (dtb_u_u912).f_PreparedFix_pfPath) (dtb_u_u912).f_PreparedFix_pfText) _u_ueffTok) in ((((v_writePrepared_u_udirect nFs) dtb_u_u913) (mc1 + (dtb_u_u912).f_PreparedFix_pfCount)) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u923 = (Base_dDiagnostic.C_Check_OkC (mc1)) in dtb_u_u923)
  | _ -> failwith "DT: impossible branch"
))

# 1322 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_applyFixableWarnings = (fun (dtb_u_u925 : string) (dtb_u_u928 : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) -> (match (v_collectFixableEdits dtb_u_u928) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u930 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil })) in (Obj.repr ((fun (dtb_u_u931 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u930))))
  | dtb_u_u932 -> (Obj.repr ((fun (dtb_u_u937 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u940 = ((((v_prepareGroups_u_udirect dtb_u_u925) (v_groupEditsByFile dtb_u_u932)) B_dData_dList.C_List_Nil) dtb_u_u937) in (match dtb_u_u940 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u941) -> (let dtb_u_u943 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u941)) in dtb_u_u943)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u945) -> (let dtb_u_u953 = ((((v_writePrepared_u_udirect dtb_u_u925) dtb_u_u945) 0) dtb_u_u937) in (let dtb_u_u955 = (match dtb_u_u953 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u957) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u957))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u958) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u958; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map v_preparedPath) dtb_u_u945) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u955))
  | _ -> failwith "DT: impossible branch"
)))))
))

# 1322 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_applyFixableWarnings_u_udirect = (fun (nFs : string) (ws : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) _u_ueffTok -> (match (v_collectFixableEdits ws) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u930 = (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil })) in dtb_u_u930)
  | dtb_u_u932 -> (let dtb_u_u940 = ((((v_prepareGroups_u_udirect nFs) (v_groupEditsByFile dtb_u_u932)) B_dData_dList.C_List_Nil) _u_ueffTok) in (match dtb_u_u940 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u941) -> (let dtb_u_u943 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u941)) in dtb_u_u943)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u945) -> (let dtb_u_u953 = ((((v_writePrepared_u_udirect nFs) dtb_u_u945) 0) _u_ueffTok) in (let dtb_u_u955 = (match dtb_u_u953 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u957) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u957))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u958) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u958; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map v_preparedPath) dtb_u_u945) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u955))
  | _ -> failwith "DT: impossible branch"
))
))

# 1341 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishPackageWarnings = (fun (dtb_u_u959 : string) (dtb_u_u960 : string) (dtb_u_u964 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u965 : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) (dtb_u_u966 : t_CliOpts) -> (let dtb_u_u967 = (if (if (if (dtb_u_u966).f_CliOpts_optShowWarnings then true else (dtb_u_u966).f_CliOpts_optDenyWarnings) then true else (dtb_u_u966).f_CliOpts_optFix) then dtb_u_u965 else B_dData_dList.C_List_Nil) in (let dtb_u_u968 = (if (if (dtb_u_u966).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u965) > 0) else false) then 1 else 0) in (Obj.repr ((fun (dtb_u_u973 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u976 = ((((((v_printDiagList_u_udirect dtb_u_u959) dtb_u_u960) dtb_u_u966) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u964); "] "])) dtb_u_u967) dtb_u_u973) in (let dtb_u_u978 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u968; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u976) } in dtb_u_u978))))))))

# 1341 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishPackageWarnings_u_udirect = (fun (nFs : string) (nConsole : string) (pkg : Frontend_dPackages_dPkg.t_Package) (ws : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u967 = (if (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then true else (o).f_CliOpts_optFix) then ws else B_dData_dList.C_List_Nil) in (let dtb_u_u968 = (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length ws) > 0) else false) then 1 else 0) in (let dtb_u_u976 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u967) _u_ueffTok) in (let dtb_u_u978 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u968; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u976) } in dtb_u_u978)))))

# 1352 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkFixPasses = 8

# 1378 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkDirExists = (fun (dtb_u_u980 : string) (dtb_u_u983 : string) -> (Obj.repr ((fun (dtb_u_u988 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u991 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u980) dtb_u_u983) dtb_u_u988) in (if dtb_u_u991 then (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u980) dtb_u_u983) dtb_u_u988) else (let dtb_u_u993 = false in dtb_u_u993)))))))

# 1378 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkDirExists_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> (let dtb_u_u991 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u991 then (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) path) _u_ueffTok) else (let dtb_u_u993 = false in dtb_u_u993))))

# 1384 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isVunaName = (fun (name : string) -> ((B_dData_dString.v_endsWith ".vuna") name))

# 1387 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_collectCheckTestSources = (fun (dtb_u_u996 : string) (dtb_u_u999 : Frontend_dPackages_dPkg.t_Package) -> (let dtb_u_u1000 = ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u999) ^ "/test") in (Obj.repr ((fun (dtb_u_u1005 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1008 = (((v_checkDirExists_u_udirect dtb_u_u996) dtb_u_u1000) dtb_u_u1005) in (if (B_dData_dBool.v_not dtb_u_u1008) then (let dtb_u_u1010 = B_dData_dList.C_List_Nil in dtb_u_u1010) else (let dtb_u_u1019 = (((v_checkDirExists_u_udirect dtb_u_u996) (dtb_u_u1000 ^ "/Typed")) dtb_u_u1005) in (if dtb_u_u1019 then (let dtb_u_u1027 = (((B_dEffect_dFs.v_fsReadDir_u_udirect dtb_u_u996) (dtb_u_u1000 ^ "/Typed")) dtb_u_u1005) in (let dtb_u_u1029 = ((B_dData_dList.v_map (fun (dtb_u_u1031 : string) -> (String.concat "" [dtb_u_u1000; "/Typed/"; ((B_dClass_dTemplate.v_interp B_dClass_dTemplate.v_Interp_ub681b0d2aadb5010_uString) (Obj.magic dtb_u_u1031))]))) ((B_dData_dList.v_filter v_isVunaName) dtb_u_u1027)) in dtb_u_u1029)) else (let dtb_u_u1033 = B_dData_dList.C_List_Nil in dtb_u_u1033))))))))))

# 1387 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_collectCheckTestSources_u_udirect = (fun (nFs : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u1000 = ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/test") in (let dtb_u_u1008 = (((v_checkDirExists_u_udirect nFs) dtb_u_u1000) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u1008) then (let dtb_u_u1010 = B_dData_dList.C_List_Nil in dtb_u_u1010) else (let dtb_u_u1019 = (((v_checkDirExists_u_udirect nFs) (dtb_u_u1000 ^ "/Typed")) _u_ueffTok) in (if dtb_u_u1019 then (let dtb_u_u1027 = (((B_dEffect_dFs.v_fsReadDir_u_udirect nFs) (dtb_u_u1000 ^ "/Typed")) _u_ueffTok) in (let dtb_u_u1029 = ((B_dData_dList.v_map (fun (dtb_u_u1031 : string) -> (String.concat "" [dtb_u_u1000; "/Typed/"; ((B_dClass_dTemplate.v_interp B_dClass_dTemplate.v_Interp_ub681b0d2aadb5010_uString) (Obj.magic dtb_u_u1031))]))) ((B_dData_dList.v_filter v_isVunaName) dtb_u_u1027)) in dtb_u_u1029)) else (let dtb_u_u1033 = B_dData_dList.C_List_Nil in dtb_u_u1033)))))))

# 1427 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageHasLibSurface = (fun (dtb_u_u1035 : string) (dtb_u_u1038 : Frontend_dPackages_dPkg.t_Package) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u1038) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1039) -> (let dtb_u_u1041 = true in (Obj.repr ((fun (dtb_u_u1042 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1041))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_checkDirExists dtb_u_u1035) ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u1038) ^ "/lib"))
  | _ -> failwith "DT: impossible branch"
))

# 1427 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageHasLibSurface_u_udirect = (fun (nFs : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1039) -> (let dtb_u_u1041 = true in dtb_u_u1041)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_checkDirExists_u_udirect nFs) ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/lib")) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1433 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_effectiveCheckScopes = (fun (dtb_u_u1043 : string) (dtb_u_u1046 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1047 : t_CliOpts) -> (match (dtb_u_u1047).f_CliOpts_optCheckScopes with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1048) -> (let dtb_u_u1050 = dtb_u_u1048 in (Obj.repr ((fun (dtb_u_u1051 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1050))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.repr ((fun (dtb_u_u1056 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1059 = (((v_packageHasLibSurface_u_udirect dtb_u_u1043) dtb_u_u1046) dtb_u_u1056) in (let dtb_u_u1061 = (if dtb_u_u1059 then Driver_dCompile.v_checkScopesLib else Driver_dCompile.v_checkScopesApp) in dtb_u_u1061)))))
  | _ -> failwith "DT: impossible branch"
))

# 1433 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_effectiveCheckScopes_u_udirect = (fun (nFs : string) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (match (o).f_CliOpts_optCheckScopes with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1048) -> (let dtb_u_u1050 = dtb_u_u1048 in dtb_u_u1050)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1059 = (((v_packageHasLibSurface_u_udirect nFs) pkg) _u_ueffTok) in (let dtb_u_u1061 = (if dtb_u_u1059 then Driver_dCompile.v_checkScopesLib else Driver_dCompile.v_checkScopesApp) in dtb_u_u1061))
  | _ -> failwith "DT: impossible branch"
))

# 1467 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_countFailures = (fun (mc0 : int) (mc1 : int B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__210, dtb__211) -> (if (dtb__210 = 0) then ((v_countFailures mc0) dtb__211) else ((v_countFailures 1) dtb__211))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1055 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkMembersParallel = (fun (dtb_u_u1067 : string) (dtb_u_u1068 : string) (dtb_u_u1069 : string) (dtb_u_u1070 : string) (dtb_u_u1071 : string) (dtb_u_u1078 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u1079 : int) (dtb_u_u1080 : t_CliOpts) -> (match dtb_u_u1078 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1082 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1079; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1080 } in (Obj.repr ((fun (dtb_u_u1083 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1082))))
  | _ -> (Obj.repr ((fun (dtb_u_u1088 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1103 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1091 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u1096 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1099 = (((B_dEffect_dProcess.v_childSpawn_u_udirect dtb_u_u1071) ((v_checkSpawnArgs dtb_u_u1080) (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1091))) dtb_u_u1096) in (let dtb_u_u1101 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1091; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1099 } in dtb_u_u1101))))))) dtb_u_u1078) dtb_u_u1088) in (let dtb_u_u1112 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1111 : (Frontend_dPackages_dPkg.t_Package, int) B_dData_dTuple.t_Tuple2) -> ((B_dEffect_dProcess.v_childWait dtb_u_u1071) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u1111))))) dtb_u_u1103) dtb_u_u1088) in (let dtb_u_u1114 = { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_countFailures dtb_u_u1079) dtb_u_u1112); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1080 } in dtb_u_u1114))))))
))

# 1055 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkMembersParallel_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1082 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u1082)
  | _ -> (let dtb_u_u1103 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1091 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u1096 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1099 = (((B_dEffect_dProcess.v_childSpawn_u_udirect nProcess) ((v_checkSpawnArgs mc2) (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1091))) dtb_u_u1096) in (let dtb_u_u1101 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1091; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1099 } in dtb_u_u1101))))))) mc0) _u_ueffTok) in (let dtb_u_u1112 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1111 : (Frontend_dPackages_dPkg.t_Package, int) B_dData_dTuple.t_Tuple2) -> ((B_dEffect_dProcess.v_childWait nProcess) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u1111))))) dtb_u_u1103) _u_ueffTok) in (let dtb_u_u1114 = { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_countFailures mc1) dtb_u_u1112); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u1114)))
))

# 1041 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_runMemberLayers = (fun (dtb_u_u1116 : string) (dtb_u_u1117 : string) (dtb_u_u1118 : string) (dtb_u_u1119 : string) (dtb_u_u1120 : string) (dtb_u_u1127 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List B_dData_dList.t_List) (dtb_u_u1128 : int) (dtb_u_u1129 : t_CliOpts) -> (match dtb_u_u1127 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1130, dtb_u_u1131) -> (Obj.repr ((fun (dtb_u_u1136 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1139 = (((((((((v_checkMembersParallel_u_udirect dtb_u_u1116) dtb_u_u1117) dtb_u_u1118) dtb_u_u1119) dtb_u_u1120) dtb_u_u1130) dtb_u_u1128) dtb_u_u1129) dtb_u_u1136) in (((((((((v_runMemberLayers_u_udirect dtb_u_u1116) dtb_u_u1117) dtb_u_u1118) dtb_u_u1119) dtb_u_u1120) dtb_u_u1131) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1139)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1139)) dtb_u_u1136)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1141 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1128; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1129 } in (Obj.repr ((fun (dtb_u_u1142 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1141))))
  | _ -> failwith "DT: impossible branch"
))
# 1041 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_runMemberLayers_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1130, dtb_u_u1131) -> (let dtb_u_u1139 = (((((((((v_checkMembersParallel_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1130) mc1) mc2) _u_ueffTok) in (((((((((v_runMemberLayers_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1131) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1139)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1139)) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1141 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u1141)
  | _ -> failwith "DT: impossible branch"
))

# 1035 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkMemberLayers = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (members : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (code : int) (o : t_CliOpts) -> (match (((Loader_dClosureGraph.v_topoLayers v_packageNameOf) v_packageDepsOf) members) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__222) -> ((v_memberCycleError nConsole) o)
  | Base_dDiagnostic.C_Check_OkC (dtb__223) -> ((((((((v_runMemberLayers nFs) nConsole) nClock) nEnv) nProcess) dtb__223) code) o)
  | _ -> failwith "DT: impossible branch"
))

# 1035 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkMemberLayers_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (members : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (code : int) (o : t_CliOpts) _u_ueffTok -> (match (((Loader_dClosureGraph.v_topoLayers v_packageNameOf) v_packageDepsOf) members) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1157) -> (((v_memberCycleError_u_udirect nConsole) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1158) -> (((((((((v_runMemberLayers_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1158) code) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1489 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isModuleFileEntry = (fun (dtb_u_u1159 : string) (dtb_u_u1160 : string) (dtb_u_u1161 : string) (dtb_u_u1166 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1167 : string) -> (if (Loader_dModules.v_isEntryModulePath dtb_u_u1167) then (let dtb_u_u1169 = false in (Obj.repr ((fun (dtb_u_u1170 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1169)))) else ((((Driver_dDt_dCheck.v_dtFileHasModuleHeader dtb_u_u1159) dtb_u_u1160) dtb_u_u1161) dtb_u_u1167)))

# 1489 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isModuleFileEntry_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (_uctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) _u_ueffTok -> (if (Loader_dModules.v_isEntryModulePath path) then (let dtb_u_u1169 = false in dtb_u_u1169) else (((((Driver_dDt_dCheck.v_dtFileHasModuleHeader_u_udirect nFs) nEnv) nProcess) path) _u_ueffTok)))

# 1494 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishFileWarnings = (fun (dtb_u_u1171 : string) (dtb_u_u1172 : string) (dtb_u_u1176 : string) (dtb_u_u1177 : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) (dtb_u_u1178 : t_CliOpts) -> (let dtb_u_u1179 = (if (if (if (dtb_u_u1178).f_CliOpts_optShowWarnings then true else (dtb_u_u1178).f_CliOpts_optDenyWarnings) then true else (dtb_u_u1178).f_CliOpts_optFix) then dtb_u_u1177 else B_dData_dList.C_List_Nil) in (let dtb_u_u1180 = (if (if (dtb_u_u1178).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1177) > 0) else false) then 1 else 0) in (Obj.repr ((fun (dtb_u_u1185 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1188 = ((((((v_printDiagList_u_udirect dtb_u_u1171) dtb_u_u1172) dtb_u_u1178) "") dtb_u_u1179) dtb_u_u1185) in (let dtb_u_u1190 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1180; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1188) } in dtb_u_u1190))))))))

# 1494 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishFileWarnings_u_udirect = (fun (nFs : string) (nConsole : string) (_upath : string) (ws : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1179 = (if (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then true else (o).f_CliOpts_optFix) then ws else B_dData_dList.C_List_Nil) in (let dtb_u_u1180 = (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length ws) > 0) else false) then 1 else 0) in (let dtb_u_u1188 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1179) _u_ueffTok) in (let dtb_u_u1190 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1180; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1188) } in dtb_u_u1190)))))

# 1564 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_handleEntryCheckError = (fun (dtb_u_u1192 : string) (dtb_u_u1193 : string) (dtb_u_u1194 : string) (dtb_u_u1195 : string) (dtb_u_u1201 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1202 : string) (dtb_u_u1203 : t_CliOpts) (dtb_u_u1204 : Base_dDiagnostic.t_Diagnostic) -> (if (dtb_u_u1203).f_CliOpts_optContinueOnError then (Obj.repr ((fun (dtb_u_u1209 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1212 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect dtb_u_u1192) dtb_u_u1194) dtb_u_u1195) dtb_u_u1201) dtb_u_u1202) dtb_u_u1209) in (match dtb_u_u1212 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1213) -> (let dtb_u_u1214 = ((v_takeDiags (dtb_u_u1203).f_CliOpts_optMaxErrors) dtb_u_u1213) in (let dtb_u_u1222 = ((((((v_printDiagList_u_udirect dtb_u_u1192) dtb_u_u1193) dtb_u_u1203) "") dtb_u_u1214) dtb_u_u1209) in (if ((B_dData_dList.v_length dtb_u_u1214) = 0) then (((((v_printDiag_u_udirect dtb_u_u1192) dtb_u_u1193) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1222)) dtb_u_u1204) dtb_u_u1209) else (let dtb_u_u1224 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1222) } in dtb_u_u1224))))
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1226) -> (((((v_printDiag_u_udirect dtb_u_u1192) dtb_u_u1193) dtb_u_u1203) dtb_u_u1204) dtb_u_u1209)
  | _ -> failwith "DT: impossible branch"
))))) else ((((v_printDiag dtb_u_u1192) dtb_u_u1193) dtb_u_u1203) dtb_u_u1204)))

# 1564 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_handleEntryCheckError_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (e : Base_dDiagnostic.t_Diagnostic) _u_ueffTok -> (if (o).f_CliOpts_optContinueOnError then (let dtb_u_u1212 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1212 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1213) -> (let dtb_u_u1214 = ((v_takeDiags (o).f_CliOpts_optMaxErrors) dtb_u_u1213) in (let dtb_u_u1222 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1214) _u_ueffTok) in (if ((B_dData_dList.v_length dtb_u_u1214) = 0) then (((((v_printDiag_u_udirect nFs) nConsole) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1222)) e) _u_ueffTok) else (let dtb_u_u1224 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1222) } in dtb_u_u1224))))
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1226) -> (((((v_printDiag_u_udirect nFs) nConsole) o) e) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else (((((v_printDiag_u_udirect nFs) nConsole) o) e) _u_ueffTok)))

# 1658 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_workspaceMultiOut = (fun (workspace : Frontend_dPackages_dPkg.t_Workspace) -> (match (workspace).Frontend_dPackages_dPkg.f_Workspace_workspaceRoot with
  | B_dData_dMaybe.C_Maybe_Just (dtb__232) -> (v_isWorkspaceRoot dtb__232)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
))

# 1666 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isSingleLibraryPackage = (fun (dtb_u_u1229 : string) (dtb_u_u1232 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match dtb_u_u1232 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1233, dtb_u_u1234) -> (match dtb_u_u1234 with
  | B_dData_dList.C_List_Nil -> (Obj.repr ((fun (dtb_u_u1239 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1242 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1229) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1233)) dtb_u_u1239) in (let dtb_u_u1244 = (B_dData_dBool.v_not dtb_u_u1242) in dtb_u_u1244)))))
  | _ -> (let dtb_u_u1247 = false in (Obj.repr ((fun (dtb_u_u1248 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1247))))
)
  | _ -> (let dtb_u_u1250 = false in (Obj.repr ((fun (dtb_u_u1251 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1250))))
))

# 1666 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isSingleLibraryPackage_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1233, dtb_u_u1234) -> (match dtb_u_u1234 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1242 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1233)) _u_ueffTok) in (let dtb_u_u1244 = (B_dData_dBool.v_not dtb_u_u1242) in dtb_u_u1244))
  | _ -> (let dtb_u_u1247 = false in dtb_u_u1247)
)
  | _ -> (let dtb_u_u1250 = false in dtb_u_u1250)
))

# 1673 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_libraryOnlyMessage = (fun (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> "no package to build"
  | B_dData_dList.C_List__x58__x58_ (dtb__237, dtb__238) -> (String.concat "" ["library package "; (Frontend_dPackages_dPkg.v_packageName dtb__237); " has no app/Main.vuna (pack requires an executable package; use build for libraries)"])
  | _ -> failwith "DT: impossible branch"
))

# 1685 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_findPackageByName = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__239, dtb__240) -> (if ((Frontend_dPackages_dPkg.v_packageName dtb__239) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__239)) else ((v_findPackageByName mc0) dtb__240))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1678 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_selectBuildTargets = (fun (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__241) -> (match ((v_findPackageByName dtb__241) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_err ("no such package in workspace: " ^ dtb__241))
  | B_dData_dMaybe.C_Maybe_Just (dtb__242) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb__242, B_dData_dList.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (mc1))
  | _ -> failwith "DT: impossible branch"
))

# 1706 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_wasmBuildScript = (fun (optLevel : int) -> (let assemble = "wasm-tools parse main.wat -o main.wasm\n" in (if (optLevel <= 0) then ("#!/bin/sh\nset -eu\ncd \"$(dirname \"$0\")\"\n" ^ assemble) else (let features = "--enable-gc --enable-bulk-memory --enable-tail-call --enable-reference-types" in (let level = (string_of_int optLevel) in (let optimize = (String.concat "" ["if ! wasm-opt "; features; " -g -O"; level; " main.wasm -o main.wasm.tmp 2>opt.log; then\n  cat opt.log >&2\n  rm -f opt.log main.wasm.tmp\n  exit 1\nfi\nrm -f opt.log\nmv main.wasm.tmp main.wasm\n"]) in (String.concat "" ["#!/bin/sh\nset -eu\ncd \"$(dirname \"$0\")\"\n"; assemble; optimize])))))))

# 1720 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOutDir = (fun (mc0 : bool) (mc1 : string B_dData_dMaybe.t_Maybe) (mc2 : Frontend_dPackages_dPkg.t_Package) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Frontend_dPackages_dPkg.v_packageDir mc2) ^ "/.output")
  | B_dData_dMaybe.C_Maybe_Just (dtb__243) -> (if mc0 then (String.concat "" [dtb__243; "/"; (Frontend_dPackages_dPkg.v_packageName mc2)]) else dtb__243)
  | _ -> failwith "DT: impossible branch"
))

# 1835 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_appContextEff = (fun (dtb_u_u1272 : string) (dtb_u_u1273 : string) (dtb_u_u1277 : bool) (dtb_u_u1278 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u1283 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1286 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect dtb_u_u1272) dtb_u_u1273) dtb_u_u1278) dtb_u_u1283) in (let dtb_u_u1288 = (match dtb_u_u1286 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1290) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1290))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1291) -> (Base_dDiagnostic.C_Check_OkC (((Frontend_dPackages_dPkg.v_contextWithRelease dtb_u_u1277) dtb_u_u1291)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1288))))))

# 1835 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_appContextEff_u_udirect = (fun (nFs : string) (nEnv : string) (release : bool) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u1286 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect nFs) nEnv) pkg) _u_ueffTok) in (let dtb_u_u1288 = (match dtb_u_u1286 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1290) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1290))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1291) -> (Base_dDiagnostic.C_Check_OkC (((Frontend_dPackages_dPkg.v_contextWithRelease release) dtb_u_u1291)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1288)))

# 1846 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_cleanOutDir = (fun (dtb_u_u1292 : string) (dtb_u_u1295 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1296 : string) -> (match dtb_u_u1295 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1297) -> (let dtb_u_u1299 = 0 in (Obj.repr ((fun (dtb_u_u1300 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1299))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dEffect_dFs.v_fsRemoveTree dtb_u_u1292) dtb_u_u1296)
  | _ -> failwith "DT: impossible branch"
))

# 1846 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_cleanOutDir_u_udirect = (fun (nFs : string) (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : string) _u_ueffTok -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1297) -> (let dtb_u_u1299 = 0 in dtb_u_u1299)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((B_dEffect_dFs.v_fsRemoveTree_u_udirect nFs) mc1) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1852 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildLinked = (fun (dtb_u_u1301 : string) (dtb_u_u1302 : string) (dtb_u_u1303 : string) (dtb_u_u1304 : string) (dtb_u_u1310 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1311 : string) (dtb_u_u1312 : string) (dtb_u_u1313 : string) (dtb_u_u1314 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1319 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1322 = ((((Driver_dCompile.v_ensureDirPath_u_udirect dtb_u_u1301) dtb_u_u1304) (dtb_u_u1312 ^ "/bin")) dtb_u_u1319) in (let dtb_u_u1330 = (((((Driver_dCompile.v_runBuildScript_u_udirect dtb_u_u1304) dtb_u_u1312) ("bin/" ^ dtb_u_u1313)) dtb_u_u1313) dtb_u_u1319) in (match dtb_u_u1330 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1331) -> (((((v_printDiag_u_udirect dtb_u_u1301) dtb_u_u1302) dtb_u_u1314) dtb_u_u1331) dtb_u_u1319)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1332) -> (let dtb_u_u1340 = (((((((Driver_dCompile_dBuildMeta.v_writeBuildMeta_u_udirect dtb_u_u1301) dtb_u_u1303) dtb_u_u1312) dtb_u_u1310) dtb_u_u1311) true) dtb_u_u1319) in (let dtb_u_u1348 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1302) (String.concat "" ["built "; dtb_u_u1312; "/bin/"; dtb_u_u1313; "\n"])) dtb_u_u1319) in (let dtb_u_u1350 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1314 } in dtb_u_u1350)))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1852 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildLinked_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (outDir : string) (name : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1322 = ((((Driver_dCompile.v_ensureDirPath_u_udirect nFs) nProcess) (outDir ^ "/bin")) _u_ueffTok) in (let dtb_u_u1330 = (((((Driver_dCompile.v_runBuildScript_u_udirect nProcess) outDir) ("bin/" ^ name)) name) _u_ueffTok) in (match dtb_u_u1330 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1331) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1331) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1332) -> (let dtb_u_u1340 = (((((((Driver_dCompile_dBuildMeta.v_writeBuildMeta_u_udirect nFs) nEnv) outDir) ctx) entry) true) _u_ueffTok) in (let dtb_u_u1348 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["built "; outDir; "/bin/"; name; "\n"])) _u_ueffTok) in (let dtb_u_u1350 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u1350)))
  | _ -> failwith "DT: impossible branch"
))))

# 1869 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripDotSlash = (fun (s : string) -> (if ((B_dData_dString.v_startsWith "./") s) then (((B_dData_dString.v_substring (bi_natFromInt 2)) (bi_natFromInt ((String.length s) - 2))) s) else s))

# 1874 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_ownedByFile = (fun (path : string) (d : Base_dDiagnostic.t_Diagnostic) -> ((v_stripDotSlash (Base_dDiagnostic.v_diagFileOf d)) = (v_stripDotSlash path)))

# 1516 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkModuleFileFixes = (fun (dtb_u_u1355 : string) (dtb_u_u1356 : string) (dtb_u_u1357 : string) (dtb_u_u1358 : string) (dtb_u_u1364 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1365 : string) (dtb_u_u1366 : t_CliOpts) (dtb_u_u1367 : int) -> (Obj.repr ((fun (dtb_u_u1372 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1375 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect dtb_u_u1355) dtb_u_u1357) dtb_u_u1358) dtb_u_u1364) dtb_u_u1365) dtb_u_u1372) in (match dtb_u_u1375 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1376) -> (((((v_printDiag_u_udirect dtb_u_u1355) dtb_u_u1356) dtb_u_u1366) dtb_u_u1376) dtb_u_u1372)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1377) -> (let dtb_u_u1378 = ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1365)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1377)) in (if (dtb_u_u1367 <= 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1355) dtb_u_u1356) dtb_u_u1365) dtb_u_u1378) dtb_u_u1366) dtb_u_u1372) else (let dtb_u_u1386 = (((v_applyFixableWarnings_u_udirect dtb_u_u1355) dtb_u_u1378) dtb_u_u1372) in (let dtb_u_u1387 = dtb_u_u1386 in (match dtb_u_u1387 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1388) -> (match dtb_u_u1388 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1389; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1390 } -> (if (dtb_u_u1389 = 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1355) dtb_u_u1356) dtb_u_u1365) dtb_u_u1378) dtb_u_u1366) dtb_u_u1372) else (((((((((v_checkModuleFileFixes_u_udirect dtb_u_u1355) dtb_u_u1356) dtb_u_u1357) dtb_u_u1358) dtb_u_u1364) dtb_u_u1365) dtb_u_u1366) (dtb_u_u1367 - 1)) dtb_u_u1372))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1391) -> (((((v_printDiag_u_udirect dtb_u_u1355) dtb_u_u1356) dtb_u_u1366) dtb_u_u1391) dtb_u_u1372)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
# 1516 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkModuleFileFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u1375 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1375 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1376) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1376) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1377) -> (let dtb_u_u1378 = ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1377)) in (if (passes <= 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1378) o) _u_ueffTok) else (let dtb_u_u1386 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u1378) _u_ueffTok) in (let dtb_u_u1387 = dtb_u_u1386 in (match dtb_u_u1387 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1388) -> (match dtb_u_u1388 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1389; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1390 } -> (if (dtb_u_u1389 = 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1378) o) _u_ueffTok) else (((((((((v_checkModuleFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) (passes - 1)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1391) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1391) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1505 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkModuleFileEntry = (fun (dtb_u_u1392 : string) (dtb_u_u1393 : string) (dtb_u_u1394 : string) (dtb_u_u1395 : string) (dtb_u_u1401 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1402 : string) (dtb_u_u1403 : t_CliOpts) -> (if (dtb_u_u1403).f_CliOpts_optFix then ((((((((v_checkModuleFileFixes dtb_u_u1392) dtb_u_u1393) dtb_u_u1394) dtb_u_u1395) dtb_u_u1401) dtb_u_u1402) dtb_u_u1403) v_checkFixPasses) else (Obj.repr ((fun (dtb_u_u1408 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1411 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect dtb_u_u1392) dtb_u_u1394) dtb_u_u1395) dtb_u_u1401) dtb_u_u1402) dtb_u_u1408) in (match dtb_u_u1411 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1412) -> (((((v_printDiag_u_udirect dtb_u_u1392) dtb_u_u1393) dtb_u_u1403) dtb_u_u1412) dtb_u_u1408)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1413) -> ((((((v_finishFileWarnings_u_udirect dtb_u_u1392) dtb_u_u1393) dtb_u_u1402) ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1402)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1413))) dtb_u_u1403) dtb_u_u1408)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1505 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkModuleFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optFix then (((((((((v_checkModuleFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) v_checkFixPasses) _u_ueffTok) else (let dtb_u_u1411 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1411 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1412) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1412) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1413) -> ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1413))) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))

# 1405 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkTestSources = (fun (dtb_u_u1414 : string) (dtb_u_u1415 : string) (dtb_u_u1416 : string) (dtb_u_u1417 : string) (dtb_u_u1423 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1424 : string B_dData_dList.t_List) (dtb_u_u1425 : int) (dtb_u_u1426 : t_CliOpts) -> (match dtb_u_u1424 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1427, dtb_u_u1428) -> (Obj.repr ((fun (dtb_u_u1433 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1436 = ((((((((v_checkModuleFileEntry_u_udirect dtb_u_u1414) dtb_u_u1415) dtb_u_u1416) dtb_u_u1417) dtb_u_u1423) dtb_u_u1427) dtb_u_u1426) dtb_u_u1433) in (let dtb_u_u1437 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1436) > dtb_u_u1425) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u1436) else dtb_u_u1425) in (((((((((v_checkTestSources_u_udirect dtb_u_u1414) dtb_u_u1415) dtb_u_u1416) dtb_u_u1417) dtb_u_u1423) dtb_u_u1428) dtb_u_u1437) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1436)) dtb_u_u1433))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1439 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1425; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1426 } in (Obj.repr ((fun (dtb_u_u1440 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1439))))
  | _ -> failwith "DT: impossible branch"
))
# 1405 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkTestSources_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : string B_dData_dList.t_List) (mc2 : int) (mc3 : t_CliOpts) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1427, dtb_u_u1428) -> (let dtb_u_u1436 = ((((((((v_checkModuleFileEntry_u_udirect nFs) nConsole) nEnv) nProcess) mc0) dtb_u_u1427) mc3) _u_ueffTok) in (let dtb_u_u1437 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1436) > mc2) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u1436) else mc2) in (((((((((v_checkTestSources_u_udirect nFs) nConsole) nEnv) nProcess) mc0) dtb_u_u1428) dtb_u_u1437) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1436)) _u_ueffTok)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1439 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = mc3 } in dtb_u_u1439)
  | _ -> failwith "DT: impossible branch"
))

# 1413 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageTests = (fun (dtb_u_u1441 : string) (dtb_u_u1442 : string) (dtb_u_u1443 : string) (dtb_u_u1444 : string) (dtb_u_u1450 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1451 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1456 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1459 = ((((Frontend_dPackages_dPkg.v_packageTestContext_u_udirect dtb_u_u1441) dtb_u_u1443) dtb_u_u1450) dtb_u_u1456) in (match dtb_u_u1459 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1460) -> (((((v_printDiag_u_udirect dtb_u_u1441) dtb_u_u1442) dtb_u_u1451) dtb_u_u1460) dtb_u_u1456)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1461) -> (let dtb_u_u1469 = (((v_collectCheckTestSources_u_udirect dtb_u_u1441) dtb_u_u1450) dtb_u_u1456) in (let dtb_u_u1470 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1451).f_CliOpts_optRelease) dtb_u_u1461) in (((((((((v_checkTestSources_u_udirect dtb_u_u1441) dtb_u_u1442) dtb_u_u1443) dtb_u_u1444) dtb_u_u1470) dtb_u_u1469) 0) dtb_u_u1451) dtb_u_u1456)))
  | _ -> failwith "DT: impossible branch"
))))))

# 1413 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageTests_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1459 = ((((Frontend_dPackages_dPkg.v_packageTestContext_u_udirect nFs) nEnv) pkg) _u_ueffTok) in (match dtb_u_u1459 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1460) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1460) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1461) -> (let dtb_u_u1469 = (((v_collectCheckTestSources_u_udirect nFs) pkg) _u_ueffTok) in (let dtb_u_u1470 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1461) in (((((((((v_checkTestSources_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u1470) dtb_u_u1469) 0) o) _u_ueffTok)))
  | _ -> failwith "DT: impossible branch"
)))

# 1546 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkEntryFileFixes = (fun (dtb_u_u1471 : string) (dtb_u_u1472 : string) (dtb_u_u1473 : string) (dtb_u_u1474 : string) (dtb_u_u1480 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1481 : string) (dtb_u_u1482 : t_CliOpts) (dtb_u_u1483 : int) -> (Obj.repr ((fun (dtb_u_u1488 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1491 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect dtb_u_u1471) dtb_u_u1473) dtb_u_u1474) dtb_u_u1480) dtb_u_u1481) dtb_u_u1488) in (match dtb_u_u1491 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1492) -> (((((((((v_handleEntryCheckError_u_udirect dtb_u_u1471) dtb_u_u1472) dtb_u_u1473) dtb_u_u1474) dtb_u_u1480) dtb_u_u1481) dtb_u_u1482) dtb_u_u1492) dtb_u_u1488)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1493) -> (let dtb_u_u1494 = ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1481)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1493)) in (if (dtb_u_u1483 <= 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1471) dtb_u_u1472) dtb_u_u1481) dtb_u_u1494) dtb_u_u1482) dtb_u_u1488) else (let dtb_u_u1502 = (((v_applyFixableWarnings_u_udirect dtb_u_u1471) dtb_u_u1494) dtb_u_u1488) in (let dtb_u_u1503 = dtb_u_u1502 in (match dtb_u_u1503 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1504) -> (match dtb_u_u1504 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1505; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1506 } -> (if (dtb_u_u1505 = 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1471) dtb_u_u1472) dtb_u_u1481) dtb_u_u1494) dtb_u_u1482) dtb_u_u1488) else (((((((((v_checkEntryFileFixes_u_udirect dtb_u_u1471) dtb_u_u1472) dtb_u_u1473) dtb_u_u1474) dtb_u_u1480) dtb_u_u1481) dtb_u_u1482) (dtb_u_u1483 - 1)) dtb_u_u1488))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1507) -> (((((v_printDiag_u_udirect dtb_u_u1471) dtb_u_u1472) dtb_u_u1482) dtb_u_u1507) dtb_u_u1488)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
# 1546 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkEntryFileFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u1491 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1491 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1492) -> (((((((((v_handleEntryCheckError_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) dtb_u_u1492) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1493) -> (let dtb_u_u1494 = ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1493)) in (if (passes <= 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1494) o) _u_ueffTok) else (let dtb_u_u1502 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u1494) _u_ueffTok) in (let dtb_u_u1503 = dtb_u_u1502 in (match dtb_u_u1503 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1504) -> (match dtb_u_u1504 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1505; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1506 } -> (if (dtb_u_u1505 = 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1494) o) _u_ueffTok) else (((((((((v_checkEntryFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) (passes - 1)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1507) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1507) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1535 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkEntryFile = (fun (dtb_u_u1508 : string) (dtb_u_u1509 : string) (dtb_u_u1510 : string) (dtb_u_u1511 : string) (dtb_u_u1517 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1518 : string) (dtb_u_u1519 : t_CliOpts) -> (if (dtb_u_u1519).f_CliOpts_optFix then ((((((((v_checkEntryFileFixes dtb_u_u1508) dtb_u_u1509) dtb_u_u1510) dtb_u_u1511) dtb_u_u1517) dtb_u_u1518) dtb_u_u1519) v_checkFixPasses) else (Obj.repr ((fun (dtb_u_u1524 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1527 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect dtb_u_u1508) dtb_u_u1510) dtb_u_u1511) dtb_u_u1517) dtb_u_u1518) dtb_u_u1524) in (match dtb_u_u1527 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1528) -> (((((((((v_handleEntryCheckError_u_udirect dtb_u_u1508) dtb_u_u1509) dtb_u_u1510) dtb_u_u1511) dtb_u_u1517) dtb_u_u1518) dtb_u_u1519) dtb_u_u1528) dtb_u_u1524)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1529) -> ((((((v_finishFileWarnings_u_udirect dtb_u_u1508) dtb_u_u1509) dtb_u_u1518) ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1518)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1529))) dtb_u_u1519) dtb_u_u1524)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1535 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkEntryFile_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optFix then (((((((((v_checkEntryFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) v_checkFixPasses) _u_ueffTok) else (let dtb_u_u1527 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1527 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1528) -> (((((((((v_handleEntryCheckError_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) dtb_u_u1528) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1529) -> ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1529))) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))

# 1471 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkFileEntry = (fun (dtb_u_u1530 : string) (dtb_u_u1531 : string) (dtb_u_u1532 : string) (dtb_u_u1533 : string) (dtb_u_u1539 : string) (dtb_u_u1540 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1545 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1548 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect dtb_u_u1530) dtb_u_u1532) dtb_u_u1539) dtb_u_u1545) in (match dtb_u_u1548 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1549) -> (((((v_printDiag_u_udirect dtb_u_u1530) dtb_u_u1531) dtb_u_u1540) dtb_u_u1549) dtb_u_u1545)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1550) -> (let dtb_u_u1551 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1540).f_CliOpts_optRelease) dtb_u_u1550) in (let dtb_u_u1552 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1551)) dtb_u_u1540) in (let dtb_u_u1560 = ((((((v_isModuleFileEntry_u_udirect dtb_u_u1530) dtb_u_u1532) dtb_u_u1533) dtb_u_u1551) dtb_u_u1539) dtb_u_u1545) in (if dtb_u_u1560 then ((((((((v_checkModuleFileEntry_u_udirect dtb_u_u1530) dtb_u_u1531) dtb_u_u1532) dtb_u_u1533) dtb_u_u1551) dtb_u_u1539) dtb_u_u1552) dtb_u_u1545) else ((((((((v_checkEntryFile_u_udirect dtb_u_u1530) dtb_u_u1531) dtb_u_u1532) dtb_u_u1533) dtb_u_u1551) dtb_u_u1539) dtb_u_u1552) dtb_u_u1545)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1471 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (path : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1548 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect nFs) nEnv) path) _u_ueffTok) in (match dtb_u_u1548 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1549) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1549) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1550) -> (let dtb_u_u1551 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1550) in (let dtb_u_u1552 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1551)) o) in (let dtb_u_u1560 = ((((((v_isModuleFileEntry_u_udirect nFs) nEnv) nProcess) dtb_u_u1551) path) _u_ueffTok) in (if dtb_u_u1560 then ((((((((v_checkModuleFileEntry_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u1551) path) dtb_u_u1552) _u_ueffTok) else ((((((((v_checkEntryFile_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u1551) path) dtb_u_u1552) _u_ueffTok)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1878 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_ownedByPackage = (fun (pkg : Frontend_dPackages_dPkg.t_Package) (d : Base_dDiagnostic.t_Diagnostic) -> (let dir = (v_stripDotSlash (Frontend_dPackages_dPkg.v_packageDir pkg)) in (let file = (v_stripDotSlash (Base_dDiagnostic.v_diagFileOf d)) in (let prefix = (if (if (dir = ".") then true else (dir = "")) then "" else (dir ^ "/")) in (if (if ((B_dData_dString.v_startsWith (prefix ^ "lib/")) file) then true else ((B_dData_dString.v_startsWith (prefix ^ "app/")) file)) then true else ((B_dData_dString.v_startsWith (prefix ^ "test/")) file))))))

# 1889 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishWarningsDir = (fun (dtb_u_u1566 : string) (dtb_u_u1567 : string) (dtb_u_u1568 : string) (dtb_u_u1573 : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) (dtb_u_u1574 : t_CliOpts) (dtb_u_u1575 : string) (dtb_u_u1576 : int) -> (let dtb_u_u1577 = (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1573) in (let dtb_u_u1578 = (if (if (dtb_u_u1574).f_CliOpts_optShowWarnings then true else (dtb_u_u1574).f_CliOpts_optDenyWarnings) then dtb_u_u1577 else B_dData_dList.C_List_Nil) in (Obj.repr ((fun (dtb_u_u1583 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1586 = ((((((v_printDiagList_u_udirect dtb_u_u1566) dtb_u_u1567) dtb_u_u1574) "") dtb_u_u1578) dtb_u_u1583) in (if (if (dtb_u_u1574).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1577) > 0) else false) then (let dtb_u_u1594 = (((B_dEffect_dFs.v_fsRemoveTree_u_udirect dtb_u_u1566) dtb_u_u1575) dtb_u_u1583) in (let dtb_u_u1596 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1586) } in dtb_u_u1596)) else (let dtb_u_u1599 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1576; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1586) } in dtb_u_u1599)))))))))

# 1889 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishWarningsDir_u_udirect = (fun (nFs : string) (nConsole : string) (nProcess : string) (warns : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) (o : t_CliOpts) (dir : string) (code : int) _u_ueffTok -> (let dtb_u_u1577 = (Base_dDiagnostic_dDedupe.v_dedupeWarnings warns) in (let dtb_u_u1578 = (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then dtb_u_u1577 else B_dData_dList.C_List_Nil) in (let dtb_u_u1586 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1578) _u_ueffTok) in (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1577) > 0) else false) then (let dtb_u_u1594 = (((B_dEffect_dFs.v_fsRemoveTree_u_udirect nFs) dir) _u_ueffTok) in (let dtb_u_u1596 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1586) } in dtb_u_u1596)) else (let dtb_u_u1599 = { B_dData_dTuple.f_Tuple2_t2_u0 = code; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1586) } in dtb_u_u1599))))))

# 876 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileFileEntry = (fun (dtb_u_u1601 : string) (dtb_u_u1602 : string) (dtb_u_u1603 : string) (dtb_u_u1604 : string) (dtb_u_u1605 : string) (dtb_u_u1612 : bool) (dtb_u_u1613 : string) (dtb_u_u1614 : string) (dtb_u_u1615 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1620 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1623 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect dtb_u_u1601) dtb_u_u1604) dtb_u_u1613) dtb_u_u1620) in (match dtb_u_u1623 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1624) -> (((((v_printDiag_u_udirect dtb_u_u1601) dtb_u_u1602) dtb_u_u1615) dtb_u_u1624) dtb_u_u1620)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1625) -> (let dtb_u_u1626 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1615).f_CliOpts_optRelease) dtb_u_u1625) in (let dtb_u_u1627 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1626)) dtb_u_u1615) in (let dtb_u_u1635 = (((((((((((v_compileToTarget_u_udirect dtb_u_u1601) dtb_u_u1602) dtb_u_u1603) dtb_u_u1604) dtb_u_u1605) dtb_u_u1626) dtb_u_u1613) dtb_u_u1612) dtb_u_u1614) (dtb_u_u1615).f_CliOpts_optTarget) dtb_u_u1620) in (match dtb_u_u1635 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1636) -> (((((v_printDiag_u_udirect dtb_u_u1601) dtb_u_u1602) dtb_u_u1627) dtb_u_u1636) dtb_u_u1620)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1637) -> ((((((((v_finishWarningsDir_u_udirect dtb_u_u1601) dtb_u_u1602) dtb_u_u1605) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1637)) dtb_u_u1627) dtb_u_u1614) 0) dtb_u_u1620)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))))

# 876 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (entry : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1623 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect nFs) nEnv) entry) _u_ueffTok) in (match dtb_u_u1623 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1624) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1624) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1625) -> (let dtb_u_u1626 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1625) in (let dtb_u_u1627 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1626)) o) in (let dtb_u_u1635 = (((((((((((v_compileToTarget_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1626) entry) printResult) outDir) (o).f_CliOpts_optTarget) _u_ueffTok) in (match dtb_u_u1635 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1636) -> (((((v_printDiag_u_udirect nFs) nConsole) dtb_u_u1627) dtb_u_u1636) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1637) -> ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1637)) dtb_u_u1627) outDir) 0) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 892 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compilePkgDir = (fun (dtb_u_u1638 : string) (dtb_u_u1639 : string) (dtb_u_u1640 : string) (dtb_u_u1641 : string) (dtb_u_u1642 : string) (dtb_u_u1649 : bool) (dtb_u_u1650 : string) (dtb_u_u1651 : string) (dtb_u_u1652 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1657 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1660 = (((((v_executablePackage_u_udirect dtb_u_u1638) dtb_u_u1641) "compile") dtb_u_u1650) dtb_u_u1657) in (match dtb_u_u1660 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1661) -> (((((v_printDiag_u_udirect dtb_u_u1638) dtb_u_u1639) dtb_u_u1652) dtb_u_u1661) dtb_u_u1657)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1662) -> (let dtb_u_u1663 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1662))) dtb_u_u1652) in (let dtb_u_u1671 = (((((v_appContextEff_u_udirect dtb_u_u1638) dtb_u_u1641) (dtb_u_u1652).f_CliOpts_optRelease) dtb_u_u1662) dtb_u_u1657) in (match dtb_u_u1671 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1672) -> (((((v_printDiag_u_udirect dtb_u_u1638) dtb_u_u1639) dtb_u_u1663) dtb_u_u1672) dtb_u_u1657)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1673) -> (let dtb_u_u1681 = (((((((((((v_compileToTarget_u_udirect dtb_u_u1638) dtb_u_u1639) dtb_u_u1640) dtb_u_u1641) dtb_u_u1642) dtb_u_u1673) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1662)) dtb_u_u1649) dtb_u_u1651) (dtb_u_u1652).f_CliOpts_optTarget) dtb_u_u1657) in (match dtb_u_u1681 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1682) -> (((((v_printDiag_u_udirect dtb_u_u1638) dtb_u_u1639) dtb_u_u1663) dtb_u_u1682) dtb_u_u1657)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1683) -> ((((((((v_finishWarningsDir_u_udirect dtb_u_u1638) dtb_u_u1639) dtb_u_u1642) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1683)) dtb_u_u1663) dtb_u_u1651) 0) dtb_u_u1657)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))

# 892 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compilePkgDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (dir : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1660 = (((((v_executablePackage_u_udirect nFs) nEnv) "compile") dir) _u_ueffTok) in (match dtb_u_u1660 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1661) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1661) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1662) -> (let dtb_u_u1663 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1662))) o) in (let dtb_u_u1671 = (((((v_appContextEff_u_udirect nFs) nEnv) (o).f_CliOpts_optRelease) dtb_u_u1662) _u_ueffTok) in (match dtb_u_u1671 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1672) -> (((((v_printDiag_u_udirect nFs) nConsole) dtb_u_u1663) dtb_u_u1672) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1673) -> (let dtb_u_u1681 = (((((((((((v_compileToTarget_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1673) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1662)) printResult) outDir) (o).f_CliOpts_optTarget) _u_ueffTok) in (match dtb_u_u1681 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1682) -> (((((v_printDiag_u_udirect nFs) nConsole) dtb_u_u1663) dtb_u_u1682) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1683) -> ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1683)) dtb_u_u1663) outDir) 0) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 851 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileRun = (fun (dtb_u_u1684 : string) (dtb_u_u1685 : string) (dtb_u_u1686 : string) (dtb_u_u1687 : string) (dtb_u_u1688 : string) (dtb_u_u1695 : bool) (dtb_u_u1696 : string) (dtb_u_u1697 : string) (dtb_u_u1698 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1703 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1706 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1684) dtb_u_u1696) dtb_u_u1703) in (if dtb_u_u1706 then (let dtb_u_u1714 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u1684) dtb_u_u1696) dtb_u_u1703) in (if dtb_u_u1714 then ((((((((((v_compilePkgDir_u_udirect dtb_u_u1684) dtb_u_u1685) dtb_u_u1686) dtb_u_u1687) dtb_u_u1688) dtb_u_u1695) dtb_u_u1696) dtb_u_u1697) dtb_u_u1698) dtb_u_u1703) else ((((((((((v_compileFileEntry_u_udirect dtb_u_u1684) dtb_u_u1685) dtb_u_u1686) dtb_u_u1687) dtb_u_u1688) dtb_u_u1695) dtb_u_u1696) dtb_u_u1697) dtb_u_u1698) dtb_u_u1703))) else (((v_withOpts_u_udirect dtb_u_u1698) ((v_dtPathErr dtb_u_u1685) dtb_u_u1696)) dtb_u_u1703)))))))

# 851 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileRun_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (entry : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1706 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1706 then (let dtb_u_u1714 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1714 then ((((((((((v_compilePkgDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) printResult) entry) outDir) o) _u_ueffTok) else ((((((((((v_compileFileEntry_u_udirect nFs) nConsole) nClock) nEnv) nProcess) printResult) entry) outDir) o) _u_ueffTok))) else (((v_withOpts_u_udirect o) ((v_dtPathErr nConsole) entry)) _u_ueffTok))))

# 844 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileFinish = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : t_CliOpts) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__331) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts mc4) ((v_usageErr nConsole) mc0))
  | B_dData_dMaybe.C_Maybe_Just (dtb__332) -> (((((((((v_compileRun nFs) nConsole) nClock) nEnv) nProcess) mc1) dtb__331) dtb__332) mc4)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts mc4) ((v_usageErr nConsole) mc0))
  | _ -> failwith "DT: impossible branch"
))

# 844 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileFinish_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : t_CliOpts) _u_ueffTok -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1731) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect mc4) ((v_usageErr nConsole) mc0)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1732) -> ((((((((((v_compileRun_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc1) dtb_u_u1731) dtb_u_u1732) mc4) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect mc4) ((v_usageErr nConsole) mc0)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 818 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_compileParse = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (printResult : bool) (entry : string B_dData_dMaybe.t_Maybe) (outDir : string B_dData_dMaybe.t_Maybe) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> (let nd_uscrut17 = args in (match nd_uscrut17 with
  | B_dData_dList.C_List__x58__x58_ (dtb__333, dtb__334) -> (if (dtb__333 = "--no-print") then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) false) entry) outDir) dtb__334) o) else (if (dtb__333 = "--release") then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb__334) (v_markRelease o)) else (if (dtb__333 = "--target") then (match dtb__334 with
  | B_dData_dList.C_List__x58__x58_ (dtb__335, dtb__336) -> (if (v_isKnownTarget dtb__335) then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb__336) ((v_markTarget dtb__335) o)) else ((v_withOpts o) ((v_usageErr nConsole) prog)))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb__333) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__333)) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb__333))) outDir) dtb__334) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__337) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb__333))) dtb__334) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__338) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
) else (if ((B_dData_dString.v_startsWith "-") dtb__333) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__333)) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb__333))) outDir) dtb__334) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__339) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb__333))) dtb__334) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__340) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> ((((((((((v_compileFinish nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) o)
  | _ -> failwith "DT: impossible branch"
)))
# 818 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_compileParse_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (printResult : bool) (entry : string B_dData_dMaybe.t_Maybe) (outDir : string B_dData_dMaybe.t_Maybe) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1750 = args in (match dtb_u_u1750 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1751, dtb_u_u1752) -> (if (dtb_u_u1751 = "--no-print") then ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) false) entry) outDir) dtb_u_u1752) o) _u_ueffTok) else (if (dtb_u_u1751 = "--release") then ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1752) (v_markRelease o)) _u_ueffTok) else (if (dtb_u_u1751 = "--target") then (match dtb_u_u1752 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1753, dtb_u_u1754) -> (if (v_isKnownTarget dtb_u_u1753) then ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1754) ((v_markTarget dtb_u_u1753) o)) _u_ueffTok) else (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u1751) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u1751)) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1751))) outDir) dtb_u_u1752) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1755) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1751))) dtb_u_u1752) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1756) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u1751) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u1751)) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1751))) outDir) dtb_u_u1752) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1757) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1751))) dtb_u_u1752) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1758) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (((((((((((v_compileFinish_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 815 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) true) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o))

# 815 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) true) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o) _u_ueffTok))

# 1726 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildBackendOne = (fun (dtb_u_u1773 : string) (dtb_u_u1774 : string) (dtb_u_u1775 : string) (dtb_u_u1776 : string) (dtb_u_u1782 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1783 : string) (dtb_u_u1784 : bool) (dtb_u_u1785 : bool) (dtb_u_u1786 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1787 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1788 : t_CliOpts) -> (let dtb_u_u1789 = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1787) in (let dtb_u_u1790 = (dtb_u_u1783 = "native") in (let dtb_u_u1791 = (((v_buildOutDir dtb_u_u1785) dtb_u_u1786) dtb_u_u1787) in (let dtb_u_u1792 = (dtb_u_u1791 ^ "/build.sh") in (let dtb_u_u1793 = (if dtb_u_u1790 then dtb_u_u1792 else (dtb_u_u1791 ^ "/main.wat")) in (let dtb_u_u1794 = (if dtb_u_u1790 then (String.concat "" [dtb_u_u1791; "/bin/"; dtb_u_u1789]) else (dtb_u_u1791 ^ "/main.wasm")) in (Obj.repr ((fun (dtb_u_u1799 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1802 = (((((((((Driver_dTarget.v_compileBackend_u_udirect dtb_u_u1773) dtb_u_u1775) dtb_u_u1776) dtb_u_u1782) dtb_u_u1783) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1787)) true) dtb_u_u1791) dtb_u_u1799) in (match dtb_u_u1802 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1803) -> (((((v_printDiag_u_udirect dtb_u_u1773) dtb_u_u1774) dtb_u_u1788) dtb_u_u1803) dtb_u_u1799)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1804) -> (let dtb_u_u1805 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1804) in (let dtb_u_u1806 = (if dtb_u_u1790 then ((Driver_dNativeBuild.v_nativeBuildScript dtb_u_u1789) dtb_u_u1805) else (v_wasmBuildScript (dtb_u_u1788).f_CliOpts_optWasmOpt)) in (let dtb_u_u1814 = (((((Driver_dCompile_dBuildMeta.v_buildIdForEff_u_udirect dtb_u_u1773) dtb_u_u1775) dtb_u_u1776) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1787)) dtb_u_u1799) in (let dtb_u_u1822 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u1773) (dtb_u_u1791 ^ "/build-id")) (dtb_u_u1814 ^ "\n")) dtb_u_u1799) in (let dtb_u_u1830 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u1773) dtb_u_u1792) dtb_u_u1806) dtb_u_u1799) in (let dtb_u_u1836 = Obj.obj ((if dtb_u_u1784 then (Obj.repr ((fun (dtb_u_u1842 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1845 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1774) (String.concat "" ["wrote "; dtb_u_u1793; "\n"])) dtb_u_u1842) in (let dtb_u_u1847 = 0 in dtb_u_u1847))))) else (Obj.repr ((fun (dtb_u_u1853 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1854 = Obj.obj ((if dtb_u_u1790 then (((Driver_dCompile.v_ensureDirPath dtb_u_u1773) dtb_u_u1776) (dtb_u_u1791 ^ "/bin")) else (let dtb_u_u1857 = 0 in (Obj.repr ((fun (dtb_u_u1858 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1857)))))) in (let dtb_u_u1859 = (dtb_u_u1854 dtb_u_u1853) in (let dtb_u_u1867 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect dtb_u_u1776) dtb_u_u1791) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", B_dData_dList.C_List_Nil))))) dtb_u_u1853) in (if (dtb_u_u1867 = 0) then (let dtb_u_u1875 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1774) (String.concat "" ["wrote "; dtb_u_u1794; "\n"])) dtb_u_u1853) in (let dtb_u_u1877 = 0 in dtb_u_u1877)) else (let dtb_u_u1886 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1774) (if dtb_u_u1790 then (String.concat "" ["native link failed: cc exited "; (string_of_int dtb_u_u1867); "\n"]) else (String.concat "" ["wasm assembly failed: build.sh exited "; (string_of_int dtb_u_u1867); "\n"]))) dtb_u_u1853) in (let dtb_u_u1888 = 1 in dtb_u_u1888))))))))))) in (let dtb_u_u1890 = (dtb_u_u1836 dtb_u_u1799) in (if (dtb_u_u1890 = 0) then ((((((((v_finishWarningsDir_u_udirect dtb_u_u1773) dtb_u_u1774) dtb_u_u1776) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1804)) dtb_u_u1788) dtb_u_u1791) 0) dtb_u_u1799) else (let dtb_u_u1892 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1788 } in dtb_u_u1892)))))))))
  | _ -> failwith "DT: impossible branch"
))))))))))))

# 1726 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildBackendOne_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1789 = (Frontend_dPackages_dPkg.v_packageName pkg) in (let dtb_u_u1790 = (target = "native") in (let dtb_u_u1791 = (((v_buildOutDir multiOut) outM) pkg) in (let dtb_u_u1792 = (dtb_u_u1791 ^ "/build.sh") in (let dtb_u_u1793 = (if dtb_u_u1790 then dtb_u_u1792 else (dtb_u_u1791 ^ "/main.wat")) in (let dtb_u_u1794 = (if dtb_u_u1790 then (String.concat "" [dtb_u_u1791; "/bin/"; dtb_u_u1789]) else (dtb_u_u1791 ^ "/main.wasm")) in (let dtb_u_u1802 = (((((((((Driver_dTarget.v_compileBackend_u_udirect nFs) nEnv) nProcess) ctx) target) (Frontend_dPackages_dPkg.v_packageEntry pkg)) true) dtb_u_u1791) _u_ueffTok) in (match dtb_u_u1802 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1803) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1803) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1804) -> (let dtb_u_u1805 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1804) in (let dtb_u_u1806 = (if dtb_u_u1790 then ((Driver_dNativeBuild.v_nativeBuildScript dtb_u_u1789) dtb_u_u1805) else (v_wasmBuildScript (o).f_CliOpts_optWasmOpt)) in (let dtb_u_u1814 = (((((Driver_dCompile_dBuildMeta.v_buildIdForEff_u_udirect nFs) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)) _u_ueffTok) in (let dtb_u_u1822 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (dtb_u_u1791 ^ "/build-id")) (dtb_u_u1814 ^ "\n")) _u_ueffTok) in (let dtb_u_u1830 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) dtb_u_u1792) dtb_u_u1806) _u_ueffTok) in (let dtb_u_u1836 = Obj.obj ((if noCompile then (Obj.repr ((fun (dtb_u_u1842 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1845 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["wrote "; dtb_u_u1793; "\n"])) dtb_u_u1842) in (let dtb_u_u1847 = 0 in dtb_u_u1847))))) else (Obj.repr ((fun (dtb_u_u1853 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1854 = Obj.obj ((if dtb_u_u1790 then (((Driver_dCompile.v_ensureDirPath nFs) nProcess) (dtb_u_u1791 ^ "/bin")) else (let dtb_u_u1857 = 0 in (Obj.repr ((fun (dtb_u_u1858 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1857)))))) in (let dtb_u_u1859 = (dtb_u_u1854 dtb_u_u1853) in (let dtb_u_u1867 = ((((B_dEffect_dProcess.v_childRunIn_u_udirect nProcess) dtb_u_u1791) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", B_dData_dList.C_List_Nil))))) dtb_u_u1853) in (if (dtb_u_u1867 = 0) then (let dtb_u_u1875 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["wrote "; dtb_u_u1794; "\n"])) dtb_u_u1853) in (let dtb_u_u1877 = 0 in dtb_u_u1877)) else (let dtb_u_u1886 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (if dtb_u_u1790 then (String.concat "" ["native link failed: cc exited "; (string_of_int dtb_u_u1867); "\n"]) else (String.concat "" ["wasm assembly failed: build.sh exited "; (string_of_int dtb_u_u1867); "\n"]))) dtb_u_u1853) in (let dtb_u_u1888 = 1 in dtb_u_u1888))))))))))) in (let dtb_u_u1890 = (dtb_u_u1836 _u_ueffTok) in (if (dtb_u_u1890 = 0) then ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1804)) o) dtb_u_u1791) 0) _u_ueffTok) else (let dtb_u_u1892 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u1892)))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1767 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOcamlOne = (fun (dtb_u_u1894 : string) (dtb_u_u1895 : string) (dtb_u_u1896 : string) (dtb_u_u1897 : string) (dtb_u_u1898 : string) (dtb_u_u1905 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1906 : bool) (dtb_u_u1907 : bool) (dtb_u_u1908 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1909 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1910 : t_CliOpts) -> (let dtb_u_u1911 = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1909) in (let dtb_u_u1912 = (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1909) in (Obj.repr ((fun (dtb_u_u1917 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1920 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1894) dtb_u_u1912) dtb_u_u1917) in (if dtb_u_u1920 then (let dtb_u_u1921 = (((v_buildOutDir dtb_u_u1907) dtb_u_u1908) dtb_u_u1909) in (if dtb_u_u1906 then (let dtb_u_u1929 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u1894) dtb_u_u1895) dtb_u_u1896) dtb_u_u1897) dtb_u_u1898) dtb_u_u1905) dtb_u_u1912) true) dtb_u_u1921) dtb_u_u1917) in (match dtb_u_u1929 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1930) -> (((((v_printDiag_u_udirect dtb_u_u1894) dtb_u_u1895) dtb_u_u1910) dtb_u_u1930) dtb_u_u1917)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1931) -> ((((((((v_finishWarningsDir_u_udirect dtb_u_u1894) dtb_u_u1895) dtb_u_u1898) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1931)) dtb_u_u1910) dtb_u_u1921) 0) dtb_u_u1917)
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u1932 = (String.concat "" [dtb_u_u1921; "/bin/"; dtb_u_u1911]) in (let dtb_u_u1940 = (((((((Driver_dCompile_dBuildMeta.v_metaUpToDate_u_udirect dtb_u_u1894) dtb_u_u1897) dtb_u_u1921) dtb_u_u1905) dtb_u_u1912) dtb_u_u1932) dtb_u_u1917) in (if dtb_u_u1940 then (let dtb_u_u1948 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1895) (String.concat "" ["up to date: "; dtb_u_u1932; "\n"])) dtb_u_u1917) in (let dtb_u_u1950 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1910 } in dtb_u_u1950)) else (let dtb_u_u1959 = ((((v_cleanOutDir_u_udirect dtb_u_u1894) dtb_u_u1908) dtb_u_u1921) dtb_u_u1917) in (let dtb_u_u1967 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u1894) dtb_u_u1895) dtb_u_u1896) dtb_u_u1897) dtb_u_u1898) dtb_u_u1905) dtb_u_u1912) true) dtb_u_u1921) dtb_u_u1917) in (match dtb_u_u1967 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1968) -> (((((v_printDiag_u_udirect dtb_u_u1894) dtb_u_u1895) dtb_u_u1910) dtb_u_u1968) dtb_u_u1917)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1969) -> (let dtb_u_u1977 = ((((((((((v_buildLinked_u_udirect dtb_u_u1894) dtb_u_u1895) dtb_u_u1897) dtb_u_u1898) dtb_u_u1905) dtb_u_u1912) dtb_u_u1921) dtb_u_u1911) dtb_u_u1910) dtb_u_u1917) in (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1977) = 0) then ((((((((v_finishWarningsDir_u_udirect dtb_u_u1894) dtb_u_u1895) dtb_u_u1898) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1969)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1977)) dtb_u_u1921) 0) dtb_u_u1917) else (let dtb_u_u1979 = dtb_u_u1977 in dtb_u_u1979)))
  | _ -> failwith "DT: impossible branch"
)))))))) else (let dtb_u_u1988 = (((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u1894) dtb_u_u1896) dtb_u_u1897) dtb_u_u1898) (dtb_u_u1910).f_CliOpts_optRelease) false) Driver_dCompile.v_checkScopesLib) dtb_u_u1909) dtb_u_u1917) in (match dtb_u_u1988 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1989) -> (((((v_printDiag_u_udirect dtb_u_u1894) dtb_u_u1895) dtb_u_u1910) dtb_u_u1989) dtb_u_u1917)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1990) -> (let dtb_u_u1998 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1895) (String.concat "" ["skipped (library): "; dtb_u_u1911; "\n"])) dtb_u_u1917) in (let dtb_u_u2000 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1910 } in dtb_u_u2000))
  | _ -> failwith "DT: impossible branch"
))))))))))

# 1767 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOcamlOne_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1911 = (Frontend_dPackages_dPkg.v_packageName pkg) in (let dtb_u_u1912 = (Frontend_dPackages_dPkg.v_packageEntry pkg) in (let dtb_u_u1920 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u1912) _u_ueffTok) in (if dtb_u_u1920 then (let dtb_u_u1921 = (((v_buildOutDir multiOut) outM) pkg) in (if noCompile then (let dtb_u_u1929 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) dtb_u_u1912) true) dtb_u_u1921) _u_ueffTok) in (match dtb_u_u1929 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1930) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1930) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1931) -> ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1931)) o) dtb_u_u1921) 0) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u1932 = (String.concat "" [dtb_u_u1921; "/bin/"; dtb_u_u1911]) in (let dtb_u_u1940 = (((((((Driver_dCompile_dBuildMeta.v_metaUpToDate_u_udirect nFs) nEnv) dtb_u_u1921) ctx) dtb_u_u1912) dtb_u_u1932) _u_ueffTok) in (if dtb_u_u1940 then (let dtb_u_u1948 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["up to date: "; dtb_u_u1932; "\n"])) _u_ueffTok) in (let dtb_u_u1950 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u1950)) else (let dtb_u_u1959 = ((((v_cleanOutDir_u_udirect nFs) outM) dtb_u_u1921) _u_ueffTok) in (let dtb_u_u1967 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) dtb_u_u1912) true) dtb_u_u1921) _u_ueffTok) in (match dtb_u_u1967 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1968) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1968) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1969) -> (let dtb_u_u1977 = ((((((((((v_buildLinked_u_udirect nFs) nConsole) nEnv) nProcess) ctx) dtb_u_u1912) dtb_u_u1921) dtb_u_u1911) o) _u_ueffTok) in (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1977) = 0) then ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1969)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1977)) dtb_u_u1921) 0) _u_ueffTok) else (let dtb_u_u1979 = dtb_u_u1977 in dtb_u_u1979)))
  | _ -> failwith "DT: impossible branch"
)))))))) else (let dtb_u_u1988 = (((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) false) Driver_dCompile.v_checkScopesLib) pkg) _u_ueffTok) in (match dtb_u_u1988 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1989) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1989) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1990) -> (let dtb_u_u1998 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["skipped (library): "; dtb_u_u1911; "\n"])) _u_ueffTok) in (let dtb_u_u2000 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u2000))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1822 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOneGo = (fun (dtb_u_u2002 : string) (dtb_u_u2003 : string) (dtb_u_u2004 : string) (dtb_u_u2005 : string) (dtb_u_u2006 : string) (dtb_u_u2013 : bool) (dtb_u_u2014 : bool) (dtb_u_u2015 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2016 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2017 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2022 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2025 = (((((v_appContextEff_u_udirect dtb_u_u2002) dtb_u_u2005) (dtb_u_u2017).f_CliOpts_optRelease) dtb_u_u2016) dtb_u_u2022) in (match dtb_u_u2025 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2026) -> (((((v_printDiag_u_udirect dtb_u_u2002) dtb_u_u2003) dtb_u_u2017) dtb_u_u2026) dtb_u_u2022)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2027) -> (if ((dtb_u_u2017).f_CliOpts_optTarget = "wasm") then ((((((((((((v_buildBackendOne_u_udirect dtb_u_u2002) dtb_u_u2003) dtb_u_u2005) dtb_u_u2006) dtb_u_u2027) "wasm") dtb_u_u2013) dtb_u_u2014) dtb_u_u2015) dtb_u_u2016) dtb_u_u2017) dtb_u_u2022) else (if ((dtb_u_u2017).f_CliOpts_optTarget = "native") then ((((((((((((v_buildBackendOne_u_udirect dtb_u_u2002) dtb_u_u2003) dtb_u_u2005) dtb_u_u2006) dtb_u_u2027) "native") dtb_u_u2013) dtb_u_u2014) dtb_u_u2015) dtb_u_u2016) dtb_u_u2017) dtb_u_u2022) else ((((((((((((v_buildOcamlOne_u_udirect dtb_u_u2002) dtb_u_u2003) dtb_u_u2004) dtb_u_u2005) dtb_u_u2006) dtb_u_u2027) dtb_u_u2013) dtb_u_u2014) dtb_u_u2015) dtb_u_u2016) dtb_u_u2017) dtb_u_u2022)))
  | _ -> failwith "DT: impossible branch"
))))))

# 1822 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOneGo_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2025 = (((((v_appContextEff_u_udirect nFs) nEnv) (o).f_CliOpts_optRelease) pkg) _u_ueffTok) in (match dtb_u_u2025 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2026) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2026) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2027) -> (if ((o).f_CliOpts_optTarget = "wasm") then ((((((((((((v_buildBackendOne_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u2027) "wasm") noCompile) multiOut) outM) pkg) o) _u_ueffTok) else (if ((o).f_CliOpts_optTarget = "native") then ((((((((((((v_buildBackendOne_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u2027) "native") noCompile) multiOut) outM) pkg) o) _u_ueffTok) else ((((((((((((v_buildOcamlOne_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2027) noCompile) multiOut) outM) pkg) o) _u_ueffTok)))
  | _ -> failwith "DT: impossible branch"
)))

# 1813 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOne = (fun (dtb_u_u2028 : string) (dtb_u_u2029 : string) (dtb_u_u2030 : string) (dtb_u_u2031 : string) (dtb_u_u2032 : string) (dtb_u_u2039 : bool) (dtb_u_u2040 : bool) (dtb_u_u2041 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2042 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2043 : t_CliOpts) -> (if (dtb_u_u2043).f_CliOpts_optExplain then (Obj.repr ((fun (dtb_u_u2048 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2049 = Obj.obj ((if (v_isMachineFormat (dtb_u_u2043).f_CliOpts_optDiagFormat) then (let dtb_u_u2052 = 0 in (Obj.repr ((fun (dtb_u_u2053 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2052)))) else ((((((v_printExplainEff dtb_u_u2028) dtb_u_u2029) dtb_u_u2030) dtb_u_u2031) dtb_u_u2032) dtb_u_u2042))) in (let dtb_u_u2054 = (dtb_u_u2049 dtb_u_u2048) in (((((((((((v_buildOneGo_u_udirect dtb_u_u2028) dtb_u_u2029) dtb_u_u2030) dtb_u_u2031) dtb_u_u2032) dtb_u_u2039) dtb_u_u2040) dtb_u_u2041) dtb_u_u2042) dtb_u_u2043) dtb_u_u2048)))))) else ((((((((((v_buildOneGo dtb_u_u2028) dtb_u_u2029) dtb_u_u2030) dtb_u_u2031) dtb_u_u2032) dtb_u_u2039) dtb_u_u2040) dtb_u_u2041) dtb_u_u2042) dtb_u_u2043)))

# 1813 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOne_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optExplain then (let dtb_u_u2049 = Obj.obj ((if (v_isMachineFormat (o).f_CliOpts_optDiagFormat) then (let dtb_u_u2052 = 0 in (Obj.repr ((fun (dtb_u_u2053 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2052)))) else ((((((v_printExplainEff nFs) nConsole) nClock) nEnv) nProcess) pkg))) in (let dtb_u_u2054 = (dtb_u_u2049 _u_ueffTok) in (((((((((((v_buildOneGo_u_udirect nFs) nConsole) nClock) nEnv) nProcess) noCompile) multiOut) outM) pkg) o) _u_ueffTok))) else (((((((((((v_buildOneGo_u_udirect nFs) nConsole) nClock) nEnv) nProcess) noCompile) multiOut) outM) pkg) o) _u_ueffTok)))

# 1691 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_buildTargets = (fun (dtb_u_u2055 : string) (dtb_u_u2056 : string) (dtb_u_u2057 : string) (dtb_u_u2058 : string) (dtb_u_u2059 : string) (dtb_u_u2066 : bool) (dtb_u_u2067 : bool) (dtb_u_u2068 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2069 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u2070 : int) (dtb_u_u2071 : t_CliOpts) -> (match dtb_u_u2069 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2072, dtb_u_u2073) -> (Obj.repr ((fun (dtb_u_u2078 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2081 = (((((((((((v_buildOne_u_udirect dtb_u_u2055) dtb_u_u2056) dtb_u_u2057) dtb_u_u2058) dtb_u_u2059) dtb_u_u2066) dtb_u_u2067) dtb_u_u2068) dtb_u_u2072) dtb_u_u2071) dtb_u_u2078) in (let dtb_u_u2082 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2081) > dtb_u_u2070) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2081) else dtb_u_u2070) in ((((((((((((v_buildTargets_u_udirect dtb_u_u2055) dtb_u_u2056) dtb_u_u2057) dtb_u_u2058) dtb_u_u2059) dtb_u_u2066) dtb_u_u2067) dtb_u_u2068) dtb_u_u2073) dtb_u_u2082) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2081)) dtb_u_u2078))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2084 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2070; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2071 } in (Obj.repr ((fun (dtb_u_u2085 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2084))))
  | _ -> failwith "DT: impossible branch"
))
# 1691 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_buildTargets_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : bool) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc4 : int) (mc5 : t_CliOpts) _u_ueffTok -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2072, dtb_u_u2073) -> (let dtb_u_u2081 = (((((((((((v_buildOne_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) mc1) mc2) dtb_u_u2072) mc5) _u_ueffTok) in (let dtb_u_u2082 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2081) > mc4) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2081) else mc4) in ((((((((((((v_buildTargets_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) mc1) mc2) dtb_u_u2073) dtb_u_u2082) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2081)) _u_ueffTok)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2084 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc5 } in dtb_u_u2084)
  | _ -> failwith "DT: impossible branch"
))

# 1641 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildRun = (fun (dtb_u_u2086 : string) (dtb_u_u2087 : string) (dtb_u_u2088 : string) (dtb_u_u2089 : string) (dtb_u_u2090 : string) (dtb_u_u2097 : bool) (dtb_u_u2098 : string) (dtb_u_u2099 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2100 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2101 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2106 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2109 = ((((Frontend_dPackages_dPkg.v_loadWorkspace_u_udirect dtb_u_u2086) dtb_u_u2089) dtb_u_u2098) dtb_u_u2106) in (match dtb_u_u2109 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2110) -> (((((v_printDiag_u_udirect dtb_u_u2086) dtb_u_u2087) dtb_u_u2101) dtb_u_u2110) dtb_u_u2106)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2111) -> (let dtb_u_u2119 = (((v_isSingleLibraryPackage_u_udirect dtb_u_u2086) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2111)) dtb_u_u2106) in (if dtb_u_u2119 then (((v_withOpts_u_udirect dtb_u_u2101) ((v_printErr dtb_u_u2087) (v_libraryOnlyMessage (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2111)))) dtb_u_u2106) else (match ((v_selectBuildTargets dtb_u_u2100) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2111)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2120) -> (((((v_printDiag_u_udirect dtb_u_u2086) dtb_u_u2087) dtb_u_u2101) dtb_u_u2120) dtb_u_u2106)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2121) -> ((((((((((((v_buildTargets_u_udirect dtb_u_u2086) dtb_u_u2087) dtb_u_u2088) dtb_u_u2089) dtb_u_u2090) dtb_u_u2097) (v_workspaceMultiOut dtb_u_u2111)) dtb_u_u2099) dtb_u_u2121) 0) dtb_u_u2101) dtb_u_u2106)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))

# 1641 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildRun_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (noCompile : bool) (dir : string) (outM : string B_dData_dMaybe.t_Maybe) (pkgM : string B_dData_dMaybe.t_Maybe) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2109 = ((((Frontend_dPackages_dPkg.v_loadWorkspace_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u2109 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2110) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2110) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2111) -> (let dtb_u_u2119 = (((v_isSingleLibraryPackage_u_udirect nFs) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2111)) _u_ueffTok) in (if dtb_u_u2119 then (((v_withOpts_u_udirect o) ((v_printErr nConsole) (v_libraryOnlyMessage (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2111)))) _u_ueffTok) else (match ((v_selectBuildTargets pkgM) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2111)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2120) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2120) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2121) -> ((((((((((((v_buildTargets_u_udirect nFs) nConsole) nClock) nEnv) nProcess) noCompile) (v_workspaceMultiOut dtb_u_u2111)) outM) dtb_u_u2121) 0) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 1591 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_buildParse = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (noCompile : bool) (out : string B_dData_dMaybe.t_Maybe) (dir : string B_dData_dMaybe.t_Maybe) (pkg : string B_dData_dMaybe.t_Maybe) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> (let nd_uscrut18 = args in (match nd_uscrut18 with
  | B_dData_dList.C_List__x58__x58_ (dtb__405, dtb__406) -> (if (dtb__405 = "--no-compile") then ((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) true) out) dir) pkg) dtb__406) o) else (if (dtb__405 = "--explain") then ((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) dtb__406) (v_markExplain o)) else (if (dtb__405 = "--release") then ((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) dtb__406) (v_markRelease o)) else (if (dtb__405 = "--wasm-opt") then (match dtb__406 with
  | B_dData_dList.C_List__x58__x58_ (dtb__407, dtb__408) -> (if ((B_dData_dString.v_startsWith "-") dtb__407) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__407)) else (match (v_parseWasmOptLevel dtb__407) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__409) -> ((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) dtb__408) ((v_markWasmOpt dtb__409) o))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__405 = "--target") then (match dtb__406 with
  | B_dData_dList.C_List__x58__x58_ (dtb__410, dtb__411) -> (if (v_isKnownTarget dtb__410) then ((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) dtb__411) ((v_markTarget dtb__410) o)) else ((v_withOpts o) ((v_usageErr nConsole) prog)))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb__405) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__405)) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb__405))) pkg) dtb__406) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__412) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
) else (if (dtb__405 = "--out") then (match dtb__406 with
  | B_dData_dList.C_List__x58__x58_ (dtb__413, dtb__414) -> (if ((B_dData_dString.v_startsWith "-") dtb__413) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__413)) else (match out with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) (B_dData_dMaybe.C_Maybe_Just (dtb__413))) dir) pkg) dtb__414) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__415) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__405 = "--package") then (match dtb__406 with
  | B_dData_dList.C_List__x58__x58_ (dtb__416, dtb__417) -> (if ((B_dData_dString.v_startsWith "-") dtb__416) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__416)) else (match pkg with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) (B_dData_dMaybe.C_Maybe_Just (dtb__416))) dtb__417) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__418) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "-") dtb__405) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__405)) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb__405))) pkg) dtb__406) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__419) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
)))))))))
  | B_dData_dList.C_List_Nil -> ((((((((((v_buildRun nFs) nConsole) nClock) nEnv) nProcess) noCompile) (v_defaultDir dir)) out) pkg) o)
  | _ -> failwith "DT: impossible branch"
)))
# 1591 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_buildParse_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (noCompile : bool) (out : string B_dData_dMaybe.t_Maybe) (dir : string B_dData_dMaybe.t_Maybe) (pkg : string B_dData_dMaybe.t_Maybe) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2140 = args in (match dtb_u_u2140 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2141, dtb_u_u2142) -> (if (dtb_u_u2141 = "--no-compile") then (((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) true) out) dir) pkg) dtb_u_u2142) o) _u_ueffTok) else (if (dtb_u_u2141 = "--explain") then (((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) dtb_u_u2142) (v_markExplain o)) _u_ueffTok) else (if (dtb_u_u2141 = "--release") then (((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) dtb_u_u2142) (v_markRelease o)) _u_ueffTok) else (if (dtb_u_u2141 = "--wasm-opt") then (match dtb_u_u2142 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2143, dtb_u_u2144) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2143) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2143)) _u_ueffTok) else (match (v_parseWasmOptLevel dtb_u_u2143) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2145) -> (((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) dtb_u_u2144) ((v_markWasmOpt dtb_u_u2145) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u2141 = "--target") then (match dtb_u_u2142 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2146, dtb_u_u2147) -> (if (v_isKnownTarget dtb_u_u2146) then (((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) pkg) dtb_u_u2147) ((v_markTarget dtb_u_u2146) o)) _u_ueffTok) else (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2141) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2141)) _u_ueffTok) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2141))) pkg) dtb_u_u2142) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2148) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
) else (if (dtb_u_u2141 = "--out") then (match dtb_u_u2142 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2149, dtb_u_u2150) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2149) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2149)) _u_ueffTok) else (match out with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2149))) dir) pkg) dtb_u_u2150) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2151) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u2141 = "--package") then (match dtb_u_u2142 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2152, dtb_u_u2153) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2152) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2152)) _u_ueffTok) else (match pkg with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) dir) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2152))) dtb_u_u2153) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2154) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2141) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2141)) _u_ueffTok) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2141))) pkg) dtb_u_u2142) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2155) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))))
  | B_dData_dList.C_List_Nil -> (((((((((((v_buildRun_u_udirect nFs) nConsole) nClock) nEnv) nProcess) noCompile) (v_defaultDir dir)) out) pkg) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1588 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> ((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) prog) false) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o))

# 1588 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) false) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o) _u_ueffTok))

# 1909 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_stripLangGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__420, dtb__421) -> (if (dtb__420 = "--lang") then (match dtb__421 with
  | B_dData_dList.C_List__x58__x58_ (dtb__422, dtb__423) -> (((v_stripLangGo dtb__423) mc1) dtb__422)
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--lang=") dtb__420) then (((v_stripLangGo dtb__421) mc1) (((B_dData_dString.v_substring (bi_natFromInt 7)) (bi_natFromInt ((String.length dtb__420) - 7))) dtb__420)) else (((v_stripLangGo dtb__421) (B_dData_dList.C_List__x58__x58_ (dtb__420, mc1))) mc2)))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 1905 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripLang = (fun (args : string B_dData_dList.t_List) -> (((v_stripLangGo args) B_dData_dList.C_List_Nil) "en"))

# 1922 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasLangFlag = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__424, dtb__425) -> (if (if (dtb__424 = "--lang") then true else ((B_dData_dString.v_startsWith "--lang=") dtb__424)) then true else (v_hasLangFlag dtb__425))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1930 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_stripContinueGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : bool) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__426, dtb__427) -> (if (dtb__426 = "--continue-on-error") then (((v_stripContinueGo dtb__427) mc1) true) else (((v_stripContinueGo dtb__427) (B_dData_dList.C_List__x58__x58_ (dtb__426, mc1))) mc2))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 1927 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripContinueOnError = (fun (args : string B_dData_dList.t_List) -> (((v_stripContinueGo args) B_dData_dList.C_List_Nil) false))

# 1978 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printRecovered = (fun (dtb_u_u2187 : string) (dtb_u_u2188 : string) (dtb_u_u2192 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2193 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2194 : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) (dtb_u_u2195 : t_CliOpts) -> (let dtb_u_u2196 = ((v_takeDiags (dtb_u_u2195).f_CliOpts_optMaxErrors) dtb_u_u2194) in (Obj.repr ((fun (dtb_u_u2201 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2204 = ((((((v_printDiagList_u_udirect dtb_u_u2187) dtb_u_u2188) dtb_u_u2195) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2192); "] "])) dtb_u_u2196) dtb_u_u2201) in (if ((B_dData_dList.v_length dtb_u_u2196) = 0) then ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2187) dtb_u_u2188) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2204)) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2192); "] "])) dtb_u_u2193) dtb_u_u2201) else (let dtb_u_u2206 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2204) } in dtb_u_u2206))))))))

# 1978 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printRecovered_u_udirect = (fun (nFs : string) (nConsole : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (ds : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2196 = ((v_takeDiags (o).f_CliOpts_optMaxErrors) ds) in (let dtb_u_u2204 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2196) _u_ueffTok) in (if ((B_dData_dList.v_length dtb_u_u2196) = 0) then ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2204)) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e) _u_ueffTok) else (let dtb_u_u2206 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2204) } in dtb_u_u2206)))))

# 1951 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecoverExe = (fun (dtb_u_u2208 : string) (dtb_u_u2209 : string) (dtb_u_u2210 : string) (dtb_u_u2211 : string) (dtb_u_u2217 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2218 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2219 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2224 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2227 = (((((v_appContextEff_u_udirect dtb_u_u2208) dtb_u_u2210) (dtb_u_u2219).f_CliOpts_optRelease) dtb_u_u2217) dtb_u_u2224) in (match dtb_u_u2227 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2228) -> ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2208) dtb_u_u2209) dtb_u_u2219) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2217); "] "])) dtb_u_u2228) dtb_u_u2224)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2229) -> (let dtb_u_u2237 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect dtb_u_u2208) dtb_u_u2210) dtb_u_u2211) dtb_u_u2229) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u2217)) dtb_u_u2224) in (match dtb_u_u2237 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2238) -> (((((((v_printRecovered_u_udirect dtb_u_u2208) dtb_u_u2209) dtb_u_u2217) dtb_u_u2218) dtb_u_u2238) dtb_u_u2219) dtb_u_u2224)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2239) -> ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2208) dtb_u_u2209) dtb_u_u2219) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2217); "] "])) dtb_u_u2239) dtb_u_u2224)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))

# 1951 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecoverExe_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2227 = (((((v_appContextEff_u_udirect nFs) nEnv) (o).f_CliOpts_optRelease) pkg) _u_ueffTok) in (match dtb_u_u2227 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2228) -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2228) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2229) -> (let dtb_u_u2237 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect nFs) nEnv) nProcess) dtb_u_u2229) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (match dtb_u_u2237 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2238) -> (((((((v_printRecovered_u_udirect nFs) nConsole) pkg) e) dtb_u_u2238) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2239) -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2239) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 1965 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecoverLib = (fun (dtb_u_u2240 : string) (dtb_u_u2241 : string) (dtb_u_u2242 : string) (dtb_u_u2243 : string) (dtb_u_u2249 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2250 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2251 : t_CliOpts) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u2249) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2252) -> (Obj.repr ((fun (dtb_u_u2257 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2260 = ((((((Driver_dDt_dCheck.v_dtCheckLibraryRecovering_u_udirect dtb_u_u2240) dtb_u_u2242) dtb_u_u2243) ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u2251).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u2249))) dtb_u_u2252) dtb_u_u2257) in (match dtb_u_u2260 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2261) -> (((((((v_printRecovered_u_udirect dtb_u_u2240) dtb_u_u2241) dtb_u_u2249) dtb_u_u2250) dtb_u_u2261) dtb_u_u2251) dtb_u_u2257)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2262) -> ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2240) dtb_u_u2241) dtb_u_u2251) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2249); "] "])) dtb_u_u2262) dtb_u_u2257)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_printDiagWithPrefix dtb_u_u2240) dtb_u_u2241) dtb_u_u2251) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2249); "] "])) dtb_u_u2250)
  | _ -> failwith "DT: impossible branch"
))

# 1965 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecoverLib_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2252) -> (let dtb_u_u2260 = ((((((Driver_dDt_dCheck.v_dtCheckLibraryRecovering_u_udirect nFs) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext pkg))) dtb_u_u2252) _u_ueffTok) in (match dtb_u_u2260 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2261) -> (((((((v_printRecovered_u_udirect nFs) nConsole) pkg) e) dtb_u_u2261) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2262) -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2262) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1944 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecover = (fun (dtb_u_u2263 : string) (dtb_u_u2264 : string) (dtb_u_u2265 : string) (dtb_u_u2266 : string) (dtb_u_u2272 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2273 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2274 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2279 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2282 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2263) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u2272)) dtb_u_u2279) in (if dtb_u_u2282 then ((((((((v_packageRecoverExe_u_udirect dtb_u_u2263) dtb_u_u2264) dtb_u_u2265) dtb_u_u2266) dtb_u_u2272) dtb_u_u2273) dtb_u_u2274) dtb_u_u2279) else ((((((((v_packageRecoverLib_u_udirect dtb_u_u2263) dtb_u_u2264) dtb_u_u2265) dtb_u_u2266) dtb_u_u2272) dtb_u_u2273) dtb_u_u2274) dtb_u_u2279)))))))

# 1944 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecover_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2282 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (if dtb_u_u2282 then ((((((((v_packageRecoverExe_u_udirect nFs) nConsole) nEnv) nProcess) pkg) e) o) _u_ueffTok) else ((((((((v_packageRecoverLib_u_udirect nFs) nConsole) nEnv) nProcess) pkg) e) o) _u_ueffTok))))

# 1935 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageErr = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) -> (if (o).f_CliOpts_optContinueOnError then (((((((v_packageRecover nFs) nConsole) nEnv) nProcess) pkg) e) o) else (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e)))

# 1935 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageErr_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optContinueOnError then ((((((((v_packageRecover_u_udirect nFs) nConsole) nEnv) nProcess) pkg) e) o) _u_ueffTok) else ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e) _u_ueffTok)))

# 1355 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkPackageWithFixes = (fun (dtb_u_u2295 : string) (dtb_u_u2296 : string) (dtb_u_u2297 : string) (dtb_u_u2298 : string) (dtb_u_u2299 : string) (dtb_u_u2306 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2307 : bool) (dtb_u_u2308 : Driver_dCompile.t_CheckScopes) (dtb_u_u2309 : t_CliOpts) (dtb_u_u2310 : int) -> (Obj.repr ((fun (dtb_u_u2315 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2318 = (((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u2295) dtb_u_u2297) dtb_u_u2298) dtb_u_u2299) (dtb_u_u2309).f_CliOpts_optRelease) (if dtb_u_u2307 then true else (dtb_u_u2309).f_CliOpts_optFix)) dtb_u_u2308) dtb_u_u2306) dtb_u_u2315) in (match dtb_u_u2318 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2319) -> ((((((((v_checkPackageErr_u_udirect dtb_u_u2295) dtb_u_u2296) dtb_u_u2298) dtb_u_u2299) dtb_u_u2306) dtb_u_u2319) dtb_u_u2309) dtb_u_u2315)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2320) -> (let dtb_u_u2321 = ((B_dData_dList.v_filter (v_ownedByPackage dtb_u_u2306)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2320)) in (if (dtb_u_u2310 <= 0) then ((((((v_finishPackageWarnings_u_udirect dtb_u_u2295) dtb_u_u2296) dtb_u_u2306) dtb_u_u2321) dtb_u_u2309) dtb_u_u2315) else (let dtb_u_u2329 = (((v_applyFixableWarnings_u_udirect dtb_u_u2295) dtb_u_u2321) dtb_u_u2315) in (let dtb_u_u2330 = dtb_u_u2329 in (match dtb_u_u2330 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2331) -> (match dtb_u_u2331 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2332; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2333 } -> (if (dtb_u_u2332 = 0) then ((((((v_finishPackageWarnings_u_udirect dtb_u_u2295) dtb_u_u2296) dtb_u_u2306) dtb_u_u2321) dtb_u_u2309) dtb_u_u2315) else (((((((((((v_checkPackageWithFixes_u_udirect dtb_u_u2295) dtb_u_u2296) dtb_u_u2297) dtb_u_u2298) dtb_u_u2299) dtb_u_u2306) dtb_u_u2307) dtb_u_u2308) dtb_u_u2309) (dtb_u_u2310 - 1)) dtb_u_u2315))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2334) -> (((((v_printDiag_u_udirect dtb_u_u2295) dtb_u_u2296) dtb_u_u2309) dtb_u_u2334) dtb_u_u2315)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
# 1355 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkPackageWithFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (wantWarnings : bool) (scopes : Driver_dCompile.t_CheckScopes) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u2318 = (((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) (if wantWarnings then true else (o).f_CliOpts_optFix)) scopes) pkg) _u_ueffTok) in (match dtb_u_u2318 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2319) -> ((((((((v_checkPackageErr_u_udirect nFs) nConsole) nEnv) nProcess) pkg) dtb_u_u2319) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2320) -> (let dtb_u_u2321 = ((B_dData_dList.v_filter (v_ownedByPackage pkg)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2320)) in (if (passes <= 0) then ((((((v_finishPackageWarnings_u_udirect nFs) nConsole) pkg) dtb_u_u2321) o) _u_ueffTok) else (let dtb_u_u2329 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u2321) _u_ueffTok) in (let dtb_u_u2330 = dtb_u_u2329 in (match dtb_u_u2330 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2331) -> (match dtb_u_u2331 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2332; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2333 } -> (if (dtb_u_u2332 = 0) then ((((((v_finishPackageWarnings_u_udirect nFs) nConsole) pkg) dtb_u_u2321) o) _u_ueffTok) else (((((((((((v_checkPackageWithFixes_u_udirect nFs) nConsole) nClock) nEnv) nProcess) pkg) wantWarnings) scopes) o) (passes - 1)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2334) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2334) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1442 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageCode = (fun (dtb_u_u2335 : string) (dtb_u_u2336 : string) (dtb_u_u2337 : string) (dtb_u_u2338 : string) (dtb_u_u2339 : string) (dtb_u_u2346 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2347 : bool) (dtb_u_u2348 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2353 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2356 = ((((v_effectiveCheckScopes_u_udirect dtb_u_u2335) dtb_u_u2346) dtb_u_u2348) dtb_u_u2353) in (let dtb_u_u2362 = Obj.obj ((if (if (dtb_u_u2348).f_CliOpts_optExplain then (B_dData_dBool.v_not (v_isMachineFormat (dtb_u_u2348).f_CliOpts_optDiagFormat)) else false) then ((((((v_printExplainEff dtb_u_u2335) dtb_u_u2336) dtb_u_u2337) dtb_u_u2338) dtb_u_u2339) dtb_u_u2346) else (let dtb_u_u2365 = 0 in (Obj.repr ((fun (dtb_u_u2366 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2365)))))) in (let dtb_u_u2367 = (dtb_u_u2362 dtb_u_u2353) in (let dtb_u_u2373 = Obj.obj ((if (Driver_dCompile.v_checkScopesAnyPackage dtb_u_u2356) then (if (dtb_u_u2348).f_CliOpts_optFix then ((((((((((v_checkPackageWithFixes dtb_u_u2335) dtb_u_u2336) dtb_u_u2337) dtb_u_u2338) dtb_u_u2339) dtb_u_u2346) dtb_u_u2347) dtb_u_u2356) dtb_u_u2348) v_checkFixPasses) else (Obj.repr ((fun (dtb_u_u2379 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2382 = (((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u2335) dtb_u_u2337) dtb_u_u2338) dtb_u_u2339) (dtb_u_u2348).f_CliOpts_optRelease) dtb_u_u2347) dtb_u_u2356) dtb_u_u2346) dtb_u_u2379) in (match dtb_u_u2382 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2383) -> ((((((((v_checkPackageErr_u_udirect dtb_u_u2335) dtb_u_u2336) dtb_u_u2338) dtb_u_u2339) dtb_u_u2346) dtb_u_u2383) dtb_u_u2348) dtb_u_u2379)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2384) -> ((((((v_finishPackageWarnings_u_udirect dtb_u_u2335) dtb_u_u2336) dtb_u_u2346) ((B_dData_dList.v_filter (v_ownedByPackage dtb_u_u2346)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2384))) dtb_u_u2348) dtb_u_u2379)
  | _ -> failwith "DT: impossible branch"
)))))) else (let dtb_u_u2386 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2348 } in (Obj.repr ((fun (dtb_u_u2387 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2386)))))) in (let dtb_u_u2388 = (dtb_u_u2373 dtb_u_u2353) in (if (B_dData_dBool.v_not (dtb_u_u2356).Driver_dCompile.f_CheckScopes_csTests) then (let dtb_u_u2390 = dtb_u_u2388 in dtb_u_u2390) else (let dtb_u_u2399 = (((((((v_checkPackageTests_u_udirect dtb_u_u2335) dtb_u_u2336) dtb_u_u2338) dtb_u_u2339) dtb_u_u2346) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2388)) dtb_u_u2353) in (let dtb_u_u2401 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2399) > (B_dData_dTuple_dOps.v_firstOf dtb_u_u2388)) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2399) else (B_dData_dTuple_dOps.v_firstOf dtb_u_u2388)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2399) } in dtb_u_u2401))))))))))))

# 1442 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageCode_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (wantWarnings : bool) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2356 = ((((v_effectiveCheckScopes_u_udirect nFs) pkg) o) _u_ueffTok) in (let dtb_u_u2362 = Obj.obj ((if (if (o).f_CliOpts_optExplain then (B_dData_dBool.v_not (v_isMachineFormat (o).f_CliOpts_optDiagFormat)) else false) then ((((((v_printExplainEff nFs) nConsole) nClock) nEnv) nProcess) pkg) else (let dtb_u_u2365 = 0 in (Obj.repr ((fun (dtb_u_u2366 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2365)))))) in (let dtb_u_u2367 = (dtb_u_u2362 _u_ueffTok) in (let dtb_u_u2373 = Obj.obj ((if (Driver_dCompile.v_checkScopesAnyPackage dtb_u_u2356) then (if (o).f_CliOpts_optFix then ((((((((((v_checkPackageWithFixes nFs) nConsole) nClock) nEnv) nProcess) pkg) wantWarnings) dtb_u_u2356) o) v_checkFixPasses) else (Obj.repr ((fun (dtb_u_u2379 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2382 = (((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) wantWarnings) dtb_u_u2356) pkg) dtb_u_u2379) in (match dtb_u_u2382 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2383) -> ((((((((v_checkPackageErr_u_udirect nFs) nConsole) nEnv) nProcess) pkg) dtb_u_u2383) o) dtb_u_u2379)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2384) -> ((((((v_finishPackageWarnings_u_udirect nFs) nConsole) pkg) ((B_dData_dList.v_filter (v_ownedByPackage pkg)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2384))) o) dtb_u_u2379)
  | _ -> failwith "DT: impossible branch"
)))))) else (let dtb_u_u2386 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in (Obj.repr ((fun (dtb_u_u2387 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2386)))))) in (let dtb_u_u2388 = (dtb_u_u2373 _u_ueffTok) in (if (B_dData_dBool.v_not (dtb_u_u2356).Driver_dCompile.f_CheckScopes_csTests) then (let dtb_u_u2390 = dtb_u_u2388 in dtb_u_u2390) else (let dtb_u_u2399 = (((((((v_checkPackageTests_u_udirect nFs) nConsole) nEnv) nProcess) pkg) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2388)) _u_ueffTok) in (let dtb_u_u2401 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2399) > (B_dData_dTuple_dOps.v_firstOf dtb_u_u2388)) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2399) else (B_dData_dTuple_dOps.v_firstOf dtb_u_u2388)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2399) } in dtb_u_u2401)))))))))

# 1091 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageSeq = (fun (dtb_u_u2403 : string) (dtb_u_u2404 : string) (dtb_u_u2405 : string) (dtb_u_u2406 : string) (dtb_u_u2407 : string) (dtb_u_u2414 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2415 : int) (dtb_u_u2416 : t_CliOpts) -> (let dtb_u_u2417 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2414))) dtb_u_u2416) in (let dtb_u_u2418 = (if (if (dtb_u_u2417).f_CliOpts_optShowWarnings then true else (dtb_u_u2417).f_CliOpts_optDenyWarnings) then true else (dtb_u_u2417).f_CliOpts_optFix) in (Obj.repr ((fun (dtb_u_u2423 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2426 = (((((((((v_checkPackageCode_u_udirect dtb_u_u2403) dtb_u_u2404) dtb_u_u2405) dtb_u_u2406) dtb_u_u2407) dtb_u_u2414) dtb_u_u2418) dtb_u_u2417) dtb_u_u2423) in (let dtb_u_u2428 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2426) > dtb_u_u2415) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2426) else dtb_u_u2415); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2426) } in dtb_u_u2428))))))))

# 1091 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageSeq_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (code : int) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2417 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (pkg))) o) in (let dtb_u_u2418 = (if (if (dtb_u_u2417).f_CliOpts_optShowWarnings then true else (dtb_u_u2417).f_CliOpts_optDenyWarnings) then true else (dtb_u_u2417).f_CliOpts_optFix) in (let dtb_u_u2426 = (((((((((v_checkPackageCode_u_udirect nFs) nConsole) nClock) nEnv) nProcess) pkg) dtb_u_u2418) dtb_u_u2417) _u_ueffTok) in (let dtb_u_u2428 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2426) > code) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2426) else code); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2426) } in dtb_u_u2428)))))

# 1070 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkPkgsInProcess = (fun (dtb_u_u2430 : string) (dtb_u_u2431 : string) (dtb_u_u2432 : string) (dtb_u_u2433 : string) (dtb_u_u2434 : string) (dtb_u_u2441 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u2442 : int) (dtb_u_u2443 : t_CliOpts) -> (match dtb_u_u2441 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2444, dtb_u_u2445) -> (Obj.repr ((fun (dtb_u_u2450 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2453 = (((((((((v_checkPackageSeq_u_udirect dtb_u_u2430) dtb_u_u2431) dtb_u_u2432) dtb_u_u2433) dtb_u_u2434) dtb_u_u2444) dtb_u_u2442) dtb_u_u2443) dtb_u_u2450) in (((((((((v_checkPkgsInProcess_u_udirect dtb_u_u2430) dtb_u_u2431) dtb_u_u2432) dtb_u_u2433) dtb_u_u2434) dtb_u_u2445) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2453)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2453)) dtb_u_u2450)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2455 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2442; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2443 } in (Obj.repr ((fun (dtb_u_u2456 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2455))))
  | _ -> failwith "DT: impossible branch"
))
# 1070 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkPkgsInProcess_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2444, dtb_u_u2445) -> (let dtb_u_u2453 = (((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2444) mc1) mc2) _u_ueffTok) in (((((((((v_checkPkgsInProcess_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2445) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2453)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2453)) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2455 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2455)
  | _ -> failwith "DT: impossible branch"
))

# 1082 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkRootsSeq = (fun (dtb_u_u2457 : string) (dtb_u_u2458 : string) (dtb_u_u2459 : string) (dtb_u_u2460 : string) (dtb_u_u2461 : string) (dtb_u_u2468 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u2469 : int) (dtb_u_u2470 : t_CliOpts) -> (match dtb_u_u2468 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2471, dtb_u_u2472) -> (Obj.repr ((fun (dtb_u_u2477 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2480 = (((((((((v_checkPackageSeq_u_udirect dtb_u_u2457) dtb_u_u2458) dtb_u_u2459) dtb_u_u2460) dtb_u_u2461) dtb_u_u2471) dtb_u_u2469) dtb_u_u2470) dtb_u_u2477) in (let dtb_u_u2481 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u2480) in (if (if (dtb_u_u2470).f_CliOpts_optFailFast then (dtb_u_u2481 <> 0) else false) then (let dtb_u_u2483 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2481; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2480) } in dtb_u_u2483) else (((((((((v_checkRootsSeq_u_udirect dtb_u_u2457) dtb_u_u2458) dtb_u_u2459) dtb_u_u2460) dtb_u_u2461) dtb_u_u2472) dtb_u_u2481) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2480)) dtb_u_u2477)))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2486 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2469; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2470 } in (Obj.repr ((fun (dtb_u_u2487 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2486))))
  | _ -> failwith "DT: impossible branch"
))
# 1082 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkRootsSeq_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2471, dtb_u_u2472) -> (let dtb_u_u2480 = (((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2471) mc1) mc2) _u_ueffTok) in (let dtb_u_u2481 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u2480) in (if (if (mc2).f_CliOpts_optFailFast then (dtb_u_u2481 <> 0) else false) then (let dtb_u_u2483 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2481; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2480) } in dtb_u_u2483) else (((((((((v_checkRootsSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2472) dtb_u_u2481) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2480)) _u_ueffTok))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2486 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2486)
  | _ -> failwith "DT: impossible branch"
))

# 1015 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackagesSpawn = (fun (dtb_u_u2488 : string) (dtb_u_u2489 : string) (dtb_u_u2490 : string) (dtb_u_u2491 : string) (dtb_u_u2492 : string) (dtb_u_u2499 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u2500 : int) (dtb_u_u2501 : t_CliOpts) -> (match dtb_u_u2499 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2503 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2500; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2501 } in (Obj.repr ((fun (dtb_u_u2504 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2503))))
  | _ -> (let dtb_u_u2505 = ((B_dData_dList.v_filter (fun (dtb_u_u2516 : Frontend_dPackages_dPkg.t_Package) -> (B_dData_dBool.v_not (v_isWorkspaceRoot dtb_u_u2516)))) dtb_u_u2499) in (let dtb_u_u2506 = ((B_dData_dList.v_filter v_isWorkspaceRoot) dtb_u_u2499) in (let dtb_u_u2507 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) dtb_u_u2505) in (Obj.repr ((fun (dtb_u_u2512 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2515 = (((((((((v_checkRootsSeq_u_udirect dtb_u_u2488) dtb_u_u2489) dtb_u_u2490) dtb_u_u2491) dtb_u_u2492) dtb_u_u2506) dtb_u_u2500) dtb_u_u2501) dtb_u_u2512) in (((((((((v_checkMemberLayers_u_udirect dtb_u_u2488) dtb_u_u2489) dtb_u_u2490) dtb_u_u2491) dtb_u_u2492) dtb_u_u2505) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2515)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2515)) dtb_u_u2512))))))))
))

# 1015 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackagesSpawn_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2503 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2503)
  | _ -> (let dtb_u_u2505 = ((B_dData_dList.v_filter (fun (dtb_u_u2516 : Frontend_dPackages_dPkg.t_Package) -> (B_dData_dBool.v_not (v_isWorkspaceRoot dtb_u_u2516)))) mc0) in (let dtb_u_u2506 = ((B_dData_dList.v_filter v_isWorkspaceRoot) mc0) in (let dtb_u_u2507 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) dtb_u_u2505) in (let dtb_u_u2515 = (((((((((v_checkRootsSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2506) mc1) mc2) _u_ueffTok) in (((((((((v_checkMemberLayers_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2505) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2515)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2515)) _u_ueffTok)))))
))

# 995 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackages = (fun (dtb_u_u2517 : string) (dtb_u_u2518 : string) (dtb_u_u2519 : string) (dtb_u_u2520 : string) (dtb_u_u2521 : string) (dtb_u_u2528 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u2529 : int) (dtb_u_u2530 : t_CliOpts) -> (match dtb_u_u2528 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2531, dtb_u_u2532) -> (match dtb_u_u2532 with
  | B_dData_dList.C_List_Nil -> ((((((((v_checkPackageSeq dtb_u_u2517) dtb_u_u2518) dtb_u_u2519) dtb_u_u2520) dtb_u_u2521) dtb_u_u2531) dtb_u_u2529) dtb_u_u2530)
  | _ -> (let dtb_u_u2533 = (v_markFormatExplicit dtb_u_u2530) in (if (v_isMachineFormat (dtb_u_u2530).f_CliOpts_optDiagFormat) then ((((((((v_checkPkgsInProcess dtb_u_u2517) dtb_u_u2518) dtb_u_u2519) dtb_u_u2520) dtb_u_u2521) dtb_u_u2528) dtb_u_u2529) dtb_u_u2533) else ((((((((v_checkPackagesSpawn dtb_u_u2517) dtb_u_u2518) dtb_u_u2519) dtb_u_u2520) dtb_u_u2521) dtb_u_u2528) dtb_u_u2529) dtb_u_u2530)))
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2535 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2529; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2530 } in (Obj.repr ((fun (dtb_u_u2536 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2535))))
  | _ -> failwith "DT: impossible branch"
))

# 995 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackages_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2531, dtb_u_u2532) -> (match dtb_u_u2532 with
  | B_dData_dList.C_List_Nil -> (((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2531) mc1) mc2) _u_ueffTok)
  | _ -> (let dtb_u_u2533 = (v_markFormatExplicit mc2) in (if (v_isMachineFormat (mc2).f_CliOpts_optDiagFormat) then (((((((((v_checkPkgsInProcess_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) mc1) dtb_u_u2533) _u_ueffTok) else (((((((((v_checkPackagesSpawn_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) mc1) mc2) _u_ueffTok)))
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2535 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2535)
  | _ -> failwith "DT: impossible branch"
))

# 945 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPkgDir = (fun (dtb_u_u2537 : string) (dtb_u_u2538 : string) (dtb_u_u2539 : string) (dtb_u_u2540 : string) (dtb_u_u2541 : string) (dtb_u_u2548 : string) (dtb_u_u2549 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2554 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2557 = ((((Frontend_dPackages_dPkg.v_workspacePackages_u_udirect dtb_u_u2537) dtb_u_u2540) dtb_u_u2548) dtb_u_u2554) in (match dtb_u_u2557 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2558) -> (((((v_printDiag_u_udirect dtb_u_u2537) dtb_u_u2538) dtb_u_u2549) dtb_u_u2558) dtb_u_u2554)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2559) -> (((((((((v_checkPackages_u_udirect dtb_u_u2537) dtb_u_u2538) dtb_u_u2539) dtb_u_u2540) dtb_u_u2541) dtb_u_u2559) 0) dtb_u_u2549) dtb_u_u2554)
  | _ -> failwith "DT: impossible branch"
))))))

# 945 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPkgDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (dir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2557 = ((((Frontend_dPackages_dPkg.v_workspacePackages_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u2557 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2558) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2558) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2559) -> (((((((((v_checkPackages_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2559) 0) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 934 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkEmit = (fun (dtb_u_u2560 : string) (dtb_u_u2561 : string) (dtb_u_u2562 : string) (dtb_u_u2563 : string) (dtb_u_u2564 : string) (dtb_u_u2571 : string) (dtb_u_u2572 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2577 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2580 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2560) dtb_u_u2571) dtb_u_u2577) in (if dtb_u_u2580 then (let dtb_u_u2588 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u2560) dtb_u_u2571) dtb_u_u2577) in (if dtb_u_u2588 then ((((((((v_checkPkgDir_u_udirect dtb_u_u2560) dtb_u_u2561) dtb_u_u2562) dtb_u_u2563) dtb_u_u2564) dtb_u_u2571) dtb_u_u2572) dtb_u_u2577) else (((((((v_checkFileEntry_u_udirect dtb_u_u2560) dtb_u_u2561) dtb_u_u2563) dtb_u_u2564) dtb_u_u2571) dtb_u_u2572) dtb_u_u2577))) else (((v_withOpts_u_udirect dtb_u_u2572) ((v_dtPathErr dtb_u_u2561) dtb_u_u2571)) dtb_u_u2577)))))))

# 934 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkEmit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (path : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2580 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u2580 then (let dtb_u_u2588 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u2588 then ((((((((v_checkPkgDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) path) o) _u_ueffTok) else (((((((v_checkFileEntry_u_udirect nFs) nConsole) nEnv) nProcess) path) o) _u_ueffTok))) else (((v_withOpts_u_udirect o) ((v_dtPathErr nConsole) path)) _u_ueffTok))))

# 916 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : t_CliOpts) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__489, dtb__490) -> (if (dtb__489 = "--release") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__490) (v_markRelease mc2)) else (if (dtb__489 = "--explain") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__490) (v_markExplain mc2)) else (if (dtb__489 = "--fix") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__490) (v_markFix mc2)) else (if (dtb__489 = "--lib") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__490) ((v_markCheckScope Driver_dCompile.v_checkScopesLib) mc2)) else (if (dtb__489 = "--app") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__490) ((v_markCheckScope Driver_dCompile.v_checkScopesApp) mc2)) else (if (dtb__489 = "--tests") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__490) ((v_markCheckScope Driver_dCompile.v_checkScopesTests) mc2)) else (if (dtb__489 = "--all") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb__490) (v_markCheckAll mc2)) else (if ((B_dData_dString.v_startsWith "-") dtb__489) then ((v_withOpts mc2) (((v_removedFlag nConsole) mc0) dtb__489)) else (match dtb__490 with
  | B_dData_dList.C_List_Nil -> (((((((v_checkEmit nFs) nConsole) nClock) nEnv) nProcess) dtb__489) mc2)
  | _ -> ((v_withOpts mc2) ((v_usageErr nConsole) mc0))
)))))))))
  | B_dData_dList.C_List_Nil -> ((v_withOpts mc2) ((v_usageErr nConsole) mc0))
  | _ -> failwith "DT: impossible branch"
))
# 916 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : t_CliOpts) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2603, dtb_u_u2604) -> (if (dtb_u_u2603 = "--release") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2604) (v_markRelease mc2)) _u_ueffTok) else (if (dtb_u_u2603 = "--explain") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2604) (v_markExplain mc2)) _u_ueffTok) else (if (dtb_u_u2603 = "--fix") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2604) (v_markFix mc2)) _u_ueffTok) else (if (dtb_u_u2603 = "--lib") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2604) ((v_markCheckScope Driver_dCompile.v_checkScopesLib) mc2)) _u_ueffTok) else (if (dtb_u_u2603 = "--app") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2604) ((v_markCheckScope Driver_dCompile.v_checkScopesApp) mc2)) _u_ueffTok) else (if (dtb_u_u2603 = "--tests") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2604) ((v_markCheckScope Driver_dCompile.v_checkScopesTests) mc2)) _u_ueffTok) else (if (dtb_u_u2603 = "--all") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc0) dtb_u_u2604) (v_markCheckAll mc2)) _u_ueffTok) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2603) then (((v_withOpts_u_udirect mc2) (((v_removedFlag nConsole) mc0) dtb_u_u2603)) _u_ueffTok) else (match dtb_u_u2604 with
  | B_dData_dList.C_List_Nil -> ((((((((v_checkEmit_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u2603) mc2) _u_ueffTok)
  | _ -> (((v_withOpts_u_udirect mc2) ((v_usageErr nConsole) mc0)) _u_ueffTok)
)))))))))
  | B_dData_dList.C_List_Nil -> (((v_withOpts_u_udirect mc2) ((v_usageErr nConsole) mc0)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 600 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCliFor1 = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> (match args with
  | B_dData_dList.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | B_dData_dList.C_List__x58__x58_ (dtb__491, dtb__492) -> (if (dtb__491 = "compile") then ((((((((v_compileArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__492) o) else (if (dtb__491 = "check") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__492) o) else (if (dtb__491 = "build") then ((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__492) o) else (if (dtb__491 = "pack") then ((((((((v_buildArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__492) o) else (if (dtb__491 = "version") then ((v_withOpts o) ((v_printVersion nConsole) 0)) else (if (dtb__491 = "--version") then ((v_withOpts o) ((v_printVersion nConsole) 0)) else (if (dtb__491 = "seed") then ((v_withOpts o) ((((v_removedCommand nConsole) prog) "seed") "use pack --out OUT [DIR] or compile DIR OUT")) else (if (dtb__491 = "help") then ((v_withOpts o) ((v_helpFor nConsole) prog)) else (if ((B_dData_dString.v_startsWith "-") dtb__491) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__491)) else ((v_withOpts o) (((v_unknownCommand nConsole) prog) dtb__491)))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 600 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCliFor1_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (match args with
  | B_dData_dList.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2621, dtb_u_u2622) -> (if (dtb_u_u2621 = "compile") then (((((((((v_compileArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2622) o) _u_ueffTok) else (if (dtb_u_u2621 = "check") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2622) o) _u_ueffTok) else (if (dtb_u_u2621 = "build") then (((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2622) o) _u_ueffTok) else (if (dtb_u_u2621 = "pack") then (((((((((v_buildArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2622) o) _u_ueffTok) else (if (dtb_u_u2621 = "version") then (((v_withOpts_u_udirect o) ((v_printVersion nConsole) 0)) _u_ueffTok) else (if (dtb_u_u2621 = "--version") then (((v_withOpts_u_udirect o) ((v_printVersion nConsole) 0)) _u_ueffTok) else (if (dtb_u_u2621 = "seed") then (((v_withOpts_u_udirect o) ((((v_removedCommand nConsole) prog) "seed") "use pack --out OUT [DIR] or compile DIR OUT")) _u_ueffTok) else (if (dtb_u_u2621 = "help") then (((v_withOpts_u_udirect o) ((v_helpFor nConsole) prog)) _u_ueffTok) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2621) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2621)) _u_ueffTok) else (((v_withOpts_u_udirect o) (((v_unknownCommand nConsole) prog) dtb_u_u2621)) _u_ueffTok))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 535 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCliFor = (fun (dtb_u_u2623 : string) (dtb_u_u2624 : string) (dtb_u_u2625 : string) (dtb_u_u2626 : string) (dtb_u_u2627 : string) (dtb_u_u2628 : string) (dtb_u_u2636 : string) (dtb_u_u2637 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2642 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2645 = ((B_dEffect_dTty.v_ttyIsTty_u_udirect dtb_u_u2628) dtb_u_u2642) in (let dtb_u_u2646 = (v_stripDiagFormat dtb_u_u2637) in (let dtb_u_u2647 = (v_stripLang (B_dData_dTuple_dOps.v_firstOf dtb_u_u2646)) in (let dtb_u_u2648 = (v_stripMaxErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u2647)) in (let dtb_u_u2649 = (v_stripDenyWarnings (B_dData_dTuple_dOps.v_firstOf dtb_u_u2648)) in (let dtb_u_u2650 = (v_stripContinueOnError dtb_u_u2649) in (let dtb_u_u2651 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2647) in (let dtb_u_u2652 = (match (B_dData_dTuple_dOps.v_secondOf dtb_u_u2646) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2662) -> dtb_u_u2662
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u2651 = "en") then (if dtb_u_u2645 then "human" else "short") else "human")
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u2653 = { f_CliOpts_optDiagFormat = dtb_u_u2652; f_CliOpts_optDiagLang = dtb_u_u2651; f_CliOpts_optLangExplicit = (v_hasLangFlag dtb_u_u2637); f_CliOpts_optDenyWarnings = (v_hasDenyWarnings dtb_u_u2637); f_CliOpts_optShowWarnings = (if (v_hasDenyWarnings dtb_u_u2637) then true else (v_hasShowWarnings dtb_u_u2637)); f_CliOpts_optFormatExplicit = (v_hasFormatFlag dtb_u_u2637); f_CliOpts_optWarningsExplicit = (if (v_hasDenyWarnings dtb_u_u2637) then true else (v_hasShowWarnings dtb_u_u2637)); f_CliOpts_optDenyExplicit = (v_hasDenyWarnings dtb_u_u2637); f_CliOpts_optMaxErrors = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2648); f_CliOpts_optContinueOnError = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2650); f_CliOpts_optSarifItems = B_dData_dList.C_List_Nil; f_CliOpts_optRelease = false; f_CliOpts_optShowCascade = (v_hasShowCascade dtb_u_u2637); f_CliOpts_optWithSources = (v_hasWithSources dtb_u_u2637); f_CliOpts_optFailFast = (v_hasFailFast dtb_u_u2637); f_CliOpts_optTarget = "ocaml"; f_CliOpts_optWasmOpt = 3; f_CliOpts_optExplain = false; f_CliOpts_optFix = false; f_CliOpts_optCheckScopes = B_dData_dMaybe.C_Maybe_Nothing } in (if (v_anyHelp (B_dData_dTuple_dOps.v_firstOf dtb_u_u2650)) then (((v_helpFor_u_udirect dtb_u_u2624) dtb_u_u2636) dtb_u_u2642) else (let dtb_u_u2661 = ((((((((((v_runCompilerCliFor1_u_udirect dtb_u_u2623) dtb_u_u2624) dtb_u_u2625) dtb_u_u2626) dtb_u_u2627) dtb_u_u2628) dtb_u_u2636) (v_stripFailFast (v_stripWithSources (v_stripShowCascade (B_dData_dTuple_dOps.v_firstOf dtb_u_u2650))))) dtb_u_u2653) dtb_u_u2642) in ((((((v_flushSarif_u_udirect dtb_u_u2623) dtb_u_u2624) dtb_u_u2626) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2661)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2661)) dtb_u_u2642))))))))))))))))

# 535 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCliFor_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (prog : string) (args : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2645 = ((B_dEffect_dTty.v_ttyIsTty_u_udirect nTty) _u_ueffTok) in (let dtb_u_u2646 = (v_stripDiagFormat args) in (let dtb_u_u2647 = (v_stripLang (B_dData_dTuple_dOps.v_firstOf dtb_u_u2646)) in (let dtb_u_u2648 = (v_stripMaxErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u2647)) in (let dtb_u_u2649 = (v_stripDenyWarnings (B_dData_dTuple_dOps.v_firstOf dtb_u_u2648)) in (let dtb_u_u2650 = (v_stripContinueOnError dtb_u_u2649) in (let dtb_u_u2651 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2647) in (let dtb_u_u2652 = (match (B_dData_dTuple_dOps.v_secondOf dtb_u_u2646) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2662) -> dtb_u_u2662
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u2651 = "en") then (if dtb_u_u2645 then "human" else "short") else "human")
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u2653 = { f_CliOpts_optDiagFormat = dtb_u_u2652; f_CliOpts_optDiagLang = dtb_u_u2651; f_CliOpts_optLangExplicit = (v_hasLangFlag args); f_CliOpts_optDenyWarnings = (v_hasDenyWarnings args); f_CliOpts_optShowWarnings = (if (v_hasDenyWarnings args) then true else (v_hasShowWarnings args)); f_CliOpts_optFormatExplicit = (v_hasFormatFlag args); f_CliOpts_optWarningsExplicit = (if (v_hasDenyWarnings args) then true else (v_hasShowWarnings args)); f_CliOpts_optDenyExplicit = (v_hasDenyWarnings args); f_CliOpts_optMaxErrors = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2648); f_CliOpts_optContinueOnError = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2650); f_CliOpts_optSarifItems = B_dData_dList.C_List_Nil; f_CliOpts_optRelease = false; f_CliOpts_optShowCascade = (v_hasShowCascade args); f_CliOpts_optWithSources = (v_hasWithSources args); f_CliOpts_optFailFast = (v_hasFailFast args); f_CliOpts_optTarget = "ocaml"; f_CliOpts_optWasmOpt = 3; f_CliOpts_optExplain = false; f_CliOpts_optFix = false; f_CliOpts_optCheckScopes = B_dData_dMaybe.C_Maybe_Nothing } in (if (v_anyHelp (B_dData_dTuple_dOps.v_firstOf dtb_u_u2650)) then (((v_helpFor_u_udirect nConsole) prog) _u_ueffTok) else (let dtb_u_u2661 = ((((((((((v_runCompilerCliFor1_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nTty) prog) (v_stripFailFast (v_stripWithSources (v_stripShowCascade (B_dData_dTuple_dOps.v_firstOf dtb_u_u2650))))) dtb_u_u2653) _u_ueffTok) in ((((((v_flushSarif_u_udirect nFs) nConsole) nEnv) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2661)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2661)) _u_ueffTok)))))))))))))

# 71 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCli = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (args : string B_dData_dList.t_List) -> ((((((((v_runCompilerCliFor nFs) nConsole) nClock) nEnv) nProcess) nTty) "vuna") args))

# 71 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCli_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nTty : string) (args : string B_dData_dList.t_List) _u_ueffTok -> (((((((((v_runCompilerCliFor_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nTty) "vuna") args) _u_ueffTok))

# 75 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optDiagFormat = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__498; f_CliOpts_optDiagLang = dtb__499; f_CliOpts_optLangExplicit = dtb__500; f_CliOpts_optDenyWarnings = dtb__501; f_CliOpts_optShowWarnings = dtb__502; f_CliOpts_optFormatExplicit = dtb__503; f_CliOpts_optWarningsExplicit = dtb__504; f_CliOpts_optDenyExplicit = dtb__505; f_CliOpts_optMaxErrors = dtb__506; f_CliOpts_optContinueOnError = dtb__507; f_CliOpts_optSarifItems = dtb__508; f_CliOpts_optRelease = dtb__509; f_CliOpts_optShowCascade = dtb__510; f_CliOpts_optWithSources = dtb__511; f_CliOpts_optFailFast = dtb__512; f_CliOpts_optTarget = dtb__513; f_CliOpts_optWasmOpt = dtb__514; f_CliOpts_optExplain = dtb__515; f_CliOpts_optFix = dtb__516; f_CliOpts_optCheckScopes = dtb__517 } -> dtb__498
  | _ -> failwith "DT: impossible branch"
))

# 76 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optDiagLang = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__518; f_CliOpts_optDiagLang = dtb__519; f_CliOpts_optLangExplicit = dtb__520; f_CliOpts_optDenyWarnings = dtb__521; f_CliOpts_optShowWarnings = dtb__522; f_CliOpts_optFormatExplicit = dtb__523; f_CliOpts_optWarningsExplicit = dtb__524; f_CliOpts_optDenyExplicit = dtb__525; f_CliOpts_optMaxErrors = dtb__526; f_CliOpts_optContinueOnError = dtb__527; f_CliOpts_optSarifItems = dtb__528; f_CliOpts_optRelease = dtb__529; f_CliOpts_optShowCascade = dtb__530; f_CliOpts_optWithSources = dtb__531; f_CliOpts_optFailFast = dtb__532; f_CliOpts_optTarget = dtb__533; f_CliOpts_optWasmOpt = dtb__534; f_CliOpts_optExplain = dtb__535; f_CliOpts_optFix = dtb__536; f_CliOpts_optCheckScopes = dtb__537 } -> dtb__519
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optLangExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__538; f_CliOpts_optDiagLang = dtb__539; f_CliOpts_optLangExplicit = dtb__540; f_CliOpts_optDenyWarnings = dtb__541; f_CliOpts_optShowWarnings = dtb__542; f_CliOpts_optFormatExplicit = dtb__543; f_CliOpts_optWarningsExplicit = dtb__544; f_CliOpts_optDenyExplicit = dtb__545; f_CliOpts_optMaxErrors = dtb__546; f_CliOpts_optContinueOnError = dtb__547; f_CliOpts_optSarifItems = dtb__548; f_CliOpts_optRelease = dtb__549; f_CliOpts_optShowCascade = dtb__550; f_CliOpts_optWithSources = dtb__551; f_CliOpts_optFailFast = dtb__552; f_CliOpts_optTarget = dtb__553; f_CliOpts_optWasmOpt = dtb__554; f_CliOpts_optExplain = dtb__555; f_CliOpts_optFix = dtb__556; f_CliOpts_optCheckScopes = dtb__557 } -> dtb__540
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optDenyWarnings = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__558; f_CliOpts_optDiagLang = dtb__559; f_CliOpts_optLangExplicit = dtb__560; f_CliOpts_optDenyWarnings = dtb__561; f_CliOpts_optShowWarnings = dtb__562; f_CliOpts_optFormatExplicit = dtb__563; f_CliOpts_optWarningsExplicit = dtb__564; f_CliOpts_optDenyExplicit = dtb__565; f_CliOpts_optMaxErrors = dtb__566; f_CliOpts_optContinueOnError = dtb__567; f_CliOpts_optSarifItems = dtb__568; f_CliOpts_optRelease = dtb__569; f_CliOpts_optShowCascade = dtb__570; f_CliOpts_optWithSources = dtb__571; f_CliOpts_optFailFast = dtb__572; f_CliOpts_optTarget = dtb__573; f_CliOpts_optWasmOpt = dtb__574; f_CliOpts_optExplain = dtb__575; f_CliOpts_optFix = dtb__576; f_CliOpts_optCheckScopes = dtb__577 } -> dtb__561
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optShowWarnings = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__578; f_CliOpts_optDiagLang = dtb__579; f_CliOpts_optLangExplicit = dtb__580; f_CliOpts_optDenyWarnings = dtb__581; f_CliOpts_optShowWarnings = dtb__582; f_CliOpts_optFormatExplicit = dtb__583; f_CliOpts_optWarningsExplicit = dtb__584; f_CliOpts_optDenyExplicit = dtb__585; f_CliOpts_optMaxErrors = dtb__586; f_CliOpts_optContinueOnError = dtb__587; f_CliOpts_optSarifItems = dtb__588; f_CliOpts_optRelease = dtb__589; f_CliOpts_optShowCascade = dtb__590; f_CliOpts_optWithSources = dtb__591; f_CliOpts_optFailFast = dtb__592; f_CliOpts_optTarget = dtb__593; f_CliOpts_optWasmOpt = dtb__594; f_CliOpts_optExplain = dtb__595; f_CliOpts_optFix = dtb__596; f_CliOpts_optCheckScopes = dtb__597 } -> dtb__582
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optFormatExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__598; f_CliOpts_optDiagLang = dtb__599; f_CliOpts_optLangExplicit = dtb__600; f_CliOpts_optDenyWarnings = dtb__601; f_CliOpts_optShowWarnings = dtb__602; f_CliOpts_optFormatExplicit = dtb__603; f_CliOpts_optWarningsExplicit = dtb__604; f_CliOpts_optDenyExplicit = dtb__605; f_CliOpts_optMaxErrors = dtb__606; f_CliOpts_optContinueOnError = dtb__607; f_CliOpts_optSarifItems = dtb__608; f_CliOpts_optRelease = dtb__609; f_CliOpts_optShowCascade = dtb__610; f_CliOpts_optWithSources = dtb__611; f_CliOpts_optFailFast = dtb__612; f_CliOpts_optTarget = dtb__613; f_CliOpts_optWasmOpt = dtb__614; f_CliOpts_optExplain = dtb__615; f_CliOpts_optFix = dtb__616; f_CliOpts_optCheckScopes = dtb__617 } -> dtb__603
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optWarningsExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__618; f_CliOpts_optDiagLang = dtb__619; f_CliOpts_optLangExplicit = dtb__620; f_CliOpts_optDenyWarnings = dtb__621; f_CliOpts_optShowWarnings = dtb__622; f_CliOpts_optFormatExplicit = dtb__623; f_CliOpts_optWarningsExplicit = dtb__624; f_CliOpts_optDenyExplicit = dtb__625; f_CliOpts_optMaxErrors = dtb__626; f_CliOpts_optContinueOnError = dtb__627; f_CliOpts_optSarifItems = dtb__628; f_CliOpts_optRelease = dtb__629; f_CliOpts_optShowCascade = dtb__630; f_CliOpts_optWithSources = dtb__631; f_CliOpts_optFailFast = dtb__632; f_CliOpts_optTarget = dtb__633; f_CliOpts_optWasmOpt = dtb__634; f_CliOpts_optExplain = dtb__635; f_CliOpts_optFix = dtb__636; f_CliOpts_optCheckScopes = dtb__637 } -> dtb__624
  | _ -> failwith "DT: impossible branch"
))

# 82 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optDenyExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__638; f_CliOpts_optDiagLang = dtb__639; f_CliOpts_optLangExplicit = dtb__640; f_CliOpts_optDenyWarnings = dtb__641; f_CliOpts_optShowWarnings = dtb__642; f_CliOpts_optFormatExplicit = dtb__643; f_CliOpts_optWarningsExplicit = dtb__644; f_CliOpts_optDenyExplicit = dtb__645; f_CliOpts_optMaxErrors = dtb__646; f_CliOpts_optContinueOnError = dtb__647; f_CliOpts_optSarifItems = dtb__648; f_CliOpts_optRelease = dtb__649; f_CliOpts_optShowCascade = dtb__650; f_CliOpts_optWithSources = dtb__651; f_CliOpts_optFailFast = dtb__652; f_CliOpts_optTarget = dtb__653; f_CliOpts_optWasmOpt = dtb__654; f_CliOpts_optExplain = dtb__655; f_CliOpts_optFix = dtb__656; f_CliOpts_optCheckScopes = dtb__657 } -> dtb__645
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optMaxErrors = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__658; f_CliOpts_optDiagLang = dtb__659; f_CliOpts_optLangExplicit = dtb__660; f_CliOpts_optDenyWarnings = dtb__661; f_CliOpts_optShowWarnings = dtb__662; f_CliOpts_optFormatExplicit = dtb__663; f_CliOpts_optWarningsExplicit = dtb__664; f_CliOpts_optDenyExplicit = dtb__665; f_CliOpts_optMaxErrors = dtb__666; f_CliOpts_optContinueOnError = dtb__667; f_CliOpts_optSarifItems = dtb__668; f_CliOpts_optRelease = dtb__669; f_CliOpts_optShowCascade = dtb__670; f_CliOpts_optWithSources = dtb__671; f_CliOpts_optFailFast = dtb__672; f_CliOpts_optTarget = dtb__673; f_CliOpts_optWasmOpt = dtb__674; f_CliOpts_optExplain = dtb__675; f_CliOpts_optFix = dtb__676; f_CliOpts_optCheckScopes = dtb__677 } -> dtb__666
  | _ -> failwith "DT: impossible branch"
))

# 84 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optContinueOnError = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__678; f_CliOpts_optDiagLang = dtb__679; f_CliOpts_optLangExplicit = dtb__680; f_CliOpts_optDenyWarnings = dtb__681; f_CliOpts_optShowWarnings = dtb__682; f_CliOpts_optFormatExplicit = dtb__683; f_CliOpts_optWarningsExplicit = dtb__684; f_CliOpts_optDenyExplicit = dtb__685; f_CliOpts_optMaxErrors = dtb__686; f_CliOpts_optContinueOnError = dtb__687; f_CliOpts_optSarifItems = dtb__688; f_CliOpts_optRelease = dtb__689; f_CliOpts_optShowCascade = dtb__690; f_CliOpts_optWithSources = dtb__691; f_CliOpts_optFailFast = dtb__692; f_CliOpts_optTarget = dtb__693; f_CliOpts_optWasmOpt = dtb__694; f_CliOpts_optExplain = dtb__695; f_CliOpts_optFix = dtb__696; f_CliOpts_optCheckScopes = dtb__697 } -> dtb__687
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optSarifItems = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__698; f_CliOpts_optDiagLang = dtb__699; f_CliOpts_optLangExplicit = dtb__700; f_CliOpts_optDenyWarnings = dtb__701; f_CliOpts_optShowWarnings = dtb__702; f_CliOpts_optFormatExplicit = dtb__703; f_CliOpts_optWarningsExplicit = dtb__704; f_CliOpts_optDenyExplicit = dtb__705; f_CliOpts_optMaxErrors = dtb__706; f_CliOpts_optContinueOnError = dtb__707; f_CliOpts_optSarifItems = dtb__708; f_CliOpts_optRelease = dtb__709; f_CliOpts_optShowCascade = dtb__710; f_CliOpts_optWithSources = dtb__711; f_CliOpts_optFailFast = dtb__712; f_CliOpts_optTarget = dtb__713; f_CliOpts_optWasmOpt = dtb__714; f_CliOpts_optExplain = dtb__715; f_CliOpts_optFix = dtb__716; f_CliOpts_optCheckScopes = dtb__717 } -> dtb__708
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optRelease = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__718; f_CliOpts_optDiagLang = dtb__719; f_CliOpts_optLangExplicit = dtb__720; f_CliOpts_optDenyWarnings = dtb__721; f_CliOpts_optShowWarnings = dtb__722; f_CliOpts_optFormatExplicit = dtb__723; f_CliOpts_optWarningsExplicit = dtb__724; f_CliOpts_optDenyExplicit = dtb__725; f_CliOpts_optMaxErrors = dtb__726; f_CliOpts_optContinueOnError = dtb__727; f_CliOpts_optSarifItems = dtb__728; f_CliOpts_optRelease = dtb__729; f_CliOpts_optShowCascade = dtb__730; f_CliOpts_optWithSources = dtb__731; f_CliOpts_optFailFast = dtb__732; f_CliOpts_optTarget = dtb__733; f_CliOpts_optWasmOpt = dtb__734; f_CliOpts_optExplain = dtb__735; f_CliOpts_optFix = dtb__736; f_CliOpts_optCheckScopes = dtb__737 } -> dtb__729
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optShowCascade = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__738; f_CliOpts_optDiagLang = dtb__739; f_CliOpts_optLangExplicit = dtb__740; f_CliOpts_optDenyWarnings = dtb__741; f_CliOpts_optShowWarnings = dtb__742; f_CliOpts_optFormatExplicit = dtb__743; f_CliOpts_optWarningsExplicit = dtb__744; f_CliOpts_optDenyExplicit = dtb__745; f_CliOpts_optMaxErrors = dtb__746; f_CliOpts_optContinueOnError = dtb__747; f_CliOpts_optSarifItems = dtb__748; f_CliOpts_optRelease = dtb__749; f_CliOpts_optShowCascade = dtb__750; f_CliOpts_optWithSources = dtb__751; f_CliOpts_optFailFast = dtb__752; f_CliOpts_optTarget = dtb__753; f_CliOpts_optWasmOpt = dtb__754; f_CliOpts_optExplain = dtb__755; f_CliOpts_optFix = dtb__756; f_CliOpts_optCheckScopes = dtb__757 } -> dtb__750
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optWithSources = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__758; f_CliOpts_optDiagLang = dtb__759; f_CliOpts_optLangExplicit = dtb__760; f_CliOpts_optDenyWarnings = dtb__761; f_CliOpts_optShowWarnings = dtb__762; f_CliOpts_optFormatExplicit = dtb__763; f_CliOpts_optWarningsExplicit = dtb__764; f_CliOpts_optDenyExplicit = dtb__765; f_CliOpts_optMaxErrors = dtb__766; f_CliOpts_optContinueOnError = dtb__767; f_CliOpts_optSarifItems = dtb__768; f_CliOpts_optRelease = dtb__769; f_CliOpts_optShowCascade = dtb__770; f_CliOpts_optWithSources = dtb__771; f_CliOpts_optFailFast = dtb__772; f_CliOpts_optTarget = dtb__773; f_CliOpts_optWasmOpt = dtb__774; f_CliOpts_optExplain = dtb__775; f_CliOpts_optFix = dtb__776; f_CliOpts_optCheckScopes = dtb__777 } -> dtb__771
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optFailFast = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__778; f_CliOpts_optDiagLang = dtb__779; f_CliOpts_optLangExplicit = dtb__780; f_CliOpts_optDenyWarnings = dtb__781; f_CliOpts_optShowWarnings = dtb__782; f_CliOpts_optFormatExplicit = dtb__783; f_CliOpts_optWarningsExplicit = dtb__784; f_CliOpts_optDenyExplicit = dtb__785; f_CliOpts_optMaxErrors = dtb__786; f_CliOpts_optContinueOnError = dtb__787; f_CliOpts_optSarifItems = dtb__788; f_CliOpts_optRelease = dtb__789; f_CliOpts_optShowCascade = dtb__790; f_CliOpts_optWithSources = dtb__791; f_CliOpts_optFailFast = dtb__792; f_CliOpts_optTarget = dtb__793; f_CliOpts_optWasmOpt = dtb__794; f_CliOpts_optExplain = dtb__795; f_CliOpts_optFix = dtb__796; f_CliOpts_optCheckScopes = dtb__797 } -> dtb__792
  | _ -> failwith "DT: impossible branch"
))

# 90 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optTarget = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__798; f_CliOpts_optDiagLang = dtb__799; f_CliOpts_optLangExplicit = dtb__800; f_CliOpts_optDenyWarnings = dtb__801; f_CliOpts_optShowWarnings = dtb__802; f_CliOpts_optFormatExplicit = dtb__803; f_CliOpts_optWarningsExplicit = dtb__804; f_CliOpts_optDenyExplicit = dtb__805; f_CliOpts_optMaxErrors = dtb__806; f_CliOpts_optContinueOnError = dtb__807; f_CliOpts_optSarifItems = dtb__808; f_CliOpts_optRelease = dtb__809; f_CliOpts_optShowCascade = dtb__810; f_CliOpts_optWithSources = dtb__811; f_CliOpts_optFailFast = dtb__812; f_CliOpts_optTarget = dtb__813; f_CliOpts_optWasmOpt = dtb__814; f_CliOpts_optExplain = dtb__815; f_CliOpts_optFix = dtb__816; f_CliOpts_optCheckScopes = dtb__817 } -> dtb__813
  | _ -> failwith "DT: impossible branch"
))

# 91 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optWasmOpt = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__818; f_CliOpts_optDiagLang = dtb__819; f_CliOpts_optLangExplicit = dtb__820; f_CliOpts_optDenyWarnings = dtb__821; f_CliOpts_optShowWarnings = dtb__822; f_CliOpts_optFormatExplicit = dtb__823; f_CliOpts_optWarningsExplicit = dtb__824; f_CliOpts_optDenyExplicit = dtb__825; f_CliOpts_optMaxErrors = dtb__826; f_CliOpts_optContinueOnError = dtb__827; f_CliOpts_optSarifItems = dtb__828; f_CliOpts_optRelease = dtb__829; f_CliOpts_optShowCascade = dtb__830; f_CliOpts_optWithSources = dtb__831; f_CliOpts_optFailFast = dtb__832; f_CliOpts_optTarget = dtb__833; f_CliOpts_optWasmOpt = dtb__834; f_CliOpts_optExplain = dtb__835; f_CliOpts_optFix = dtb__836; f_CliOpts_optCheckScopes = dtb__837 } -> dtb__834
  | _ -> failwith "DT: impossible branch"
))

# 92 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optExplain = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__838; f_CliOpts_optDiagLang = dtb__839; f_CliOpts_optLangExplicit = dtb__840; f_CliOpts_optDenyWarnings = dtb__841; f_CliOpts_optShowWarnings = dtb__842; f_CliOpts_optFormatExplicit = dtb__843; f_CliOpts_optWarningsExplicit = dtb__844; f_CliOpts_optDenyExplicit = dtb__845; f_CliOpts_optMaxErrors = dtb__846; f_CliOpts_optContinueOnError = dtb__847; f_CliOpts_optSarifItems = dtb__848; f_CliOpts_optRelease = dtb__849; f_CliOpts_optShowCascade = dtb__850; f_CliOpts_optWithSources = dtb__851; f_CliOpts_optFailFast = dtb__852; f_CliOpts_optTarget = dtb__853; f_CliOpts_optWasmOpt = dtb__854; f_CliOpts_optExplain = dtb__855; f_CliOpts_optFix = dtb__856; f_CliOpts_optCheckScopes = dtb__857 } -> dtb__855
  | _ -> failwith "DT: impossible branch"
))

# 94 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optFix = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__858; f_CliOpts_optDiagLang = dtb__859; f_CliOpts_optLangExplicit = dtb__860; f_CliOpts_optDenyWarnings = dtb__861; f_CliOpts_optShowWarnings = dtb__862; f_CliOpts_optFormatExplicit = dtb__863; f_CliOpts_optWarningsExplicit = dtb__864; f_CliOpts_optDenyExplicit = dtb__865; f_CliOpts_optMaxErrors = dtb__866; f_CliOpts_optContinueOnError = dtb__867; f_CliOpts_optSarifItems = dtb__868; f_CliOpts_optRelease = dtb__869; f_CliOpts_optShowCascade = dtb__870; f_CliOpts_optWithSources = dtb__871; f_CliOpts_optFailFast = dtb__872; f_CliOpts_optTarget = dtb__873; f_CliOpts_optWasmOpt = dtb__874; f_CliOpts_optExplain = dtb__875; f_CliOpts_optFix = dtb__876; f_CliOpts_optCheckScopes = dtb__877 } -> dtb__876
  | _ -> failwith "DT: impossible branch"
))

# 96 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optCheckScopes = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__878; f_CliOpts_optDiagLang = dtb__879; f_CliOpts_optLangExplicit = dtb__880; f_CliOpts_optDenyWarnings = dtb__881; f_CliOpts_optShowWarnings = dtb__882; f_CliOpts_optFormatExplicit = dtb__883; f_CliOpts_optWarningsExplicit = dtb__884; f_CliOpts_optDenyExplicit = dtb__885; f_CliOpts_optMaxErrors = dtb__886; f_CliOpts_optContinueOnError = dtb__887; f_CliOpts_optSarifItems = dtb__888; f_CliOpts_optRelease = dtb__889; f_CliOpts_optShowCascade = dtb__890; f_CliOpts_optWithSources = dtb__891; f_CliOpts_optFailFast = dtb__892; f_CliOpts_optTarget = dtb__893; f_CliOpts_optWasmOpt = dtb__894; f_CliOpts_optExplain = dtb__895; f_CliOpts_optFix = dtb__896; f_CliOpts_optCheckScopes = dtb__897 } -> dtb__897
  | _ -> failwith "DT: impossible branch"
))

# 1167 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_reStart = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__898; f_RangeEdit_reEnd = dtb__899; f_RangeEdit_reText = dtb__900 } -> dtb__898
  | _ -> failwith "DT: impossible branch"
))

# 1168 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_reEnd = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__901; f_RangeEdit_reEnd = dtb__902; f_RangeEdit_reText = dtb__903 } -> dtb__902
  | _ -> failwith "DT: impossible branch"
))

# 1169 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_reText = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__904; f_RangeEdit_reEnd = dtb__905; f_RangeEdit_reText = dtb__906 } -> dtb__906
  | _ -> failwith "DT: impossible branch"
))

# 1282 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_pfPath = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__907; f_PreparedFix_pfText = dtb__908; f_PreparedFix_pfCount = dtb__909 } -> dtb__907
  | _ -> failwith "DT: impossible branch"
))

# 1283 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_pfText = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__910; f_PreparedFix_pfText = dtb__911; f_PreparedFix_pfCount = dtb__912 } -> dtb__911
  | _ -> failwith "DT: impossible branch"
))

# 1284 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_pfCount = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__913; f_PreparedFix_pfText = dtb__914; f_PreparedFix_pfCount = dtb__915 } -> dtb__915
  | _ -> failwith "DT: impossible branch"
))
