open Vuna_runtime
type t_CliOpts = { f_CliOpts_optDiagFormat : string; f_CliOpts_optDiagLang : string; f_CliOpts_optLangExplicit : bool; f_CliOpts_optDenyWarnings : bool; f_CliOpts_optShowWarnings : bool; f_CliOpts_optFormatExplicit : bool; f_CliOpts_optWarningsExplicit : bool; f_CliOpts_optDenyExplicit : bool; f_CliOpts_optMaxErrors : int; f_CliOpts_optContinueOnError : bool; f_CliOpts_optSarifItems : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List; f_CliOpts_optRelease : bool; f_CliOpts_optShowCascade : bool; f_CliOpts_optWithSources : bool; f_CliOpts_optFailFast : bool; f_CliOpts_optTarget : string; f_CliOpts_optWasmOpt : int; f_CliOpts_optExplain : bool; f_CliOpts_optFix : bool; f_CliOpts_optCheckScopes : Driver_dCompile.t_CheckScopes B_dData_dMaybe.t_Maybe }
and t_RangeEdit = { f_RangeEdit_reStart : int; f_RangeEdit_reEnd : int; f_RangeEdit_reText : string }
and t_PreparedFix = { f_PreparedFix_pfPath : string; f_PreparedFix_pfText : string; f_PreparedFix_pfCount : int }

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
let v_diagExitFor = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (if (d).Base_dDiagnostic.f_Diagnostic_diagInternal then 70 else (match (d).Base_dDiagnostic.f_Diagnostic_diagSeverity with
  | Base_dDiagnostic.C_Severity_SevError -> 1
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
let[@tail_mod_cons] rec v_takeDiagsGo = (fun (mc0 : int) (mc1 : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__9, dtb__10) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (dtb__9, ((v_takeDiagsGo (mc0 - 1)) dtb__10))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 290 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_takeDiags = (fun (n : int) (ds : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) -> (if (n <= 0) then ds else ((v_takeDiagsGo n) ds)))

# 311 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isErrorDiag = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagSeverity with
  | Base_dDiagnostic.C_Severity_SevError -> true
  | _ -> false
))

# 303 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_takeErrorDiagsGo = (fun (mc0 : int) (mc1 : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__11, dtb__12) -> (if (v_isErrorDiag dtb__11) then (if (mc0 <= 0) then ((v_takeErrorDiagsGo 0) dtb__12) else (B_dData_dList.C_List__x58__x58_ (dtb__11, ((v_takeErrorDiagsGo (mc0 - 1)) dtb__12)))) else (B_dData_dList.C_List__x58__x58_ (dtb__11, ((v_takeErrorDiagsGo mc0) dtb__12))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 299 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_takeErrorDiags = (fun (n : int) (ds : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) -> (if (n <= 0) then ds else ((v_takeErrorDiagsGo n) ds)))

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
let rec v_labelFiles = (fun (mc0 : Base_dDiagnostic.t_Label B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__31, dtb__32) -> ((v_labelFiles dtb__32) (match (dtb__31).Base_dDiagnostic.f_Label_labelSpan with
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | B_dData_dMaybe.C_Maybe_Just (dtb__33) -> (if (if ((dtb__33).Base_dLoc.f_Span_spanFile = "") then true else ((v_memStr (dtb__33).Base_dLoc.f_Span_spanFile) mc1)) then mc1 else (B_dData_dList.C_List__x58__x58_ ((dtb__33).Base_dLoc.f_Span_spanFile, mc1)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 360 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_collectLabelFiles = (fun (mc0 : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__34, dtb__35) -> ((v_collectLabelFiles dtb__35) ((v_labelFiles (dtb__34).Base_dDiagnostic.f_Diagnostic_diagLabels) mc1))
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
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u147) -> (match (dtb_u_u147).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u148) -> dtb_u_u148
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u149) -> ""
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u145 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u122; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u143 } in dtb_u_u145))) else (if (if (dtb_u_u122 = "/") then true else (dtb_u_u122 = ".")) then (let dtb_u_u151 = { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = "" } in dtb_u_u151) else ((((v_findPkgRootGo_u_udirect dtb_u_u118) (dtb_u_u121 - 1)) (v_dirOf dtb_u_u122)) dtb_u_u131))))))))))
# 426 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_findPkgRootGo_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u124 = { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = "" } in dtb_u_u124) else (let dtb_u_u126 = (if (dir = "/") then "/vuna.toml" else (dir ^ "/vuna.toml")) in (let dtb_u_u134 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u126) _u_ueffTok) in (if dtb_u_u134 then (let dtb_u_u142 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u126) _u_ueffTok) in (let dtb_u_u143 = (match ((Frontend_dManifest.v_parseManifest dtb_u_u126) dtb_u_u142) with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u147) -> (match (dtb_u_u147).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u148) -> dtb_u_u148
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u149) -> ""
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u145 = { B_dData_dTuple.f_Tuple2_t2_u0 = dir; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u143 } in dtb_u_u145))) else (if (if (dir = "/") then true else (dir = ".")) then (let dtb_u_u151 = { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = "" } in dtb_u_u151) else ((((v_findPkgRootGo_u_udirect nFs) (fuel - 1)) (v_dirOf dir)) _u_ueffTok)))))))

# 449 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_sourceRefEff = (fun (dtb_u_u153 : string) (dtb_u_u154 : string) (dtb_u_u158 : string) -> (Obj.repr ((fun (dtb_u_u163 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u166 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u154) dtb_u_u158) dtb_u_u163) in (let dtb_u_u174 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u153) dtb_u_u166) dtb_u_u163) in (let dtb_u_u180 = Obj.obj ((if dtb_u_u174 then (Obj.repr ((fun (dtb_u_u186 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u189 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u153) dtb_u_u166) dtb_u_u186) in (let dtb_u_u191 = (string_of_int (Loader_dCompilerId.v_textHashOf dtb_u_u189)) in dtb_u_u191))))) else (let dtb_u_u194 = "" in (Obj.repr ((fun (dtb_u_u195 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u194)))))) in (let dtb_u_u196 = (dtb_u_u180 dtb_u_u163) in (let dtb_u_u204 = ((((v_findPkgRootGo_u_udirect dtb_u_u153) 12) (v_dirOf dtb_u_u166)) dtb_u_u163) in (let dtb_u_u205 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u204) in (let dtb_u_u206 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u204) in (let dtb_u_u207 = (if (dtb_u_u205 = "") then dtb_u_u158 else ((v_stripPathPrefix dtb_u_u205) dtb_u_u166)) in (let dtb_u_u209 = { Base_dDiagnostic_dRender.f_SourceRef_srcFile = dtb_u_u158; Base_dDiagnostic_dRender.f_SourceRef_srcDigest = dtb_u_u196; Base_dDiagnostic_dRender.f_SourceRef_srcPackage = dtb_u_u206; Base_dDiagnostic_dRender.f_SourceRef_srcModule = (v_moduleOfRel dtb_u_u207); Base_dDiagnostic_dRender.f_SourceRef_srcRelPath = dtb_u_u207 } in dtb_u_u209)))))))))))))

# 449 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_sourceRefEff_u_udirect = (fun (nFs : string) (nEnv : string) (file : string) _u_ueffTok -> (let dtb_u_u166 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) file) _u_ueffTok) in (let dtb_u_u174 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u166) _u_ueffTok) in (let dtb_u_u180 = Obj.obj ((if dtb_u_u174 then (Obj.repr ((fun (dtb_u_u186 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u189 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u166) dtb_u_u186) in (let dtb_u_u191 = (string_of_int (Loader_dCompilerId.v_textHashOf dtb_u_u189)) in dtb_u_u191))))) else (let dtb_u_u194 = "" in (Obj.repr ((fun (dtb_u_u195 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u194)))))) in (let dtb_u_u196 = (dtb_u_u180 _u_ueffTok) in (let dtb_u_u204 = ((((v_findPkgRootGo_u_udirect nFs) 12) (v_dirOf dtb_u_u166)) _u_ueffTok) in (let dtb_u_u205 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u204) in (let dtb_u_u206 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u204) in (let dtb_u_u207 = (if (dtb_u_u205 = "") then file else ((v_stripPathPrefix dtb_u_u205) dtb_u_u166)) in (let dtb_u_u209 = { Base_dDiagnostic_dRender.f_SourceRef_srcFile = file; Base_dDiagnostic_dRender.f_SourceRef_srcDigest = dtb_u_u196; Base_dDiagnostic_dRender.f_SourceRef_srcPackage = dtb_u_u206; Base_dDiagnostic_dRender.f_SourceRef_srcModule = (v_moduleOfRel dtb_u_u207); Base_dDiagnostic_dRender.f_SourceRef_srcRelPath = dtb_u_u207 } in dtb_u_u209))))))))))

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
let v_flushSarif = (fun (dtb_u_u241 : string) (dtb_u_u242 : string) (dtb_u_u243 : string) (dtb_u_u248 : int) (dtb_u_u249 : t_CliOpts) -> (let dtb_u_u250 = ((v_takeErrorDiags (dtb_u_u249).f_CliOpts_optMaxErrors) (dtb_u_u249).f_CliOpts_optSarifItems) in (if ((dtb_u_u249).f_CliOpts_optDiagFormat = "sarif") then (Obj.repr ((fun (dtb_u_u255 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u258 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u242) ((Base_dDiagnostic_dRender.v_renderSarif dtb_u_u250) ^ "\n")) dtb_u_u255) in (let dtb_u_u260 = dtb_u_u248 in dtb_u_u260))))) else (if ((dtb_u_u249).f_CliOpts_optDiagFormat = "json") then (if (dtb_u_u249).f_CliOpts_optWithSources then (Obj.repr ((fun (dtb_u_u266 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u269 = ((((v_sourcePairsEff_u_udirect dtb_u_u241) dtb_u_u243) (B_dData_dList.v_reverse ((v_collectLabelFiles dtb_u_u250) B_dData_dList.C_List_Nil))) dtb_u_u266) in (let dtb_u_u277 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u242) ((((Base_dDiagnostic_dRender.v_renderJsonListWithSources (dtb_u_u249).f_CliOpts_optDiagLang) dtb_u_u250) dtb_u_u269) ^ "\n")) dtb_u_u266) in (let dtb_u_u279 = dtb_u_u248 in dtb_u_u279)))))) else (Obj.repr ((fun (dtb_u_u285 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u288 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u242) (((Base_dDiagnostic_dRender.v_renderJsonList (dtb_u_u249).f_CliOpts_optDiagLang) dtb_u_u250) ^ "\n")) dtb_u_u285) in (let dtb_u_u290 = dtb_u_u248 in dtb_u_u290)))))) else (let dtb_u_u293 = dtb_u_u248 in (Obj.repr ((fun (dtb_u_u294 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u293))))))))

# 196 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_flushSarif_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (code : int) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u250 = ((v_takeErrorDiags (o).f_CliOpts_optMaxErrors) (o).f_CliOpts_optSarifItems) in (if ((o).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u258 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) ((Base_dDiagnostic_dRender.v_renderSarif dtb_u_u250) ^ "\n")) _u_ueffTok) in (let dtb_u_u260 = code in dtb_u_u260)) else (if ((o).f_CliOpts_optDiagFormat = "json") then (if (o).f_CliOpts_optWithSources then (let dtb_u_u269 = ((((v_sourcePairsEff_u_udirect nFs) nEnv) (B_dData_dList.v_reverse ((v_collectLabelFiles dtb_u_u250) B_dData_dList.C_List_Nil))) _u_ueffTok) in (let dtb_u_u277 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) ((((Base_dDiagnostic_dRender.v_renderJsonListWithSources (o).f_CliOpts_optDiagLang) dtb_u_u250) dtb_u_u269) ^ "\n")) _u_ueffTok) in (let dtb_u_u279 = code in dtb_u_u279))) else (let dtb_u_u288 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (((Base_dDiagnostic_dRender.v_renderJsonList (o).f_CliOpts_optDiagLang) dtb_u_u250) ^ "\n")) _u_ueffTok) in (let dtb_u_u290 = code in dtb_u_u290))) else (let dtb_u_u293 = code in dtb_u_u293)))))

# 476 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isCascadeDiag = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagOrigin with
  | Base_dDiagnostic.C_Origin_OriginCascade (dtb__71) -> true
  | Base_dDiagnostic.C_Origin_OriginDirect -> false
  | _ -> failwith "DT: impossible branch"
))

# 483 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isTextDiagFormat = (fun (f : string) -> (if (f = "short") then true else (f = "human")))

# 486 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_visibleDiags = (fun (o : t_CliOpts) (ds : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) -> (if (if (o).f_CliOpts_optShowCascade then true else (B_dData_dBool.v_not (v_isTextDiagFormat (o).f_CliOpts_optDiagFormat))) then ds else (let kept = ((B_dData_dList.v_filter (fun (d : Base_dDiagnostic.t_Diagnostic) -> (B_dData_dBool.v_not (v_isCascadeDiag d)))) ds) in (if (if ((B_dData_dList.v_length kept) = 0) then ((B_dData_dList.v_length ds) > 0) else false) then ds else kept))))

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
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_usageErr_u_udirect nConsole) prog) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u422) -> (let dtb_u_u430 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: "; flag; " has been removed; "; dtb_u_u422; "\n"])) _u_ueffTok) in (let dtb_u_u432 = 2 in dtb_u_u432))
  | _ -> failwith "DT: impossible branch"
))

# 697 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printErrText = (fun (dtb_u_u434 : string) (dtb_u_u437 : string) -> (Obj.repr ((fun (dtb_u_u442 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u445 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u434) dtb_u_u437) dtb_u_u442) in (let dtb_u_u447 = 1 in dtb_u_u447))))))

# 697 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printErrText_u_udirect = (fun (nConsole : string) (e : string) _u_ueffTok -> (let dtb_u_u445 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) e) _u_ueffTok) in (let dtb_u_u447 = 1 in dtb_u_u447)))

# 704 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_severityLabelOf = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagSeverity with
  | Base_dDiagnostic.C_Severity_SevError -> "error"
  | Base_dDiagnostic.C_Severity_SevWarning -> "warning"
  | Base_dDiagnostic.C_Severity_SevNote -> "note"
  | Base_dDiagnostic.C_Severity_SevHelp -> "help"
  | _ -> failwith "DT: impossible branch"
))

# 737 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_collectSarifIn = (fun (o : t_CliOpts) (d : Base_dDiagnostic.t_Diagnostic) -> { o with f_CliOpts_optSarifItems = ((B_dData_dList.v_append (o).f_CliOpts_optSarifItems) (B_dData_dList.C_List__x58__x58_ (d, B_dData_dList.C_List_Nil))) })

# 713 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_emitDiag = (fun (dtb_u_u452 : string) (dtb_u_u453 : string) (dtb_u_u457 : t_CliOpts) (dtb_u_u458 : string) (dtb_u_u459 : Base_dDiagnostic.t_Diagnostic) -> (if ((dtb_u_u457).f_CliOpts_optDiagFormat = "json") then (let dtb_u_u461 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u459); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn dtb_u_u457) dtb_u_u459) } in (Obj.repr ((fun (dtb_u_u462 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u461)))) else (if ((dtb_u_u457).f_CliOpts_optDiagFormat = "human") then (Obj.repr ((fun (dtb_u_u467 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u470 = ((((Base_dDiagnostic_dRender.v_renderHuman_u_udirect dtb_u_u452) (dtb_u_u457).f_CliOpts_optDiagLang) dtb_u_u459) dtb_u_u467) in (let dtb_u_u478 = (((v_printErrText_u_udirect dtb_u_u453) (dtb_u_u470 ^ "\n")) dtb_u_u467) in (let dtb_u_u480 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u459); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u457 } in dtb_u_u480)))))) else (if ((dtb_u_u457).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u483 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u459); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn dtb_u_u457) dtb_u_u459) } in (Obj.repr ((fun (dtb_u_u484 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u483)))) else (if ((dtb_u_u457).f_CliOpts_optDiagFormat = "github") then (Obj.repr ((fun (dtb_u_u489 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u492 = (((v_printErrText_u_udirect dtb_u_u453) ((Base_dDiagnostic_dRender.v_renderGithub dtb_u_u459) ^ "\n")) dtb_u_u489) in (let dtb_u_u494 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u459); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u457 } in dtb_u_u494))))) else (Obj.repr ((fun (dtb_u_u500 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u503 = (((Base_dDiagnostic_dRender.v_renderShortSnippetEff_u_udirect dtb_u_u452) dtb_u_u459) dtb_u_u500) in (let dtb_u_u511 = (((v_printErrText_u_udirect dtb_u_u453) (String.concat "" [(v_severityLabelOf dtb_u_u459); ": "; dtb_u_u458; (Base_dDiagnostic_dRender.v_renderShort dtb_u_u459); dtb_u_u503; (Base_dDiagnostic_dRender.v_callFieldSuffix (dtb_u_u459).Base_dDiagnostic.f_Diagnostic_diagFields); "\n"])) dtb_u_u500) in (let dtb_u_u513 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u459); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u457 } in dtb_u_u513)))))))))))

# 713 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_emitDiag_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (d : Base_dDiagnostic.t_Diagnostic) _u_ueffTok -> (if ((o).f_CliOpts_optDiagFormat = "json") then (let dtb_u_u461 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn o) d) } in dtb_u_u461) else (if ((o).f_CliOpts_optDiagFormat = "human") then (let dtb_u_u470 = ((((Base_dDiagnostic_dRender.v_renderHuman_u_udirect nFs) (o).f_CliOpts_optDiagLang) d) _u_ueffTok) in (let dtb_u_u478 = (((v_printErrText_u_udirect nConsole) (dtb_u_u470 ^ "\n")) _u_ueffTok) in (let dtb_u_u480 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u480))) else (if ((o).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u483 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_collectSarifIn o) d) } in dtb_u_u483) else (if ((o).f_CliOpts_optDiagFormat = "github") then (let dtb_u_u492 = (((v_printErrText_u_udirect nConsole) ((Base_dDiagnostic_dRender.v_renderGithub d) ^ "\n")) _u_ueffTok) in (let dtb_u_u494 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u494)) else (let dtb_u_u503 = (((Base_dDiagnostic_dRender.v_renderShortSnippetEff_u_udirect nFs) d) _u_ueffTok) in (let dtb_u_u511 = (((v_printErrText_u_udirect nConsole) (String.concat "" [(v_severityLabelOf d); ": "; extra; (Base_dDiagnostic_dRender.v_renderShort d); dtb_u_u503; (Base_dDiagnostic_dRender.v_callFieldSuffix (d).Base_dDiagnostic.f_Diagnostic_diagFields); "\n"])) _u_ueffTok) in (let dtb_u_u513 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u513))))))))

# 744 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_emitDiagSeq = (fun (dtb_u_u515 : string) (dtb_u_u516 : string) (dtb_u_u520 : t_CliOpts) (dtb_u_u521 : string) (dtb_u_u522 : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) -> (match dtb_u_u522 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u523, dtb_u_u524) -> (Obj.repr ((fun (dtb_u_u529 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u532 = ((((((v_emitDiag_u_udirect dtb_u_u515) dtb_u_u516) dtb_u_u520) dtb_u_u521) dtb_u_u523) dtb_u_u529) in ((((((v_emitDiagSeq_u_udirect dtb_u_u515) dtb_u_u516) (B_dData_dTuple_dOps.v_secondOf dtb_u_u532)) dtb_u_u521) dtb_u_u524) dtb_u_u529)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u534 = dtb_u_u520 in (Obj.repr ((fun (dtb_u_u535 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u534))))
  | _ -> failwith "DT: impossible branch"
))
# 744 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_emitDiagSeq_u_udirect = (fun (nFs : string) (nConsole : string) (mc0 : t_CliOpts) (mc1 : string) (mc2 : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) _u_ueffTok -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u523, dtb_u_u524) -> (let dtb_u_u532 = ((((((v_emitDiag_u_udirect nFs) nConsole) mc0) mc1) dtb_u_u523) _u_ueffTok) in ((((((v_emitDiagSeq_u_udirect nFs) nConsole) (B_dData_dTuple_dOps.v_secondOf dtb_u_u532)) mc1) dtb_u_u524) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u534 = mc0 in dtb_u_u534)
  | _ -> failwith "DT: impossible branch"
))

# 741 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_emitDiagRevSeq = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) -> (((((v_emitDiagSeq nFs) nConsole) o) extra) (B_dData_dList.v_reverse ds)))

# 741 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_emitDiagRevSeq_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) _u_ueffTok -> ((((((v_emitDiagSeq_u_udirect nFs) nConsole) o) extra) (B_dData_dList.v_reverse ds)) _u_ueffTok))

# 751 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiagWithPrefix = (fun (dtb_u_u544 : string) (dtb_u_u545 : string) (dtb_u_u549 : t_CliOpts) (dtb_u_u550 : string) (dtb_u_u551 : Base_dDiagnostic.t_Diagnostic) -> (match (dtb_u_u551).Base_dDiagnostic.f_Diagnostic_diagChildren with
  | B_dData_dList.C_List_Nil -> (((((v_emitDiag dtb_u_u544) dtb_u_u545) dtb_u_u549) dtb_u_u550) dtb_u_u551)
  | _ -> (let dtb_u_u552 = ((v_takeErrorDiags (v_maxErrorsOf dtb_u_u549)) (B_dData_dList.C_List__x58__x58_ (dtb_u_u551, ((v_visibleDiags dtb_u_u549) (dtb_u_u551).Base_dDiagnostic.f_Diagnostic_diagChildren)))) in (Obj.repr ((fun (dtb_u_u557 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u560 = ((((((v_emitDiagRevSeq_u_udirect dtb_u_u544) dtb_u_u545) dtb_u_u549) dtb_u_u550) dtb_u_u552) dtb_u_u557) in (let dtb_u_u562 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor dtb_u_u551); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u560 } in dtb_u_u562))))))
))

# 751 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiagWithPrefix_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (d : Base_dDiagnostic.t_Diagnostic) _u_ueffTok -> (match (d).Base_dDiagnostic.f_Diagnostic_diagChildren with
  | B_dData_dList.C_List_Nil -> ((((((v_emitDiag_u_udirect nFs) nConsole) o) extra) d) _u_ueffTok)
  | _ -> (let dtb_u_u552 = ((v_takeErrorDiags (v_maxErrorsOf o)) (B_dData_dList.C_List__x58__x58_ (d, ((v_visibleDiags o) (d).Base_dDiagnostic.f_Diagnostic_diagChildren)))) in (let dtb_u_u560 = ((((((v_emitDiagRevSeq_u_udirect nFs) nConsole) o) extra) dtb_u_u552) _u_ueffTok) in (let dtb_u_u562 = { B_dData_dTuple.f_Tuple2_t2_u0 = (v_diagExitFor d); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u560 } in dtb_u_u562)))
))

# 763 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiag = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (d : Base_dDiagnostic.t_Diagnostic) -> (((((v_printDiagWithPrefix nFs) nConsole) o) "") d))

# 763 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiag_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (d : Base_dDiagnostic.t_Diagnostic) _u_ueffTok -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) "") d) _u_ueffTok))

# 767 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printErr = (fun (nConsole : string) (e : string) -> ((v_printErrText nConsole) (String.concat "" ["error: "; e; "\n"])))

# 767 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printErr_u_udirect = (fun (nConsole : string) (e : string) _u_ueffTok -> (((v_printErrText_u_udirect nConsole) (String.concat "" ["error: "; e; "\n"])) _u_ueffTok))

# 771 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiagList = (fun (dtb_u_u575 : string) (dtb_u_u576 : string) (dtb_u_u580 : t_CliOpts) (dtb_u_u581 : string) (dtb_u_u582 : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) -> (let dtb_u_u583 = ((v_takeErrorDiags (v_maxErrorsOf dtb_u_u580)) ((v_visibleDiags dtb_u_u580) dtb_u_u582)) in (Obj.repr ((fun (dtb_u_u588 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u591 = ((((((v_emitDiagRevSeq_u_udirect dtb_u_u575) dtb_u_u576) dtb_u_u580) dtb_u_u581) dtb_u_u583) dtb_u_u588) in (let dtb_u_u593 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u591 } in dtb_u_u593)))))))

# 771 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiagList_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u583 = ((v_takeErrorDiags (v_maxErrorsOf o)) ((v_visibleDiags o) ds)) in (let dtb_u_u591 = ((((((v_emitDiagRevSeq_u_udirect nFs) nConsole) o) extra) dtb_u_u583) _u_ueffTok) in (let dtb_u_u593 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u591 } in dtb_u_u593))))

# 779 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_defaultDir = (fun (mc0 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> "."
  | B_dData_dMaybe.C_Maybe_Just (dtb__121) -> dtb__121
  | _ -> failwith "DT: impossible branch"
))

# 786 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_dtPathErr = (fun (nConsole : string) (path : string) -> ((v_printErr nConsole) ("no such file or package directory: " ^ path)))

# 786 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_dtPathErr_u_udirect = (fun (nConsole : string) (path : string) _u_ueffTok -> (((v_printErr_u_udirect nConsole) ("no such file or package directory: " ^ path)) _u_ueffTok))

# 801 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_executablePackageAt = (fun (dtb_u_u601 : string) (dtb_u_u602 : string) (dtb_u_u606 : string) (dtb_u_u607 : string) -> (Obj.repr ((fun (dtb_u_u612 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u615 = ((((Frontend_dPackages_dPkg.v_loadPackage_u_udirect dtb_u_u601) dtb_u_u602) dtb_u_u607) dtb_u_u612) in (match dtb_u_u615 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u616) -> (let dtb_u_u618 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u616)) in dtb_u_u618)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u620) -> (let dtb_u_u628 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u601) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u620)) dtb_u_u612) in (if dtb_u_u628 then (let dtb_u_u630 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u620)) in dtb_u_u630) else (let dtb_u_u633 = (Base_dDiagnostic.v_err (String.concat "" [dtb_u_u606; ": library package "; (Frontend_dPackages_dPkg.v_packageName dtb_u_u620); " has no app/Main.vuna (an executable package is required)"])) in dtb_u_u633)))
  | _ -> failwith "DT: impossible branch"
))))))

# 801 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_executablePackageAt_u_udirect = (fun (nFs : string) (nEnv : string) (label : string) (dir : string) _u_ueffTok -> (let dtb_u_u615 = ((((Frontend_dPackages_dPkg.v_loadPackage_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u615 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u616) -> (let dtb_u_u618 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u616)) in dtb_u_u618)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u620) -> (let dtb_u_u628 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u620)) _u_ueffTok) in (if dtb_u_u628 then (let dtb_u_u630 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u620)) in dtb_u_u630) else (let dtb_u_u633 = (Base_dDiagnostic.v_err (String.concat "" [label; ": library package "; (Frontend_dPackages_dPkg.v_packageName dtb_u_u620); " has no app/Main.vuna (an executable package is required)"])) in dtb_u_u633)))
  | _ -> failwith "DT: impossible branch"
)))

# 790 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_executablePackage = (fun (dtb_u_u635 : string) (dtb_u_u636 : string) (dtb_u_u640 : string) (dtb_u_u641 : string) -> (Obj.repr ((fun (dtb_u_u646 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u649 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u635) dtb_u_u641) dtb_u_u646) in (if dtb_u_u649 then (let dtb_u_u657 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u635) dtb_u_u641) dtb_u_u646) in (if dtb_u_u657 then (((((v_executablePackageAt_u_udirect dtb_u_u635) dtb_u_u636) dtb_u_u640) dtb_u_u641) dtb_u_u646) else (let dtb_u_u659 = (Base_dDiagnostic.v_err (String.concat "" [dtb_u_u640; ": expected a package directory, not a file: "; dtb_u_u641])) in dtb_u_u659))) else (let dtb_u_u662 = (Base_dDiagnostic.v_err ("no such file or package directory: " ^ dtb_u_u641)) in dtb_u_u662)))))))

# 790 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_executablePackage_u_udirect = (fun (nFs : string) (nEnv : string) (label : string) (dir : string) _u_ueffTok -> (let dtb_u_u649 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dir) _u_ueffTok) in (if dtb_u_u649 then (let dtb_u_u657 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) dir) _u_ueffTok) in (if dtb_u_u657 then (((((v_executablePackageAt_u_udirect nFs) nEnv) label) dir) _u_ueffTok) else (let dtb_u_u659 = (Base_dDiagnostic.v_err (String.concat "" [label; ": expected a package directory, not a file: "; dir])) in dtb_u_u659))) else (let dtb_u_u662 = (Base_dDiagnostic.v_err ("no such file or package directory: " ^ dir)) in dtb_u_u662))))

# 843 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isKnownTarget = (fun (t : string) -> (if (if (t = "ocaml") then true else (t = "wasm")) then true else (t = "native")))

# 865 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileToTarget = (fun (dtb_u_u665 : string) (dtb_u_u666 : string) (dtb_u_u667 : string) (dtb_u_u668 : string) (dtb_u_u669 : string) (dtb_u_u676 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u677 : string) (dtb_u_u678 : bool) (dtb_u_u679 : string) (dtb_u_u680 : string) -> (if (dtb_u_u680 = "ocaml") then (Obj.repr ((fun (dtb_u_u685 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u688 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u665) dtb_u_u666) dtb_u_u667) dtb_u_u668) dtb_u_u669) dtb_u_u676) dtb_u_u677) dtb_u_u678) dtb_u_u679) dtb_u_u685) in (let dtb_u_u690 = (match dtb_u_u688 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u692) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u692))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u693) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u693) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u690))))) else ((((((((Driver_dTarget.v_compileBackend dtb_u_u665) dtb_u_u668) dtb_u_u669) dtb_u_u676) dtb_u_u680) dtb_u_u677) dtb_u_u678) dtb_u_u679)))

# 865 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileToTarget_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) (target : string) _u_ueffTok -> (if (target = "ocaml") then (let dtb_u_u688 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) entry) printResult) outDir) _u_ueffTok) in (let dtb_u_u690 = (match dtb_u_u688 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u692) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u692))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u693) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u693) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u690)) else (((((((((Driver_dTarget.v_compileBackend_u_udirect nFs) nEnv) nProcess) ctx) target) entry) printResult) outDir) _u_ueffTok)))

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
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u733, dtb_u_u734) -> (Obj.repr ((fun (dtb_u_u739 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u742 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u729) (dtb_u_u733 ^ "\n")) dtb_u_u739) in (((v_printExplainLines_u_udirect dtb_u_u729) dtb_u_u734) dtb_u_u739)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u744 = 0 in (Obj.repr ((fun (dtb_u_u745 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u744))))
  | _ -> failwith "DT: impossible branch"
))
# 1104 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_printExplainLines_u_udirect = (fun (nConsole : string) (mc0 : string B_dData_dList.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u733, dtb_u_u734) -> (let dtb_u_u742 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (dtb_u_u733 ^ "\n")) _u_ueffTok) in (((v_printExplainLines_u_udirect nConsole) dtb_u_u734) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u744 = 0 in dtb_u_u744)
  | _ -> failwith "DT: impossible branch"
))

# 1111 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printExplainEff = (fun (dtb_u_u746 : string) (dtb_u_u747 : string) (dtb_u_u748 : string) (dtb_u_u749 : string) (dtb_u_u750 : string) (dtb_u_u757 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u762 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u765 = ((((((Driver_dCompile.v_explainPackageEff_u_udirect dtb_u_u746) dtb_u_u748) dtb_u_u749) dtb_u_u750) dtb_u_u757) dtb_u_u762) in (((v_printExplainLines_u_udirect dtb_u_u747) dtb_u_u765) dtb_u_u762))))))

# 1111 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printExplainEff_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u765 = ((((((Driver_dCompile.v_explainPackageEff_u_udirect nFs) nClock) nEnv) nProcess) pkg) _u_ueffTok) in (((v_printExplainLines_u_udirect nConsole) dtb_u_u765) _u_ueffTok)))

# 1123 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_fixableWarningCodes = (B_dData_dList.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_UnusedImport (""))), (B_dData_dList.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_UnusedBinder (""))), (B_dData_dList.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_WarnRedundantCtorBranch (""))), (B_dData_dList.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode (Base_dErrorCatalog_dUsage.C_WarnError_WarnRedundantLiteralBranch (""))), (B_dData_dList.C_List__x58__x58_ ((Base_dErrorCatalog_dUsage.v_warnCode Base_dErrorCatalog_dUsage.C_WarnError_WarnBranchAfterCatchAll), B_dData_dList.C_List_Nil))))))))))

# 1141 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_memCodeOf = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__145, dtb__146) -> (if (mc0 = dtb__145) then true else ((v_memCodeOf mc0) dtb__146))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1133 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_fixableWarning = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (match (d).Base_dDiagnostic.f_Diagnostic_diagSeverity with
  | Base_dDiagnostic.C_Severity_SevWarning -> (let c = (d).Base_dDiagnostic.f_Diagnostic_diagCode in ((v_memCodeOf c) v_fixableWarningCodes))
  | _ -> false
))

# 1145 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_applicableEdits = (fun (s : Base_dDiagnostic.t_Suggestion) -> (match (s).Base_dDiagnostic.f_Suggestion_suggestionApplicability with
  | Base_dDiagnostic.C_Applicability_MachineApplicable -> (s).Base_dDiagnostic.f_Suggestion_suggestionEdits
  | _ -> B_dData_dList.C_List_Nil
))

# 1151 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_fixableEditsOf = (fun (d : Base_dDiagnostic.t_Diagnostic) -> (if (v_fixableWarning d) then ((B_dData_dList.v_concatMap v_applicableEdits) (d).Base_dDiagnostic.f_Diagnostic_diagSuggestions) else B_dData_dList.C_List_Nil))

# 1154 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_collectFixableEdits = (fun (mc0 : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__147, dtb__148) -> ((B_dData_dList.v_append (v_fixableEditsOf dtb__147)) (v_collectFixableEdits dtb__148))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1162 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_addEditByFile = (fun (mc0 : string) (mc1 : Base_dDiagnostic.t_DiagEdit) (mc2 : (string, Base_dDiagnostic.t_DiagEdit B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__149, dtb__150) -> (match dtb__149 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__151; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__152 } -> (if (dtb__151 = mc0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__151; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.C_List__x58__x58_ (mc1, dtb__152)) }, dtb__150)) else (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__151; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__152 }, (((v_addEditByFile mc0) mc1) dtb__150))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.C_List__x58__x58_ (mc1, B_dData_dList.C_List_Nil)) }, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1158 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_groupEditsByFile = (fun (mc0 : Base_dDiagnostic.t_DiagEdit B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__153, dtb__154) -> (((v_addEditByFile ((dtb__153).Base_dDiagnostic.f_DiagEdit_editSpan).Base_dLoc.f_Span_spanFile) dtb__153) (v_groupEditsByFile dtb__154))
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
let v_editStartOffset = (fun (text : string) (sp : Base_dLoc.t_Span) -> (if ((sp).Base_dLoc.f_Span_spanStartLine > 0) then (((v_offsetAtLineCol text) (sp).Base_dLoc.f_Span_spanStartLine) (sp).Base_dLoc.f_Span_spanStartCol) else (sp).Base_dLoc.f_Span_spanStartOffset))

# 1230 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_editEndOffset = (fun (text : string) (sp : Base_dLoc.t_Span) -> (if ((sp).Base_dLoc.f_Span_spanEndLine > 0) then (((v_offsetAtLineCol text) (sp).Base_dLoc.f_Span_spanEndLine) (sp).Base_dLoc.f_Span_spanEndCol) else (sp).Base_dLoc.f_Span_spanEndOffset))

# 1235 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_rangeEditOf = (fun (text : string) (e : Base_dDiagnostic.t_DiagEdit) -> (let sp = (e).Base_dDiagnostic.f_DiagEdit_editSpan in (let start = ((v_editStartOffset text) sp) in (let end_ = ((v_editEndOffset text) sp) in (if (if (if (if ((e).Base_dDiagnostic.f_DiagEdit_editNewText = "") then (start >= 0) else false) then (end_ >= start) else false) then (end_ <= (String.length text)) else false) then (let lineStart = ((v_lineStartBefore text) start) in (let lineEnd = ((v_lineEndAfter text) end_) in (let before = (((dtp_substring lineStart) (start - lineStart)) text) in (let after = (((dtp_substring end_) (lineEnd - end_)) text) in (if (if (v_allLineSpace before) then (v_allLineSpace after) else false) then (let stop = (if (if (lineEnd < (String.length text)) then ((((dtp_substring lineEnd) 1) text) = "\n") else false) then (lineEnd + 1) else lineEnd) in { f_RangeEdit_reStart = lineStart; f_RangeEdit_reEnd = stop; f_RangeEdit_reText = "" }) else { f_RangeEdit_reStart = start; f_RangeEdit_reEnd = end_; f_RangeEdit_reText = (e).Base_dDiagnostic.f_DiagEdit_editNewText }))))) else { f_RangeEdit_reStart = start; f_RangeEdit_reEnd = end_; f_RangeEdit_reText = (e).Base_dDiagnostic.f_DiagEdit_editNewText })))))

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
let v_applyEditsText = (fun (text : string) (edits : Base_dDiagnostic.t_DiagEdit B_dData_dList.t_List) -> (let ranges = (v_sortRangesDesc ((B_dData_dList.v_map (v_rangeEditOf text)) edits)) in (((((v_applyRangesGo (String.length text)) text) ranges) (String.length text)) 0)))

# 1289 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_preparedPath = (fun (p : t_PreparedFix) -> (p).f_PreparedFix_pfPath)

# 1292 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_prepareFileFix = (fun (dtb_u_u852 : string) (dtb_u_u855 : string) (dtb_u_u856 : Base_dDiagnostic.t_DiagEdit B_dData_dList.t_List) -> (if (dtb_u_u855 = "") then (let dtb_u_u858 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u859 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u858)))) else (Obj.repr ((fun (dtb_u_u864 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u867 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u852) dtb_u_u855) dtb_u_u864) in (let dtb_u_u868 = ((v_applyEditsText dtb_u_u867) dtb_u_u856) in (match dtb_u_u868 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u869; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u870 } -> (if (dtb_u_u869 = 0) then (let dtb_u_u872 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u872) else (match ((Frontend_dParser.v_parseSource dtb_u_u855) dtb_u_u870) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u874) -> (let dtb_u_u876 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u874)) in dtb_u_u876)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u878) -> (let dtb_u_u880 = (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ f_PreparedFix_pfPath = dtb_u_u855; f_PreparedFix_pfText = dtb_u_u870; f_PreparedFix_pfCount = dtb_u_u869 }, B_dData_dList.C_List_Nil)))) in dtb_u_u880)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))))

# 1292 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_prepareFileFix_u_udirect = (fun (nFs : string) (path : string) (edits : Base_dDiagnostic.t_DiagEdit B_dData_dList.t_List) _u_ueffTok -> (if (path = "") then (let dtb_u_u858 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u858) else (let dtb_u_u867 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u868 = ((v_applyEditsText dtb_u_u867) edits) in (match dtb_u_u868 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u869; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u870 } -> (if (dtb_u_u869 = 0) then (let dtb_u_u872 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u872) else (match ((Frontend_dParser.v_parseSource path) dtb_u_u870) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u874) -> (let dtb_u_u876 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u874)) in dtb_u_u876)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u878) -> (let dtb_u_u880 = (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ f_PreparedFix_pfPath = path; f_PreparedFix_pfText = dtb_u_u870; f_PreparedFix_pfCount = dtb_u_u869 }, B_dData_dList.C_List_Nil)))) in dtb_u_u880)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))

# 1306 "Vuna/Compiler/Driver/CompilerCli.vuna"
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
# 1306 "Vuna/Compiler/Driver/CompilerCli.vuna"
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

# 1315 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_writePrepared = (fun (dtb_u_u907 : string) (dtb_u_u910 : t_PreparedFix B_dData_dList.t_List) (dtb_u_u911 : int) -> (match dtb_u_u910 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u912, dtb_u_u913) -> (Obj.repr ((fun (dtb_u_u918 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u921 = ((((B_dEffect_dFs.v_fsWriteFileAtomic_u_udirect dtb_u_u907) (dtb_u_u912).f_PreparedFix_pfPath) (dtb_u_u912).f_PreparedFix_pfText) dtb_u_u918) in ((((v_writePrepared_u_udirect dtb_u_u907) dtb_u_u913) (dtb_u_u911 + (dtb_u_u912).f_PreparedFix_pfCount)) dtb_u_u918)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u923 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u911)) in (Obj.repr ((fun (dtb_u_u924 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u923))))
  | _ -> failwith "DT: impossible branch"
))
# 1315 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_writePrepared_u_udirect = (fun (nFs : string) (mc0 : t_PreparedFix B_dData_dList.t_List) (mc1 : int) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u912, dtb_u_u913) -> (let dtb_u_u921 = ((((B_dEffect_dFs.v_fsWriteFileAtomic_u_udirect nFs) (dtb_u_u912).f_PreparedFix_pfPath) (dtb_u_u912).f_PreparedFix_pfText) _u_ueffTok) in ((((v_writePrepared_u_udirect nFs) dtb_u_u913) (mc1 + (dtb_u_u912).f_PreparedFix_pfCount)) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u923 = (Base_dDiagnostic.C_Check_OkC (mc1)) in dtb_u_u923)
  | _ -> failwith "DT: impossible branch"
))

# 1324 "Vuna/Compiler/Driver/CompilerCli.vuna"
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

# 1324 "Vuna/Compiler/Driver/CompilerCli.vuna"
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

# 1343 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishPackageWarnings = (fun (dtb_u_u959 : string) (dtb_u_u960 : string) (dtb_u_u964 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u965 : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) (dtb_u_u966 : t_CliOpts) -> (let dtb_u_u967 = (if (if (if (dtb_u_u966).f_CliOpts_optShowWarnings then true else (dtb_u_u966).f_CliOpts_optDenyWarnings) then true else (dtb_u_u966).f_CliOpts_optFix) then dtb_u_u965 else B_dData_dList.C_List_Nil) in (let dtb_u_u968 = (if (if (dtb_u_u966).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u965) > 0) else false) then 1 else 0) in (Obj.repr ((fun (dtb_u_u973 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u976 = ((((((v_printDiagList_u_udirect dtb_u_u959) dtb_u_u960) dtb_u_u966) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u964); "] "])) dtb_u_u967) dtb_u_u973) in (let dtb_u_u978 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u968; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u976) } in dtb_u_u978))))))))

# 1343 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishPackageWarnings_u_udirect = (fun (nFs : string) (nConsole : string) (pkg : Frontend_dPackages_dPkg.t_Package) (ws : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u967 = (if (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then true else (o).f_CliOpts_optFix) then ws else B_dData_dList.C_List_Nil) in (let dtb_u_u968 = (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length ws) > 0) else false) then 1 else 0) in (let dtb_u_u976 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u967) _u_ueffTok) in (let dtb_u_u978 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u968; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u976) } in dtb_u_u978)))))

# 1354 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkFixPasses = 8

# 1380 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkDirExists = (fun (dtb_u_u980 : string) (dtb_u_u983 : string) -> (Obj.repr ((fun (dtb_u_u988 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u991 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u980) dtb_u_u983) dtb_u_u988) in (if dtb_u_u991 then (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u980) dtb_u_u983) dtb_u_u988) else (let dtb_u_u993 = false in dtb_u_u993)))))))

# 1380 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkDirExists_u_udirect = (fun (nFs : string) (path : string) _u_ueffTok -> (let dtb_u_u991 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u991 then (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) path) _u_ueffTok) else (let dtb_u_u993 = false in dtb_u_u993))))

# 1386 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isVunaName = (fun (name : string) -> ((B_dData_dString.v_endsWith ".vuna") name))

# 1389 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_collectCheckTestSources = (fun (dtb_u_u996 : string) (dtb_u_u999 : Frontend_dPackages_dPkg.t_Package) -> (let dtb_u_u1000 = ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u999) ^ "/test") in (Obj.repr ((fun (dtb_u_u1005 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1008 = (((v_checkDirExists_u_udirect dtb_u_u996) dtb_u_u1000) dtb_u_u1005) in (if (B_dData_dBool.v_not dtb_u_u1008) then (let dtb_u_u1010 = B_dData_dList.C_List_Nil in dtb_u_u1010) else (let dtb_u_u1019 = (((v_checkDirExists_u_udirect dtb_u_u996) (dtb_u_u1000 ^ "/Typed")) dtb_u_u1005) in (if dtb_u_u1019 then (let dtb_u_u1027 = (((B_dEffect_dFs.v_fsReadDir_u_udirect dtb_u_u996) (dtb_u_u1000 ^ "/Typed")) dtb_u_u1005) in (let dtb_u_u1029 = ((B_dData_dList.v_map (fun (dtb_u_u1031 : string) -> (String.concat "" [dtb_u_u1000; "/Typed/"; ((B_dClass_dTemplate.v_interp B_dClass_dTemplate.v_Interp_ub681b0d2aadb5010_uString) (Obj.magic dtb_u_u1031))]))) ((B_dData_dList.v_filter v_isVunaName) dtb_u_u1027)) in dtb_u_u1029)) else (let dtb_u_u1033 = B_dData_dList.C_List_Nil in dtb_u_u1033))))))))))

# 1389 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_collectCheckTestSources_u_udirect = (fun (nFs : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u1000 = ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/test") in (let dtb_u_u1008 = (((v_checkDirExists_u_udirect nFs) dtb_u_u1000) _u_ueffTok) in (if (B_dData_dBool.v_not dtb_u_u1008) then (let dtb_u_u1010 = B_dData_dList.C_List_Nil in dtb_u_u1010) else (let dtb_u_u1019 = (((v_checkDirExists_u_udirect nFs) (dtb_u_u1000 ^ "/Typed")) _u_ueffTok) in (if dtb_u_u1019 then (let dtb_u_u1027 = (((B_dEffect_dFs.v_fsReadDir_u_udirect nFs) (dtb_u_u1000 ^ "/Typed")) _u_ueffTok) in (let dtb_u_u1029 = ((B_dData_dList.v_map (fun (dtb_u_u1031 : string) -> (String.concat "" [dtb_u_u1000; "/Typed/"; ((B_dClass_dTemplate.v_interp B_dClass_dTemplate.v_Interp_ub681b0d2aadb5010_uString) (Obj.magic dtb_u_u1031))]))) ((B_dData_dList.v_filter v_isVunaName) dtb_u_u1027)) in dtb_u_u1029)) else (let dtb_u_u1033 = B_dData_dList.C_List_Nil in dtb_u_u1033)))))))

# 1429 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageHasLibSurface = (fun (dtb_u_u1035 : string) (dtb_u_u1038 : Frontend_dPackages_dPkg.t_Package) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u1038) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1039) -> (let dtb_u_u1041 = true in (Obj.repr ((fun (dtb_u_u1042 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1041))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_checkDirExists dtb_u_u1035) ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u1038) ^ "/lib"))
  | _ -> failwith "DT: impossible branch"
))

# 1429 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageHasLibSurface_u_udirect = (fun (nFs : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1039) -> (let dtb_u_u1041 = true in dtb_u_u1041)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_checkDirExists_u_udirect nFs) ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/lib")) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1435 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_effectiveCheckScopes = (fun (dtb_u_u1043 : string) (dtb_u_u1046 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1047 : t_CliOpts) -> (match (dtb_u_u1047).f_CliOpts_optCheckScopes with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1048) -> (let dtb_u_u1050 = dtb_u_u1048 in (Obj.repr ((fun (dtb_u_u1051 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1050))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.repr ((fun (dtb_u_u1056 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1059 = (((v_packageHasLibSurface_u_udirect dtb_u_u1043) dtb_u_u1046) dtb_u_u1056) in (let dtb_u_u1061 = (if dtb_u_u1059 then Driver_dCompile.v_checkScopesLib else Driver_dCompile.v_checkScopesApp) in dtb_u_u1061)))))
  | _ -> failwith "DT: impossible branch"
))

# 1435 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_effectiveCheckScopes_u_udirect = (fun (nFs : string) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (match (o).f_CliOpts_optCheckScopes with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1048) -> (let dtb_u_u1050 = dtb_u_u1048 in dtb_u_u1050)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1059 = (((v_packageHasLibSurface_u_udirect nFs) pkg) _u_ueffTok) in (let dtb_u_u1061 = (if dtb_u_u1059 then Driver_dCompile.v_checkScopesLib else Driver_dCompile.v_checkScopesApp) in dtb_u_u1061))
  | _ -> failwith "DT: impossible branch"
))

# 1469 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_countFailures = (fun (mc0 : int) (mc1 : int B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__210, dtb__211) -> (if (dtb__210 = 0) then ((v_countFailures mc0) dtb__211) else ((v_countFailures 1) dtb__211))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1057 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkMembersParallel = (fun (dtb_u_u1067 : string) (dtb_u_u1068 : string) (dtb_u_u1069 : string) (dtb_u_u1070 : string) (dtb_u_u1071 : string) (dtb_u_u1072 : string) (dtb_u_u1073 : string) (dtb_u_u1082 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u1083 : int) (dtb_u_u1084 : t_CliOpts) -> (match dtb_u_u1082 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1086 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1083; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1084 } in (Obj.repr ((fun (dtb_u_u1087 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1086))))
  | _ -> (Obj.repr ((fun (dtb_u_u1092 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1107 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1095 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u1100 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1103 = (((B_dEffect_dProcess.v_processSpawn_u_udirect dtb_u_u1071) ((v_checkSpawnArgs dtb_u_u1084) (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1095))) dtb_u_u1100) in (let dtb_u_u1105 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1095; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1103 } in dtb_u_u1105))))))) dtb_u_u1082) dtb_u_u1092) in (let dtb_u_u1116 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1115 : (Frontend_dPackages_dPkg.t_Package, int) B_dData_dTuple.t_Tuple2) -> ((B_dEffect_dProcess.v_processWait dtb_u_u1071) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u1115))))) dtb_u_u1107) dtb_u_u1092) in (let dtb_u_u1118 = { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_countFailures dtb_u_u1083) dtb_u_u1116); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1084 } in dtb_u_u1118))))))
))

# 1057 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkMembersParallel_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1086 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u1086)
  | _ -> (let dtb_u_u1107 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1095 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u1100 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1103 = (((B_dEffect_dProcess.v_processSpawn_u_udirect nProcess) ((v_checkSpawnArgs mc2) (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1095))) dtb_u_u1100) in (let dtb_u_u1105 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1095; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1103 } in dtb_u_u1105))))))) mc0) _u_ueffTok) in (let dtb_u_u1116 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1115 : (Frontend_dPackages_dPkg.t_Package, int) B_dData_dTuple.t_Tuple2) -> ((B_dEffect_dProcess.v_processWait nProcess) (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u1115))))) dtb_u_u1107) _u_ueffTok) in (let dtb_u_u1118 = { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_countFailures mc1) dtb_u_u1116); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u1118)))
))

# 1043 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_runMemberLayers = (fun (dtb_u_u1120 : string) (dtb_u_u1121 : string) (dtb_u_u1122 : string) (dtb_u_u1123 : string) (dtb_u_u1124 : string) (dtb_u_u1125 : string) (dtb_u_u1126 : string) (dtb_u_u1135 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List B_dData_dList.t_List) (dtb_u_u1136 : int) (dtb_u_u1137 : t_CliOpts) -> (match dtb_u_u1135 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1138, dtb_u_u1139) -> (Obj.repr ((fun (dtb_u_u1144 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1147 = (((((((((((v_checkMembersParallel_u_udirect dtb_u_u1120) dtb_u_u1121) dtb_u_u1122) dtb_u_u1123) dtb_u_u1124) dtb_u_u1125) dtb_u_u1126) dtb_u_u1138) dtb_u_u1136) dtb_u_u1137) dtb_u_u1144) in (((((((((((v_runMemberLayers_u_udirect dtb_u_u1120) dtb_u_u1121) dtb_u_u1122) dtb_u_u1123) dtb_u_u1124) dtb_u_u1125) dtb_u_u1126) dtb_u_u1139) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1147)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1147)) dtb_u_u1144)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1149 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1136; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1137 } in (Obj.repr ((fun (dtb_u_u1150 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1149))))
  | _ -> failwith "DT: impossible branch"
))
# 1043 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_runMemberLayers_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1138, dtb_u_u1139) -> (let dtb_u_u1147 = (((((((((((v_checkMembersParallel_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u1138) mc1) mc2) _u_ueffTok) in (((((((((((v_runMemberLayers_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u1139) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1147)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1147)) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1149 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u1149)
  | _ -> failwith "DT: impossible branch"
))

# 1037 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkMemberLayers = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (members : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (code : int) (o : t_CliOpts) -> (match (((Loader_dClosureGraph.v_topoLayers v_packageNameOf) v_packageDepsOf) members) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__222) -> ((v_memberCycleError nConsole) o)
  | Base_dDiagnostic.C_Check_OkC (dtb__223) -> ((((((((((v_runMemberLayers nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb__223) code) o)
  | _ -> failwith "DT: impossible branch"
))

# 1037 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkMemberLayers_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (members : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (code : int) (o : t_CliOpts) _u_ueffTok -> (match (((Loader_dClosureGraph.v_topoLayers v_packageNameOf) v_packageDepsOf) members) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1169) -> (((v_memberCycleError_u_udirect nConsole) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1170) -> (((((((((((v_runMemberLayers_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u1170) code) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1491 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isModuleFileEntry = (fun (dtb_u_u1171 : string) (dtb_u_u1172 : string) (dtb_u_u1173 : string) (dtb_u_u1178 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1179 : string) -> (if (Loader_dModules.v_isEntryModulePath dtb_u_u1179) then (let dtb_u_u1181 = false in (Obj.repr ((fun (dtb_u_u1182 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1181)))) else ((((Driver_dDt_dCheck.v_dtFileHasModuleHeader dtb_u_u1171) dtb_u_u1172) dtb_u_u1173) dtb_u_u1179)))

# 1491 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isModuleFileEntry_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (_uctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) _u_ueffTok -> (if (Loader_dModules.v_isEntryModulePath path) then (let dtb_u_u1181 = false in dtb_u_u1181) else (((((Driver_dDt_dCheck.v_dtFileHasModuleHeader_u_udirect nFs) nEnv) nProcess) path) _u_ueffTok)))

# 1496 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishFileWarnings = (fun (dtb_u_u1183 : string) (dtb_u_u1184 : string) (dtb_u_u1188 : string) (dtb_u_u1189 : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) (dtb_u_u1190 : t_CliOpts) -> (let dtb_u_u1191 = (if (if (if (dtb_u_u1190).f_CliOpts_optShowWarnings then true else (dtb_u_u1190).f_CliOpts_optDenyWarnings) then true else (dtb_u_u1190).f_CliOpts_optFix) then dtb_u_u1189 else B_dData_dList.C_List_Nil) in (let dtb_u_u1192 = (if (if (dtb_u_u1190).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1189) > 0) else false) then 1 else 0) in (Obj.repr ((fun (dtb_u_u1197 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1200 = ((((((v_printDiagList_u_udirect dtb_u_u1183) dtb_u_u1184) dtb_u_u1190) "") dtb_u_u1191) dtb_u_u1197) in (let dtb_u_u1202 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1192; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1200) } in dtb_u_u1202))))))))

# 1496 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishFileWarnings_u_udirect = (fun (nFs : string) (nConsole : string) (_upath : string) (ws : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1191 = (if (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then true else (o).f_CliOpts_optFix) then ws else B_dData_dList.C_List_Nil) in (let dtb_u_u1192 = (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length ws) > 0) else false) then 1 else 0) in (let dtb_u_u1200 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1191) _u_ueffTok) in (let dtb_u_u1202 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1192; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1200) } in dtb_u_u1202)))))

# 1566 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_handleEntryCheckError = (fun (dtb_u_u1204 : string) (dtb_u_u1205 : string) (dtb_u_u1206 : string) (dtb_u_u1207 : string) (dtb_u_u1213 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1214 : string) (dtb_u_u1215 : t_CliOpts) (dtb_u_u1216 : Base_dDiagnostic.t_Diagnostic) -> (if (dtb_u_u1215).f_CliOpts_optContinueOnError then (Obj.repr ((fun (dtb_u_u1221 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1224 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect dtb_u_u1204) dtb_u_u1206) dtb_u_u1207) dtb_u_u1213) dtb_u_u1214) dtb_u_u1221) in (match dtb_u_u1224 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1225) -> (let dtb_u_u1226 = ((v_takeDiags (dtb_u_u1215).f_CliOpts_optMaxErrors) dtb_u_u1225) in (let dtb_u_u1234 = ((((((v_printDiagList_u_udirect dtb_u_u1204) dtb_u_u1205) dtb_u_u1215) "") dtb_u_u1226) dtb_u_u1221) in (if ((B_dData_dList.v_length dtb_u_u1226) = 0) then (((((v_printDiag_u_udirect dtb_u_u1204) dtb_u_u1205) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1234)) dtb_u_u1216) dtb_u_u1221) else (let dtb_u_u1236 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1234) } in dtb_u_u1236))))
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1238) -> (((((v_printDiag_u_udirect dtb_u_u1204) dtb_u_u1205) dtb_u_u1215) dtb_u_u1216) dtb_u_u1221)
  | _ -> failwith "DT: impossible branch"
))))) else ((((v_printDiag dtb_u_u1204) dtb_u_u1205) dtb_u_u1215) dtb_u_u1216)))

# 1566 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_handleEntryCheckError_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (e : Base_dDiagnostic.t_Diagnostic) _u_ueffTok -> (if (o).f_CliOpts_optContinueOnError then (let dtb_u_u1224 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1224 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1225) -> (let dtb_u_u1226 = ((v_takeDiags (o).f_CliOpts_optMaxErrors) dtb_u_u1225) in (let dtb_u_u1234 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1226) _u_ueffTok) in (if ((B_dData_dList.v_length dtb_u_u1226) = 0) then (((((v_printDiag_u_udirect nFs) nConsole) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1234)) e) _u_ueffTok) else (let dtb_u_u1236 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1234) } in dtb_u_u1236))))
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1238) -> (((((v_printDiag_u_udirect nFs) nConsole) o) e) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else (((((v_printDiag_u_udirect nFs) nConsole) o) e) _u_ueffTok)))

# 1660 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_workspaceMultiOut = (fun (workspace : Frontend_dPackages_dPkg.t_Workspace) -> (match (workspace).Frontend_dPackages_dPkg.f_Workspace_workspaceRoot with
  | B_dData_dMaybe.C_Maybe_Just (dtb__232) -> (v_isWorkspaceRoot dtb__232)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
))

# 1668 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isSingleLibraryPackage = (fun (dtb_u_u1241 : string) (dtb_u_u1244 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match dtb_u_u1244 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1245, dtb_u_u1246) -> (match dtb_u_u1246 with
  | B_dData_dList.C_List_Nil -> (Obj.repr ((fun (dtb_u_u1251 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1254 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1241) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1245)) dtb_u_u1251) in (let dtb_u_u1256 = (B_dData_dBool.v_not dtb_u_u1254) in dtb_u_u1256)))))
  | _ -> (let dtb_u_u1259 = false in (Obj.repr ((fun (dtb_u_u1260 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1259))))
)
  | _ -> (let dtb_u_u1262 = false in (Obj.repr ((fun (dtb_u_u1263 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1262))))
))

# 1668 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isSingleLibraryPackage_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1245, dtb_u_u1246) -> (match dtb_u_u1246 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1254 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1245)) _u_ueffTok) in (let dtb_u_u1256 = (B_dData_dBool.v_not dtb_u_u1254) in dtb_u_u1256))
  | _ -> (let dtb_u_u1259 = false in dtb_u_u1259)
)
  | _ -> (let dtb_u_u1262 = false in dtb_u_u1262)
))

# 1675 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_libraryOnlyMessage = (fun (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> "no package to build"
  | B_dData_dList.C_List__x58__x58_ (dtb__237, dtb__238) -> (String.concat "" ["library package "; (Frontend_dPackages_dPkg.v_packageName dtb__237); " has no app/Main.vuna (pack requires an executable package; use build for libraries)"])
  | _ -> failwith "DT: impossible branch"
))

# 1687 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_findPackageByName = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__239, dtb__240) -> (if ((Frontend_dPackages_dPkg.v_packageName dtb__239) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__239)) else ((v_findPackageByName mc0) dtb__240))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1680 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_selectBuildTargets = (fun (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__241) -> (match ((v_findPackageByName dtb__241) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_err ("no such package in workspace: " ^ dtb__241))
  | B_dData_dMaybe.C_Maybe_Just (dtb__242) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb__242, B_dData_dList.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (mc1))
  | _ -> failwith "DT: impossible branch"
))

# 1708 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_wasmBuildScript = (fun (optLevel : int) -> (let assemble = "wasm-tools parse main.wat -o main.wasm\n" in (if (optLevel <= 0) then ("#!/bin/sh\nset -eu\ncd \"$(dirname \"$0\")\"\n" ^ assemble) else (let features = "--enable-gc --enable-bulk-memory --enable-tail-call --enable-reference-types" in (let level = (string_of_int optLevel) in (let optimize = (String.concat "" ["if ! wasm-opt "; features; " -g -O"; level; " main.wasm -o main.wasm.tmp 2>opt.log; then\n  cat opt.log >&2\n  rm -f opt.log main.wasm.tmp\n  exit 1\nfi\nrm -f opt.log\nmv main.wasm.tmp main.wasm\n"]) in (String.concat "" ["#!/bin/sh\nset -eu\ncd \"$(dirname \"$0\")\"\n"; assemble; optimize])))))))

# 1722 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOutDir = (fun (mc0 : bool) (mc1 : string B_dData_dMaybe.t_Maybe) (mc2 : Frontend_dPackages_dPkg.t_Package) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Frontend_dPackages_dPkg.v_packageDir mc2) ^ "/.output")
  | B_dData_dMaybe.C_Maybe_Just (dtb__243) -> (if mc0 then (String.concat "" [dtb__243; "/"; (Frontend_dPackages_dPkg.v_packageName mc2)]) else dtb__243)
  | _ -> failwith "DT: impossible branch"
))

# 1837 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_appContextEff = (fun (dtb_u_u1284 : string) (dtb_u_u1285 : string) (dtb_u_u1289 : bool) (dtb_u_u1290 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u1295 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1298 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect dtb_u_u1284) dtb_u_u1285) dtb_u_u1290) dtb_u_u1295) in (let dtb_u_u1300 = (match dtb_u_u1298 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1302) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1302))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1303) -> (Base_dDiagnostic.C_Check_OkC (((Frontend_dPackages_dPkg.v_contextWithRelease dtb_u_u1289) dtb_u_u1303)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1300))))))

# 1837 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_appContextEff_u_udirect = (fun (nFs : string) (nEnv : string) (release : bool) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u1298 = ((((Frontend_dPackages_dPkg.v_packageAppContext_u_udirect nFs) nEnv) pkg) _u_ueffTok) in (let dtb_u_u1300 = (match dtb_u_u1298 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1302) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1302))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1303) -> (Base_dDiagnostic.C_Check_OkC (((Frontend_dPackages_dPkg.v_contextWithRelease release) dtb_u_u1303)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1300)))

# 1848 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_cleanOutDir = (fun (dtb_u_u1304 : string) (dtb_u_u1307 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1308 : string) -> (match dtb_u_u1307 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1309) -> (let dtb_u_u1311 = 0 in (Obj.repr ((fun (dtb_u_u1312 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1311))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dEffect_dFs.v_fsRemoveTree dtb_u_u1304) dtb_u_u1308)
  | _ -> failwith "DT: impossible branch"
))

# 1848 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_cleanOutDir_u_udirect = (fun (nFs : string) (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : string) _u_ueffTok -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1309) -> (let dtb_u_u1311 = 0 in dtb_u_u1311)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((B_dEffect_dFs.v_fsRemoveTree_u_udirect nFs) mc1) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1854 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildLinked = (fun (dtb_u_u1313 : string) (dtb_u_u1314 : string) (dtb_u_u1315 : string) (dtb_u_u1316 : string) (dtb_u_u1322 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1323 : string) (dtb_u_u1324 : string) (dtb_u_u1325 : string) (dtb_u_u1326 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1331 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1334 = ((((Driver_dCompile.v_ensureDirPath_u_udirect dtb_u_u1313) dtb_u_u1316) (dtb_u_u1324 ^ "/bin")) dtb_u_u1331) in (let dtb_u_u1342 = (((((Driver_dCompile.v_runBuildScript_u_udirect dtb_u_u1316) dtb_u_u1324) ("bin/" ^ dtb_u_u1325)) dtb_u_u1325) dtb_u_u1331) in (match dtb_u_u1342 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1343) -> (((((v_printDiag_u_udirect dtb_u_u1313) dtb_u_u1314) dtb_u_u1326) dtb_u_u1343) dtb_u_u1331)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1344) -> (let dtb_u_u1352 = (((((((Driver_dCompile_dBuildMeta.v_writeBuildMeta_u_udirect dtb_u_u1313) dtb_u_u1315) dtb_u_u1324) dtb_u_u1322) dtb_u_u1323) true) dtb_u_u1331) in (let dtb_u_u1360 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1314) (String.concat "" ["built "; dtb_u_u1324; "/bin/"; dtb_u_u1325; "\n"])) dtb_u_u1331) in (let dtb_u_u1362 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1326 } in dtb_u_u1362)))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1854 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildLinked_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (outDir : string) (name : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1334 = ((((Driver_dCompile.v_ensureDirPath_u_udirect nFs) nProcess) (outDir ^ "/bin")) _u_ueffTok) in (let dtb_u_u1342 = (((((Driver_dCompile.v_runBuildScript_u_udirect nProcess) outDir) ("bin/" ^ name)) name) _u_ueffTok) in (match dtb_u_u1342 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1343) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1343) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1344) -> (let dtb_u_u1352 = (((((((Driver_dCompile_dBuildMeta.v_writeBuildMeta_u_udirect nFs) nEnv) outDir) ctx) entry) true) _u_ueffTok) in (let dtb_u_u1360 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["built "; outDir; "/bin/"; name; "\n"])) _u_ueffTok) in (let dtb_u_u1362 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u1362)))
  | _ -> failwith "DT: impossible branch"
))))

# 1871 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripDotSlash = (fun (s : string) -> (if ((B_dData_dString.v_startsWith "./") s) then (((B_dData_dString.v_substring (bi_natFromInt 2)) (bi_natFromInt ((String.length s) - 2))) s) else s))

# 1876 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_ownedByFile = (fun (path : string) (d : Base_dDiagnostic.t_Diagnostic) -> ((v_stripDotSlash (Base_dDiagnostic.v_diagFileOf d)) = (v_stripDotSlash path)))

# 1518 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkModuleFileFixes = (fun (dtb_u_u1367 : string) (dtb_u_u1368 : string) (dtb_u_u1369 : string) (dtb_u_u1370 : string) (dtb_u_u1376 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1377 : string) (dtb_u_u1378 : t_CliOpts) (dtb_u_u1379 : int) -> (Obj.repr ((fun (dtb_u_u1384 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1387 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect dtb_u_u1367) dtb_u_u1369) dtb_u_u1370) dtb_u_u1376) dtb_u_u1377) dtb_u_u1384) in (match dtb_u_u1387 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1388) -> (((((v_printDiag_u_udirect dtb_u_u1367) dtb_u_u1368) dtb_u_u1378) dtb_u_u1388) dtb_u_u1384)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1389) -> (let dtb_u_u1390 = ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1377)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1389)) in (if (dtb_u_u1379 <= 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1367) dtb_u_u1368) dtb_u_u1377) dtb_u_u1390) dtb_u_u1378) dtb_u_u1384) else (let dtb_u_u1398 = (((v_applyFixableWarnings_u_udirect dtb_u_u1367) dtb_u_u1390) dtb_u_u1384) in (let dtb_u_u1399 = dtb_u_u1398 in (match dtb_u_u1399 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1400) -> (match dtb_u_u1400 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1401; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1402 } -> (if (dtb_u_u1401 = 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1367) dtb_u_u1368) dtb_u_u1377) dtb_u_u1390) dtb_u_u1378) dtb_u_u1384) else (((((((((v_checkModuleFileFixes_u_udirect dtb_u_u1367) dtb_u_u1368) dtb_u_u1369) dtb_u_u1370) dtb_u_u1376) dtb_u_u1377) dtb_u_u1378) (dtb_u_u1379 - 1)) dtb_u_u1384))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1403) -> (((((v_printDiag_u_udirect dtb_u_u1367) dtb_u_u1368) dtb_u_u1378) dtb_u_u1403) dtb_u_u1384)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
# 1518 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkModuleFileFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u1387 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1387 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1388) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1388) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1389) -> (let dtb_u_u1390 = ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1389)) in (if (passes <= 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1390) o) _u_ueffTok) else (let dtb_u_u1398 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u1390) _u_ueffTok) in (let dtb_u_u1399 = dtb_u_u1398 in (match dtb_u_u1399 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1400) -> (match dtb_u_u1400 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1401; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1402 } -> (if (dtb_u_u1401 = 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1390) o) _u_ueffTok) else (((((((((v_checkModuleFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) (passes - 1)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1403) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1403) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1507 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkModuleFileEntry = (fun (dtb_u_u1404 : string) (dtb_u_u1405 : string) (dtb_u_u1406 : string) (dtb_u_u1407 : string) (dtb_u_u1413 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1414 : string) (dtb_u_u1415 : t_CliOpts) -> (if (dtb_u_u1415).f_CliOpts_optFix then ((((((((v_checkModuleFileFixes dtb_u_u1404) dtb_u_u1405) dtb_u_u1406) dtb_u_u1407) dtb_u_u1413) dtb_u_u1414) dtb_u_u1415) v_checkFixPasses) else (Obj.repr ((fun (dtb_u_u1420 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1423 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect dtb_u_u1404) dtb_u_u1406) dtb_u_u1407) dtb_u_u1413) dtb_u_u1414) dtb_u_u1420) in (match dtb_u_u1423 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1424) -> (((((v_printDiag_u_udirect dtb_u_u1404) dtb_u_u1405) dtb_u_u1415) dtb_u_u1424) dtb_u_u1420)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1425) -> ((((((v_finishFileWarnings_u_udirect dtb_u_u1404) dtb_u_u1405) dtb_u_u1414) ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1414)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1425))) dtb_u_u1415) dtb_u_u1420)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1507 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkModuleFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optFix then (((((((((v_checkModuleFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) v_checkFixPasses) _u_ueffTok) else (let dtb_u_u1423 = ((((((Driver_dDt_dCheck.v_dtCheckModuleFile_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1423 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1424) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1424) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1425) -> ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1425))) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))

# 1407 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkTestSources = (fun (dtb_u_u1426 : string) (dtb_u_u1427 : string) (dtb_u_u1428 : string) (dtb_u_u1429 : string) (dtb_u_u1435 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1436 : string B_dData_dList.t_List) (dtb_u_u1437 : int) (dtb_u_u1438 : t_CliOpts) -> (match dtb_u_u1436 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1439, dtb_u_u1440) -> (Obj.repr ((fun (dtb_u_u1445 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1448 = ((((((((v_checkModuleFileEntry_u_udirect dtb_u_u1426) dtb_u_u1427) dtb_u_u1428) dtb_u_u1429) dtb_u_u1435) dtb_u_u1439) dtb_u_u1438) dtb_u_u1445) in (let dtb_u_u1449 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1448) > dtb_u_u1437) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u1448) else dtb_u_u1437) in (((((((((v_checkTestSources_u_udirect dtb_u_u1426) dtb_u_u1427) dtb_u_u1428) dtb_u_u1429) dtb_u_u1435) dtb_u_u1440) dtb_u_u1449) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1448)) dtb_u_u1445))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1451 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1437; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1438 } in (Obj.repr ((fun (dtb_u_u1452 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1451))))
  | _ -> failwith "DT: impossible branch"
))
# 1407 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkTestSources_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : string B_dData_dList.t_List) (mc2 : int) (mc3 : t_CliOpts) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1439, dtb_u_u1440) -> (let dtb_u_u1448 = ((((((((v_checkModuleFileEntry_u_udirect nFs) nConsole) nEnv) nProcess) mc0) dtb_u_u1439) mc3) _u_ueffTok) in (let dtb_u_u1449 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1448) > mc2) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u1448) else mc2) in (((((((((v_checkTestSources_u_udirect nFs) nConsole) nEnv) nProcess) mc0) dtb_u_u1440) dtb_u_u1449) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1448)) _u_ueffTok)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1451 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = mc3 } in dtb_u_u1451)
  | _ -> failwith "DT: impossible branch"
))

# 1415 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageTests = (fun (dtb_u_u1453 : string) (dtb_u_u1454 : string) (dtb_u_u1455 : string) (dtb_u_u1456 : string) (dtb_u_u1462 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1463 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1468 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1471 = ((((Frontend_dPackages_dPkg.v_packageTestContext_u_udirect dtb_u_u1453) dtb_u_u1455) dtb_u_u1462) dtb_u_u1468) in (match dtb_u_u1471 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1472) -> (((((v_printDiag_u_udirect dtb_u_u1453) dtb_u_u1454) dtb_u_u1463) dtb_u_u1472) dtb_u_u1468)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1473) -> (let dtb_u_u1481 = (((v_collectCheckTestSources_u_udirect dtb_u_u1453) dtb_u_u1462) dtb_u_u1468) in (let dtb_u_u1482 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1463).f_CliOpts_optRelease) dtb_u_u1473) in (((((((((v_checkTestSources_u_udirect dtb_u_u1453) dtb_u_u1454) dtb_u_u1455) dtb_u_u1456) dtb_u_u1482) dtb_u_u1481) 0) dtb_u_u1463) dtb_u_u1468)))
  | _ -> failwith "DT: impossible branch"
))))))

# 1415 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageTests_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1471 = ((((Frontend_dPackages_dPkg.v_packageTestContext_u_udirect nFs) nEnv) pkg) _u_ueffTok) in (match dtb_u_u1471 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1472) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1472) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1473) -> (let dtb_u_u1481 = (((v_collectCheckTestSources_u_udirect nFs) pkg) _u_ueffTok) in (let dtb_u_u1482 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1473) in (((((((((v_checkTestSources_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u1482) dtb_u_u1481) 0) o) _u_ueffTok)))
  | _ -> failwith "DT: impossible branch"
)))

# 1548 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkEntryFileFixes = (fun (dtb_u_u1483 : string) (dtb_u_u1484 : string) (dtb_u_u1485 : string) (dtb_u_u1486 : string) (dtb_u_u1492 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1493 : string) (dtb_u_u1494 : t_CliOpts) (dtb_u_u1495 : int) -> (Obj.repr ((fun (dtb_u_u1500 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1503 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect dtb_u_u1483) dtb_u_u1485) dtb_u_u1486) dtb_u_u1492) dtb_u_u1493) dtb_u_u1500) in (match dtb_u_u1503 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1504) -> (((((((((v_handleEntryCheckError_u_udirect dtb_u_u1483) dtb_u_u1484) dtb_u_u1485) dtb_u_u1486) dtb_u_u1492) dtb_u_u1493) dtb_u_u1494) dtb_u_u1504) dtb_u_u1500)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1505) -> (let dtb_u_u1506 = ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1493)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1505)) in (if (dtb_u_u1495 <= 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1483) dtb_u_u1484) dtb_u_u1493) dtb_u_u1506) dtb_u_u1494) dtb_u_u1500) else (let dtb_u_u1514 = (((v_applyFixableWarnings_u_udirect dtb_u_u1483) dtb_u_u1506) dtb_u_u1500) in (let dtb_u_u1515 = dtb_u_u1514 in (match dtb_u_u1515 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1516) -> (match dtb_u_u1516 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1517; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1518 } -> (if (dtb_u_u1517 = 0) then ((((((v_finishFileWarnings_u_udirect dtb_u_u1483) dtb_u_u1484) dtb_u_u1493) dtb_u_u1506) dtb_u_u1494) dtb_u_u1500) else (((((((((v_checkEntryFileFixes_u_udirect dtb_u_u1483) dtb_u_u1484) dtb_u_u1485) dtb_u_u1486) dtb_u_u1492) dtb_u_u1493) dtb_u_u1494) (dtb_u_u1495 - 1)) dtb_u_u1500))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1519) -> (((((v_printDiag_u_udirect dtb_u_u1483) dtb_u_u1484) dtb_u_u1494) dtb_u_u1519) dtb_u_u1500)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
# 1548 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkEntryFileFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u1503 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1503 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1504) -> (((((((((v_handleEntryCheckError_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) dtb_u_u1504) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1505) -> (let dtb_u_u1506 = ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1505)) in (if (passes <= 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1506) o) _u_ueffTok) else (let dtb_u_u1514 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u1506) _u_ueffTok) in (let dtb_u_u1515 = dtb_u_u1514 in (match dtb_u_u1515 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1516) -> (match dtb_u_u1516 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1517; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1518 } -> (if (dtb_u_u1517 = 0) then ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) dtb_u_u1506) o) _u_ueffTok) else (((((((((v_checkEntryFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) (passes - 1)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1519) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1519) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1537 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkEntryFile = (fun (dtb_u_u1520 : string) (dtb_u_u1521 : string) (dtb_u_u1522 : string) (dtb_u_u1523 : string) (dtb_u_u1529 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1530 : string) (dtb_u_u1531 : t_CliOpts) -> (if (dtb_u_u1531).f_CliOpts_optFix then ((((((((v_checkEntryFileFixes dtb_u_u1520) dtb_u_u1521) dtb_u_u1522) dtb_u_u1523) dtb_u_u1529) dtb_u_u1530) dtb_u_u1531) v_checkFixPasses) else (Obj.repr ((fun (dtb_u_u1536 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1539 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect dtb_u_u1520) dtb_u_u1522) dtb_u_u1523) dtb_u_u1529) dtb_u_u1530) dtb_u_u1536) in (match dtb_u_u1539 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1540) -> (((((((((v_handleEntryCheckError_u_udirect dtb_u_u1520) dtb_u_u1521) dtb_u_u1522) dtb_u_u1523) dtb_u_u1529) dtb_u_u1530) dtb_u_u1531) dtb_u_u1540) dtb_u_u1536)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1541) -> ((((((v_finishFileWarnings_u_udirect dtb_u_u1520) dtb_u_u1521) dtb_u_u1530) ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1530)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1541))) dtb_u_u1531) dtb_u_u1536)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1537 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkEntryFile_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optFix then (((((((((v_checkEntryFileFixes_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) v_checkFixPasses) _u_ueffTok) else (let dtb_u_u1539 = ((((((Driver_dDt_dCheck.v_dtCheck_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1539 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1540) -> (((((((((v_handleEntryCheckError_u_udirect nFs) nConsole) nEnv) nProcess) ctx) path) o) dtb_u_u1540) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1541) -> ((((((v_finishFileWarnings_u_udirect nFs) nConsole) path) ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1541))) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))

# 1473 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkFileEntry = (fun (dtb_u_u1542 : string) (dtb_u_u1543 : string) (dtb_u_u1544 : string) (dtb_u_u1545 : string) (dtb_u_u1551 : string) (dtb_u_u1552 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1557 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1560 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect dtb_u_u1542) dtb_u_u1544) dtb_u_u1551) dtb_u_u1557) in (match dtb_u_u1560 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1561) -> (((((v_printDiag_u_udirect dtb_u_u1542) dtb_u_u1543) dtb_u_u1552) dtb_u_u1561) dtb_u_u1557)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1562) -> (let dtb_u_u1563 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1552).f_CliOpts_optRelease) dtb_u_u1562) in (let dtb_u_u1564 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1563)) dtb_u_u1552) in (let dtb_u_u1572 = ((((((v_isModuleFileEntry_u_udirect dtb_u_u1542) dtb_u_u1544) dtb_u_u1545) dtb_u_u1563) dtb_u_u1551) dtb_u_u1557) in (if dtb_u_u1572 then ((((((((v_checkModuleFileEntry_u_udirect dtb_u_u1542) dtb_u_u1543) dtb_u_u1544) dtb_u_u1545) dtb_u_u1563) dtb_u_u1551) dtb_u_u1564) dtb_u_u1557) else ((((((((v_checkEntryFile_u_udirect dtb_u_u1542) dtb_u_u1543) dtb_u_u1544) dtb_u_u1545) dtb_u_u1563) dtb_u_u1551) dtb_u_u1564) dtb_u_u1557)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1473 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (path : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1560 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect nFs) nEnv) path) _u_ueffTok) in (match dtb_u_u1560 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1561) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1561) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1562) -> (let dtb_u_u1563 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1562) in (let dtb_u_u1564 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1563)) o) in (let dtb_u_u1572 = ((((((v_isModuleFileEntry_u_udirect nFs) nEnv) nProcess) dtb_u_u1563) path) _u_ueffTok) in (if dtb_u_u1572 then ((((((((v_checkModuleFileEntry_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u1563) path) dtb_u_u1564) _u_ueffTok) else ((((((((v_checkEntryFile_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u1563) path) dtb_u_u1564) _u_ueffTok)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1880 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_ownedByPackage = (fun (pkg : Frontend_dPackages_dPkg.t_Package) (d : Base_dDiagnostic.t_Diagnostic) -> (let dir = (v_stripDotSlash (Frontend_dPackages_dPkg.v_packageDir pkg)) in (let file = (v_stripDotSlash (Base_dDiagnostic.v_diagFileOf d)) in (let prefix = (if (if (dir = ".") then true else (dir = "")) then "" else (dir ^ "/")) in (if (if ((B_dData_dString.v_startsWith (prefix ^ "lib/")) file) then true else ((B_dData_dString.v_startsWith (prefix ^ "app/")) file)) then true else ((B_dData_dString.v_startsWith (prefix ^ "test/")) file))))))

# 1891 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishWarningsDir = (fun (dtb_u_u1578 : string) (dtb_u_u1579 : string) (dtb_u_u1580 : string) (dtb_u_u1585 : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) (dtb_u_u1586 : t_CliOpts) (dtb_u_u1587 : string) (dtb_u_u1588 : int) -> (let dtb_u_u1589 = (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u1585) in (let dtb_u_u1590 = (if (if (dtb_u_u1586).f_CliOpts_optShowWarnings then true else (dtb_u_u1586).f_CliOpts_optDenyWarnings) then dtb_u_u1589 else B_dData_dList.C_List_Nil) in (Obj.repr ((fun (dtb_u_u1595 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1598 = ((((((v_printDiagList_u_udirect dtb_u_u1578) dtb_u_u1579) dtb_u_u1586) "") dtb_u_u1590) dtb_u_u1595) in (if (if (dtb_u_u1586).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1589) > 0) else false) then (let dtb_u_u1606 = (((B_dEffect_dFs.v_fsRemoveTree_u_udirect dtb_u_u1578) dtb_u_u1587) dtb_u_u1595) in (let dtb_u_u1608 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1598) } in dtb_u_u1608)) else (let dtb_u_u1611 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1588; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1598) } in dtb_u_u1611)))))))))

# 1891 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishWarningsDir_u_udirect = (fun (nFs : string) (nConsole : string) (nProcess : string) (warns : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) (o : t_CliOpts) (dir : string) (code : int) _u_ueffTok -> (let dtb_u_u1589 = (Base_dDiagnostic_dDedupe.v_dedupeWarnings warns) in (let dtb_u_u1590 = (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then dtb_u_u1589 else B_dData_dList.C_List_Nil) in (let dtb_u_u1598 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1590) _u_ueffTok) in (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1589) > 0) else false) then (let dtb_u_u1606 = (((B_dEffect_dFs.v_fsRemoveTree_u_udirect nFs) dir) _u_ueffTok) in (let dtb_u_u1608 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1598) } in dtb_u_u1608)) else (let dtb_u_u1611 = { B_dData_dTuple.f_Tuple2_t2_u0 = code; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1598) } in dtb_u_u1611))))))

# 878 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileFileEntry = (fun (dtb_u_u1613 : string) (dtb_u_u1614 : string) (dtb_u_u1615 : string) (dtb_u_u1616 : string) (dtb_u_u1617 : string) (dtb_u_u1624 : bool) (dtb_u_u1625 : string) (dtb_u_u1626 : string) (dtb_u_u1627 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1632 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1635 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect dtb_u_u1613) dtb_u_u1616) dtb_u_u1625) dtb_u_u1632) in (match dtb_u_u1635 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1636) -> (((((v_printDiag_u_udirect dtb_u_u1613) dtb_u_u1614) dtb_u_u1627) dtb_u_u1636) dtb_u_u1632)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1637) -> (let dtb_u_u1638 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1627).f_CliOpts_optRelease) dtb_u_u1637) in (let dtb_u_u1639 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1638)) dtb_u_u1627) in (let dtb_u_u1647 = (((((((((((v_compileToTarget_u_udirect dtb_u_u1613) dtb_u_u1614) dtb_u_u1615) dtb_u_u1616) dtb_u_u1617) dtb_u_u1638) dtb_u_u1625) dtb_u_u1624) dtb_u_u1626) (dtb_u_u1627).f_CliOpts_optTarget) dtb_u_u1632) in (match dtb_u_u1647 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1648) -> (((((v_printDiag_u_udirect dtb_u_u1613) dtb_u_u1614) dtb_u_u1639) dtb_u_u1648) dtb_u_u1632)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1649) -> ((((((((v_finishWarningsDir_u_udirect dtb_u_u1613) dtb_u_u1614) dtb_u_u1617) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1649)) dtb_u_u1639) dtb_u_u1626) 0) dtb_u_u1632)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))))

# 878 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (entry : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1635 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect nFs) nEnv) entry) _u_ueffTok) in (match dtb_u_u1635 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1636) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1636) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1637) -> (let dtb_u_u1638 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1637) in (let dtb_u_u1639 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1638)) o) in (let dtb_u_u1647 = (((((((((((v_compileToTarget_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1638) entry) printResult) outDir) (o).f_CliOpts_optTarget) _u_ueffTok) in (match dtb_u_u1647 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1648) -> (((((v_printDiag_u_udirect nFs) nConsole) dtb_u_u1639) dtb_u_u1648) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1649) -> ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1649)) dtb_u_u1639) outDir) 0) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 894 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compilePkgDir = (fun (dtb_u_u1650 : string) (dtb_u_u1651 : string) (dtb_u_u1652 : string) (dtb_u_u1653 : string) (dtb_u_u1654 : string) (dtb_u_u1661 : bool) (dtb_u_u1662 : string) (dtb_u_u1663 : string) (dtb_u_u1664 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1669 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1672 = (((((v_executablePackage_u_udirect dtb_u_u1650) dtb_u_u1653) "compile") dtb_u_u1662) dtb_u_u1669) in (match dtb_u_u1672 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1673) -> (((((v_printDiag_u_udirect dtb_u_u1650) dtb_u_u1651) dtb_u_u1664) dtb_u_u1673) dtb_u_u1669)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1674) -> (let dtb_u_u1675 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1674))) dtb_u_u1664) in (let dtb_u_u1683 = (((((v_appContextEff_u_udirect dtb_u_u1650) dtb_u_u1653) (dtb_u_u1664).f_CliOpts_optRelease) dtb_u_u1674) dtb_u_u1669) in (match dtb_u_u1683 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1684) -> (((((v_printDiag_u_udirect dtb_u_u1650) dtb_u_u1651) dtb_u_u1675) dtb_u_u1684) dtb_u_u1669)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1685) -> (let dtb_u_u1693 = (((((((((((v_compileToTarget_u_udirect dtb_u_u1650) dtb_u_u1651) dtb_u_u1652) dtb_u_u1653) dtb_u_u1654) dtb_u_u1685) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1674)) dtb_u_u1661) dtb_u_u1663) (dtb_u_u1664).f_CliOpts_optTarget) dtb_u_u1669) in (match dtb_u_u1693 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1694) -> (((((v_printDiag_u_udirect dtb_u_u1650) dtb_u_u1651) dtb_u_u1675) dtb_u_u1694) dtb_u_u1669)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1695) -> ((((((((v_finishWarningsDir_u_udirect dtb_u_u1650) dtb_u_u1651) dtb_u_u1654) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1695)) dtb_u_u1675) dtb_u_u1663) 0) dtb_u_u1669)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))

# 894 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compilePkgDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (dir : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1672 = (((((v_executablePackage_u_udirect nFs) nEnv) "compile") dir) _u_ueffTok) in (match dtb_u_u1672 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1673) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1673) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1674) -> (let dtb_u_u1675 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1674))) o) in (let dtb_u_u1683 = (((((v_appContextEff_u_udirect nFs) nEnv) (o).f_CliOpts_optRelease) dtb_u_u1674) _u_ueffTok) in (match dtb_u_u1683 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1684) -> (((((v_printDiag_u_udirect nFs) nConsole) dtb_u_u1675) dtb_u_u1684) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1685) -> (let dtb_u_u1693 = (((((((((((v_compileToTarget_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1685) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1674)) printResult) outDir) (o).f_CliOpts_optTarget) _u_ueffTok) in (match dtb_u_u1693 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1694) -> (((((v_printDiag_u_udirect nFs) nConsole) dtb_u_u1675) dtb_u_u1694) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1695) -> ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1695)) dtb_u_u1675) outDir) 0) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 853 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileRun = (fun (dtb_u_u1696 : string) (dtb_u_u1697 : string) (dtb_u_u1698 : string) (dtb_u_u1699 : string) (dtb_u_u1700 : string) (dtb_u_u1707 : bool) (dtb_u_u1708 : string) (dtb_u_u1709 : string) (dtb_u_u1710 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1715 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1718 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1696) dtb_u_u1708) dtb_u_u1715) in (if dtb_u_u1718 then (let dtb_u_u1726 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u1696) dtb_u_u1708) dtb_u_u1715) in (if dtb_u_u1726 then ((((((((((v_compilePkgDir_u_udirect dtb_u_u1696) dtb_u_u1697) dtb_u_u1698) dtb_u_u1699) dtb_u_u1700) dtb_u_u1707) dtb_u_u1708) dtb_u_u1709) dtb_u_u1710) dtb_u_u1715) else ((((((((((v_compileFileEntry_u_udirect dtb_u_u1696) dtb_u_u1697) dtb_u_u1698) dtb_u_u1699) dtb_u_u1700) dtb_u_u1707) dtb_u_u1708) dtb_u_u1709) dtb_u_u1710) dtb_u_u1715))) else (((v_withOpts_u_udirect dtb_u_u1710) ((v_dtPathErr dtb_u_u1697) dtb_u_u1708)) dtb_u_u1715)))))))

# 853 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileRun_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (entry : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1718 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1718 then (let dtb_u_u1726 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1726 then ((((((((((v_compilePkgDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) printResult) entry) outDir) o) _u_ueffTok) else ((((((((((v_compileFileEntry_u_udirect nFs) nConsole) nClock) nEnv) nProcess) printResult) entry) outDir) o) _u_ueffTok))) else (((v_withOpts_u_udirect o) ((v_dtPathErr nConsole) entry)) _u_ueffTok))))

# 846 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileFinish = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : t_CliOpts) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__331) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts mc4) ((v_usageErr nConsole) mc0))
  | B_dData_dMaybe.C_Maybe_Just (dtb__332) -> (((((((((v_compileRun nFs) nConsole) nClock) nEnv) nProcess) mc1) dtb__331) dtb__332) mc4)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts mc4) ((v_usageErr nConsole) mc0))
  | _ -> failwith "DT: impossible branch"
))

# 846 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileFinish_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : t_CliOpts) _u_ueffTok -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1743) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect mc4) ((v_usageErr nConsole) mc0)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1744) -> ((((((((((v_compileRun_u_udirect nFs) nConsole) nClock) nEnv) nProcess) mc1) dtb_u_u1743) dtb_u_u1744) mc4) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect mc4) ((v_usageErr nConsole) mc0)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 820 "Vuna/Compiler/Driver/CompilerCli.vuna"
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
# 820 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_compileParse_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (printResult : bool) (entry : string B_dData_dMaybe.t_Maybe) (outDir : string B_dData_dMaybe.t_Maybe) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1762 = args in (match dtb_u_u1762 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1763, dtb_u_u1764) -> (if (dtb_u_u1763 = "--no-print") then ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) false) entry) outDir) dtb_u_u1764) o) _u_ueffTok) else (if (dtb_u_u1763 = "--release") then ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1764) (v_markRelease o)) _u_ueffTok) else (if (dtb_u_u1763 = "--target") then (match dtb_u_u1764 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1765, dtb_u_u1766) -> (if (v_isKnownTarget dtb_u_u1765) then ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1766) ((v_markTarget dtb_u_u1765) o)) _u_ueffTok) else (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u1763) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u1763)) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1763))) outDir) dtb_u_u1764) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1767) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1763))) dtb_u_u1764) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1768) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u1763) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u1763)) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1763))) outDir) dtb_u_u1764) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1769) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1763))) dtb_u_u1764) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1770) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (((((((((((v_compileFinish_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 817 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) true) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o))

# 817 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> ((((((((((((v_compileParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) true) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o) _u_ueffTok))

# 1728 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildBackendOne = (fun (dtb_u_u1785 : string) (dtb_u_u1786 : string) (dtb_u_u1787 : string) (dtb_u_u1788 : string) (dtb_u_u1794 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1795 : string) (dtb_u_u1796 : bool) (dtb_u_u1797 : bool) (dtb_u_u1798 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1799 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1800 : t_CliOpts) -> (let dtb_u_u1801 = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1799) in (let dtb_u_u1802 = (dtb_u_u1795 = "native") in (let dtb_u_u1803 = (((v_buildOutDir dtb_u_u1797) dtb_u_u1798) dtb_u_u1799) in (let dtb_u_u1804 = (dtb_u_u1803 ^ "/build.sh") in (let dtb_u_u1805 = (if dtb_u_u1802 then dtb_u_u1804 else (dtb_u_u1803 ^ "/main.wat")) in (let dtb_u_u1806 = (if dtb_u_u1802 then (String.concat "" [dtb_u_u1803; "/bin/"; dtb_u_u1801]) else (dtb_u_u1803 ^ "/main.wasm")) in (Obj.repr ((fun (dtb_u_u1811 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1814 = (((((((((Driver_dTarget.v_compileBackend_u_udirect dtb_u_u1785) dtb_u_u1787) dtb_u_u1788) dtb_u_u1794) dtb_u_u1795) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1799)) true) dtb_u_u1803) dtb_u_u1811) in (match dtb_u_u1814 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1815) -> (((((v_printDiag_u_udirect dtb_u_u1785) dtb_u_u1786) dtb_u_u1800) dtb_u_u1815) dtb_u_u1811)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1816) -> (let dtb_u_u1817 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1816) in (let dtb_u_u1818 = (if dtb_u_u1802 then ((Driver_dNativeBuild.v_nativeBuildScript dtb_u_u1801) dtb_u_u1817) else (v_wasmBuildScript (dtb_u_u1800).f_CliOpts_optWasmOpt)) in (let dtb_u_u1826 = (((((Driver_dCompile_dBuildMeta.v_buildIdForEff_u_udirect dtb_u_u1785) dtb_u_u1787) dtb_u_u1788) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1799)) dtb_u_u1811) in (let dtb_u_u1834 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u1785) (dtb_u_u1803 ^ "/build-id")) (dtb_u_u1826 ^ "\n")) dtb_u_u1811) in (let dtb_u_u1842 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u1785) dtb_u_u1804) dtb_u_u1818) dtb_u_u1811) in (let dtb_u_u1848 = Obj.obj ((if dtb_u_u1796 then (Obj.repr ((fun (dtb_u_u1854 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1857 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1786) (String.concat "" ["wrote "; dtb_u_u1805; "\n"])) dtb_u_u1854) in (let dtb_u_u1859 = 0 in dtb_u_u1859))))) else (Obj.repr ((fun (dtb_u_u1865 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1866 = Obj.obj ((if dtb_u_u1802 then (((Driver_dCompile.v_ensureDirPath dtb_u_u1785) dtb_u_u1788) (dtb_u_u1803 ^ "/bin")) else (let dtb_u_u1869 = 0 in (Obj.repr ((fun (dtb_u_u1870 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1869)))))) in (let dtb_u_u1871 = (dtb_u_u1866 dtb_u_u1865) in (let dtb_u_u1879 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect dtb_u_u1788) dtb_u_u1803) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", B_dData_dList.C_List_Nil))))) dtb_u_u1865) in (if (dtb_u_u1879 = 0) then (let dtb_u_u1887 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1786) (String.concat "" ["wrote "; dtb_u_u1806; "\n"])) dtb_u_u1865) in (let dtb_u_u1889 = 0 in dtb_u_u1889)) else (let dtb_u_u1898 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1786) (if dtb_u_u1802 then (String.concat "" ["native link failed: cc exited "; (string_of_int dtb_u_u1879); "\n"]) else (String.concat "" ["wasm assembly failed: build.sh exited "; (string_of_int dtb_u_u1879); "\n"]))) dtb_u_u1865) in (let dtb_u_u1900 = 1 in dtb_u_u1900))))))))))) in (let dtb_u_u1902 = (dtb_u_u1848 dtb_u_u1811) in (if (dtb_u_u1902 = 0) then ((((((((v_finishWarningsDir_u_udirect dtb_u_u1785) dtb_u_u1786) dtb_u_u1788) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1816)) dtb_u_u1800) dtb_u_u1803) 0) dtb_u_u1811) else (let dtb_u_u1904 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1800 } in dtb_u_u1904)))))))))
  | _ -> failwith "DT: impossible branch"
))))))))))))

# 1728 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildBackendOne_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (target : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1801 = (Frontend_dPackages_dPkg.v_packageName pkg) in (let dtb_u_u1802 = (target = "native") in (let dtb_u_u1803 = (((v_buildOutDir multiOut) outM) pkg) in (let dtb_u_u1804 = (dtb_u_u1803 ^ "/build.sh") in (let dtb_u_u1805 = (if dtb_u_u1802 then dtb_u_u1804 else (dtb_u_u1803 ^ "/main.wat")) in (let dtb_u_u1806 = (if dtb_u_u1802 then (String.concat "" [dtb_u_u1803; "/bin/"; dtb_u_u1801]) else (dtb_u_u1803 ^ "/main.wasm")) in (let dtb_u_u1814 = (((((((((Driver_dTarget.v_compileBackend_u_udirect nFs) nEnv) nProcess) ctx) target) (Frontend_dPackages_dPkg.v_packageEntry pkg)) true) dtb_u_u1803) _u_ueffTok) in (match dtb_u_u1814 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1815) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1815) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1816) -> (let dtb_u_u1817 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1816) in (let dtb_u_u1818 = (if dtb_u_u1802 then ((Driver_dNativeBuild.v_nativeBuildScript dtb_u_u1801) dtb_u_u1817) else (v_wasmBuildScript (o).f_CliOpts_optWasmOpt)) in (let dtb_u_u1826 = (((((Driver_dCompile_dBuildMeta.v_buildIdForEff_u_udirect nFs) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext pkg)) _u_ueffTok) in (let dtb_u_u1834 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (dtb_u_u1803 ^ "/build-id")) (dtb_u_u1826 ^ "\n")) _u_ueffTok) in (let dtb_u_u1842 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) dtb_u_u1804) dtb_u_u1818) _u_ueffTok) in (let dtb_u_u1848 = Obj.obj ((if noCompile then (Obj.repr ((fun (dtb_u_u1854 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1857 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["wrote "; dtb_u_u1805; "\n"])) dtb_u_u1854) in (let dtb_u_u1859 = 0 in dtb_u_u1859))))) else (Obj.repr ((fun (dtb_u_u1865 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1866 = Obj.obj ((if dtb_u_u1802 then (((Driver_dCompile.v_ensureDirPath nFs) nProcess) (dtb_u_u1803 ^ "/bin")) else (let dtb_u_u1869 = 0 in (Obj.repr ((fun (dtb_u_u1870 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1869)))))) in (let dtb_u_u1871 = (dtb_u_u1866 dtb_u_u1865) in (let dtb_u_u1879 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect nProcess) dtb_u_u1803) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", B_dData_dList.C_List_Nil))))) dtb_u_u1865) in (if (dtb_u_u1879 = 0) then (let dtb_u_u1887 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["wrote "; dtb_u_u1806; "\n"])) dtb_u_u1865) in (let dtb_u_u1889 = 0 in dtb_u_u1889)) else (let dtb_u_u1898 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (if dtb_u_u1802 then (String.concat "" ["native link failed: cc exited "; (string_of_int dtb_u_u1879); "\n"]) else (String.concat "" ["wasm assembly failed: build.sh exited "; (string_of_int dtb_u_u1879); "\n"]))) dtb_u_u1865) in (let dtb_u_u1900 = 1 in dtb_u_u1900))))))))))) in (let dtb_u_u1902 = (dtb_u_u1848 _u_ueffTok) in (if (dtb_u_u1902 = 0) then ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1816)) o) dtb_u_u1803) 0) _u_ueffTok) else (let dtb_u_u1904 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u1904)))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1769 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOcamlOne = (fun (dtb_u_u1906 : string) (dtb_u_u1907 : string) (dtb_u_u1908 : string) (dtb_u_u1909 : string) (dtb_u_u1910 : string) (dtb_u_u1911 : string) (dtb_u_u1912 : string) (dtb_u_u1921 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1922 : bool) (dtb_u_u1923 : bool) (dtb_u_u1924 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1925 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1926 : t_CliOpts) -> (let dtb_u_u1927 = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1925) in (let dtb_u_u1928 = (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1925) in (Obj.repr ((fun (dtb_u_u1933 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1936 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1906) dtb_u_u1928) dtb_u_u1933) in (if dtb_u_u1936 then (let dtb_u_u1937 = (((v_buildOutDir dtb_u_u1923) dtb_u_u1924) dtb_u_u1925) in (if dtb_u_u1922 then (let dtb_u_u1945 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u1906) dtb_u_u1907) dtb_u_u1908) dtb_u_u1909) dtb_u_u1910) dtb_u_u1921) dtb_u_u1928) true) dtb_u_u1937) dtb_u_u1933) in (match dtb_u_u1945 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1946) -> (((((v_printDiag_u_udirect dtb_u_u1906) dtb_u_u1907) dtb_u_u1926) dtb_u_u1946) dtb_u_u1933)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1947) -> ((((((((v_finishWarningsDir_u_udirect dtb_u_u1906) dtb_u_u1907) dtb_u_u1910) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1947)) dtb_u_u1926) dtb_u_u1937) 0) dtb_u_u1933)
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u1948 = (String.concat "" [dtb_u_u1937; "/bin/"; dtb_u_u1927]) in (let dtb_u_u1956 = (((((((Driver_dCompile_dBuildMeta.v_metaUpToDate_u_udirect dtb_u_u1906) dtb_u_u1909) dtb_u_u1937) dtb_u_u1921) dtb_u_u1928) dtb_u_u1948) dtb_u_u1933) in (if dtb_u_u1956 then (let dtb_u_u1964 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1907) (String.concat "" ["up to date: "; dtb_u_u1948; "\n"])) dtb_u_u1933) in (let dtb_u_u1966 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1926 } in dtb_u_u1966)) else (let dtb_u_u1975 = ((((v_cleanOutDir_u_udirect dtb_u_u1906) dtb_u_u1924) dtb_u_u1937) dtb_u_u1933) in (let dtb_u_u1983 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u1906) dtb_u_u1907) dtb_u_u1908) dtb_u_u1909) dtb_u_u1910) dtb_u_u1921) dtb_u_u1928) true) dtb_u_u1937) dtb_u_u1933) in (match dtb_u_u1983 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1984) -> (((((v_printDiag_u_udirect dtb_u_u1906) dtb_u_u1907) dtb_u_u1926) dtb_u_u1984) dtb_u_u1933)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1985) -> (let dtb_u_u1993 = ((((((((((v_buildLinked_u_udirect dtb_u_u1906) dtb_u_u1907) dtb_u_u1909) dtb_u_u1910) dtb_u_u1921) dtb_u_u1928) dtb_u_u1937) dtb_u_u1927) dtb_u_u1926) dtb_u_u1933) in (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1993) = 0) then ((((((((v_finishWarningsDir_u_udirect dtb_u_u1906) dtb_u_u1907) dtb_u_u1910) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1985)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1993)) dtb_u_u1937) 0) dtb_u_u1933) else (let dtb_u_u1995 = dtb_u_u1993 in dtb_u_u1995)))
  | _ -> failwith "DT: impossible branch"
)))))))) else (let dtb_u_u2004 = (((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u1906) dtb_u_u1908) dtb_u_u1909) dtb_u_u1910) (dtb_u_u1926).f_CliOpts_optRelease) false) Driver_dCompile.v_checkScopesLib) dtb_u_u1925) dtb_u_u1933) in (match dtb_u_u2004 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2005) -> (((((v_printDiag_u_udirect dtb_u_u1906) dtb_u_u1907) dtb_u_u1926) dtb_u_u2005) dtb_u_u1933)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2006) -> (let dtb_u_u2014 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1907) (String.concat "" ["skipped (library): "; dtb_u_u1927; "\n"])) dtb_u_u1933) in (let dtb_u_u2016 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1926 } in dtb_u_u2016))
  | _ -> failwith "DT: impossible branch"
))))))))))

# 1769 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOcamlOne_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1927 = (Frontend_dPackages_dPkg.v_packageName pkg) in (let dtb_u_u1928 = (Frontend_dPackages_dPkg.v_packageEntry pkg) in (let dtb_u_u1936 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u1928) _u_ueffTok) in (if dtb_u_u1936 then (let dtb_u_u1937 = (((v_buildOutDir multiOut) outM) pkg) in (if noCompile then (let dtb_u_u1945 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) dtb_u_u1928) true) dtb_u_u1937) _u_ueffTok) in (match dtb_u_u1945 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1946) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1946) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1947) -> ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1947)) o) dtb_u_u1937) 0) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u1948 = (String.concat "" [dtb_u_u1937; "/bin/"; dtb_u_u1927]) in (let dtb_u_u1956 = (((((((Driver_dCompile_dBuildMeta.v_metaUpToDate_u_udirect nFs) nEnv) dtb_u_u1937) ctx) dtb_u_u1928) dtb_u_u1948) _u_ueffTok) in (if dtb_u_u1956 then (let dtb_u_u1964 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["up to date: "; dtb_u_u1948; "\n"])) _u_ueffTok) in (let dtb_u_u1966 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u1966)) else (let dtb_u_u1975 = ((((v_cleanOutDir_u_udirect nFs) outM) dtb_u_u1937) _u_ueffTok) in (let dtb_u_u1983 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) dtb_u_u1928) true) dtb_u_u1937) _u_ueffTok) in (match dtb_u_u1983 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1984) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u1984) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1985) -> (let dtb_u_u1993 = ((((((((((v_buildLinked_u_udirect nFs) nConsole) nEnv) nProcess) ctx) dtb_u_u1928) dtb_u_u1937) dtb_u_u1927) o) _u_ueffTok) in (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u1993) = 0) then ((((((((v_finishWarningsDir_u_udirect nFs) nConsole) nProcess) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1985)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1993)) dtb_u_u1937) 0) _u_ueffTok) else (let dtb_u_u1995 = dtb_u_u1993 in dtb_u_u1995)))
  | _ -> failwith "DT: impossible branch"
)))))))) else (let dtb_u_u2004 = (((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) false) Driver_dCompile.v_checkScopesLib) pkg) _u_ueffTok) in (match dtb_u_u2004 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2005) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2005) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2006) -> (let dtb_u_u2014 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["skipped (library): "; dtb_u_u1927; "\n"])) _u_ueffTok) in (let dtb_u_u2016 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in dtb_u_u2016))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1824 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOneGo = (fun (dtb_u_u2018 : string) (dtb_u_u2019 : string) (dtb_u_u2020 : string) (dtb_u_u2021 : string) (dtb_u_u2022 : string) (dtb_u_u2023 : string) (dtb_u_u2024 : string) (dtb_u_u2033 : bool) (dtb_u_u2034 : bool) (dtb_u_u2035 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2036 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2037 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2042 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2045 = (((((v_appContextEff_u_udirect dtb_u_u2018) dtb_u_u2021) (dtb_u_u2037).f_CliOpts_optRelease) dtb_u_u2036) dtb_u_u2042) in (match dtb_u_u2045 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2046) -> (((((v_printDiag_u_udirect dtb_u_u2018) dtb_u_u2019) dtb_u_u2037) dtb_u_u2046) dtb_u_u2042)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2047) -> (if ((dtb_u_u2037).f_CliOpts_optTarget = "wasm") then ((((((((((((v_buildBackendOne_u_udirect dtb_u_u2018) dtb_u_u2019) dtb_u_u2021) dtb_u_u2022) dtb_u_u2047) "wasm") dtb_u_u2033) dtb_u_u2034) dtb_u_u2035) dtb_u_u2036) dtb_u_u2037) dtb_u_u2042) else (if ((dtb_u_u2037).f_CliOpts_optTarget = "native") then ((((((((((((v_buildBackendOne_u_udirect dtb_u_u2018) dtb_u_u2019) dtb_u_u2021) dtb_u_u2022) dtb_u_u2047) "native") dtb_u_u2033) dtb_u_u2034) dtb_u_u2035) dtb_u_u2036) dtb_u_u2037) dtb_u_u2042) else ((((((((((((((v_buildOcamlOne_u_udirect dtb_u_u2018) dtb_u_u2019) dtb_u_u2020) dtb_u_u2021) dtb_u_u2022) dtb_u_u2023) dtb_u_u2024) dtb_u_u2047) dtb_u_u2033) dtb_u_u2034) dtb_u_u2035) dtb_u_u2036) dtb_u_u2037) dtb_u_u2042)))
  | _ -> failwith "DT: impossible branch"
))))))

# 1824 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOneGo_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2045 = (((((v_appContextEff_u_udirect nFs) nEnv) (o).f_CliOpts_optRelease) pkg) _u_ueffTok) in (match dtb_u_u2045 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2046) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2046) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2047) -> (if ((o).f_CliOpts_optTarget = "wasm") then ((((((((((((v_buildBackendOne_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u2047) "wasm") noCompile) multiOut) outM) pkg) o) _u_ueffTok) else (if ((o).f_CliOpts_optTarget = "native") then ((((((((((((v_buildBackendOne_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u2047) "native") noCompile) multiOut) outM) pkg) o) _u_ueffTok) else ((((((((((((((v_buildOcamlOne_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2047) noCompile) multiOut) outM) pkg) o) _u_ueffTok)))
  | _ -> failwith "DT: impossible branch"
)))

# 1815 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOne = (fun (dtb_u_u2048 : string) (dtb_u_u2049 : string) (dtb_u_u2050 : string) (dtb_u_u2051 : string) (dtb_u_u2052 : string) (dtb_u_u2053 : string) (dtb_u_u2054 : string) (dtb_u_u2063 : bool) (dtb_u_u2064 : bool) (dtb_u_u2065 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2066 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2067 : t_CliOpts) -> (if (dtb_u_u2067).f_CliOpts_optExplain then (Obj.repr ((fun (dtb_u_u2072 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2073 = Obj.obj ((if (v_isMachineFormat (dtb_u_u2067).f_CliOpts_optDiagFormat) then (let dtb_u_u2076 = 0 in (Obj.repr ((fun (dtb_u_u2077 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2076)))) else ((((((v_printExplainEff dtb_u_u2048) dtb_u_u2049) dtb_u_u2050) dtb_u_u2051) dtb_u_u2052) dtb_u_u2066))) in (let dtb_u_u2078 = (dtb_u_u2073 dtb_u_u2072) in (((((((((((((v_buildOneGo_u_udirect dtb_u_u2048) dtb_u_u2049) dtb_u_u2050) dtb_u_u2051) dtb_u_u2052) dtb_u_u2053) dtb_u_u2054) dtb_u_u2063) dtb_u_u2064) dtb_u_u2065) dtb_u_u2066) dtb_u_u2067) dtb_u_u2072)))))) else ((((((((((((v_buildOneGo dtb_u_u2048) dtb_u_u2049) dtb_u_u2050) dtb_u_u2051) dtb_u_u2052) dtb_u_u2053) dtb_u_u2054) dtb_u_u2063) dtb_u_u2064) dtb_u_u2065) dtb_u_u2066) dtb_u_u2067)))

# 1815 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOne_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optExplain then (let dtb_u_u2073 = Obj.obj ((if (v_isMachineFormat (o).f_CliOpts_optDiagFormat) then (let dtb_u_u2076 = 0 in (Obj.repr ((fun (dtb_u_u2077 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2076)))) else ((((((v_printExplainEff nFs) nConsole) nClock) nEnv) nProcess) pkg))) in (let dtb_u_u2078 = (dtb_u_u2073 _u_ueffTok) in (((((((((((((v_buildOneGo_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) multiOut) outM) pkg) o) _u_ueffTok))) else (((((((((((((v_buildOneGo_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) multiOut) outM) pkg) o) _u_ueffTok)))

# 1693 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_buildTargets = (fun (dtb_u_u2079 : string) (dtb_u_u2080 : string) (dtb_u_u2081 : string) (dtb_u_u2082 : string) (dtb_u_u2083 : string) (dtb_u_u2084 : string) (dtb_u_u2085 : string) (dtb_u_u2094 : bool) (dtb_u_u2095 : bool) (dtb_u_u2096 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2097 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u2098 : int) (dtb_u_u2099 : t_CliOpts) -> (match dtb_u_u2097 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2100, dtb_u_u2101) -> (Obj.repr ((fun (dtb_u_u2106 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2109 = (((((((((((((v_buildOne_u_udirect dtb_u_u2079) dtb_u_u2080) dtb_u_u2081) dtb_u_u2082) dtb_u_u2083) dtb_u_u2084) dtb_u_u2085) dtb_u_u2094) dtb_u_u2095) dtb_u_u2096) dtb_u_u2100) dtb_u_u2099) dtb_u_u2106) in (let dtb_u_u2110 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2109) > dtb_u_u2098) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2109) else dtb_u_u2098) in ((((((((((((((v_buildTargets_u_udirect dtb_u_u2079) dtb_u_u2080) dtb_u_u2081) dtb_u_u2082) dtb_u_u2083) dtb_u_u2084) dtb_u_u2085) dtb_u_u2094) dtb_u_u2095) dtb_u_u2096) dtb_u_u2101) dtb_u_u2110) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2109)) dtb_u_u2106))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2112 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2098; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2099 } in (Obj.repr ((fun (dtb_u_u2113 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2112))))
  | _ -> failwith "DT: impossible branch"
))
# 1693 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_buildTargets_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : bool) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc4 : int) (mc5 : t_CliOpts) _u_ueffTok -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2100, dtb_u_u2101) -> (let dtb_u_u2109 = (((((((((((((v_buildOne_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) mc1) mc2) dtb_u_u2100) mc5) _u_ueffTok) in (let dtb_u_u2110 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2109) > mc4) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2109) else mc4) in ((((((((((((((v_buildTargets_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) mc1) mc2) dtb_u_u2101) dtb_u_u2110) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2109)) _u_ueffTok)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2112 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = mc5 } in dtb_u_u2112)
  | _ -> failwith "DT: impossible branch"
))

# 1643 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildRun = (fun (dtb_u_u2114 : string) (dtb_u_u2115 : string) (dtb_u_u2116 : string) (dtb_u_u2117 : string) (dtb_u_u2118 : string) (dtb_u_u2119 : string) (dtb_u_u2120 : string) (dtb_u_u2129 : bool) (dtb_u_u2130 : string) (dtb_u_u2131 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2132 : string B_dData_dMaybe.t_Maybe) (dtb_u_u2133 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2138 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2141 = ((((Frontend_dPackages_dPkg.v_loadWorkspace_u_udirect dtb_u_u2114) dtb_u_u2117) dtb_u_u2130) dtb_u_u2138) in (match dtb_u_u2141 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2142) -> (((((v_printDiag_u_udirect dtb_u_u2114) dtb_u_u2115) dtb_u_u2133) dtb_u_u2142) dtb_u_u2138)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2143) -> (let dtb_u_u2151 = (((v_isSingleLibraryPackage_u_udirect dtb_u_u2114) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2143)) dtb_u_u2138) in (if dtb_u_u2151 then (((v_withOpts_u_udirect dtb_u_u2133) ((v_printErr dtb_u_u2115) (v_libraryOnlyMessage (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2143)))) dtb_u_u2138) else (match ((v_selectBuildTargets dtb_u_u2132) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2143)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2152) -> (((((v_printDiag_u_udirect dtb_u_u2114) dtb_u_u2115) dtb_u_u2133) dtb_u_u2152) dtb_u_u2138)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2153) -> ((((((((((((((v_buildTargets_u_udirect dtb_u_u2114) dtb_u_u2115) dtb_u_u2116) dtb_u_u2117) dtb_u_u2118) dtb_u_u2119) dtb_u_u2120) dtb_u_u2129) (v_workspaceMultiOut dtb_u_u2143)) dtb_u_u2131) dtb_u_u2153) 0) dtb_u_u2133) dtb_u_u2138)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))

# 1643 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildRun_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (noCompile : bool) (dir : string) (outM : string B_dData_dMaybe.t_Maybe) (pkgM : string B_dData_dMaybe.t_Maybe) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2141 = ((((Frontend_dPackages_dPkg.v_loadWorkspace_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u2141 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2142) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2142) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2143) -> (let dtb_u_u2151 = (((v_isSingleLibraryPackage_u_udirect nFs) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2143)) _u_ueffTok) in (if dtb_u_u2151 then (((v_withOpts_u_udirect o) ((v_printErr nConsole) (v_libraryOnlyMessage (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2143)))) _u_ueffTok) else (match ((v_selectBuildTargets pkgM) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u2143)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2152) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2152) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2153) -> ((((((((((((((v_buildTargets_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) (v_workspaceMultiOut dtb_u_u2143)) outM) dtb_u_u2153) 0) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 1593 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_buildParse = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (prog : string) (noCompile : bool) (out : string B_dData_dMaybe.t_Maybe) (dir : string B_dData_dMaybe.t_Maybe) (pkg : string B_dData_dMaybe.t_Maybe) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> (let nd_uscrut22 = args in (match nd_uscrut22 with
  | B_dData_dList.C_List__x58__x58_ (dtb__405, dtb__406) -> (if (dtb__405 = "--no-compile") then ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) true) out) dir) pkg) dtb__406) o) else (if (dtb__405 = "--explain") then ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb__406) (v_markExplain o)) else (if (dtb__405 = "--release") then ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb__406) (v_markRelease o)) else (if (dtb__405 = "--wasm-opt") then (match dtb__406 with
  | B_dData_dList.C_List__x58__x58_ (dtb__407, dtb__408) -> (if ((B_dData_dString.v_startsWith "-") dtb__407) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__407)) else (match (v_parseWasmOptLevel dtb__407) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__409) -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb__408) ((v_markWasmOpt dtb__409) o))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__405 = "--target") then (match dtb__406 with
  | B_dData_dList.C_List__x58__x58_ (dtb__410, dtb__411) -> (if (v_isKnownTarget dtb__410) then ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb__411) ((v_markTarget dtb__410) o)) else ((v_withOpts o) ((v_usageErr nConsole) prog)))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb__405) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__405)) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb__405))) pkg) dtb__406) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__412) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
) else (if (dtb__405 = "--out") then (match dtb__406 with
  | B_dData_dList.C_List__x58__x58_ (dtb__413, dtb__414) -> (if ((B_dData_dString.v_startsWith "-") dtb__413) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__413)) else (match out with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) (B_dData_dMaybe.C_Maybe_Just (dtb__413))) dir) pkg) dtb__414) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__415) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__405 = "--package") then (match dtb__406 with
  | B_dData_dList.C_List__x58__x58_ (dtb__416, dtb__417) -> (if ((B_dData_dString.v_startsWith "-") dtb__416) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__416)) else (match pkg with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) (B_dData_dMaybe.C_Maybe_Just (dtb__416))) dtb__417) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__418) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "-") dtb__405) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__405)) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb__405))) pkg) dtb__406) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__419) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
)))))))))
  | B_dData_dList.C_List_Nil -> ((((((((((((v_buildRun nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) (v_defaultDir dir)) out) pkg) o)
  | _ -> failwith "DT: impossible branch"
)))
# 1593 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_buildParse_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (prog : string) (noCompile : bool) (out : string B_dData_dMaybe.t_Maybe) (dir : string B_dData_dMaybe.t_Maybe) (pkg : string B_dData_dMaybe.t_Maybe) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2176 = args in (match dtb_u_u2176 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2177, dtb_u_u2178) -> (if (dtb_u_u2177 = "--no-compile") then (((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) true) out) dir) pkg) dtb_u_u2178) o) _u_ueffTok) else (if (dtb_u_u2177 = "--explain") then (((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb_u_u2178) (v_markExplain o)) _u_ueffTok) else (if (dtb_u_u2177 = "--release") then (((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb_u_u2178) (v_markRelease o)) _u_ueffTok) else (if (dtb_u_u2177 = "--wasm-opt") then (match dtb_u_u2178 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2179, dtb_u_u2180) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2179) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2179)) _u_ueffTok) else (match (v_parseWasmOptLevel dtb_u_u2179) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2181) -> (((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb_u_u2180) ((v_markWasmOpt dtb_u_u2181) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u2177 = "--target") then (match dtb_u_u2178 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2182, dtb_u_u2183) -> (if (v_isKnownTarget dtb_u_u2182) then (((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb_u_u2183) ((v_markTarget dtb_u_u2182) o)) _u_ueffTok) else (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2177) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2177)) _u_ueffTok) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2177))) pkg) dtb_u_u2178) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2184) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
) else (if (dtb_u_u2177 = "--out") then (match dtb_u_u2178 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2185, dtb_u_u2186) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2185) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2185)) _u_ueffTok) else (match out with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2185))) dir) pkg) dtb_u_u2186) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2187) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u2177 = "--package") then (match dtb_u_u2178 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2188, dtb_u_u2189) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2188) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2188)) _u_ueffTok) else (match pkg with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2188))) dtb_u_u2189) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2190) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2177) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2177)) _u_ueffTok) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2177))) pkg) dtb_u_u2178) o) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2191) -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))))
  | B_dData_dList.C_List_Nil -> (((((((((((((v_buildRun_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) (v_defaultDir dir)) out) pkg) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1590 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) false) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o))

# 1590 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (((((((((((((((v_buildParse_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) false) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o) _u_ueffTok))

# 1911 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_stripLangGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__420, dtb__421) -> (if (dtb__420 = "--lang") then (match dtb__421 with
  | B_dData_dList.C_List__x58__x58_ (dtb__422, dtb__423) -> (((v_stripLangGo dtb__423) mc1) dtb__422)
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--lang=") dtb__420) then (((v_stripLangGo dtb__421) mc1) (((B_dData_dString.v_substring (bi_natFromInt 7)) (bi_natFromInt ((String.length dtb__420) - 7))) dtb__420)) else (((v_stripLangGo dtb__421) (B_dData_dList.C_List__x58__x58_ (dtb__420, mc1))) mc2)))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 1907 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripLang = (fun (args : string B_dData_dList.t_List) -> (((v_stripLangGo args) B_dData_dList.C_List_Nil) "en"))

# 1924 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasLangFlag = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__424, dtb__425) -> (if (if (dtb__424 = "--lang") then true else ((B_dData_dString.v_startsWith "--lang=") dtb__424)) then true else (v_hasLangFlag dtb__425))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1932 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_stripContinueGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : bool) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__426, dtb__427) -> (if (dtb__426 = "--continue-on-error") then (((v_stripContinueGo dtb__427) mc1) true) else (((v_stripContinueGo dtb__427) (B_dData_dList.C_List__x58__x58_ (dtb__426, mc1))) mc2))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 1929 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripContinueOnError = (fun (args : string B_dData_dList.t_List) -> (((v_stripContinueGo args) B_dData_dList.C_List_Nil) false))

# 1980 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printRecovered = (fun (dtb_u_u2227 : string) (dtb_u_u2228 : string) (dtb_u_u2232 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2233 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2234 : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) (dtb_u_u2235 : t_CliOpts) -> (let dtb_u_u2236 = ((v_takeDiags (dtb_u_u2235).f_CliOpts_optMaxErrors) dtb_u_u2234) in (Obj.repr ((fun (dtb_u_u2241 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2244 = ((((((v_printDiagList_u_udirect dtb_u_u2227) dtb_u_u2228) dtb_u_u2235) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2232); "] "])) dtb_u_u2236) dtb_u_u2241) in (if ((B_dData_dList.v_length dtb_u_u2236) = 0) then ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2227) dtb_u_u2228) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2244)) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2232); "] "])) dtb_u_u2233) dtb_u_u2241) else (let dtb_u_u2246 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2244) } in dtb_u_u2246))))))))

# 1980 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printRecovered_u_udirect = (fun (nFs : string) (nConsole : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (ds : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2236 = ((v_takeDiags (o).f_CliOpts_optMaxErrors) ds) in (let dtb_u_u2244 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2236) _u_ueffTok) in (if ((B_dData_dList.v_length dtb_u_u2236) = 0) then ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2244)) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e) _u_ueffTok) else (let dtb_u_u2246 = { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2244) } in dtb_u_u2246)))))

# 1953 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecoverExe = (fun (dtb_u_u2248 : string) (dtb_u_u2249 : string) (dtb_u_u2250 : string) (dtb_u_u2251 : string) (dtb_u_u2257 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2258 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2259 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2264 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2267 = (((((v_appContextEff_u_udirect dtb_u_u2248) dtb_u_u2250) (dtb_u_u2259).f_CliOpts_optRelease) dtb_u_u2257) dtb_u_u2264) in (match dtb_u_u2267 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2268) -> ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2248) dtb_u_u2249) dtb_u_u2259) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2257); "] "])) dtb_u_u2268) dtb_u_u2264)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2269) -> (let dtb_u_u2277 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect dtb_u_u2248) dtb_u_u2250) dtb_u_u2251) dtb_u_u2269) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u2257)) dtb_u_u2264) in (match dtb_u_u2277 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2278) -> (((((((v_printRecovered_u_udirect dtb_u_u2248) dtb_u_u2249) dtb_u_u2257) dtb_u_u2258) dtb_u_u2278) dtb_u_u2259) dtb_u_u2264)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2279) -> ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2248) dtb_u_u2249) dtb_u_u2259) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2257); "] "])) dtb_u_u2279) dtb_u_u2264)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))

# 1953 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecoverExe_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2267 = (((((v_appContextEff_u_udirect nFs) nEnv) (o).f_CliOpts_optRelease) pkg) _u_ueffTok) in (match dtb_u_u2267 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2268) -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2268) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2269) -> (let dtb_u_u2277 = ((((((Driver_dDt_dCheck.v_dtCheckRecovering_u_udirect nFs) nEnv) nProcess) dtb_u_u2269) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (match dtb_u_u2277 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2278) -> (((((((v_printRecovered_u_udirect nFs) nConsole) pkg) e) dtb_u_u2278) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2279) -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2279) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 1967 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecoverLib = (fun (dtb_u_u2280 : string) (dtb_u_u2281 : string) (dtb_u_u2282 : string) (dtb_u_u2283 : string) (dtb_u_u2289 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2290 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2291 : t_CliOpts) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u2289) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2292) -> (Obj.repr ((fun (dtb_u_u2297 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2300 = ((((((Driver_dDt_dCheck.v_dtCheckLibraryRecovering_u_udirect dtb_u_u2280) dtb_u_u2282) dtb_u_u2283) ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u2291).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u2289))) dtb_u_u2292) dtb_u_u2297) in (match dtb_u_u2300 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2301) -> (((((((v_printRecovered_u_udirect dtb_u_u2280) dtb_u_u2281) dtb_u_u2289) dtb_u_u2290) dtb_u_u2301) dtb_u_u2291) dtb_u_u2297)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2302) -> ((((((v_printDiagWithPrefix_u_udirect dtb_u_u2280) dtb_u_u2281) dtb_u_u2291) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2289); "] "])) dtb_u_u2302) dtb_u_u2297)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_printDiagWithPrefix dtb_u_u2280) dtb_u_u2281) dtb_u_u2291) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2289); "] "])) dtb_u_u2290)
  | _ -> failwith "DT: impossible branch"
))

# 1967 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecoverLib_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2292) -> (let dtb_u_u2300 = ((((((Driver_dDt_dCheck.v_dtCheckLibraryRecovering_u_udirect nFs) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext pkg))) dtb_u_u2292) _u_ueffTok) in (match dtb_u_u2300 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2301) -> (((((((v_printRecovered_u_udirect nFs) nConsole) pkg) e) dtb_u_u2301) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2302) -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2302) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1946 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecover = (fun (dtb_u_u2303 : string) (dtb_u_u2304 : string) (dtb_u_u2305 : string) (dtb_u_u2306 : string) (dtb_u_u2312 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2313 : Base_dDiagnostic.t_Diagnostic) (dtb_u_u2314 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2319 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2322 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2303) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u2312)) dtb_u_u2319) in (if dtb_u_u2322 then ((((((((v_packageRecoverExe_u_udirect dtb_u_u2303) dtb_u_u2304) dtb_u_u2305) dtb_u_u2306) dtb_u_u2312) dtb_u_u2313) dtb_u_u2314) dtb_u_u2319) else ((((((((v_packageRecoverLib_u_udirect dtb_u_u2303) dtb_u_u2304) dtb_u_u2305) dtb_u_u2306) dtb_u_u2312) dtb_u_u2313) dtb_u_u2314) dtb_u_u2319)))))))

# 1946 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecover_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2322 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (if dtb_u_u2322 then ((((((((v_packageRecoverExe_u_udirect nFs) nConsole) nEnv) nProcess) pkg) e) o) _u_ueffTok) else ((((((((v_packageRecoverLib_u_udirect nFs) nConsole) nEnv) nProcess) pkg) e) o) _u_ueffTok))))

# 1937 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageErr = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) -> (if (o).f_CliOpts_optContinueOnError then (((((((v_packageRecover nFs) nConsole) nEnv) nProcess) pkg) e) o) else (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e)))

# 1937 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageErr_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiagnostic.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optContinueOnError then ((((((((v_packageRecover_u_udirect nFs) nConsole) nEnv) nProcess) pkg) e) o) _u_ueffTok) else ((((((v_printDiagWithPrefix_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e) _u_ueffTok)))

# 1357 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkPackageWithFixes = (fun (dtb_u_u2335 : string) (dtb_u_u2336 : string) (dtb_u_u2337 : string) (dtb_u_u2338 : string) (dtb_u_u2339 : string) (dtb_u_u2340 : string) (dtb_u_u2341 : string) (dtb_u_u2350 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2351 : bool) (dtb_u_u2352 : Driver_dCompile.t_CheckScopes) (dtb_u_u2353 : t_CliOpts) (dtb_u_u2354 : int) -> (Obj.repr ((fun (dtb_u_u2359 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2362 = (((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u2335) dtb_u_u2337) dtb_u_u2338) dtb_u_u2339) (dtb_u_u2353).f_CliOpts_optRelease) (if dtb_u_u2351 then true else (dtb_u_u2353).f_CliOpts_optFix)) dtb_u_u2352) dtb_u_u2350) dtb_u_u2359) in (match dtb_u_u2362 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2363) -> ((((((((v_checkPackageErr_u_udirect dtb_u_u2335) dtb_u_u2336) dtb_u_u2338) dtb_u_u2339) dtb_u_u2350) dtb_u_u2363) dtb_u_u2353) dtb_u_u2359)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2364) -> (let dtb_u_u2365 = ((B_dData_dList.v_filter (v_ownedByPackage dtb_u_u2350)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2364)) in (if (dtb_u_u2354 <= 0) then ((((((v_finishPackageWarnings_u_udirect dtb_u_u2335) dtb_u_u2336) dtb_u_u2350) dtb_u_u2365) dtb_u_u2353) dtb_u_u2359) else (let dtb_u_u2373 = (((v_applyFixableWarnings_u_udirect dtb_u_u2335) dtb_u_u2365) dtb_u_u2359) in (let dtb_u_u2374 = dtb_u_u2373 in (match dtb_u_u2374 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2375) -> (match dtb_u_u2375 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2376; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2377 } -> (if (dtb_u_u2376 = 0) then ((((((v_finishPackageWarnings_u_udirect dtb_u_u2335) dtb_u_u2336) dtb_u_u2350) dtb_u_u2365) dtb_u_u2353) dtb_u_u2359) else (((((((((((((v_checkPackageWithFixes_u_udirect dtb_u_u2335) dtb_u_u2336) dtb_u_u2337) dtb_u_u2338) dtb_u_u2339) dtb_u_u2340) dtb_u_u2341) dtb_u_u2350) dtb_u_u2351) dtb_u_u2352) dtb_u_u2353) (dtb_u_u2354 - 1)) dtb_u_u2359))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2378) -> (((((v_printDiag_u_udirect dtb_u_u2335) dtb_u_u2336) dtb_u_u2353) dtb_u_u2378) dtb_u_u2359)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
# 1357 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkPackageWithFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (pkg : Frontend_dPackages_dPkg.t_Package) (wantWarnings : bool) (scopes : Driver_dCompile.t_CheckScopes) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u2362 = (((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) (if wantWarnings then true else (o).f_CliOpts_optFix)) scopes) pkg) _u_ueffTok) in (match dtb_u_u2362 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2363) -> ((((((((v_checkPackageErr_u_udirect nFs) nConsole) nEnv) nProcess) pkg) dtb_u_u2363) o) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2364) -> (let dtb_u_u2365 = ((B_dData_dList.v_filter (v_ownedByPackage pkg)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2364)) in (if (passes <= 0) then ((((((v_finishPackageWarnings_u_udirect nFs) nConsole) pkg) dtb_u_u2365) o) _u_ueffTok) else (let dtb_u_u2373 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u2365) _u_ueffTok) in (let dtb_u_u2374 = dtb_u_u2373 in (match dtb_u_u2374 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2375) -> (match dtb_u_u2375 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2376; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2377 } -> (if (dtb_u_u2376 = 0) then ((((((v_finishPackageWarnings_u_udirect nFs) nConsole) pkg) dtb_u_u2365) o) _u_ueffTok) else (((((((((((((v_checkPackageWithFixes_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) pkg) wantWarnings) scopes) o) (passes - 1)) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2378) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2378) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1444 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageCode = (fun (dtb_u_u2379 : string) (dtb_u_u2380 : string) (dtb_u_u2381 : string) (dtb_u_u2382 : string) (dtb_u_u2383 : string) (dtb_u_u2384 : string) (dtb_u_u2385 : string) (dtb_u_u2394 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2395 : bool) (dtb_u_u2396 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2401 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2404 = ((((v_effectiveCheckScopes_u_udirect dtb_u_u2379) dtb_u_u2394) dtb_u_u2396) dtb_u_u2401) in (let dtb_u_u2410 = Obj.obj ((if (if (dtb_u_u2396).f_CliOpts_optExplain then (B_dData_dBool.v_not (v_isMachineFormat (dtb_u_u2396).f_CliOpts_optDiagFormat)) else false) then ((((((v_printExplainEff dtb_u_u2379) dtb_u_u2380) dtb_u_u2381) dtb_u_u2382) dtb_u_u2383) dtb_u_u2394) else (let dtb_u_u2413 = 0 in (Obj.repr ((fun (dtb_u_u2414 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2413)))))) in (let dtb_u_u2415 = (dtb_u_u2410 dtb_u_u2401) in (let dtb_u_u2421 = Obj.obj ((if (Driver_dCompile.v_checkScopesAnyPackage dtb_u_u2404) then (if (dtb_u_u2396).f_CliOpts_optFix then ((((((((((((v_checkPackageWithFixes dtb_u_u2379) dtb_u_u2380) dtb_u_u2381) dtb_u_u2382) dtb_u_u2383) dtb_u_u2384) dtb_u_u2385) dtb_u_u2394) dtb_u_u2395) dtb_u_u2404) dtb_u_u2396) v_checkFixPasses) else (Obj.repr ((fun (dtb_u_u2427 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2430 = (((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u2379) dtb_u_u2381) dtb_u_u2382) dtb_u_u2383) (dtb_u_u2396).f_CliOpts_optRelease) dtb_u_u2395) dtb_u_u2404) dtb_u_u2394) dtb_u_u2427) in (match dtb_u_u2430 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2431) -> ((((((((v_checkPackageErr_u_udirect dtb_u_u2379) dtb_u_u2380) dtb_u_u2382) dtb_u_u2383) dtb_u_u2394) dtb_u_u2431) dtb_u_u2396) dtb_u_u2427)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2432) -> ((((((v_finishPackageWarnings_u_udirect dtb_u_u2379) dtb_u_u2380) dtb_u_u2394) ((B_dData_dList.v_filter (v_ownedByPackage dtb_u_u2394)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2432))) dtb_u_u2396) dtb_u_u2427)
  | _ -> failwith "DT: impossible branch"
)))))) else (let dtb_u_u2434 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2396 } in (Obj.repr ((fun (dtb_u_u2435 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2434)))))) in (let dtb_u_u2436 = (dtb_u_u2421 dtb_u_u2401) in (if (B_dData_dBool.v_not (dtb_u_u2404).Driver_dCompile.f_CheckScopes_csTests) then (let dtb_u_u2438 = dtb_u_u2436 in dtb_u_u2438) else (let dtb_u_u2447 = (((((((v_checkPackageTests_u_udirect dtb_u_u2379) dtb_u_u2380) dtb_u_u2382) dtb_u_u2383) dtb_u_u2394) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2436)) dtb_u_u2401) in (let dtb_u_u2449 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2447) > (B_dData_dTuple_dOps.v_firstOf dtb_u_u2436)) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2447) else (B_dData_dTuple_dOps.v_firstOf dtb_u_u2436)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2447) } in dtb_u_u2449))))))))))))

# 1444 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageCode_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (pkg : Frontend_dPackages_dPkg.t_Package) (wantWarnings : bool) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2404 = ((((v_effectiveCheckScopes_u_udirect nFs) pkg) o) _u_ueffTok) in (let dtb_u_u2410 = Obj.obj ((if (if (o).f_CliOpts_optExplain then (B_dData_dBool.v_not (v_isMachineFormat (o).f_CliOpts_optDiagFormat)) else false) then ((((((v_printExplainEff nFs) nConsole) nClock) nEnv) nProcess) pkg) else (let dtb_u_u2413 = 0 in (Obj.repr ((fun (dtb_u_u2414 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2413)))))) in (let dtb_u_u2415 = (dtb_u_u2410 _u_ueffTok) in (let dtb_u_u2421 = Obj.obj ((if (Driver_dCompile.v_checkScopesAnyPackage dtb_u_u2404) then (if (o).f_CliOpts_optFix then ((((((((((((v_checkPackageWithFixes nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) pkg) wantWarnings) dtb_u_u2404) o) v_checkFixPasses) else (Obj.repr ((fun (dtb_u_u2427 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2430 = (((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) wantWarnings) dtb_u_u2404) pkg) dtb_u_u2427) in (match dtb_u_u2430 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2431) -> ((((((((v_checkPackageErr_u_udirect nFs) nConsole) nEnv) nProcess) pkg) dtb_u_u2431) o) dtb_u_u2427)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2432) -> ((((((v_finishPackageWarnings_u_udirect nFs) nConsole) pkg) ((B_dData_dList.v_filter (v_ownedByPackage pkg)) (Base_dDiagnostic_dDedupe.v_dedupeWarnings dtb_u_u2432))) o) dtb_u_u2427)
  | _ -> failwith "DT: impossible branch"
)))))) else (let dtb_u_u2434 = { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = o } in (Obj.repr ((fun (dtb_u_u2435 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2434)))))) in (let dtb_u_u2436 = (dtb_u_u2421 _u_ueffTok) in (if (B_dData_dBool.v_not (dtb_u_u2404).Driver_dCompile.f_CheckScopes_csTests) then (let dtb_u_u2438 = dtb_u_u2436 in dtb_u_u2438) else (let dtb_u_u2447 = (((((((v_checkPackageTests_u_udirect nFs) nConsole) nEnv) nProcess) pkg) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2436)) _u_ueffTok) in (let dtb_u_u2449 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2447) > (B_dData_dTuple_dOps.v_firstOf dtb_u_u2436)) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2447) else (B_dData_dTuple_dOps.v_firstOf dtb_u_u2436)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2447) } in dtb_u_u2449)))))))))

# 1093 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageSeq = (fun (dtb_u_u2451 : string) (dtb_u_u2452 : string) (dtb_u_u2453 : string) (dtb_u_u2454 : string) (dtb_u_u2455 : string) (dtb_u_u2456 : string) (dtb_u_u2457 : string) (dtb_u_u2466 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2467 : int) (dtb_u_u2468 : t_CliOpts) -> (let dtb_u_u2469 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2466))) dtb_u_u2468) in (let dtb_u_u2470 = (if (if (dtb_u_u2469).f_CliOpts_optShowWarnings then true else (dtb_u_u2469).f_CliOpts_optDenyWarnings) then true else (dtb_u_u2469).f_CliOpts_optFix) in (Obj.repr ((fun (dtb_u_u2475 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2478 = (((((((((((v_checkPackageCode_u_udirect dtb_u_u2451) dtb_u_u2452) dtb_u_u2453) dtb_u_u2454) dtb_u_u2455) dtb_u_u2456) dtb_u_u2457) dtb_u_u2466) dtb_u_u2470) dtb_u_u2469) dtb_u_u2475) in (let dtb_u_u2480 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2478) > dtb_u_u2467) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2478) else dtb_u_u2467); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2478) } in dtb_u_u2480))))))))

# 1093 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageSeq_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (pkg : Frontend_dPackages_dPkg.t_Package) (code : int) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2469 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (pkg))) o) in (let dtb_u_u2470 = (if (if (dtb_u_u2469).f_CliOpts_optShowWarnings then true else (dtb_u_u2469).f_CliOpts_optDenyWarnings) then true else (dtb_u_u2469).f_CliOpts_optFix) in (let dtb_u_u2478 = (((((((((((v_checkPackageCode_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) pkg) dtb_u_u2470) dtb_u_u2469) _u_ueffTok) in (let dtb_u_u2480 = { B_dData_dTuple.f_Tuple2_t2_u0 = (if ((B_dData_dTuple_dOps.v_firstOf dtb_u_u2478) > code) then (B_dData_dTuple_dOps.v_firstOf dtb_u_u2478) else code); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2478) } in dtb_u_u2480)))))

# 1072 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkPkgsInProcess = (fun (dtb_u_u2482 : string) (dtb_u_u2483 : string) (dtb_u_u2484 : string) (dtb_u_u2485 : string) (dtb_u_u2486 : string) (dtb_u_u2487 : string) (dtb_u_u2488 : string) (dtb_u_u2497 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u2498 : int) (dtb_u_u2499 : t_CliOpts) -> (match dtb_u_u2497 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2500, dtb_u_u2501) -> (Obj.repr ((fun (dtb_u_u2506 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2509 = (((((((((((v_checkPackageSeq_u_udirect dtb_u_u2482) dtb_u_u2483) dtb_u_u2484) dtb_u_u2485) dtb_u_u2486) dtb_u_u2487) dtb_u_u2488) dtb_u_u2500) dtb_u_u2498) dtb_u_u2499) dtb_u_u2506) in (((((((((((v_checkPkgsInProcess_u_udirect dtb_u_u2482) dtb_u_u2483) dtb_u_u2484) dtb_u_u2485) dtb_u_u2486) dtb_u_u2487) dtb_u_u2488) dtb_u_u2501) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2509)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2509)) dtb_u_u2506)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2511 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2498; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2499 } in (Obj.repr ((fun (dtb_u_u2512 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2511))))
  | _ -> failwith "DT: impossible branch"
))
# 1072 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkPkgsInProcess_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2500, dtb_u_u2501) -> (let dtb_u_u2509 = (((((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2500) mc1) mc2) _u_ueffTok) in (((((((((((v_checkPkgsInProcess_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2501) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2509)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2509)) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2511 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2511)
  | _ -> failwith "DT: impossible branch"
))

# 1084 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkRootsSeq = (fun (dtb_u_u2513 : string) (dtb_u_u2514 : string) (dtb_u_u2515 : string) (dtb_u_u2516 : string) (dtb_u_u2517 : string) (dtb_u_u2518 : string) (dtb_u_u2519 : string) (dtb_u_u2528 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u2529 : int) (dtb_u_u2530 : t_CliOpts) -> (match dtb_u_u2528 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2531, dtb_u_u2532) -> (Obj.repr ((fun (dtb_u_u2537 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2540 = (((((((((((v_checkPackageSeq_u_udirect dtb_u_u2513) dtb_u_u2514) dtb_u_u2515) dtb_u_u2516) dtb_u_u2517) dtb_u_u2518) dtb_u_u2519) dtb_u_u2531) dtb_u_u2529) dtb_u_u2530) dtb_u_u2537) in (let dtb_u_u2541 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u2540) in (if (if (dtb_u_u2530).f_CliOpts_optFailFast then (dtb_u_u2541 <> 0) else false) then (let dtb_u_u2543 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2541; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2540) } in dtb_u_u2543) else (((((((((((v_checkRootsSeq_u_udirect dtb_u_u2513) dtb_u_u2514) dtb_u_u2515) dtb_u_u2516) dtb_u_u2517) dtb_u_u2518) dtb_u_u2519) dtb_u_u2532) dtb_u_u2541) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2540)) dtb_u_u2537)))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2546 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2529; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2530 } in (Obj.repr ((fun (dtb_u_u2547 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2546))))
  | _ -> failwith "DT: impossible branch"
))
# 1084 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkRootsSeq_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2531, dtb_u_u2532) -> (let dtb_u_u2540 = (((((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2531) mc1) mc2) _u_ueffTok) in (let dtb_u_u2541 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u2540) in (if (if (mc2).f_CliOpts_optFailFast then (dtb_u_u2541 <> 0) else false) then (let dtb_u_u2543 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2541; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2540) } in dtb_u_u2543) else (((((((((((v_checkRootsSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2532) dtb_u_u2541) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2540)) _u_ueffTok))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2546 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2546)
  | _ -> failwith "DT: impossible branch"
))

# 1017 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackagesSpawn = (fun (dtb_u_u2548 : string) (dtb_u_u2549 : string) (dtb_u_u2550 : string) (dtb_u_u2551 : string) (dtb_u_u2552 : string) (dtb_u_u2553 : string) (dtb_u_u2554 : string) (dtb_u_u2563 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u2564 : int) (dtb_u_u2565 : t_CliOpts) -> (match dtb_u_u2563 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2567 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2564; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2565 } in (Obj.repr ((fun (dtb_u_u2568 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2567))))
  | _ -> (let dtb_u_u2569 = ((B_dData_dList.v_filter (fun (dtb_u_u2580 : Frontend_dPackages_dPkg.t_Package) -> (B_dData_dBool.v_not (v_isWorkspaceRoot dtb_u_u2580)))) dtb_u_u2563) in (let dtb_u_u2570 = ((B_dData_dList.v_filter v_isWorkspaceRoot) dtb_u_u2563) in (let dtb_u_u2571 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) dtb_u_u2569) in (Obj.repr ((fun (dtb_u_u2576 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2579 = (((((((((((v_checkRootsSeq_u_udirect dtb_u_u2548) dtb_u_u2549) dtb_u_u2550) dtb_u_u2551) dtb_u_u2552) dtb_u_u2553) dtb_u_u2554) dtb_u_u2570) dtb_u_u2564) dtb_u_u2565) dtb_u_u2576) in (((((((((((v_checkMemberLayers_u_udirect dtb_u_u2548) dtb_u_u2549) dtb_u_u2550) dtb_u_u2551) dtb_u_u2552) dtb_u_u2553) dtb_u_u2554) dtb_u_u2569) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2579)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2579)) dtb_u_u2576))))))))
))

# 1017 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackagesSpawn_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2567 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2567)
  | _ -> (let dtb_u_u2569 = ((B_dData_dList.v_filter (fun (dtb_u_u2580 : Frontend_dPackages_dPkg.t_Package) -> (B_dData_dBool.v_not (v_isWorkspaceRoot dtb_u_u2580)))) mc0) in (let dtb_u_u2570 = ((B_dData_dList.v_filter v_isWorkspaceRoot) mc0) in (let dtb_u_u2571 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) dtb_u_u2569) in (let dtb_u_u2579 = (((((((((((v_checkRootsSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2570) mc1) mc2) _u_ueffTok) in (((((((((((v_checkMemberLayers_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2569) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2579)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2579)) _u_ueffTok)))))
))

# 997 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackages = (fun (dtb_u_u2581 : string) (dtb_u_u2582 : string) (dtb_u_u2583 : string) (dtb_u_u2584 : string) (dtb_u_u2585 : string) (dtb_u_u2586 : string) (dtb_u_u2587 : string) (dtb_u_u2596 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u2597 : int) (dtb_u_u2598 : t_CliOpts) -> (match dtb_u_u2596 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2599, dtb_u_u2600) -> (match dtb_u_u2600 with
  | B_dData_dList.C_List_Nil -> ((((((((((v_checkPackageSeq dtb_u_u2581) dtb_u_u2582) dtb_u_u2583) dtb_u_u2584) dtb_u_u2585) dtb_u_u2586) dtb_u_u2587) dtb_u_u2599) dtb_u_u2597) dtb_u_u2598)
  | _ -> (let dtb_u_u2601 = (v_markFormatExplicit dtb_u_u2598) in (if (v_isMachineFormat (dtb_u_u2598).f_CliOpts_optDiagFormat) then ((((((((((v_checkPkgsInProcess dtb_u_u2581) dtb_u_u2582) dtb_u_u2583) dtb_u_u2584) dtb_u_u2585) dtb_u_u2586) dtb_u_u2587) dtb_u_u2596) dtb_u_u2597) dtb_u_u2601) else ((((((((((v_checkPackagesSpawn dtb_u_u2581) dtb_u_u2582) dtb_u_u2583) dtb_u_u2584) dtb_u_u2585) dtb_u_u2586) dtb_u_u2587) dtb_u_u2596) dtb_u_u2597) dtb_u_u2598)))
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2603 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u2597; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u2598 } in (Obj.repr ((fun (dtb_u_u2604 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2603))))
  | _ -> failwith "DT: impossible branch"
))

# 997 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackages_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2599, dtb_u_u2600) -> (match dtb_u_u2600 with
  | B_dData_dList.C_List_Nil -> (((((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2599) mc1) mc2) _u_ueffTok)
  | _ -> (let dtb_u_u2601 = (v_markFormatExplicit mc2) in (if (v_isMachineFormat (mc2).f_CliOpts_optDiagFormat) then (((((((((((v_checkPkgsInProcess_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) mc1) dtb_u_u2601) _u_ueffTok) else (((((((((((v_checkPackagesSpawn_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) mc1) mc2) _u_ueffTok)))
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2603 = { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 } in dtb_u_u2603)
  | _ -> failwith "DT: impossible branch"
))

# 947 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPkgDir = (fun (dtb_u_u2605 : string) (dtb_u_u2606 : string) (dtb_u_u2607 : string) (dtb_u_u2608 : string) (dtb_u_u2609 : string) (dtb_u_u2610 : string) (dtb_u_u2611 : string) (dtb_u_u2620 : string) (dtb_u_u2621 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2626 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2629 = ((((Frontend_dPackages_dPkg.v_workspacePackages_u_udirect dtb_u_u2605) dtb_u_u2608) dtb_u_u2620) dtb_u_u2626) in (match dtb_u_u2629 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2630) -> (((((v_printDiag_u_udirect dtb_u_u2605) dtb_u_u2606) dtb_u_u2621) dtb_u_u2630) dtb_u_u2626)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2631) -> (((((((((((v_checkPackages_u_udirect dtb_u_u2605) dtb_u_u2606) dtb_u_u2607) dtb_u_u2608) dtb_u_u2609) dtb_u_u2610) dtb_u_u2611) dtb_u_u2631) 0) dtb_u_u2621) dtb_u_u2626)
  | _ -> failwith "DT: impossible branch"
))))))

# 947 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPkgDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (dir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2629 = ((((Frontend_dPackages_dPkg.v_workspacePackages_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u2629 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u2630) -> (((((v_printDiag_u_udirect nFs) nConsole) o) dtb_u_u2630) _u_ueffTok)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u2631) -> (((((((((((v_checkPackages_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2631) 0) o) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 936 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkEmit = (fun (dtb_u_u2632 : string) (dtb_u_u2633 : string) (dtb_u_u2634 : string) (dtb_u_u2635 : string) (dtb_u_u2636 : string) (dtb_u_u2637 : string) (dtb_u_u2638 : string) (dtb_u_u2647 : string) (dtb_u_u2648 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2653 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2656 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2632) dtb_u_u2647) dtb_u_u2653) in (if dtb_u_u2656 then (let dtb_u_u2664 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u2632) dtb_u_u2647) dtb_u_u2653) in (if dtb_u_u2664 then ((((((((((v_checkPkgDir_u_udirect dtb_u_u2632) dtb_u_u2633) dtb_u_u2634) dtb_u_u2635) dtb_u_u2636) dtb_u_u2637) dtb_u_u2638) dtb_u_u2647) dtb_u_u2648) dtb_u_u2653) else (((((((v_checkFileEntry_u_udirect dtb_u_u2632) dtb_u_u2633) dtb_u_u2635) dtb_u_u2636) dtb_u_u2647) dtb_u_u2648) dtb_u_u2653))) else (((v_withOpts_u_udirect dtb_u_u2648) ((v_dtPathErr dtb_u_u2633) dtb_u_u2647)) dtb_u_u2653)))))))

# 936 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkEmit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (path : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2656 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u2656 then (let dtb_u_u2664 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u2664 then ((((((((((v_checkPkgDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) path) o) _u_ueffTok) else (((((((v_checkFileEntry_u_udirect nFs) nConsole) nEnv) nProcess) path) o) _u_ueffTok))) else (((v_withOpts_u_udirect o) ((v_dtPathErr nConsole) path)) _u_ueffTok))))

# 918 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : t_CliOpts) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__489, dtb__490) -> (if (dtb__489 = "--release") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb__490) (v_markRelease mc2)) else (if (dtb__489 = "--explain") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb__490) (v_markExplain mc2)) else (if (dtb__489 = "--fix") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb__490) (v_markFix mc2)) else (if (dtb__489 = "--lib") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb__490) ((v_markCheckScope Driver_dCompile.v_checkScopesLib) mc2)) else (if (dtb__489 = "--app") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb__490) ((v_markCheckScope Driver_dCompile.v_checkScopesApp) mc2)) else (if (dtb__489 = "--tests") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb__490) ((v_markCheckScope Driver_dCompile.v_checkScopesTests) mc2)) else (if (dtb__489 = "--all") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb__490) (v_markCheckAll mc2)) else (if ((B_dData_dString.v_startsWith "-") dtb__489) then ((v_withOpts mc2) (((v_removedFlag nConsole) mc0) dtb__489)) else (match dtb__490 with
  | B_dData_dList.C_List_Nil -> (((((((((v_checkEmit nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb__489) mc2)
  | _ -> ((v_withOpts mc2) ((v_usageErr nConsole) mc0))
)))))))))
  | B_dData_dList.C_List_Nil -> ((v_withOpts mc2) ((v_usageErr nConsole) mc0))
  | _ -> failwith "DT: impossible branch"
))
# 918 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : t_CliOpts) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2683, dtb_u_u2684) -> (if (dtb_u_u2683 = "--release") then (((((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb_u_u2684) (v_markRelease mc2)) _u_ueffTok) else (if (dtb_u_u2683 = "--explain") then (((((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb_u_u2684) (v_markExplain mc2)) _u_ueffTok) else (if (dtb_u_u2683 = "--fix") then (((((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb_u_u2684) (v_markFix mc2)) _u_ueffTok) else (if (dtb_u_u2683 = "--lib") then (((((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb_u_u2684) ((v_markCheckScope Driver_dCompile.v_checkScopesLib) mc2)) _u_ueffTok) else (if (dtb_u_u2683 = "--app") then (((((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb_u_u2684) ((v_markCheckScope Driver_dCompile.v_checkScopesApp) mc2)) _u_ueffTok) else (if (dtb_u_u2683 = "--tests") then (((((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb_u_u2684) ((v_markCheckScope Driver_dCompile.v_checkScopesTests) mc2)) _u_ueffTok) else (if (dtb_u_u2683 = "--all") then (((((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb_u_u2684) (v_markCheckAll mc2)) _u_ueffTok) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2683) then (((v_withOpts_u_udirect mc2) (((v_removedFlag nConsole) mc0) dtb_u_u2683)) _u_ueffTok) else (match dtb_u_u2684 with
  | B_dData_dList.C_List_Nil -> ((((((((((v_checkEmit_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2683) mc2) _u_ueffTok)
  | _ -> (((v_withOpts_u_udirect mc2) ((v_usageErr nConsole) mc0)) _u_ueffTok)
)))))))))
  | B_dData_dList.C_List_Nil -> (((v_withOpts_u_udirect mc2) ((v_usageErr nConsole) mc0)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 602 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCliFor1 = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (nTty : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> (match args with
  | B_dData_dList.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | B_dData_dList.C_List__x58__x58_ (dtb__491, dtb__492) -> (if (dtb__491 = "compile") then ((((((((v_compileArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__492) o) else (if (dtb__491 = "check") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb__492) o) else (if (dtb__491 = "build") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb__492) o) else (if (dtb__491 = "pack") then ((((((((((v_buildArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb__492) o) else (if (dtb__491 = "version") then ((v_withOpts o) ((v_printVersion nConsole) 0)) else (if (dtb__491 = "--version") then ((v_withOpts o) ((v_printVersion nConsole) 0)) else (if (dtb__491 = "seed") then ((v_withOpts o) ((((v_removedCommand nConsole) prog) "seed") "use pack --out OUT [DIR] or compile DIR OUT")) else (if (dtb__491 = "help") then ((v_withOpts o) ((v_helpFor nConsole) prog)) else (if ((B_dData_dString.v_startsWith "-") dtb__491) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__491)) else ((v_withOpts o) (((v_unknownCommand nConsole) prog) dtb__491)))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 602 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCliFor1_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (nTty : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (match args with
  | B_dData_dList.C_List_Nil -> (((v_withOpts_u_udirect o) ((v_usageErr nConsole) prog)) _u_ueffTok)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2705, dtb_u_u2706) -> (if (dtb_u_u2705 = "compile") then (((((((((v_compileArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2706) o) _u_ueffTok) else (if (dtb_u_u2705 = "check") then (((((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb_u_u2706) o) _u_ueffTok) else (if (dtb_u_u2705 = "build") then (((((((((((v_checkArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb_u_u2706) o) _u_ueffTok) else (if (dtb_u_u2705 = "pack") then (((((((((((v_buildArgs_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb_u_u2706) o) _u_ueffTok) else (if (dtb_u_u2705 = "version") then (((v_withOpts_u_udirect o) ((v_printVersion nConsole) 0)) _u_ueffTok) else (if (dtb_u_u2705 = "--version") then (((v_withOpts_u_udirect o) ((v_printVersion nConsole) 0)) _u_ueffTok) else (if (dtb_u_u2705 = "seed") then (((v_withOpts_u_udirect o) ((((v_removedCommand nConsole) prog) "seed") "use pack --out OUT [DIR] or compile DIR OUT")) _u_ueffTok) else (if (dtb_u_u2705 = "help") then (((v_withOpts_u_udirect o) ((v_helpFor nConsole) prog)) _u_ueffTok) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2705) then (((v_withOpts_u_udirect o) (((v_removedFlag nConsole) prog) dtb_u_u2705)) _u_ueffTok) else (((v_withOpts_u_udirect o) (((v_unknownCommand nConsole) prog) dtb_u_u2705)) _u_ueffTok))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 537 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCliFor = (fun (dtb_u_u2707 : string) (dtb_u_u2708 : string) (dtb_u_u2709 : string) (dtb_u_u2710 : string) (dtb_u_u2711 : string) (dtb_u_u2712 : string) (dtb_u_u2713 : string) (dtb_u_u2714 : string) (dtb_u_u2724 : string) (dtb_u_u2725 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2730 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2733 = ((B_dEffect_dTty.v_ttyIsTty_u_udirect dtb_u_u2714) dtb_u_u2730) in (let dtb_u_u2734 = (v_stripDiagFormat dtb_u_u2725) in (let dtb_u_u2735 = (v_stripLang (B_dData_dTuple_dOps.v_firstOf dtb_u_u2734)) in (let dtb_u_u2736 = (v_stripMaxErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u2735)) in (let dtb_u_u2737 = (v_stripDenyWarnings (B_dData_dTuple_dOps.v_firstOf dtb_u_u2736)) in (let dtb_u_u2738 = (v_stripContinueOnError dtb_u_u2737) in (let dtb_u_u2739 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2735) in (let dtb_u_u2740 = (match (B_dData_dTuple_dOps.v_secondOf dtb_u_u2734) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2750) -> dtb_u_u2750
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u2739 = "en") then (if dtb_u_u2733 then "human" else "short") else "human")
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u2741 = { f_CliOpts_optDiagFormat = dtb_u_u2740; f_CliOpts_optDiagLang = dtb_u_u2739; f_CliOpts_optLangExplicit = (v_hasLangFlag dtb_u_u2725); f_CliOpts_optDenyWarnings = (v_hasDenyWarnings dtb_u_u2725); f_CliOpts_optShowWarnings = (if (v_hasDenyWarnings dtb_u_u2725) then true else (v_hasShowWarnings dtb_u_u2725)); f_CliOpts_optFormatExplicit = (v_hasFormatFlag dtb_u_u2725); f_CliOpts_optWarningsExplicit = (if (v_hasDenyWarnings dtb_u_u2725) then true else (v_hasShowWarnings dtb_u_u2725)); f_CliOpts_optDenyExplicit = (v_hasDenyWarnings dtb_u_u2725); f_CliOpts_optMaxErrors = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2736); f_CliOpts_optContinueOnError = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2738); f_CliOpts_optSarifItems = B_dData_dList.C_List_Nil; f_CliOpts_optRelease = false; f_CliOpts_optShowCascade = (v_hasShowCascade dtb_u_u2725); f_CliOpts_optWithSources = (v_hasWithSources dtb_u_u2725); f_CliOpts_optFailFast = (v_hasFailFast dtb_u_u2725); f_CliOpts_optTarget = "ocaml"; f_CliOpts_optWasmOpt = 3; f_CliOpts_optExplain = false; f_CliOpts_optFix = false; f_CliOpts_optCheckScopes = B_dData_dMaybe.C_Maybe_Nothing } in (if (v_anyHelp (B_dData_dTuple_dOps.v_firstOf dtb_u_u2738)) then (((v_helpFor_u_udirect dtb_u_u2708) dtb_u_u2724) dtb_u_u2730) else (let dtb_u_u2749 = ((((((((((((v_runCompilerCliFor1_u_udirect dtb_u_u2707) dtb_u_u2708) dtb_u_u2709) dtb_u_u2710) dtb_u_u2711) dtb_u_u2712) dtb_u_u2713) dtb_u_u2714) dtb_u_u2724) (v_stripFailFast (v_stripWithSources (v_stripShowCascade (B_dData_dTuple_dOps.v_firstOf dtb_u_u2738))))) dtb_u_u2741) dtb_u_u2730) in ((((((v_flushSarif_u_udirect dtb_u_u2707) dtb_u_u2708) dtb_u_u2710) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2749)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2749)) dtb_u_u2730))))))))))))))))

# 537 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCliFor_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (nTty : string) (prog : string) (args : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2733 = ((B_dEffect_dTty.v_ttyIsTty_u_udirect nTty) _u_ueffTok) in (let dtb_u_u2734 = (v_stripDiagFormat args) in (let dtb_u_u2735 = (v_stripLang (B_dData_dTuple_dOps.v_firstOf dtb_u_u2734)) in (let dtb_u_u2736 = (v_stripMaxErrors (B_dData_dTuple_dOps.v_firstOf dtb_u_u2735)) in (let dtb_u_u2737 = (v_stripDenyWarnings (B_dData_dTuple_dOps.v_firstOf dtb_u_u2736)) in (let dtb_u_u2738 = (v_stripContinueOnError dtb_u_u2737) in (let dtb_u_u2739 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2735) in (let dtb_u_u2740 = (match (B_dData_dTuple_dOps.v_secondOf dtb_u_u2734) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2750) -> dtb_u_u2750
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u2739 = "en") then (if dtb_u_u2733 then "human" else "short") else "human")
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u2741 = { f_CliOpts_optDiagFormat = dtb_u_u2740; f_CliOpts_optDiagLang = dtb_u_u2739; f_CliOpts_optLangExplicit = (v_hasLangFlag args); f_CliOpts_optDenyWarnings = (v_hasDenyWarnings args); f_CliOpts_optShowWarnings = (if (v_hasDenyWarnings args) then true else (v_hasShowWarnings args)); f_CliOpts_optFormatExplicit = (v_hasFormatFlag args); f_CliOpts_optWarningsExplicit = (if (v_hasDenyWarnings args) then true else (v_hasShowWarnings args)); f_CliOpts_optDenyExplicit = (v_hasDenyWarnings args); f_CliOpts_optMaxErrors = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2736); f_CliOpts_optContinueOnError = (B_dData_dTuple_dOps.v_secondOf dtb_u_u2738); f_CliOpts_optSarifItems = B_dData_dList.C_List_Nil; f_CliOpts_optRelease = false; f_CliOpts_optShowCascade = (v_hasShowCascade args); f_CliOpts_optWithSources = (v_hasWithSources args); f_CliOpts_optFailFast = (v_hasFailFast args); f_CliOpts_optTarget = "ocaml"; f_CliOpts_optWasmOpt = 3; f_CliOpts_optExplain = false; f_CliOpts_optFix = false; f_CliOpts_optCheckScopes = B_dData_dMaybe.C_Maybe_Nothing } in (if (v_anyHelp (B_dData_dTuple_dOps.v_firstOf dtb_u_u2738)) then (((v_helpFor_u_udirect nConsole) prog) _u_ueffTok) else (let dtb_u_u2749 = ((((((((((((v_runCompilerCliFor1_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) nTty) prog) (v_stripFailFast (v_stripWithSources (v_stripShowCascade (B_dData_dTuple_dOps.v_firstOf dtb_u_u2738))))) dtb_u_u2741) _u_ueffTok) in ((((((v_flushSarif_u_udirect nFs) nConsole) nEnv) (B_dData_dTuple_dOps.v_firstOf dtb_u_u2749)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u2749)) _u_ueffTok)))))))))))))

# 73 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCli = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (nTty : string) (args : string B_dData_dList.t_List) -> ((((((((((v_runCompilerCliFor nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) nTty) "vuna") args))

# 73 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCli_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (nTty : string) (args : string B_dData_dList.t_List) _u_ueffTok -> (((((((((((v_runCompilerCliFor_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) nTty) "vuna") args) _u_ueffTok))

# 77 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optDiagFormat = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__498; f_CliOpts_optDiagLang = dtb__499; f_CliOpts_optLangExplicit = dtb__500; f_CliOpts_optDenyWarnings = dtb__501; f_CliOpts_optShowWarnings = dtb__502; f_CliOpts_optFormatExplicit = dtb__503; f_CliOpts_optWarningsExplicit = dtb__504; f_CliOpts_optDenyExplicit = dtb__505; f_CliOpts_optMaxErrors = dtb__506; f_CliOpts_optContinueOnError = dtb__507; f_CliOpts_optSarifItems = dtb__508; f_CliOpts_optRelease = dtb__509; f_CliOpts_optShowCascade = dtb__510; f_CliOpts_optWithSources = dtb__511; f_CliOpts_optFailFast = dtb__512; f_CliOpts_optTarget = dtb__513; f_CliOpts_optWasmOpt = dtb__514; f_CliOpts_optExplain = dtb__515; f_CliOpts_optFix = dtb__516; f_CliOpts_optCheckScopes = dtb__517 } -> dtb__498
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optDiagLang = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__518; f_CliOpts_optDiagLang = dtb__519; f_CliOpts_optLangExplicit = dtb__520; f_CliOpts_optDenyWarnings = dtb__521; f_CliOpts_optShowWarnings = dtb__522; f_CliOpts_optFormatExplicit = dtb__523; f_CliOpts_optWarningsExplicit = dtb__524; f_CliOpts_optDenyExplicit = dtb__525; f_CliOpts_optMaxErrors = dtb__526; f_CliOpts_optContinueOnError = dtb__527; f_CliOpts_optSarifItems = dtb__528; f_CliOpts_optRelease = dtb__529; f_CliOpts_optShowCascade = dtb__530; f_CliOpts_optWithSources = dtb__531; f_CliOpts_optFailFast = dtb__532; f_CliOpts_optTarget = dtb__533; f_CliOpts_optWasmOpt = dtb__534; f_CliOpts_optExplain = dtb__535; f_CliOpts_optFix = dtb__536; f_CliOpts_optCheckScopes = dtb__537 } -> dtb__519
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optLangExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__538; f_CliOpts_optDiagLang = dtb__539; f_CliOpts_optLangExplicit = dtb__540; f_CliOpts_optDenyWarnings = dtb__541; f_CliOpts_optShowWarnings = dtb__542; f_CliOpts_optFormatExplicit = dtb__543; f_CliOpts_optWarningsExplicit = dtb__544; f_CliOpts_optDenyExplicit = dtb__545; f_CliOpts_optMaxErrors = dtb__546; f_CliOpts_optContinueOnError = dtb__547; f_CliOpts_optSarifItems = dtb__548; f_CliOpts_optRelease = dtb__549; f_CliOpts_optShowCascade = dtb__550; f_CliOpts_optWithSources = dtb__551; f_CliOpts_optFailFast = dtb__552; f_CliOpts_optTarget = dtb__553; f_CliOpts_optWasmOpt = dtb__554; f_CliOpts_optExplain = dtb__555; f_CliOpts_optFix = dtb__556; f_CliOpts_optCheckScopes = dtb__557 } -> dtb__540
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optDenyWarnings = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__558; f_CliOpts_optDiagLang = dtb__559; f_CliOpts_optLangExplicit = dtb__560; f_CliOpts_optDenyWarnings = dtb__561; f_CliOpts_optShowWarnings = dtb__562; f_CliOpts_optFormatExplicit = dtb__563; f_CliOpts_optWarningsExplicit = dtb__564; f_CliOpts_optDenyExplicit = dtb__565; f_CliOpts_optMaxErrors = dtb__566; f_CliOpts_optContinueOnError = dtb__567; f_CliOpts_optSarifItems = dtb__568; f_CliOpts_optRelease = dtb__569; f_CliOpts_optShowCascade = dtb__570; f_CliOpts_optWithSources = dtb__571; f_CliOpts_optFailFast = dtb__572; f_CliOpts_optTarget = dtb__573; f_CliOpts_optWasmOpt = dtb__574; f_CliOpts_optExplain = dtb__575; f_CliOpts_optFix = dtb__576; f_CliOpts_optCheckScopes = dtb__577 } -> dtb__561
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optShowWarnings = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__578; f_CliOpts_optDiagLang = dtb__579; f_CliOpts_optLangExplicit = dtb__580; f_CliOpts_optDenyWarnings = dtb__581; f_CliOpts_optShowWarnings = dtb__582; f_CliOpts_optFormatExplicit = dtb__583; f_CliOpts_optWarningsExplicit = dtb__584; f_CliOpts_optDenyExplicit = dtb__585; f_CliOpts_optMaxErrors = dtb__586; f_CliOpts_optContinueOnError = dtb__587; f_CliOpts_optSarifItems = dtb__588; f_CliOpts_optRelease = dtb__589; f_CliOpts_optShowCascade = dtb__590; f_CliOpts_optWithSources = dtb__591; f_CliOpts_optFailFast = dtb__592; f_CliOpts_optTarget = dtb__593; f_CliOpts_optWasmOpt = dtb__594; f_CliOpts_optExplain = dtb__595; f_CliOpts_optFix = dtb__596; f_CliOpts_optCheckScopes = dtb__597 } -> dtb__582
  | _ -> failwith "DT: impossible branch"
))

# 82 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optFormatExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__598; f_CliOpts_optDiagLang = dtb__599; f_CliOpts_optLangExplicit = dtb__600; f_CliOpts_optDenyWarnings = dtb__601; f_CliOpts_optShowWarnings = dtb__602; f_CliOpts_optFormatExplicit = dtb__603; f_CliOpts_optWarningsExplicit = dtb__604; f_CliOpts_optDenyExplicit = dtb__605; f_CliOpts_optMaxErrors = dtb__606; f_CliOpts_optContinueOnError = dtb__607; f_CliOpts_optSarifItems = dtb__608; f_CliOpts_optRelease = dtb__609; f_CliOpts_optShowCascade = dtb__610; f_CliOpts_optWithSources = dtb__611; f_CliOpts_optFailFast = dtb__612; f_CliOpts_optTarget = dtb__613; f_CliOpts_optWasmOpt = dtb__614; f_CliOpts_optExplain = dtb__615; f_CliOpts_optFix = dtb__616; f_CliOpts_optCheckScopes = dtb__617 } -> dtb__603
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optWarningsExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__618; f_CliOpts_optDiagLang = dtb__619; f_CliOpts_optLangExplicit = dtb__620; f_CliOpts_optDenyWarnings = dtb__621; f_CliOpts_optShowWarnings = dtb__622; f_CliOpts_optFormatExplicit = dtb__623; f_CliOpts_optWarningsExplicit = dtb__624; f_CliOpts_optDenyExplicit = dtb__625; f_CliOpts_optMaxErrors = dtb__626; f_CliOpts_optContinueOnError = dtb__627; f_CliOpts_optSarifItems = dtb__628; f_CliOpts_optRelease = dtb__629; f_CliOpts_optShowCascade = dtb__630; f_CliOpts_optWithSources = dtb__631; f_CliOpts_optFailFast = dtb__632; f_CliOpts_optTarget = dtb__633; f_CliOpts_optWasmOpt = dtb__634; f_CliOpts_optExplain = dtb__635; f_CliOpts_optFix = dtb__636; f_CliOpts_optCheckScopes = dtb__637 } -> dtb__624
  | _ -> failwith "DT: impossible branch"
))

# 84 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optDenyExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__638; f_CliOpts_optDiagLang = dtb__639; f_CliOpts_optLangExplicit = dtb__640; f_CliOpts_optDenyWarnings = dtb__641; f_CliOpts_optShowWarnings = dtb__642; f_CliOpts_optFormatExplicit = dtb__643; f_CliOpts_optWarningsExplicit = dtb__644; f_CliOpts_optDenyExplicit = dtb__645; f_CliOpts_optMaxErrors = dtb__646; f_CliOpts_optContinueOnError = dtb__647; f_CliOpts_optSarifItems = dtb__648; f_CliOpts_optRelease = dtb__649; f_CliOpts_optShowCascade = dtb__650; f_CliOpts_optWithSources = dtb__651; f_CliOpts_optFailFast = dtb__652; f_CliOpts_optTarget = dtb__653; f_CliOpts_optWasmOpt = dtb__654; f_CliOpts_optExplain = dtb__655; f_CliOpts_optFix = dtb__656; f_CliOpts_optCheckScopes = dtb__657 } -> dtb__645
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optMaxErrors = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__658; f_CliOpts_optDiagLang = dtb__659; f_CliOpts_optLangExplicit = dtb__660; f_CliOpts_optDenyWarnings = dtb__661; f_CliOpts_optShowWarnings = dtb__662; f_CliOpts_optFormatExplicit = dtb__663; f_CliOpts_optWarningsExplicit = dtb__664; f_CliOpts_optDenyExplicit = dtb__665; f_CliOpts_optMaxErrors = dtb__666; f_CliOpts_optContinueOnError = dtb__667; f_CliOpts_optSarifItems = dtb__668; f_CliOpts_optRelease = dtb__669; f_CliOpts_optShowCascade = dtb__670; f_CliOpts_optWithSources = dtb__671; f_CliOpts_optFailFast = dtb__672; f_CliOpts_optTarget = dtb__673; f_CliOpts_optWasmOpt = dtb__674; f_CliOpts_optExplain = dtb__675; f_CliOpts_optFix = dtb__676; f_CliOpts_optCheckScopes = dtb__677 } -> dtb__666
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optContinueOnError = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__678; f_CliOpts_optDiagLang = dtb__679; f_CliOpts_optLangExplicit = dtb__680; f_CliOpts_optDenyWarnings = dtb__681; f_CliOpts_optShowWarnings = dtb__682; f_CliOpts_optFormatExplicit = dtb__683; f_CliOpts_optWarningsExplicit = dtb__684; f_CliOpts_optDenyExplicit = dtb__685; f_CliOpts_optMaxErrors = dtb__686; f_CliOpts_optContinueOnError = dtb__687; f_CliOpts_optSarifItems = dtb__688; f_CliOpts_optRelease = dtb__689; f_CliOpts_optShowCascade = dtb__690; f_CliOpts_optWithSources = dtb__691; f_CliOpts_optFailFast = dtb__692; f_CliOpts_optTarget = dtb__693; f_CliOpts_optWasmOpt = dtb__694; f_CliOpts_optExplain = dtb__695; f_CliOpts_optFix = dtb__696; f_CliOpts_optCheckScopes = dtb__697 } -> dtb__687
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optSarifItems = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__698; f_CliOpts_optDiagLang = dtb__699; f_CliOpts_optLangExplicit = dtb__700; f_CliOpts_optDenyWarnings = dtb__701; f_CliOpts_optShowWarnings = dtb__702; f_CliOpts_optFormatExplicit = dtb__703; f_CliOpts_optWarningsExplicit = dtb__704; f_CliOpts_optDenyExplicit = dtb__705; f_CliOpts_optMaxErrors = dtb__706; f_CliOpts_optContinueOnError = dtb__707; f_CliOpts_optSarifItems = dtb__708; f_CliOpts_optRelease = dtb__709; f_CliOpts_optShowCascade = dtb__710; f_CliOpts_optWithSources = dtb__711; f_CliOpts_optFailFast = dtb__712; f_CliOpts_optTarget = dtb__713; f_CliOpts_optWasmOpt = dtb__714; f_CliOpts_optExplain = dtb__715; f_CliOpts_optFix = dtb__716; f_CliOpts_optCheckScopes = dtb__717 } -> dtb__708
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optRelease = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__718; f_CliOpts_optDiagLang = dtb__719; f_CliOpts_optLangExplicit = dtb__720; f_CliOpts_optDenyWarnings = dtb__721; f_CliOpts_optShowWarnings = dtb__722; f_CliOpts_optFormatExplicit = dtb__723; f_CliOpts_optWarningsExplicit = dtb__724; f_CliOpts_optDenyExplicit = dtb__725; f_CliOpts_optMaxErrors = dtb__726; f_CliOpts_optContinueOnError = dtb__727; f_CliOpts_optSarifItems = dtb__728; f_CliOpts_optRelease = dtb__729; f_CliOpts_optShowCascade = dtb__730; f_CliOpts_optWithSources = dtb__731; f_CliOpts_optFailFast = dtb__732; f_CliOpts_optTarget = dtb__733; f_CliOpts_optWasmOpt = dtb__734; f_CliOpts_optExplain = dtb__735; f_CliOpts_optFix = dtb__736; f_CliOpts_optCheckScopes = dtb__737 } -> dtb__729
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optShowCascade = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__738; f_CliOpts_optDiagLang = dtb__739; f_CliOpts_optLangExplicit = dtb__740; f_CliOpts_optDenyWarnings = dtb__741; f_CliOpts_optShowWarnings = dtb__742; f_CliOpts_optFormatExplicit = dtb__743; f_CliOpts_optWarningsExplicit = dtb__744; f_CliOpts_optDenyExplicit = dtb__745; f_CliOpts_optMaxErrors = dtb__746; f_CliOpts_optContinueOnError = dtb__747; f_CliOpts_optSarifItems = dtb__748; f_CliOpts_optRelease = dtb__749; f_CliOpts_optShowCascade = dtb__750; f_CliOpts_optWithSources = dtb__751; f_CliOpts_optFailFast = dtb__752; f_CliOpts_optTarget = dtb__753; f_CliOpts_optWasmOpt = dtb__754; f_CliOpts_optExplain = dtb__755; f_CliOpts_optFix = dtb__756; f_CliOpts_optCheckScopes = dtb__757 } -> dtb__750
  | _ -> failwith "DT: impossible branch"
))

# 90 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optWithSources = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__758; f_CliOpts_optDiagLang = dtb__759; f_CliOpts_optLangExplicit = dtb__760; f_CliOpts_optDenyWarnings = dtb__761; f_CliOpts_optShowWarnings = dtb__762; f_CliOpts_optFormatExplicit = dtb__763; f_CliOpts_optWarningsExplicit = dtb__764; f_CliOpts_optDenyExplicit = dtb__765; f_CliOpts_optMaxErrors = dtb__766; f_CliOpts_optContinueOnError = dtb__767; f_CliOpts_optSarifItems = dtb__768; f_CliOpts_optRelease = dtb__769; f_CliOpts_optShowCascade = dtb__770; f_CliOpts_optWithSources = dtb__771; f_CliOpts_optFailFast = dtb__772; f_CliOpts_optTarget = dtb__773; f_CliOpts_optWasmOpt = dtb__774; f_CliOpts_optExplain = dtb__775; f_CliOpts_optFix = dtb__776; f_CliOpts_optCheckScopes = dtb__777 } -> dtb__771
  | _ -> failwith "DT: impossible branch"
))

# 91 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optFailFast = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__778; f_CliOpts_optDiagLang = dtb__779; f_CliOpts_optLangExplicit = dtb__780; f_CliOpts_optDenyWarnings = dtb__781; f_CliOpts_optShowWarnings = dtb__782; f_CliOpts_optFormatExplicit = dtb__783; f_CliOpts_optWarningsExplicit = dtb__784; f_CliOpts_optDenyExplicit = dtb__785; f_CliOpts_optMaxErrors = dtb__786; f_CliOpts_optContinueOnError = dtb__787; f_CliOpts_optSarifItems = dtb__788; f_CliOpts_optRelease = dtb__789; f_CliOpts_optShowCascade = dtb__790; f_CliOpts_optWithSources = dtb__791; f_CliOpts_optFailFast = dtb__792; f_CliOpts_optTarget = dtb__793; f_CliOpts_optWasmOpt = dtb__794; f_CliOpts_optExplain = dtb__795; f_CliOpts_optFix = dtb__796; f_CliOpts_optCheckScopes = dtb__797 } -> dtb__792
  | _ -> failwith "DT: impossible branch"
))

# 92 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optTarget = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__798; f_CliOpts_optDiagLang = dtb__799; f_CliOpts_optLangExplicit = dtb__800; f_CliOpts_optDenyWarnings = dtb__801; f_CliOpts_optShowWarnings = dtb__802; f_CliOpts_optFormatExplicit = dtb__803; f_CliOpts_optWarningsExplicit = dtb__804; f_CliOpts_optDenyExplicit = dtb__805; f_CliOpts_optMaxErrors = dtb__806; f_CliOpts_optContinueOnError = dtb__807; f_CliOpts_optSarifItems = dtb__808; f_CliOpts_optRelease = dtb__809; f_CliOpts_optShowCascade = dtb__810; f_CliOpts_optWithSources = dtb__811; f_CliOpts_optFailFast = dtb__812; f_CliOpts_optTarget = dtb__813; f_CliOpts_optWasmOpt = dtb__814; f_CliOpts_optExplain = dtb__815; f_CliOpts_optFix = dtb__816; f_CliOpts_optCheckScopes = dtb__817 } -> dtb__813
  | _ -> failwith "DT: impossible branch"
))

# 93 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optWasmOpt = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__818; f_CliOpts_optDiagLang = dtb__819; f_CliOpts_optLangExplicit = dtb__820; f_CliOpts_optDenyWarnings = dtb__821; f_CliOpts_optShowWarnings = dtb__822; f_CliOpts_optFormatExplicit = dtb__823; f_CliOpts_optWarningsExplicit = dtb__824; f_CliOpts_optDenyExplicit = dtb__825; f_CliOpts_optMaxErrors = dtb__826; f_CliOpts_optContinueOnError = dtb__827; f_CliOpts_optSarifItems = dtb__828; f_CliOpts_optRelease = dtb__829; f_CliOpts_optShowCascade = dtb__830; f_CliOpts_optWithSources = dtb__831; f_CliOpts_optFailFast = dtb__832; f_CliOpts_optTarget = dtb__833; f_CliOpts_optWasmOpt = dtb__834; f_CliOpts_optExplain = dtb__835; f_CliOpts_optFix = dtb__836; f_CliOpts_optCheckScopes = dtb__837 } -> dtb__834
  | _ -> failwith "DT: impossible branch"
))

# 94 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optExplain = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__838; f_CliOpts_optDiagLang = dtb__839; f_CliOpts_optLangExplicit = dtb__840; f_CliOpts_optDenyWarnings = dtb__841; f_CliOpts_optShowWarnings = dtb__842; f_CliOpts_optFormatExplicit = dtb__843; f_CliOpts_optWarningsExplicit = dtb__844; f_CliOpts_optDenyExplicit = dtb__845; f_CliOpts_optMaxErrors = dtb__846; f_CliOpts_optContinueOnError = dtb__847; f_CliOpts_optSarifItems = dtb__848; f_CliOpts_optRelease = dtb__849; f_CliOpts_optShowCascade = dtb__850; f_CliOpts_optWithSources = dtb__851; f_CliOpts_optFailFast = dtb__852; f_CliOpts_optTarget = dtb__853; f_CliOpts_optWasmOpt = dtb__854; f_CliOpts_optExplain = dtb__855; f_CliOpts_optFix = dtb__856; f_CliOpts_optCheckScopes = dtb__857 } -> dtb__855
  | _ -> failwith "DT: impossible branch"
))

# 96 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optFix = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__858; f_CliOpts_optDiagLang = dtb__859; f_CliOpts_optLangExplicit = dtb__860; f_CliOpts_optDenyWarnings = dtb__861; f_CliOpts_optShowWarnings = dtb__862; f_CliOpts_optFormatExplicit = dtb__863; f_CliOpts_optWarningsExplicit = dtb__864; f_CliOpts_optDenyExplicit = dtb__865; f_CliOpts_optMaxErrors = dtb__866; f_CliOpts_optContinueOnError = dtb__867; f_CliOpts_optSarifItems = dtb__868; f_CliOpts_optRelease = dtb__869; f_CliOpts_optShowCascade = dtb__870; f_CliOpts_optWithSources = dtb__871; f_CliOpts_optFailFast = dtb__872; f_CliOpts_optTarget = dtb__873; f_CliOpts_optWasmOpt = dtb__874; f_CliOpts_optExplain = dtb__875; f_CliOpts_optFix = dtb__876; f_CliOpts_optCheckScopes = dtb__877 } -> dtb__876
  | _ -> failwith "DT: impossible branch"
))

# 98 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optCheckScopes = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__878; f_CliOpts_optDiagLang = dtb__879; f_CliOpts_optLangExplicit = dtb__880; f_CliOpts_optDenyWarnings = dtb__881; f_CliOpts_optShowWarnings = dtb__882; f_CliOpts_optFormatExplicit = dtb__883; f_CliOpts_optWarningsExplicit = dtb__884; f_CliOpts_optDenyExplicit = dtb__885; f_CliOpts_optMaxErrors = dtb__886; f_CliOpts_optContinueOnError = dtb__887; f_CliOpts_optSarifItems = dtb__888; f_CliOpts_optRelease = dtb__889; f_CliOpts_optShowCascade = dtb__890; f_CliOpts_optWithSources = dtb__891; f_CliOpts_optFailFast = dtb__892; f_CliOpts_optTarget = dtb__893; f_CliOpts_optWasmOpt = dtb__894; f_CliOpts_optExplain = dtb__895; f_CliOpts_optFix = dtb__896; f_CliOpts_optCheckScopes = dtb__897 } -> dtb__897
  | _ -> failwith "DT: impossible branch"
))

# 1169 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_reStart = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__898; f_RangeEdit_reEnd = dtb__899; f_RangeEdit_reText = dtb__900 } -> dtb__898
  | _ -> failwith "DT: impossible branch"
))

# 1170 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_reEnd = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__901; f_RangeEdit_reEnd = dtb__902; f_RangeEdit_reText = dtb__903 } -> dtb__902
  | _ -> failwith "DT: impossible branch"
))

# 1171 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_reText = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__904; f_RangeEdit_reEnd = dtb__905; f_RangeEdit_reText = dtb__906 } -> dtb__906
  | _ -> failwith "DT: impossible branch"
))

# 1284 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_pfPath = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__907; f_PreparedFix_pfText = dtb__908; f_PreparedFix_pfCount = dtb__909 } -> dtb__907
  | _ -> failwith "DT: impossible branch"
))

# 1285 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_pfText = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__910; f_PreparedFix_pfText = dtb__911; f_PreparedFix_pfCount = dtb__912 } -> dtb__911
  | _ -> failwith "DT: impossible branch"
))

# 1286 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_pfCount = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__913; f_PreparedFix_pfText = dtb__914; f_PreparedFix_pfCount = dtb__915 } -> dtb__915
  | _ -> failwith "DT: impossible branch"
))
