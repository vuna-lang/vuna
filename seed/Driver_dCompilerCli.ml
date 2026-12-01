open Vuna_runtime
type t_CliOpts = { f_CliOpts_optDiagFormat : string; f_CliOpts_optDiagLang : string; f_CliOpts_optLangExplicit : bool; f_CliOpts_optDenyWarnings : bool; f_CliOpts_optShowWarnings : bool; f_CliOpts_optFormatExplicit : bool; f_CliOpts_optWarningsExplicit : bool; f_CliOpts_optDenyExplicit : bool; f_CliOpts_optMaxErrors : int; f_CliOpts_optContinueOnError : bool; f_CliOpts_optSarifItems : Base_dDiag.t_Diagnostic B_dData_dList.t_List; f_CliOpts_optRelease : bool; f_CliOpts_optShowCascade : bool; f_CliOpts_optWithSources : bool; f_CliOpts_optFailFast : bool; f_CliOpts_optTarget : string; f_CliOpts_optWasmOpt : int; f_CliOpts_optExplain : bool; f_CliOpts_optFix : bool }
and t_RangeEdit = { f_RangeEdit_reStart : int; f_RangeEdit_reEnd : int; f_RangeEdit_reText : string }
and t_PreparedFix = { f_PreparedFix_pfPath : string; f_PreparedFix_pfText : string; f_PreparedFix_pfCount : int }

# 48 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compilerUsageLines = (fun (prog : string) -> (String.concat "" ["  "; prog; " compile [--no-print] [--release] [--target ocaml|wasm|native] (<entry.vuna> | <package-dir>) <out-dir>\n  "; prog; " check [--release] [--continue-on-error] [--fix] (<file.vuna> | <package-dir>)\n  <file.vuna>            \229\184\166 module \229\164\180\230\151\182\230\140\137\229\186\147\230\168\161\229\157\151\230\163\128\230\159\165\239\188\136\229\140\133\228\184\138\228\184\139\230\150\135\239\188\137\239\188\140\229\144\166\229\136\153\230\140\137\229\133\165\229\143\163\230\150\135\228\187\182\n  --fix                  \229\186\148\231\148\168\229\143\175\229\174\137\229\133\168\232\135\170\229\138\168\228\191\174\229\164\141\231\154\132 warning suggestion\239\188\136\229\189\147\229\137\141\239\188\154\230\156\170\228\189\191\231\148\168 import\239\188\137\n  "; prog; " build [--release] [--continue-on-error] (<file.vuna> | <package-dir>)\n  "; prog; " pack [--release] [--no-compile] [--out DIR] [--package NAME] [--target ocaml|wasm|native] [--wasm-opt N] [DIR]\n  --no-print             \231\188\150\232\175\145\231\148\159\230\136\144\231\154\132\231\168\139\229\186\143\228\184\141\230\137\147\229\141\176 main \231\187\147\230\158\156\239\188\136\233\187\152\232\174\164\230\137\147\229\141\176\239\188\137\n  --release              \229\143\145\229\184\131\230\158\132\229\187\186\239\188\154\230\139\146\231\187\157 assert / todo \231\173\137\232\176\131\232\175\149\228\184\147\231\148\168\230\158\132\233\128\160\n  --wasm-opt N           wasm \228\186\167\231\137\169\231\154\132 binaryen \228\188\152\229\140\150\231\186\167\229\136\171\239\188\1360\226\128\1473\239\188\140\233\187\152\232\174\164 3\239\188\1550 = \228\184\141\228\188\152\229\140\150\239\188\137\n  --continue-on-error    \229\164\154\233\148\153\232\175\175\239\188\154\233\128\144\228\184\170\229\174\154\228\185\137\230\148\182\233\155\134\239\188\136\229\164\177\232\180\165\229\174\154\228\185\137\229\155\158\230\187\154\229\144\142\232\183\179\232\191\135\239\188\155\228\187\133\229\133\165\229\143\163\230\150\135\228\187\182\230\136\150\229\186\147\229\140\133\239\188\137\n  "; prog; " version, --version  \230\152\190\231\164\186\231\137\136\230\156\172\n  "; prog; " help, -h\n"]))

# 63 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compilerUsage = (fun (prog : string) -> ("usage:\n" ^ (v_compilerUsageLines prog)))

# 94 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_defaultCliOpts = { f_CliOpts_optDiagFormat = "short"; f_CliOpts_optDiagLang = "en"; f_CliOpts_optLangExplicit = false; f_CliOpts_optDenyWarnings = false; f_CliOpts_optShowWarnings = false; f_CliOpts_optFormatExplicit = false; f_CliOpts_optWarningsExplicit = false; f_CliOpts_optDenyExplicit = false; f_CliOpts_optMaxErrors = 20; f_CliOpts_optContinueOnError = false; f_CliOpts_optSarifItems = B_dData_dList.C_List_Nil; f_CliOpts_optRelease = false; f_CliOpts_optShowCascade = false; f_CliOpts_optWithSources = false; f_CliOpts_optFailFast = false; f_CliOpts_optTarget = "ocaml"; f_CliOpts_optWasmOpt = 3; f_CliOpts_optExplain = false; f_CliOpts_optFix = false }

# 118 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markRelease = (fun (o : t_CliOpts) -> { o with f_CliOpts_optRelease = true })

# 122 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markExplain = (fun (o : t_CliOpts) -> { o with f_CliOpts_optExplain = true })

# 126 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markFix = (fun (o : t_CliOpts) -> { o with f_CliOpts_optFix = true })

# 130 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markWasmOpt = (fun (n : int) (o : t_CliOpts) -> { o with f_CliOpts_optWasmOpt = n })

# 134 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markTarget = (fun (t : string) (o : t_CliOpts) -> { f_CliOpts_optDiagFormat = (o).f_CliOpts_optDiagFormat; f_CliOpts_optDiagLang = (o).f_CliOpts_optDiagLang; f_CliOpts_optLangExplicit = (o).f_CliOpts_optLangExplicit; f_CliOpts_optDenyWarnings = (o).f_CliOpts_optDenyWarnings; f_CliOpts_optShowWarnings = (o).f_CliOpts_optShowWarnings; f_CliOpts_optFormatExplicit = (o).f_CliOpts_optFormatExplicit; f_CliOpts_optWarningsExplicit = (o).f_CliOpts_optWarningsExplicit; f_CliOpts_optDenyExplicit = (o).f_CliOpts_optDenyExplicit; f_CliOpts_optMaxErrors = (o).f_CliOpts_optMaxErrors; f_CliOpts_optContinueOnError = (o).f_CliOpts_optContinueOnError; f_CliOpts_optSarifItems = (o).f_CliOpts_optSarifItems; f_CliOpts_optRelease = (o).f_CliOpts_optRelease; f_CliOpts_optShowCascade = (o).f_CliOpts_optShowCascade; f_CliOpts_optWithSources = (o).f_CliOpts_optWithSources; f_CliOpts_optFailFast = (o).f_CliOpts_optFailFast; f_CliOpts_optTarget = t; f_CliOpts_optWasmOpt = (o).f_CliOpts_optWasmOpt; f_CliOpts_optExplain = (o).f_CliOpts_optExplain; f_CliOpts_optFix = (o).f_CliOpts_optFix })

# 159 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markFormatExplicit = (fun (o : t_CliOpts) -> { f_CliOpts_optDiagFormat = (o).f_CliOpts_optDiagFormat; f_CliOpts_optDiagLang = (o).f_CliOpts_optDiagLang; f_CliOpts_optLangExplicit = (o).f_CliOpts_optLangExplicit; f_CliOpts_optDenyWarnings = (o).f_CliOpts_optDenyWarnings; f_CliOpts_optShowWarnings = (o).f_CliOpts_optShowWarnings; f_CliOpts_optFormatExplicit = true; f_CliOpts_optWarningsExplicit = (o).f_CliOpts_optWarningsExplicit; f_CliOpts_optDenyExplicit = (o).f_CliOpts_optDenyExplicit; f_CliOpts_optMaxErrors = (o).f_CliOpts_optMaxErrors; f_CliOpts_optContinueOnError = (o).f_CliOpts_optContinueOnError; f_CliOpts_optSarifItems = (o).f_CliOpts_optSarifItems; f_CliOpts_optRelease = (o).f_CliOpts_optRelease; f_CliOpts_optShowCascade = (o).f_CliOpts_optShowCascade; f_CliOpts_optWithSources = (o).f_CliOpts_optWithSources; f_CliOpts_optFailFast = (o).f_CliOpts_optFailFast; f_CliOpts_optTarget = (o).f_CliOpts_optTarget; f_CliOpts_optWasmOpt = (o).f_CliOpts_optWasmOpt; f_CliOpts_optExplain = (o).f_CliOpts_optExplain; f_CliOpts_optFix = (o).f_CliOpts_optFix })

# 183 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_withOpts = (fun (dtb_u_u12 : t_CliOpts) (dtb_u_u13 : int B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u18 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u19 = Obj.obj (dtb_u_u13) in (let dtb_u_u21 = (dtb_u_u19 dtb_u_u18) in (let dtb_u_u23 = { B_dData_dPair.f_Pair_first = dtb_u_u21; B_dData_dPair.f_Pair_second = dtb_u_u12 } in dtb_u_u23)))))))

# 183 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_withOpts_u_udirect = (fun (o : t_CliOpts) (m : int B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u19 = Obj.obj (m) in (let dtb_u_u21 = (dtb_u_u19 _u_ueffTok) in (let dtb_u_u23 = { B_dData_dPair.f_Pair_first = dtb_u_u21; B_dData_dPair.f_Pair_second = o } in dtb_u_u23))))

# 189 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_diagExitFor = (fun (d : Base_dDiag.t_Diagnostic) -> (if (d).Base_dDiag.f_Diagnostic_diagInternal then 70 else (match (d).Base_dDiag.f_Diagnostic_diagSeverity with
  | Base_dDiag.C_Severity_SevError -> 1
  | _ -> 0
)))

# 225 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_applyManifestOpts = (fun (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dMaybe.t_Maybe) (mc1 : t_CliOpts) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2) -> (let man = (dtb__2).Frontend_dPackages_dPkg.f_Package_packageManifest in (let fmt0 = (match (man).Frontend_dManifest.f_Manifest_manifestDiagFormat with
  | B_dData_dMaybe.C_Maybe_Just (dtb__7) -> dtb__7
  | B_dData_dMaybe.C_Maybe_Nothing -> (mc1).f_CliOpts_optDiagFormat
  | _ -> failwith "DT: impossible branch"
) in (let lang = (if (mc1).f_CliOpts_optLangExplicit then (mc1).f_CliOpts_optDiagLang else (match (man).Frontend_dManifest.f_Manifest_manifestDiagLang with
  | B_dData_dMaybe.C_Maybe_Just (dtb__6) -> dtb__6
  | B_dData_dMaybe.C_Maybe_Nothing -> (mc1).f_CliOpts_optDiagLang
  | _ -> failwith "DT: impossible branch"
)) in (let fmt = (if (mc1).f_CliOpts_optFormatExplicit then (mc1).f_CliOpts_optDiagFormat else (if (lang = "en") then fmt0 else (if (((B_dTrait_dEq.v__x61__x61_ (B_dData_dMaybe.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua B_dData_dString.v_Eq_u018fc178ff3df1b4_uString)) (man).Frontend_dManifest.f_Manifest_manifestDiagFormat) B_dData_dMaybe.C_Maybe_Nothing) then "human" else fmt0))) in (let showW = (if (mc1).f_CliOpts_optWarningsExplicit then (mc1).f_CliOpts_optShowWarnings else (match (man).Frontend_dManifest.f_Manifest_manifestDiagWarnings with
  | B_dData_dMaybe.C_Maybe_Just (dtb__5) -> dtb__5
  | B_dData_dMaybe.C_Maybe_Nothing -> (mc1).f_CliOpts_optShowWarnings
  | _ -> failwith "DT: impossible branch"
)) in (let deny = (if (mc1).f_CliOpts_optDenyExplicit then (mc1).f_CliOpts_optDenyWarnings else (match (man).Frontend_dManifest.f_Manifest_manifestDiagDenyWarnings with
  | B_dData_dMaybe.C_Maybe_Just (dtb__4) -> dtb__4
  | B_dData_dMaybe.C_Maybe_Nothing -> (mc1).f_CliOpts_optDenyWarnings
  | _ -> failwith "DT: impossible branch"
)) in (let showW2 = (if deny then true else showW) in (let maxE = (match (man).Frontend_dManifest.f_Manifest_manifestDiagMaxErrors with
  | B_dData_dMaybe.C_Maybe_Just (dtb__3) -> dtb__3
  | B_dData_dMaybe.C_Maybe_Nothing -> (mc1).f_CliOpts_optMaxErrors
  | _ -> failwith "DT: impossible branch"
) in { f_CliOpts_optDiagFormat = fmt; f_CliOpts_optDiagLang = lang; f_CliOpts_optLangExplicit = (mc1).f_CliOpts_optLangExplicit; f_CliOpts_optDenyWarnings = deny; f_CliOpts_optShowWarnings = showW2; f_CliOpts_optFormatExplicit = (mc1).f_CliOpts_optFormatExplicit; f_CliOpts_optWarningsExplicit = (mc1).f_CliOpts_optWarningsExplicit; f_CliOpts_optDenyExplicit = (mc1).f_CliOpts_optDenyExplicit; f_CliOpts_optMaxErrors = maxE; f_CliOpts_optContinueOnError = (mc1).f_CliOpts_optContinueOnError; f_CliOpts_optSarifItems = (mc1).f_CliOpts_optSarifItems; f_CliOpts_optRelease = (mc1).f_CliOpts_optRelease; f_CliOpts_optShowCascade = (mc1).f_CliOpts_optShowCascade; f_CliOpts_optWithSources = (mc1).f_CliOpts_optWithSources; f_CliOpts_optFailFast = (mc1).f_CliOpts_optFailFast; f_CliOpts_optTarget = (mc1).f_CliOpts_optTarget; f_CliOpts_optWasmOpt = (mc1).f_CliOpts_optWasmOpt; f_CliOpts_optExplain = (mc1).f_CliOpts_optExplain; f_CliOpts_optFix = (mc1).f_CliOpts_optFix }))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 222 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_applyDiagConfig = (fun (m : Frontend_dPackages_dPkg.t_Package B_dData_dMaybe.t_Maybe) (o : t_CliOpts) -> ((v_applyManifestOpts m) o))

# 288 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_maxErrorsOf = (fun (o : t_CliOpts) -> (if (o).f_CliOpts_optFailFast then 1 else (o).f_CliOpts_optMaxErrors))

# 296 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_takeDiagsGo = (fun (mc0 : int) (mc1 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__9) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (dtb__8, ((v_takeDiagsGo (mc0 - 1)) dtb__9))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 292 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_takeDiags = (fun (n : int) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (if (n <= 0) then ds else ((v_takeDiagsGo n) ds)))

# 301 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripDenyWarnings = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__10, dtb__11) -> (if (if (if (dtb__10 = "--deny-warnings") then true else (dtb__10 = "--warnings")) then true else (dtb__10 = "-W")) then (v_stripDenyWarnings dtb__11) else (B_dData_dList.C_List__x58__x58_ (dtb__10, (v_stripDenyWarnings dtb__11))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 310 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasDenyWarnings = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__12, dtb__13) -> (if (dtb__12 = "--deny-warnings") then true else (v_hasDenyWarnings dtb__13))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 315 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasShowCascade = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__14, dtb__15) -> (if (dtb__14 = "--show-cascade") then true else (v_hasShowCascade dtb__15))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 319 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripShowCascade = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__16, dtb__17) -> (if (dtb__16 = "--show-cascade") then (v_stripShowCascade dtb__17) else (B_dData_dList.C_List__x58__x58_ (dtb__16, (v_stripShowCascade dtb__17))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 324 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasWithSources = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__18, dtb__19) -> (if (dtb__18 = "--with-sources") then true else (v_hasWithSources dtb__19))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 328 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasFailFast = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__20, dtb__21) -> (if (dtb__20 = "--fail-fast") then true else (v_hasFailFast dtb__21))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 332 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripFailFast = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__22, dtb__23) -> (if (dtb__22 = "--fail-fast") then (v_stripFailFast dtb__23) else (B_dData_dList.C_List__x58__x58_ (dtb__22, (v_stripFailFast dtb__23))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 337 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripWithSources = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__24, dtb__25) -> (if (dtb__24 = "--with-sources") then (v_stripWithSources dtb__25) else (B_dData_dList.C_List__x58__x58_ (dtb__24, (v_stripWithSources dtb__25))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 356 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_memStr = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__26, dtb__27) -> (if (mc0 = dtb__26) then true else ((v_memStr mc0) dtb__27))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 347 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_labelFiles = (fun (mc0 : Base_dDiag.t_Label B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__28, dtb__29) -> ((v_labelFiles dtb__29) (match (dtb__28).Base_dDiag.f_Label_labelSpan with
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | B_dData_dMaybe.C_Maybe_Just (dtb__30) -> (if (if ((dtb__30).Base_dSource.f_Span_spanFile = "") then true else ((v_memStr (dtb__30).Base_dSource.f_Span_spanFile) mc1)) then mc1 else (B_dData_dList.C_List__x58__x58_ ((dtb__30).Base_dSource.f_Span_spanFile, mc1)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 343 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_collectLabelFiles = (fun (mc0 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__31, dtb__32) -> ((v_collectLabelFiles dtb__32) ((v_labelFiles (dtb__31).Base_dDiag.f_Diagnostic_diagLabels) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 361 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_lastSlashGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__33, dtb__34) -> (((v_lastSlashGo dtb__34) (mc1 + 1)) (if (dtb__33 = 47) then mc1 else mc2))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 365 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_lastSlashIndexOf = (fun (s : string) -> (((v_lastSlashGo (B_dData_dList.dtp_unpack s)) 0) (0 - 1)))

# 368 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_dirOf = (fun (path : string) -> (let n = (v_lastSlashIndexOf path) in (if (n < 0) then "." else (if (n = 0) then "/" else (((B_dData_dString.v_substring 0) (bi_natFromInt n)) path)))))

# 374 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripPathPrefix = (fun (base : string) (file : string) -> (if ((B_dData_dString.v_startsWith (base ^ "/")) file) then (((B_dData_dString.v_substring (bi_natFromInt ((String.length base) + 1))) (bi_natFromInt (((String.length file) - (String.length base)) - 1))) file) else file))

# 387 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_splitSlashGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__35, dtb__36) -> (if (dtb__35 = 47) then (((v_splitSlashGo dtb__36) B_dData_dList.C_List_Nil) (B_dData_dList.C_List__x58__x58_ ((B_dData_dList.dtp_pack (B_dData_dList.v_reverse mc1)), mc2))) else (((v_splitSlashGo dtb__36) (B_dData_dList.C_List__x58__x58_ (dtb__35, mc1))) mc2))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ ((B_dData_dList.dtp_pack (B_dData_dList.v_reverse mc1)), mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 384 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_splitSlash = (fun (s : string) -> (((v_splitSlashGo (B_dData_dList.dtp_unpack s)) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil))

# 395 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_moduleOfRel = (fun (rel : string) -> (let rel1 = (if ((B_dData_dString.v_startsWith "lib/") rel) then (((B_dData_dString.v_substring (bi_natFromInt 4)) (bi_natFromInt ((String.length rel) - 4))) rel) else (if ((B_dData_dString.v_startsWith "app/") rel) then (((B_dData_dString.v_substring (bi_natFromInt 4)) (bi_natFromInt ((String.length rel) - 4))) rel) else rel)) in (let rel2 = (if ((B_dData_dString.v_endsWith ".vuna") rel1) then (((B_dData_dString.v_substring 0) (bi_natFromInt ((String.length rel1) - 5))) rel1) else rel1) in ((B_dData_dString.v_join ".") (v_splitSlash rel2)))))

# 409 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_findPkgRootGo = (fun (dtb_u_u107 : string) (dtb_u_u110 : int) (dtb_u_u111 : string) -> (if (dtb_u_u110 <= 0) then (let dtb_u_u113 = { B_dData_dPair.f_Pair_first = ""; B_dData_dPair.f_Pair_second = "" } in (Obj.repr ((fun (dtb_u_u114 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u113)))) else (let dtb_u_u115 = (if (dtb_u_u111 = "/") then "/vuna.toml" else (dtb_u_u111 ^ "/vuna.toml")) in (Obj.repr ((fun (dtb_u_u120 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u123 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u107) dtb_u_u115) dtb_u_u120) in (if dtb_u_u123 then (let dtb_u_u131 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u107) dtb_u_u115) dtb_u_u120) in (let dtb_u_u132 = (match ((Frontend_dManifest.v_parseManifest dtb_u_u115) dtb_u_u131) with
  | Base_dDiag.C_Check_OkC (dtb_u_u136) -> (match (dtb_u_u136).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u137) -> dtb_u_u137
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u138) -> ""
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u134 = { B_dData_dPair.f_Pair_first = dtb_u_u111; B_dData_dPair.f_Pair_second = dtb_u_u132 } in dtb_u_u134))) else (if (if (dtb_u_u111 = "/") then true else (dtb_u_u111 = ".")) then (let dtb_u_u140 = { B_dData_dPair.f_Pair_first = ""; B_dData_dPair.f_Pair_second = "" } in dtb_u_u140) else ((Obj.magic (((v_findPkgRootGo dtb_u_u107) (dtb_u_u110 - 1)) (v_dirOf dtb_u_u111))) dtb_u_u120))))))))))
# 409 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_findPkgRootGo_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u113 = { B_dData_dPair.f_Pair_first = ""; B_dData_dPair.f_Pair_second = "" } in dtb_u_u113) else (let dtb_u_u115 = (if (dir = "/") then "/vuna.toml" else (dir ^ "/vuna.toml")) in (let dtb_u_u123 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u115) _u_ueffTok) in (if dtb_u_u123 then (let dtb_u_u131 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u115) _u_ueffTok) in (let dtb_u_u132 = (match ((Frontend_dManifest.v_parseManifest dtb_u_u115) dtb_u_u131) with
  | Base_dDiag.C_Check_OkC (dtb_u_u136) -> (match (dtb_u_u136).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u137) -> dtb_u_u137
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u138) -> ""
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u134 = { B_dData_dPair.f_Pair_first = dir; B_dData_dPair.f_Pair_second = dtb_u_u132 } in dtb_u_u134))) else (if (if (dir = "/") then true else (dir = ".")) then (let dtb_u_u140 = { B_dData_dPair.f_Pair_first = ""; B_dData_dPair.f_Pair_second = "" } in dtb_u_u140) else ((Obj.magic (((v_findPkgRootGo nFs) (fuel - 1)) (v_dirOf dir))) _u_ueffTok)))))))

# 432 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_sourceRefEff = (fun (dtb_u_u142 : string) (dtb_u_u143 : string) (dtb_u_u147 : string) -> (Obj.repr ((fun (dtb_u_u152 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u155 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u143) dtb_u_u147) dtb_u_u152) in (let dtb_u_u163 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u142) dtb_u_u155) dtb_u_u152) in (let dtb_u_u169 = Obj.obj ((if dtb_u_u163 then (Obj.repr ((fun (dtb_u_u175 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u178 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u142) dtb_u_u155) dtb_u_u175) in (let dtb_u_u180 = (string_of_int (Loader_dFingerprint.v_textHashOf dtb_u_u178)) in dtb_u_u180))))) else (let dtb_u_u183 = "" in (Obj.repr ((fun (dtb_u_u184 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u183)))))) in (let dtb_u_u185 = (dtb_u_u169 dtb_u_u152) in (let dtb_u_u193 = ((((v_findPkgRootGo_u_udirect dtb_u_u142) 12) (v_dirOf dtb_u_u155)) dtb_u_u152) in (let dtb_u_u194 = (B_dData_dPair.v_firstOf dtb_u_u193) in (let dtb_u_u195 = (B_dData_dPair.v_secondOf dtb_u_u193) in (let dtb_u_u196 = (if (dtb_u_u194 = "") then dtb_u_u147 else ((v_stripPathPrefix dtb_u_u194) dtb_u_u155)) in (let dtb_u_u198 = { Base_dDiag_dFormat.f_SourceRef_srcFile = dtb_u_u147; Base_dDiag_dFormat.f_SourceRef_srcDigest = dtb_u_u185; Base_dDiag_dFormat.f_SourceRef_srcPackage = dtb_u_u195; Base_dDiag_dFormat.f_SourceRef_srcModule = (v_moduleOfRel dtb_u_u196); Base_dDiag_dFormat.f_SourceRef_srcRelPath = dtb_u_u196 } in dtb_u_u198)))))))))))))

# 432 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_sourceRefEff_u_udirect = (fun (nFs : string) (nEnv : string) (file : string) _u_ueffTok -> (let dtb_u_u155 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) file) _u_ueffTok) in (let dtb_u_u163 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u155) _u_ueffTok) in (let dtb_u_u169 = Obj.obj ((if dtb_u_u163 then (Obj.repr ((fun (dtb_u_u175 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u178 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u155) dtb_u_u175) in (let dtb_u_u180 = (string_of_int (Loader_dFingerprint.v_textHashOf dtb_u_u178)) in dtb_u_u180))))) else (let dtb_u_u183 = "" in (Obj.repr ((fun (dtb_u_u184 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u183)))))) in (let dtb_u_u185 = (dtb_u_u169 _u_ueffTok) in (let dtb_u_u193 = ((((v_findPkgRootGo_u_udirect nFs) 12) (v_dirOf dtb_u_u155)) _u_ueffTok) in (let dtb_u_u194 = (B_dData_dPair.v_firstOf dtb_u_u193) in (let dtb_u_u195 = (B_dData_dPair.v_secondOf dtb_u_u193) in (let dtb_u_u196 = (if (dtb_u_u194 = "") then file else ((v_stripPathPrefix dtb_u_u194) dtb_u_u155)) in (let dtb_u_u198 = { Base_dDiag_dFormat.f_SourceRef_srcFile = file; Base_dDiag_dFormat.f_SourceRef_srcDigest = dtb_u_u185; Base_dDiag_dFormat.f_SourceRef_srcPackage = dtb_u_u195; Base_dDiag_dFormat.f_SourceRef_srcModule = (v_moduleOfRel dtb_u_u196); Base_dDiag_dFormat.f_SourceRef_srcRelPath = dtb_u_u196 } in dtb_u_u198))))))))))

# 451 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_sourcePairsEff = (fun (dtb_u_u200 : string) (dtb_u_u201 : string) (dtb_u_u205 : string B_dData_dList.t_List) -> (match dtb_u_u205 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u206, dtb_u_u207) -> (Obj.repr ((fun (dtb_u_u212 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u215 = ((((v_sourcePairsEff_u_udirect dtb_u_u200) dtb_u_u201) dtb_u_u207) dtb_u_u212) in (let dtb_u_u223 = ((((v_sourceRefEff_u_udirect dtb_u_u200) dtb_u_u201) dtb_u_u206) dtb_u_u212) in (let dtb_u_u225 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u223, dtb_u_u215)) in dtb_u_u225))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u228 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u229 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u228))))
  | _ -> failwith "DT: impossible branch"
))
# 451 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_sourcePairsEff_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : string B_dData_dList.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u206, dtb_u_u207) -> (let dtb_u_u215 = ((((v_sourcePairsEff_u_udirect nFs) nEnv) dtb_u_u207) _u_ueffTok) in (let dtb_u_u223 = ((((v_sourceRefEff_u_udirect nFs) nEnv) dtb_u_u206) _u_ueffTok) in (let dtb_u_u225 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u223, dtb_u_u215)) in dtb_u_u225)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u228 = B_dData_dList.C_List_Nil in dtb_u_u228)
  | _ -> failwith "DT: impossible branch"
))

# 199 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_flushSarif = (fun (dtb_u_u230 : string) (dtb_u_u231 : string) (dtb_u_u232 : string) (dtb_u_u237 : int) (dtb_u_u238 : t_CliOpts) -> (let dtb_u_u239 = ((v_takeDiags (dtb_u_u238).f_CliOpts_optMaxErrors) (dtb_u_u238).f_CliOpts_optSarifItems) in (if ((dtb_u_u238).f_CliOpts_optDiagFormat = "sarif") then (Obj.repr ((fun (dtb_u_u244 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u247 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u231) ((Base_dDiag_dFormat.v_renderSarif dtb_u_u239) ^ "\n")) dtb_u_u244) in (let dtb_u_u249 = dtb_u_u237 in dtb_u_u249))))) else (if ((dtb_u_u238).f_CliOpts_optDiagFormat = "json") then (if (dtb_u_u238).f_CliOpts_optWithSources then (Obj.repr ((fun (dtb_u_u255 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u258 = ((((v_sourcePairsEff_u_udirect dtb_u_u230) dtb_u_u232) (B_dData_dList.v_reverse ((v_collectLabelFiles dtb_u_u239) B_dData_dList.C_List_Nil))) dtb_u_u255) in (let dtb_u_u266 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u231) ((((Base_dDiag_dFormat.v_renderJsonListWithSources (dtb_u_u238).f_CliOpts_optDiagLang) dtb_u_u239) dtb_u_u258) ^ "\n")) dtb_u_u255) in (let dtb_u_u268 = dtb_u_u237 in dtb_u_u268)))))) else (Obj.repr ((fun (dtb_u_u274 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u277 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u231) (((Base_dDiag_dFormat.v_renderJsonList (dtb_u_u238).f_CliOpts_optDiagLang) dtb_u_u239) ^ "\n")) dtb_u_u274) in (let dtb_u_u279 = dtb_u_u237 in dtb_u_u279)))))) else (let dtb_u_u282 = dtb_u_u237 in (Obj.repr ((fun (dtb_u_u283 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u282))))))))

# 199 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_flushSarif_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (code : int) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u239 = ((v_takeDiags (o).f_CliOpts_optMaxErrors) (o).f_CliOpts_optSarifItems) in (if ((o).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u247 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) ((Base_dDiag_dFormat.v_renderSarif dtb_u_u239) ^ "\n")) _u_ueffTok) in (let dtb_u_u249 = code in dtb_u_u249)) else (if ((o).f_CliOpts_optDiagFormat = "json") then (if (o).f_CliOpts_optWithSources then (let dtb_u_u258 = ((((v_sourcePairsEff_u_udirect nFs) nEnv) (B_dData_dList.v_reverse ((v_collectLabelFiles dtb_u_u239) B_dData_dList.C_List_Nil))) _u_ueffTok) in (let dtb_u_u266 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) ((((Base_dDiag_dFormat.v_renderJsonListWithSources (o).f_CliOpts_optDiagLang) dtb_u_u239) dtb_u_u258) ^ "\n")) _u_ueffTok) in (let dtb_u_u268 = code in dtb_u_u268))) else (let dtb_u_u277 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (((Base_dDiag_dFormat.v_renderJsonList (o).f_CliOpts_optDiagLang) dtb_u_u239) ^ "\n")) _u_ueffTok) in (let dtb_u_u279 = code in dtb_u_u279))) else (let dtb_u_u282 = code in dtb_u_u282)))))

# 459 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isCascadeDiag = (fun (d : Base_dDiag.t_Diagnostic) -> (match (d).Base_dDiag.f_Diagnostic_diagOrigin with
  | Base_dDiag.C_Origin_OriginCascade (dtb__68) -> true
  | Base_dDiag.C_Origin_OriginDirect -> false
  | _ -> failwith "DT: impossible branch"
))

# 466 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isTextDiagFormat = (fun (f : string) -> (if (f = "short") then true else (f = "human")))

# 469 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_visibleDiags = (fun (o : t_CliOpts) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (if (if (o).f_CliOpts_optShowCascade then true else (B_dData_dBool.v_not (v_isTextDiagFormat (o).f_CliOpts_optDiagFormat))) then ds else (let kept = ((B_dData_dList.v_filter (fun (d : Base_dDiag.t_Diagnostic) -> (B_dData_dBool.v_not (v_isCascadeDiag d)))) ds) in (if (if ((B_dData_dList.v_length kept) = 0) then ((B_dData_dList.v_length ds) > 0) else false) then ds else kept))))

# 479 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasShowWarnings = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__69, dtb__70) -> (if (if (dtb__69 = "--warnings") then true else (dtb__69 = "-W")) then true else (v_hasShowWarnings dtb__70))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 485 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasFormatFlag = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__71, dtb__72) -> (if (if (if (dtb__71 = "--json") then true else ((B_dData_dString.v_startsWith "--error-format") dtb__71)) then true else ((B_dData_dString.v_startsWith "--message-format") dtb__71)) then true else (v_hasFormatFlag dtb__72))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 498 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_stripDiagFormatGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__73, dtb__74) -> (if (dtb__73 = "--json") then (((v_stripDiagFormatGo dtb__74) mc1) (B_dData_dMaybe.C_Maybe_Just ("json"))) else (if (dtb__73 = "--error-format") then (match dtb__74 with
  | B_dData_dList.C_List__x58__x58_ (dtb__75, dtb__76) -> (((v_stripDiagFormatGo dtb__76) mc1) (B_dData_dMaybe.C_Maybe_Just (dtb__75)))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc1); B_dData_dPair.f_Pair_second = (B_dData_dMaybe.C_Maybe_Just ("short")) }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--error-format=") dtb__73) then (((v_stripDiagFormatGo dtb__74) mc1) (B_dData_dMaybe.C_Maybe_Just ((((B_dData_dString.v_substring (bi_natFromInt 15)) (bi_natFromInt ((String.length dtb__73) - 15))) dtb__73)))) else (if ((B_dData_dString.v_startsWith "--message-format=") dtb__73) then (((v_stripDiagFormatGo dtb__74) mc1) (B_dData_dMaybe.C_Maybe_Just ((((B_dData_dString.v_substring (bi_natFromInt 17)) (bi_natFromInt ((String.length dtb__73) - 17))) dtb__73)))) else (((v_stripDiagFormatGo dtb__74) (B_dData_dList.C_List__x58__x58_ (dtb__73, mc1))) mc2)))))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc1); B_dData_dPair.f_Pair_second = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 494 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripDiagFormat = (fun (args : string B_dData_dList.t_List) -> (((v_stripDiagFormatGo args) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing))

# 551 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_parseIntChars = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) (mc2 : int) (mc3 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__77, dtb__78) -> (if (if (dtb__77 >= 48) then (dtb__77 <= 57) else false) then ((((v_parseIntChars dtb__78) ((mc1 * 10) + (dtb__77 - 48))) (mc2 + 1)) mc3) else (if (mc2 = 0) then mc3 else mc1))
  | B_dData_dList.C_List_Nil -> (if (mc2 = 0) then mc3 else mc1)
  | _ -> failwith "DT: impossible branch"
))

# 547 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_parseIntOr = (fun (s : string) (fallback : int) -> ((((v_parseIntChars (B_dData_dList.dtp_unpack s)) 0) 0) fallback))

# 559 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_parseWasmOptLevel = (fun (s : string) -> (let n = ((v_parseIntOr s) (0 - 1)) in (if (if (n >= 0) then (n <= 3) else false) then (B_dData_dMaybe.C_Maybe_Just (n)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 570 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_stripMaxErrorsGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__79, dtb__80) -> (if (dtb__79 = "--max-errors") then (match dtb__80 with
  | B_dData_dList.C_List__x58__x58_ (dtb__81, dtb__82) -> (((v_stripMaxErrorsGo dtb__82) mc1) ((v_parseIntOr dtb__81) mc2))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc1); B_dData_dPair.f_Pair_second = mc2 }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--max-errors=") dtb__79) then (((v_stripMaxErrorsGo dtb__80) mc1) ((v_parseIntOr (((B_dData_dString.v_substring (bi_natFromInt 13)) (bi_natFromInt ((String.length dtb__79) - 13))) dtb__79)) mc2)) else (((v_stripMaxErrorsGo dtb__80) (B_dData_dList.C_List__x58__x58_ (dtb__79, mc1))) mc2)))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc1); B_dData_dPair.f_Pair_second = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 566 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripMaxErrors = (fun (args : string B_dData_dList.t_List) -> (((v_stripMaxErrorsGo args) B_dData_dList.C_List_Nil) 20))

# 607 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printVersion = (fun (dtb_u_u323 : string) (dtb_u_u326 : int) -> (Obj.repr ((fun (dtb_u_u331 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u334 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u323) (String.concat "" ["vuna-compiler "; Base_dVersion.v_vunaVersion; "\n"])) dtb_u_u331) in (let dtb_u_u336 = 0 in dtb_u_u336))))))

# 607 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printVersion_u_udirect = (fun (nConsole : string) (_u : int) _u_ueffTok -> (let dtb_u_u334 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["vuna-compiler "; Base_dVersion.v_vunaVersion; "\n"])) _u_ueffTok) in (let dtb_u_u336 = 0 in dtb_u_u336)))

# 614 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_anyHelp = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__85, dtb__86) -> (if (if (dtb__85 = "-h") then true else (dtb__85 = "--help")) then true else (v_anyHelp dtb__86))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 619 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_helpFor = (fun (dtb_u_u341 : string) (dtb_u_u344 : string) -> (Obj.repr ((fun (dtb_u_u349 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u352 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u341) (v_compilerUsage dtb_u_u344)) dtb_u_u349) in (let dtb_u_u354 = 0 in dtb_u_u354))))))

# 619 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_helpFor_u_udirect = (fun (nConsole : string) (prog : string) _u_ueffTok -> (let dtb_u_u352 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (v_compilerUsage prog)) _u_ueffTok) in (let dtb_u_u354 = 0 in dtb_u_u354)))

# 626 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_usageErr = (fun (dtb_u_u356 : string) (dtb_u_u359 : string) -> (Obj.repr ((fun (dtb_u_u364 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u367 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u356) (v_compilerUsage dtb_u_u359)) dtb_u_u364) in (let dtb_u_u369 = 2 in dtb_u_u369))))))

# 626 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_usageErr_u_udirect = (fun (nConsole : string) (prog : string) _u_ueffTok -> (let dtb_u_u367 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (v_compilerUsage prog)) _u_ueffTok) in (let dtb_u_u369 = 2 in dtb_u_u369)))

# 633 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_unknownCommand = (fun (dtb_u_u371 : string) (dtb_u_u374 : string) (dtb_u_u375 : string) -> (Obj.repr ((fun (dtb_u_u380 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u383 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u371) (String.concat "" ["error: unknown command "; dtb_u_u375; "\nrun "; dtb_u_u374; " help for the command list\n"])) dtb_u_u380) in (let dtb_u_u385 = 2 in dtb_u_u385))))))

# 633 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_unknownCommand_u_udirect = (fun (nConsole : string) (prog : string) (arg : string) _u_ueffTok -> (let dtb_u_u383 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: unknown command "; arg; "\nrun "; prog; " help for the command list\n"])) _u_ueffTok) in (let dtb_u_u385 = 2 in dtb_u_u385)))

# 639 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_removedCommand = (fun (dtb_u_u387 : string) (dtb_u_u390 : string) (dtb_u_u391 : string) (dtb_u_u392 : string) -> (Obj.repr ((fun (dtb_u_u397 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u400 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u387) (String.concat "" ["error: "; dtb_u_u391; " has been removed; "; dtb_u_u392; "\n"])) dtb_u_u397) in (let dtb_u_u402 = 2 in dtb_u_u402))))))

# 639 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_removedCommand_u_udirect = (fun (nConsole : string) (prog : string) (cmd : string) (hint : string) _u_ueffTok -> (let dtb_u_u400 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: "; cmd; " has been removed; "; hint; "\n"])) _u_ueffTok) in (let dtb_u_u402 = 2 in dtb_u_u402)))

# 647 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_dashFlag = (fun (name : string) -> ("--" ^ name))

# 650 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_removedFlagHint = (fun (flag : string) -> (if (flag = (v_dashFlag "dt")) then (B_dData_dMaybe.C_Maybe_Just ("DT is the only path; drop the flag")) else (if (flag = (v_dashFlag "package")) then (B_dData_dMaybe.C_Maybe_Just ("use build or compile")) else (if (flag = (v_dashFlag "split")) then (B_dData_dMaybe.C_Maybe_Just ("split is the only output model; use build --out OUT [DIR] or compile <pkg-dir> OUT")) else (if (flag = (v_dashFlag "root")) then (B_dData_dMaybe.C_Maybe_Just ("module resolution is decided by the nearest vuna.toml; set VUNA_BASE for standalone files")) else (if (flag = (v_dashFlag "out")) then (B_dData_dMaybe.C_Maybe_Just ("pass OUTDIR positionally to compile; build accepts --out DIR")) else (if (flag = (v_dashFlag "no-typecheck")) then (B_dData_dMaybe.C_Maybe_Just ("checking is always enabled")) else (if (flag = (v_dashFlag "typecheck")) then (B_dData_dMaybe.C_Maybe_Just ("checking is always enabled")) else (if (flag = (v_dashFlag "typed")) then (B_dData_dMaybe.C_Maybe_Just ("DT is the only path")) else B_dData_dMaybe.C_Maybe_Nothing)))))))))

# 669 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_removedFlag = (fun (dtb_u_u406 : string) (dtb_u_u409 : string) (dtb_u_u410 : string) -> (match (v_removedFlagHint dtb_u_u410) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_usageErr dtb_u_u406) dtb_u_u409)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u411) -> (Obj.repr ((fun (dtb_u_u416 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u419 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u406) (String.concat "" ["error: "; dtb_u_u410; " has been removed; "; dtb_u_u411; "\n"])) dtb_u_u416) in (let dtb_u_u421 = 2 in dtb_u_u421)))))
  | _ -> failwith "DT: impossible branch"
))

# 669 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_removedFlag_u_udirect = (fun (nConsole : string) (prog : string) (flag : string) _u_ueffTok -> (match (v_removedFlagHint flag) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((v_usageErr nConsole) prog)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u411) -> (let dtb_u_u419 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: "; flag; " has been removed; "; dtb_u_u411; "\n"])) _u_ueffTok) in (let dtb_u_u421 = 2 in dtb_u_u421))
  | _ -> failwith "DT: impossible branch"
))

# 681 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printErrText = (fun (dtb_u_u423 : string) (dtb_u_u426 : string) -> (Obj.repr ((fun (dtb_u_u431 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u434 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u423) dtb_u_u426) dtb_u_u431) in (let dtb_u_u436 = 1 in dtb_u_u436))))))

# 681 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printErrText_u_udirect = (fun (nConsole : string) (e : string) _u_ueffTok -> (let dtb_u_u434 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) e) _u_ueffTok) in (let dtb_u_u436 = 1 in dtb_u_u436)))

# 688 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_severityLabelOf = (fun (d : Base_dDiag.t_Diagnostic) -> (match (d).Base_dDiag.f_Diagnostic_diagSeverity with
  | Base_dDiag.C_Severity_SevError -> "error"
  | Base_dDiag.C_Severity_SevWarning -> "warning"
  | Base_dDiag.C_Severity_SevNote -> "note"
  | Base_dDiag.C_Severity_SevHelp -> "help"
  | _ -> failwith "DT: impossible branch"
))

# 721 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_collectSarifIn = (fun (o : t_CliOpts) (d : Base_dDiag.t_Diagnostic) -> { o with f_CliOpts_optSarifItems = ((B_dData_dList.v_append (o).f_CliOpts_optSarifItems) (B_dData_dList.C_List__x58__x58_ (d, B_dData_dList.C_List_Nil))) })

# 697 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_emitDiag = (fun (dtb_u_u441 : string) (dtb_u_u442 : string) (dtb_u_u446 : t_CliOpts) (dtb_u_u447 : string) (dtb_u_u448 : Base_dDiag.t_Diagnostic) -> (if ((dtb_u_u446).f_CliOpts_optDiagFormat = "json") then (let dtb_u_u450 = { B_dData_dPair.f_Pair_first = (v_diagExitFor dtb_u_u448); B_dData_dPair.f_Pair_second = ((v_collectSarifIn dtb_u_u446) dtb_u_u448) } in (Obj.repr ((fun (dtb_u_u451 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u450)))) else (if ((dtb_u_u446).f_CliOpts_optDiagFormat = "human") then (Obj.repr ((fun (dtb_u_u456 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u459 = ((((Base_dDiag_dFormat.v_renderHuman_u_udirect dtb_u_u441) (dtb_u_u446).f_CliOpts_optDiagLang) dtb_u_u448) dtb_u_u456) in (let dtb_u_u467 = (((v_printErrText_u_udirect dtb_u_u442) (dtb_u_u459 ^ "\n")) dtb_u_u456) in (let dtb_u_u469 = { B_dData_dPair.f_Pair_first = (v_diagExitFor dtb_u_u448); B_dData_dPair.f_Pair_second = dtb_u_u446 } in dtb_u_u469)))))) else (if ((dtb_u_u446).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u472 = { B_dData_dPair.f_Pair_first = (v_diagExitFor dtb_u_u448); B_dData_dPair.f_Pair_second = ((v_collectSarifIn dtb_u_u446) dtb_u_u448) } in (Obj.repr ((fun (dtb_u_u473 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u472)))) else (if ((dtb_u_u446).f_CliOpts_optDiagFormat = "github") then (Obj.repr ((fun (dtb_u_u478 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u481 = (((v_printErrText_u_udirect dtb_u_u442) ((Base_dDiag_dFormat.v_renderGithub dtb_u_u448) ^ "\n")) dtb_u_u478) in (let dtb_u_u483 = { B_dData_dPair.f_Pair_first = (v_diagExitFor dtb_u_u448); B_dData_dPair.f_Pair_second = dtb_u_u446 } in dtb_u_u483))))) else (Obj.repr ((fun (dtb_u_u489 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u492 = (((Base_dDiag_dFormat.v_renderShortSnippetEff_u_udirect dtb_u_u441) dtb_u_u448) dtb_u_u489) in (let dtb_u_u500 = (((v_printErrText_u_udirect dtb_u_u442) (String.concat "" [(v_severityLabelOf dtb_u_u448); ": "; dtb_u_u447; (Base_dDiag_dFormat.v_renderShort dtb_u_u448); dtb_u_u492; (Base_dDiag_dFormat.v_callFieldSuffix (dtb_u_u448).Base_dDiag.f_Diagnostic_diagFields); "\n"])) dtb_u_u489) in (let dtb_u_u502 = { B_dData_dPair.f_Pair_first = (v_diagExitFor dtb_u_u448); B_dData_dPair.f_Pair_second = dtb_u_u446 } in dtb_u_u502)))))))))))

# 697 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_emitDiag_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (d : Base_dDiag.t_Diagnostic) _u_ueffTok -> (if ((o).f_CliOpts_optDiagFormat = "json") then (let dtb_u_u450 = { B_dData_dPair.f_Pair_first = (v_diagExitFor d); B_dData_dPair.f_Pair_second = ((v_collectSarifIn o) d) } in dtb_u_u450) else (if ((o).f_CliOpts_optDiagFormat = "human") then (let dtb_u_u459 = ((((Base_dDiag_dFormat.v_renderHuman_u_udirect nFs) (o).f_CliOpts_optDiagLang) d) _u_ueffTok) in (let dtb_u_u467 = (((v_printErrText_u_udirect nConsole) (dtb_u_u459 ^ "\n")) _u_ueffTok) in (let dtb_u_u469 = { B_dData_dPair.f_Pair_first = (v_diagExitFor d); B_dData_dPair.f_Pair_second = o } in dtb_u_u469))) else (if ((o).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u472 = { B_dData_dPair.f_Pair_first = (v_diagExitFor d); B_dData_dPair.f_Pair_second = ((v_collectSarifIn o) d) } in dtb_u_u472) else (if ((o).f_CliOpts_optDiagFormat = "github") then (let dtb_u_u481 = (((v_printErrText_u_udirect nConsole) ((Base_dDiag_dFormat.v_renderGithub d) ^ "\n")) _u_ueffTok) in (let dtb_u_u483 = { B_dData_dPair.f_Pair_first = (v_diagExitFor d); B_dData_dPair.f_Pair_second = o } in dtb_u_u483)) else (let dtb_u_u492 = (((Base_dDiag_dFormat.v_renderShortSnippetEff_u_udirect nFs) d) _u_ueffTok) in (let dtb_u_u500 = (((v_printErrText_u_udirect nConsole) (String.concat "" [(v_severityLabelOf d); ": "; extra; (Base_dDiag_dFormat.v_renderShort d); dtb_u_u492; (Base_dDiag_dFormat.v_callFieldSuffix (d).Base_dDiag.f_Diagnostic_diagFields); "\n"])) _u_ueffTok) in (let dtb_u_u502 = { B_dData_dPair.f_Pair_first = (v_diagExitFor d); B_dData_dPair.f_Pair_second = o } in dtb_u_u502))))))))

# 728 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_emitDiagSeq = (fun (dtb_u_u504 : string) (dtb_u_u505 : string) (dtb_u_u509 : t_CliOpts) (dtb_u_u510 : string) (dtb_u_u511 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (match dtb_u_u511 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u512, dtb_u_u513) -> (Obj.repr ((fun (dtb_u_u518 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u521 = ((((((v_emitDiag_u_udirect dtb_u_u504) dtb_u_u505) dtb_u_u509) dtb_u_u510) dtb_u_u512) dtb_u_u518) in ((Obj.magic (((((v_emitDiagSeq dtb_u_u504) dtb_u_u505) (B_dData_dPair.v_secondOf dtb_u_u521)) dtb_u_u510) dtb_u_u513)) dtb_u_u518)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u523 = dtb_u_u509 in (Obj.repr ((fun (dtb_u_u524 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u523))))
  | _ -> failwith "DT: impossible branch"
))
# 728 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_emitDiagSeq_u_udirect = (fun (nFs : string) (nConsole : string) (mc0 : t_CliOpts) (mc1 : string) (mc2 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) _u_ueffTok -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u512, dtb_u_u513) -> (let dtb_u_u521 = ((((((v_emitDiag_u_udirect nFs) nConsole) mc0) mc1) dtb_u_u512) _u_ueffTok) in ((Obj.magic (((((v_emitDiagSeq nFs) nConsole) (B_dData_dPair.v_secondOf dtb_u_u521)) mc1) dtb_u_u513)) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u523 = mc0 in dtb_u_u523)
  | _ -> failwith "DT: impossible branch"
))

# 725 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_emitDiagRevSeq = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (((((v_emitDiagSeq nFs) nConsole) o) extra) (B_dData_dList.v_reverse ds)))

# 725 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_emitDiagRevSeq_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic (((((v_emitDiagSeq nFs) nConsole) o) extra) (B_dData_dList.v_reverse ds))) _u_ueffTok))

# 735 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiagWithPrefix = (fun (dtb_u_u533 : string) (dtb_u_u534 : string) (dtb_u_u538 : t_CliOpts) (dtb_u_u539 : string) (dtb_u_u540 : Base_dDiag.t_Diagnostic) -> (match (dtb_u_u540).Base_dDiag.f_Diagnostic_diagChildren with
  | B_dData_dList.C_List_Nil -> (((((v_emitDiag dtb_u_u533) dtb_u_u534) dtb_u_u538) dtb_u_u539) dtb_u_u540)
  | _ -> (let dtb_u_u541 = ((v_takeDiags (v_maxErrorsOf dtb_u_u538)) (B_dData_dList.C_List__x58__x58_ (dtb_u_u540, ((v_visibleDiags dtb_u_u538) (dtb_u_u540).Base_dDiag.f_Diagnostic_diagChildren)))) in (Obj.repr ((fun (dtb_u_u546 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u549 = ((((((v_emitDiagRevSeq_u_udirect dtb_u_u533) dtb_u_u534) dtb_u_u538) dtb_u_u539) dtb_u_u541) dtb_u_u546) in (let dtb_u_u551 = { B_dData_dPair.f_Pair_first = (v_diagExitFor dtb_u_u540); B_dData_dPair.f_Pair_second = dtb_u_u549 } in dtb_u_u551))))))
))

# 735 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiagWithPrefix_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (d : Base_dDiag.t_Diagnostic) _u_ueffTok -> (match (d).Base_dDiag.f_Diagnostic_diagChildren with
  | B_dData_dList.C_List_Nil -> ((Obj.magic (((((v_emitDiag nFs) nConsole) o) extra) d)) _u_ueffTok)
  | _ -> (let dtb_u_u541 = ((v_takeDiags (v_maxErrorsOf o)) (B_dData_dList.C_List__x58__x58_ (d, ((v_visibleDiags o) (d).Base_dDiag.f_Diagnostic_diagChildren)))) in (let dtb_u_u549 = ((((((v_emitDiagRevSeq_u_udirect nFs) nConsole) o) extra) dtb_u_u541) _u_ueffTok) in (let dtb_u_u551 = { B_dData_dPair.f_Pair_first = (v_diagExitFor d); B_dData_dPair.f_Pair_second = dtb_u_u549 } in dtb_u_u551)))
))

# 747 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiag = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (d : Base_dDiag.t_Diagnostic) -> (((((v_printDiagWithPrefix nFs) nConsole) o) "") d))

# 747 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiag_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (d : Base_dDiag.t_Diagnostic) _u_ueffTok -> ((Obj.magic (((((v_printDiagWithPrefix nFs) nConsole) o) "") d)) _u_ueffTok))

# 751 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printErr = (fun (nConsole : string) (e : string) -> ((v_printErrText nConsole) (String.concat "" ["error: "; e; "\n"])))

# 751 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printErr_u_udirect = (fun (nConsole : string) (e : string) _u_ueffTok -> ((Obj.magic ((v_printErrText nConsole) (String.concat "" ["error: "; e; "\n"]))) _u_ueffTok))

# 755 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiagList = (fun (dtb_u_u564 : string) (dtb_u_u565 : string) (dtb_u_u569 : t_CliOpts) (dtb_u_u570 : string) (dtb_u_u571 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (let dtb_u_u572 = ((v_takeDiags (v_maxErrorsOf dtb_u_u569)) ((v_visibleDiags dtb_u_u569) dtb_u_u571)) in (Obj.repr ((fun (dtb_u_u577 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u580 = ((((((v_emitDiagRevSeq_u_udirect dtb_u_u564) dtb_u_u565) dtb_u_u569) dtb_u_u570) dtb_u_u572) dtb_u_u577) in (let dtb_u_u582 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = dtb_u_u580 } in dtb_u_u582)))))))

# 755 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiagList_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u572 = ((v_takeDiags (v_maxErrorsOf o)) ((v_visibleDiags o) ds)) in (let dtb_u_u580 = ((((((v_emitDiagRevSeq_u_udirect nFs) nConsole) o) extra) dtb_u_u572) _u_ueffTok) in (let dtb_u_u582 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = dtb_u_u580 } in dtb_u_u582))))

# 763 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_defaultDir = (fun (mc0 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> "."
  | B_dData_dMaybe.C_Maybe_Just (dtb__118) -> dtb__118
  | _ -> failwith "DT: impossible branch"
))

# 770 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_dtPathErr = (fun (nConsole : string) (path : string) -> ((v_printErr nConsole) ("no such file or package directory: " ^ path)))

# 770 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_dtPathErr_u_udirect = (fun (nConsole : string) (path : string) _u_ueffTok -> ((Obj.magic ((v_printErr nConsole) ("no such file or package directory: " ^ path))) _u_ueffTok))

# 785 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_executablePackageAt = (fun (dtb_u_u590 : string) (dtb_u_u591 : string) (dtb_u_u595 : string) (dtb_u_u596 : string) -> (Obj.repr ((fun (dtb_u_u601 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u604 = ((((Frontend_dPackages_dPkg.v_loadPackage_u_udirect dtb_u_u590) dtb_u_u591) dtb_u_u596) dtb_u_u601) in (match dtb_u_u604 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u605) -> (let dtb_u_u607 = (Base_dDiag.C_Check_ErrC (dtb_u_u605)) in dtb_u_u607)
  | Base_dDiag.C_Check_OkC (dtb_u_u609) -> (let dtb_u_u617 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u590) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u609)) dtb_u_u601) in (if dtb_u_u617 then (let dtb_u_u619 = (Base_dDiag.C_Check_OkC (dtb_u_u609)) in dtb_u_u619) else (let dtb_u_u622 = (Base_dDiag.v_err (String.concat "" [dtb_u_u595; ": library package "; (Frontend_dPackages_dPkg.v_packageName dtb_u_u609); " has no app/Main.vuna (an executable package is required)"])) in dtb_u_u622)))
  | _ -> failwith "DT: impossible branch"
))))))

# 785 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_executablePackageAt_u_udirect = (fun (nFs : string) (nEnv : string) (label : string) (dir : string) _u_ueffTok -> (let dtb_u_u604 = ((((Frontend_dPackages_dPkg.v_loadPackage_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u604 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u605) -> (let dtb_u_u607 = (Base_dDiag.C_Check_ErrC (dtb_u_u605)) in dtb_u_u607)
  | Base_dDiag.C_Check_OkC (dtb_u_u609) -> (let dtb_u_u617 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u609)) _u_ueffTok) in (if dtb_u_u617 then (let dtb_u_u619 = (Base_dDiag.C_Check_OkC (dtb_u_u609)) in dtb_u_u619) else (let dtb_u_u622 = (Base_dDiag.v_err (String.concat "" [label; ": library package "; (Frontend_dPackages_dPkg.v_packageName dtb_u_u609); " has no app/Main.vuna (an executable package is required)"])) in dtb_u_u622)))
  | _ -> failwith "DT: impossible branch"
)))

# 774 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_executablePackage = (fun (dtb_u_u624 : string) (dtb_u_u625 : string) (dtb_u_u629 : string) (dtb_u_u630 : string) -> (Obj.repr ((fun (dtb_u_u635 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u638 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u624) dtb_u_u630) dtb_u_u635) in (if dtb_u_u638 then (let dtb_u_u646 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u624) dtb_u_u630) dtb_u_u635) in (if dtb_u_u646 then ((Obj.magic ((((v_executablePackageAt dtb_u_u624) dtb_u_u625) dtb_u_u629) dtb_u_u630)) dtb_u_u635) else (let dtb_u_u648 = (Base_dDiag.v_err (String.concat "" [dtb_u_u629; ": expected a package directory, not a file: "; dtb_u_u630])) in dtb_u_u648))) else (let dtb_u_u651 = (Base_dDiag.v_err ("no such file or package directory: " ^ dtb_u_u630)) in dtb_u_u651)))))))

# 774 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_executablePackage_u_udirect = (fun (nFs : string) (nEnv : string) (label : string) (dir : string) _u_ueffTok -> (let dtb_u_u638 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dir) _u_ueffTok) in (if dtb_u_u638 then (let dtb_u_u646 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) dir) _u_ueffTok) in (if dtb_u_u646 then ((Obj.magic ((((v_executablePackageAt nFs) nEnv) label) dir)) _u_ueffTok) else (let dtb_u_u648 = (Base_dDiag.v_err (String.concat "" [label; ": expected a package directory, not a file: "; dir])) in dtb_u_u648))) else (let dtb_u_u651 = (Base_dDiag.v_err ("no such file or package directory: " ^ dir)) in dtb_u_u651))))

# 827 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isKnownTarget = (fun (t : string) -> (if (if (t = "ocaml") then true else (t = "wasm")) then true else (t = "native")))

# 849 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileToTarget = (fun (dtb_u_u654 : string) (dtb_u_u655 : string) (dtb_u_u656 : string) (dtb_u_u657 : string) (dtb_u_u658 : string) (dtb_u_u665 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u666 : string) (dtb_u_u667 : bool) (dtb_u_u668 : string) (dtb_u_u669 : string) -> (if (dtb_u_u669 = "ocaml") then (Obj.repr ((fun (dtb_u_u674 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u677 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u654) dtb_u_u655) dtb_u_u656) dtb_u_u657) dtb_u_u658) dtb_u_u665) dtb_u_u666) dtb_u_u667) dtb_u_u668) dtb_u_u674) in (let dtb_u_u679 = (match dtb_u_u677 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u681) -> (Base_dDiag.C_Check_ErrC (dtb_u_u681))
  | Base_dDiag.C_Check_OkC (dtb_u_u682) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u682) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u679))))) else ((((((((Driver_dTarget.v_compileBackend dtb_u_u654) dtb_u_u657) dtb_u_u658) dtb_u_u665) dtb_u_u669) dtb_u_u666) dtb_u_u667) dtb_u_u668)))

# 849 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileToTarget_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) (target : string) _u_ueffTok -> (if (target = "ocaml") then (let dtb_u_u677 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) entry) printResult) outDir) _u_ueffTok) in (let dtb_u_u679 = (match dtb_u_u677 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u681) -> (Base_dDiag.C_Check_ErrC (dtb_u_u681))
  | Base_dDiag.C_Check_OkC (dtb_u_u682) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u682) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u679)) else ((Obj.magic ((((((((Driver_dTarget.v_compileBackend nFs) nEnv) nProcess) ctx) target) entry) printResult) outDir)) _u_ueffTok)))

# 937 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkSpawnArgs = (fun (o : t_CliOpts) (dir : string) -> (let head0 = (if (o).f_CliOpts_optRelease then (B_dData_dList.C_List__x58__x58_ ("check", (B_dData_dList.C_List__x58__x58_ ("--release", B_dData_dList.C_List_Nil)))) else (B_dData_dList.C_List__x58__x58_ ("check", B_dData_dList.C_List_Nil))) in (let head1 = (if (o).f_CliOpts_optFix then ((B_dData_dList.v_append head0) (B_dData_dList.C_List__x58__x58_ ("--fix", B_dData_dList.C_List_Nil))) else head0) in (let base = (if ((o).f_CliOpts_optDiagFormat = "short") then ((B_dData_dList.v_append head1) (B_dData_dList.C_List__x58__x58_ (dir, B_dData_dList.C_List_Nil))) else ((B_dData_dList.v_append head1) (B_dData_dList.C_List__x58__x58_ ("--error-format", (B_dData_dList.C_List__x58__x58_ ((o).f_CliOpts_optDiagFormat, (B_dData_dList.C_List__x58__x58_ (dir, B_dData_dList.C_List_Nil)))))))) in (let base2 = (if (o).f_CliOpts_optShowWarnings then ((B_dData_dList.v_append base) (B_dData_dList.C_List__x58__x58_ ("--warnings", B_dData_dList.C_List_Nil))) else base) in (let base3 = (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_append base2) (B_dData_dList.C_List__x58__x58_ ("--deny-warnings", B_dData_dList.C_List_Nil))) else base2) in (let langArgs = (if (o).f_CliOpts_optLangExplicit then (B_dData_dList.C_List__x58__x58_ ("--lang", (B_dData_dList.C_List__x58__x58_ ((o).f_CliOpts_optDiagLang, B_dData_dList.C_List_Nil)))) else B_dData_dList.C_List_Nil) in (let cascadeArgs = (if (o).f_CliOpts_optShowCascade then (B_dData_dList.C_List__x58__x58_ ("--show-cascade", B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil) in (let sourceArgs = (if (o).f_CliOpts_optWithSources then (B_dData_dList.C_List__x58__x58_ ("--with-sources", B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil) in (let failFastArgs = (if (o).f_CliOpts_optFailFast then (B_dData_dList.C_List__x58__x58_ ("--fail-fast", B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil) in (let explainArgs = (if (o).f_CliOpts_optExplain then (B_dData_dList.C_List__x58__x58_ ("--explain", B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil) in (let maxArgs = (if ((o).f_CliOpts_optMaxErrors > 0) then (B_dData_dList.C_List__x58__x58_ ("--max-errors", (B_dData_dList.C_List__x58__x58_ ((string_of_int (o).f_CliOpts_optMaxErrors), B_dData_dList.C_List_Nil)))) else B_dData_dList.C_List_Nil) in ((B_dData_dList.v_append base3) ((B_dData_dList.v_append langArgs) ((B_dData_dList.v_append maxArgs) ((B_dData_dList.v_append cascadeArgs) ((B_dData_dList.v_append sourceArgs) ((B_dData_dList.v_append failFastArgs) explainArgs))))))))))))))))))

# 961 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isMachineFormat = (fun (f : string) -> (if (f = "json") then true else (f = "sarif")))

# 997 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_memberCycleError = (fun (dtb_u_u697 : string) (dtb_u_u700 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u705 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u708 = (((B_dEffect_dConsole.v_consoleEprint_u_udirect dtb_u_u697) "error: workspace member dependency cycle: no runnable level\n") dtb_u_u705) in (let dtb_u_u710 = { B_dData_dPair.f_Pair_first = 2; B_dData_dPair.f_Pair_second = dtb_u_u700 } in dtb_u_u710))))))

# 997 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_memberCycleError_u_udirect = (fun (nConsole : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u708 = (((B_dEffect_dConsole.v_consoleEprint_u_udirect nConsole) "error: workspace member dependency cycle: no runnable level\n") _u_ueffTok) in (let dtb_u_u710 = { B_dData_dPair.f_Pair_first = 2; B_dData_dPair.f_Pair_second = o } in dtb_u_u710)))

# 1017 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageNameOf = (fun (p : Frontend_dPackages_dPkg.t_Package) -> (Frontend_dPackages_dPkg.v_packageName p))

# 1020 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageDepsOf = (fun (p : Frontend_dPackages_dPkg.t_Package) -> ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) (p).Frontend_dPackages_dPkg.f_Package_packageDependencies))

# 1048 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isWorkspaceRoot = (fun (pkg : Frontend_dPackages_dPkg.t_Package) -> ((pkg).Frontend_dPackages_dPkg.f_Package_packageManifest).Frontend_dManifest.f_Manifest_manifestIsWorkspace)

# 1071 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_printExplainLines = (fun (dtb_u_u715 : string) (dtb_u_u718 : string B_dData_dList.t_List) -> (match dtb_u_u718 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u719, dtb_u_u720) -> (Obj.repr ((fun (dtb_u_u725 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u728 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u715) (dtb_u_u719 ^ "\n")) dtb_u_u725) in ((Obj.magic ((v_printExplainLines dtb_u_u715) dtb_u_u720)) dtb_u_u725)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u730 = 0 in (Obj.repr ((fun (dtb_u_u731 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u730))))
  | _ -> failwith "DT: impossible branch"
))
# 1071 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_printExplainLines_u_udirect = (fun (nConsole : string) (mc0 : string B_dData_dList.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u719, dtb_u_u720) -> (let dtb_u_u728 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (dtb_u_u719 ^ "\n")) _u_ueffTok) in ((Obj.magic ((v_printExplainLines nConsole) dtb_u_u720)) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u730 = 0 in dtb_u_u730)
  | _ -> failwith "DT: impossible branch"
))

# 1078 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printExplainEff = (fun (dtb_u_u732 : string) (dtb_u_u733 : string) (dtb_u_u734 : string) (dtb_u_u735 : string) (dtb_u_u736 : string) (dtb_u_u743 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u748 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u751 = ((((((Driver_dCompile.v_explainPackageEff_u_udirect dtb_u_u732) dtb_u_u734) dtb_u_u735) dtb_u_u736) dtb_u_u743) dtb_u_u748) in ((Obj.magic ((v_printExplainLines dtb_u_u733) dtb_u_u751)) dtb_u_u748))))))

# 1078 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printExplainEff_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u751 = ((((((Driver_dCompile.v_explainPackageEff_u_udirect nFs) nClock) nEnv) nProcess) pkg) _u_ueffTok) in ((Obj.magic ((v_printExplainLines nConsole) dtb_u_u751)) _u_ueffTok)))

# 1089 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_unusedImportCode = (Base_dDiagnostics_dWarning.v_warnCode (Base_dDiagnostics_dWarning.C_WarnErr_UnusedImport ("")))

# 1092 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_fixableWarning = (fun (d : Base_dDiag.t_Diagnostic) -> (match (d).Base_dDiag.f_Diagnostic_diagSeverity with
  | Base_dDiag.C_Severity_SevWarning -> ((d).Base_dDiag.f_Diagnostic_diagCode = v_unusedImportCode)
  | _ -> false
))

# 1098 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_applicableEdits = (fun (s : Base_dDiag.t_Suggestion) -> (match (s).Base_dDiag.f_Suggestion_suggestionApplicability with
  | Base_dDiag.C_Applicability_MachineApplicable -> (s).Base_dDiag.f_Suggestion_suggestionEdits
  | _ -> B_dData_dList.C_List_Nil
))

# 1104 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_fixableEditsOf = (fun (d : Base_dDiag.t_Diagnostic) -> (if (v_fixableWarning d) then ((B_dData_dList.v_concatMap v_applicableEdits) (d).Base_dDiag.f_Diagnostic_diagSuggestions) else B_dData_dList.C_List_Nil))

# 1107 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_collectFixableEdits = (fun (mc0 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__141, dtb__142) -> ((B_dData_dList.v_append (v_fixableEditsOf dtb__141)) (v_collectFixableEdits dtb__142))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1115 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_addEditByFile = (fun (mc0 : string) (mc1 : Base_dDiag.t_DiagEdit) (mc2 : (string, Base_dDiag.t_DiagEdit B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__143, dtb__144) -> (match dtb__143 with
  | { B_dData_dPair.f_Pair_first = dtb__145; B_dData_dPair.f_Pair_second = dtb__146 } -> (if (dtb__145 = mc0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__145; B_dData_dPair.f_Pair_second = (B_dData_dList.C_List__x58__x58_ (mc1, dtb__146)) }, dtb__144)) else (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__145; B_dData_dPair.f_Pair_second = dtb__146 }, (((v_addEditByFile mc0) mc1) dtb__144))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = (B_dData_dList.C_List__x58__x58_ (mc1, B_dData_dList.C_List_Nil)) }, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1111 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_groupEditsByFile = (fun (mc0 : Base_dDiag.t_DiagEdit B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__147, dtb__148) -> (((v_addEditByFile ((dtb__147).Base_dDiag.f_DiagEdit_editSpan).Base_dSource.f_Span_spanFile) dtb__147) (v_groupEditsByFile dtb__148))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1127 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isLineSpace = (fun (c : int) -> (if (c = 32) then true else (c = 9)))

# 1130 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_allLineSpaceChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__149, dtb__150) -> (if (v_isLineSpace dtb__149) then (v_allLineSpaceChars dtb__150) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1134 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_allLineSpace = (fun (s : string) -> (v_allLineSpaceChars (B_dData_dList.dtp_unpack s)))

# 1141 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_lineStartBeforeGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) (mc2 : int) (mc3 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__151, dtb__152) -> (if (mc1 >= mc3) then mc2 else (if (dtb__151 = 10) then ((((v_lineStartBeforeGo dtb__152) (mc1 + 1)) (mc1 + 1)) mc3) else ((((v_lineStartBeforeGo dtb__152) (mc1 + 1)) mc2) mc3)))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1138 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_lineStartBefore = (fun (text : string) (off : int) -> ((((v_lineStartBeforeGo (B_dData_dList.dtp_unpack text)) 0) 0) off))

# 1155 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_lineEndAfterGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__153, dtb__154) -> (if (if (mc1 >= mc2) then (dtb__153 = 10) else false) then mc1 else (((v_lineEndAfterGo dtb__154) (mc1 + 1)) mc2))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1152 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_lineEndAfter = (fun (text : string) (off : int) -> (((v_lineEndAfterGo (B_dData_dList.dtp_unpack text)) 0) off))

# 1161 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_rangeEditOf = (fun (text : string) (e : Base_dDiag.t_DiagEdit) -> (let sp = (e).Base_dDiag.f_DiagEdit_editSpan in (if (if (if (if (if ((e).Base_dDiag.f_DiagEdit_editNewText = "") then ((sp).Base_dSource.f_Span_spanStartLine = (sp).Base_dSource.f_Span_spanEndLine) else false) then ((sp).Base_dSource.f_Span_spanStartOffset >= 0) else false) then ((sp).Base_dSource.f_Span_spanEndOffset >= (sp).Base_dSource.f_Span_spanStartOffset) else false) then ((sp).Base_dSource.f_Span_spanEndOffset <= (String.length text)) else false) then (let lineStart = ((v_lineStartBefore text) (sp).Base_dSource.f_Span_spanStartOffset) in (let lineEnd = ((v_lineEndAfter text) (sp).Base_dSource.f_Span_spanEndOffset) in (let before = (((dtp_substring lineStart) ((sp).Base_dSource.f_Span_spanStartOffset - lineStart)) text) in (let after = (((dtp_substring (sp).Base_dSource.f_Span_spanEndOffset) (lineEnd - (sp).Base_dSource.f_Span_spanEndOffset)) text) in (if (if (v_allLineSpace before) then (v_allLineSpace after) else false) then (let stop = (if (if (lineEnd < (String.length text)) then ((((dtp_substring lineEnd) 1) text) = "\n") else false) then (lineEnd + 1) else lineEnd) in { f_RangeEdit_reStart = lineStart; f_RangeEdit_reEnd = stop; f_RangeEdit_reText = "" }) else { f_RangeEdit_reStart = (sp).Base_dSource.f_Span_spanStartOffset; f_RangeEdit_reEnd = (sp).Base_dSource.f_Span_spanEndOffset; f_RangeEdit_reText = (e).Base_dDiag.f_DiagEdit_editNewText }))))) else { f_RangeEdit_reStart = (sp).Base_dSource.f_Span_spanStartOffset; f_RangeEdit_reEnd = (sp).Base_dSource.f_Span_spanEndOffset; f_RangeEdit_reText = (e).Base_dDiag.f_DiagEdit_editNewText })))

# 1184 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_insertRangeDesc = (fun (mc0 : t_RangeEdit) (mc1 : t_RangeEdit B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__155, dtb__156) -> (if ((mc0).f_RangeEdit_reStart > (dtb__155).f_RangeEdit_reStart) then (B_dData_dList.C_List__x58__x58_ (mc0, (B_dData_dList.C_List__x58__x58_ (dtb__155, dtb__156)))) else (B_dData_dList.C_List__x58__x58_ (dtb__155, ((v_insertRangeDesc mc0) dtb__156))))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ (mc0, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1180 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_sortRangesDesc = (fun (mc0 : t_RangeEdit B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__157, dtb__158) -> ((v_insertRangeDesc dtb__157) (v_sortRangesDesc dtb__158))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1197 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_applyRangesGo = (fun (mc0 : int) (mc1 : string) (mc2 : t_RangeEdit B_dData_dList.t_List) (mc3 : int) (mc4 : int) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__159, dtb__160) -> (if (if (if (if ((dtb__159).f_RangeEdit_reStart < 0) then true else ((dtb__159).f_RangeEdit_reEnd < (dtb__159).f_RangeEdit_reStart)) then true else ((dtb__159).f_RangeEdit_reEnd > mc3)) then true else ((dtb__159).f_RangeEdit_reEnd > mc0)) then (((((v_applyRangesGo mc0) mc1) dtb__160) mc3) mc4) else (let prefix = (((dtp_substring 0) (dtb__159).f_RangeEdit_reStart) mc1) in (let suffix = (((dtp_substring (dtb__159).f_RangeEdit_reEnd) ((String.length mc1) - (dtb__159).f_RangeEdit_reEnd)) mc1) in (((((v_applyRangesGo mc0) (String.concat "" [prefix; (dtb__159).f_RangeEdit_reText; suffix])) dtb__160) (dtb__159).f_RangeEdit_reStart) (mc4 + 1)))))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = mc4; B_dData_dPair.f_Pair_second = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 1191 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_applyEditsText = (fun (text : string) (edits : Base_dDiag.t_DiagEdit B_dData_dList.t_List) -> (let ranges = (v_sortRangesDesc ((B_dData_dList.v_map (v_rangeEditOf text)) edits)) in (((((v_applyRangesGo (String.length text)) text) ranges) (String.length text)) 0)))

# 1213 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_preparedPath = (fun (p : t_PreparedFix) -> (p).f_PreparedFix_pfPath)

# 1216 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_prepareFileFix = (fun (dtb_u_u816 : string) (dtb_u_u819 : string) (dtb_u_u820 : Base_dDiag.t_DiagEdit B_dData_dList.t_List) -> (if (dtb_u_u819 = "") then (let dtb_u_u822 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u823 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u822)))) else (Obj.repr ((fun (dtb_u_u828 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u831 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u816) dtb_u_u819) dtb_u_u828) in (let dtb_u_u832 = ((v_applyEditsText dtb_u_u831) dtb_u_u820) in (match dtb_u_u832 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u833; B_dData_dPair.f_Pair_second = dtb_u_u834 } -> (if (dtb_u_u833 = 0) then (let dtb_u_u836 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u836) else (match ((Frontend_dParser.v_parseSource dtb_u_u819) dtb_u_u834) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u838) -> (let dtb_u_u840 = (Base_dDiag.C_Check_ErrC (dtb_u_u838)) in dtb_u_u840)
  | Base_dDiag.C_Check_OkC (dtb_u_u842) -> (let dtb_u_u844 = (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ f_PreparedFix_pfPath = dtb_u_u819; f_PreparedFix_pfText = dtb_u_u834; f_PreparedFix_pfCount = dtb_u_u833 }, B_dData_dList.C_List_Nil)))) in dtb_u_u844)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))))

# 1216 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_prepareFileFix_u_udirect = (fun (nFs : string) (path : string) (edits : Base_dDiag.t_DiagEdit B_dData_dList.t_List) _u_ueffTok -> (if (path = "") then (let dtb_u_u822 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u822) else (let dtb_u_u831 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u832 = ((v_applyEditsText dtb_u_u831) edits) in (match dtb_u_u832 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u833; B_dData_dPair.f_Pair_second = dtb_u_u834 } -> (if (dtb_u_u833 = 0) then (let dtb_u_u836 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u836) else (match ((Frontend_dParser.v_parseSource path) dtb_u_u834) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u838) -> (let dtb_u_u840 = (Base_dDiag.C_Check_ErrC (dtb_u_u838)) in dtb_u_u840)
  | Base_dDiag.C_Check_OkC (dtb_u_u842) -> (let dtb_u_u844 = (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ f_PreparedFix_pfPath = path; f_PreparedFix_pfText = dtb_u_u834; f_PreparedFix_pfCount = dtb_u_u833 }, B_dData_dList.C_List_Nil)))) in dtb_u_u844)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))

# 1230 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_prepareGroups = (fun (dtb_u_u846 : string) (dtb_u_u849 : (string, Base_dDiag.t_DiagEdit B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (dtb_u_u850 : t_PreparedFix B_dData_dList.t_List) -> (match dtb_u_u849 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u851, dtb_u_u852) -> (match dtb_u_u851 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u853; B_dData_dPair.f_Pair_second = dtb_u_u854 } -> (Obj.repr ((fun (dtb_u_u859 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u862 = ((((v_prepareFileFix_u_udirect dtb_u_u846) dtb_u_u853) dtb_u_u854) dtb_u_u859) in (match dtb_u_u862 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u863) -> (let dtb_u_u865 = (Base_dDiag.C_Check_ErrC (dtb_u_u863)) in dtb_u_u865)
  | Base_dDiag.C_Check_OkC (dtb_u_u867) -> ((Obj.magic (((v_prepareGroups dtb_u_u846) dtb_u_u852) ((B_dData_dList.v_append dtb_u_u850) dtb_u_u867))) dtb_u_u859)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u869 = (Base_dDiag.C_Check_OkC (dtb_u_u850)) in (Obj.repr ((fun (dtb_u_u870 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u869))))
  | _ -> failwith "DT: impossible branch"
))
# 1230 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_prepareGroups_u_udirect = (fun (nFs : string) (mc0 : (string, Base_dDiag.t_DiagEdit B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : t_PreparedFix B_dData_dList.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u851, dtb_u_u852) -> (match dtb_u_u851 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u853; B_dData_dPair.f_Pair_second = dtb_u_u854 } -> (let dtb_u_u862 = ((((v_prepareFileFix_u_udirect nFs) dtb_u_u853) dtb_u_u854) _u_ueffTok) in (match dtb_u_u862 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u863) -> (let dtb_u_u865 = (Base_dDiag.C_Check_ErrC (dtb_u_u863)) in dtb_u_u865)
  | Base_dDiag.C_Check_OkC (dtb_u_u867) -> ((Obj.magic (((v_prepareGroups nFs) dtb_u_u852) ((B_dData_dList.v_append mc1) dtb_u_u867))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u869 = (Base_dDiag.C_Check_OkC (mc1)) in dtb_u_u869)
  | _ -> failwith "DT: impossible branch"
))

# 1239 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_writePrepared = (fun (dtb_u_u871 : string) (dtb_u_u874 : t_PreparedFix B_dData_dList.t_List) (dtb_u_u875 : int) -> (match dtb_u_u874 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u876, dtb_u_u877) -> (Obj.repr ((fun (dtb_u_u882 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u885 = ((((B_dEffect_dFs.v_fsWriteFileAtomic_u_udirect dtb_u_u871) (dtb_u_u876).f_PreparedFix_pfPath) (dtb_u_u876).f_PreparedFix_pfText) dtb_u_u882) in ((Obj.magic (((v_writePrepared dtb_u_u871) dtb_u_u877) (dtb_u_u875 + (dtb_u_u876).f_PreparedFix_pfCount))) dtb_u_u882)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u887 = (Base_dDiag.C_Check_OkC (dtb_u_u875)) in (Obj.repr ((fun (dtb_u_u888 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u887))))
  | _ -> failwith "DT: impossible branch"
))
# 1239 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_writePrepared_u_udirect = (fun (nFs : string) (mc0 : t_PreparedFix B_dData_dList.t_List) (mc1 : int) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u876, dtb_u_u877) -> (let dtb_u_u885 = ((((B_dEffect_dFs.v_fsWriteFileAtomic_u_udirect nFs) (dtb_u_u876).f_PreparedFix_pfPath) (dtb_u_u876).f_PreparedFix_pfText) _u_ueffTok) in ((Obj.magic (((v_writePrepared nFs) dtb_u_u877) (mc1 + (dtb_u_u876).f_PreparedFix_pfCount))) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u887 = (Base_dDiag.C_Check_OkC (mc1)) in dtb_u_u887)
  | _ -> failwith "DT: impossible branch"
))

# 1248 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_applyFixableWarnings = (fun (dtb_u_u889 : string) (dtb_u_u892 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (match (v_collectFixableEdits dtb_u_u892) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u894 = (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil })) in (Obj.repr ((fun (dtb_u_u895 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u894))))
  | dtb_u_u896 -> (Obj.repr ((fun (dtb_u_u901 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u904 = ((((v_prepareGroups_u_udirect dtb_u_u889) (v_groupEditsByFile dtb_u_u896)) B_dData_dList.C_List_Nil) dtb_u_u901) in (match dtb_u_u904 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u905) -> (let dtb_u_u907 = (Base_dDiag.C_Check_ErrC (dtb_u_u905)) in dtb_u_u907)
  | Base_dDiag.C_Check_OkC (dtb_u_u909) -> (let dtb_u_u917 = ((((v_writePrepared_u_udirect dtb_u_u889) dtb_u_u909) 0) dtb_u_u901) in (let dtb_u_u919 = (match dtb_u_u917 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u921) -> (Base_dDiag.C_Check_ErrC (dtb_u_u921))
  | Base_dDiag.C_Check_OkC (dtb_u_u922) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u922; B_dData_dPair.f_Pair_second = ((B_dData_dList.v_map v_preparedPath) dtb_u_u909) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u919))
  | _ -> failwith "DT: impossible branch"
)))))
))

# 1248 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_applyFixableWarnings_u_udirect = (fun (nFs : string) (ws : Base_dDiag.t_Diagnostic B_dData_dList.t_List) _u_ueffTok -> (match (v_collectFixableEdits ws) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u894 = (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil })) in dtb_u_u894)
  | dtb_u_u896 -> (let dtb_u_u904 = ((((v_prepareGroups_u_udirect nFs) (v_groupEditsByFile dtb_u_u896)) B_dData_dList.C_List_Nil) _u_ueffTok) in (match dtb_u_u904 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u905) -> (let dtb_u_u907 = (Base_dDiag.C_Check_ErrC (dtb_u_u905)) in dtb_u_u907)
  | Base_dDiag.C_Check_OkC (dtb_u_u909) -> (let dtb_u_u917 = ((((v_writePrepared_u_udirect nFs) dtb_u_u909) 0) _u_ueffTok) in (let dtb_u_u919 = (match dtb_u_u917 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u921) -> (Base_dDiag.C_Check_ErrC (dtb_u_u921))
  | Base_dDiag.C_Check_OkC (dtb_u_u922) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u922; B_dData_dPair.f_Pair_second = ((B_dData_dList.v_map v_preparedPath) dtb_u_u909) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u919))
  | _ -> failwith "DT: impossible branch"
))
))

# 1267 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishPackageWarnings = (fun (dtb_u_u923 : string) (dtb_u_u924 : string) (dtb_u_u928 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u929 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (dtb_u_u930 : t_CliOpts) -> (let dtb_u_u931 = (if (if (if (dtb_u_u930).f_CliOpts_optShowWarnings then true else (dtb_u_u930).f_CliOpts_optDenyWarnings) then true else (dtb_u_u930).f_CliOpts_optFix) then dtb_u_u929 else B_dData_dList.C_List_Nil) in (let dtb_u_u932 = (if (if (dtb_u_u930).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u929) > 0) else false) then 1 else 0) in (Obj.repr ((fun (dtb_u_u937 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u940 = ((((((v_printDiagList_u_udirect dtb_u_u923) dtb_u_u924) dtb_u_u930) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u928); "] "])) dtb_u_u931) dtb_u_u937) in (let dtb_u_u942 = { B_dData_dPair.f_Pair_first = dtb_u_u932; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u940) } in dtb_u_u942))))))))

# 1267 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishPackageWarnings_u_udirect = (fun (nFs : string) (nConsole : string) (pkg : Frontend_dPackages_dPkg.t_Package) (ws : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u931 = (if (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then true else (o).f_CliOpts_optFix) then ws else B_dData_dList.C_List_Nil) in (let dtb_u_u932 = (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length ws) > 0) else false) then 1 else 0) in (let dtb_u_u940 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u931) _u_ueffTok) in (let dtb_u_u942 = { B_dData_dPair.f_Pair_first = dtb_u_u932; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u940) } in dtb_u_u942)))))

# 1278 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkFixPasses = 8

# 1313 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_countFailures = (fun (mc0 : int) (mc1 : int B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__190, dtb__191) -> (if (dtb__190 = 0) then ((v_countFailures mc0) dtb__191) else ((v_countFailures 1) dtb__191))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1024 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkMembersParallel = (fun (dtb_u_u948 : string) (dtb_u_u949 : string) (dtb_u_u950 : string) (dtb_u_u951 : string) (dtb_u_u952 : string) (dtb_u_u953 : string) (dtb_u_u954 : string) (dtb_u_u963 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u964 : int) (dtb_u_u965 : t_CliOpts) -> (match dtb_u_u963 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u967 = { B_dData_dPair.f_Pair_first = dtb_u_u964; B_dData_dPair.f_Pair_second = dtb_u_u965 } in (Obj.repr ((fun (dtb_u_u968 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u967))))
  | _ -> (Obj.repr ((fun (dtb_u_u973 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u988 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u976 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u981 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u984 = (((B_dEffect_dProcess.v_processSpawn_u_udirect dtb_u_u952) ((v_checkSpawnArgs dtb_u_u965) (Frontend_dPackages_dPkg.v_packageDir dtb_u_u976))) dtb_u_u981) in (let dtb_u_u986 = { B_dData_dPair.f_Pair_first = dtb_u_u976; B_dData_dPair.f_Pair_second = dtb_u_u984 } in dtb_u_u986))))))) dtb_u_u963) dtb_u_u973) in (let dtb_u_u997 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u996 : (Frontend_dPackages_dPkg.t_Package, int) B_dData_dPair.t_Pair) -> ((B_dEffect_dProcess.v_processWait dtb_u_u952) (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u996))))) dtb_u_u988) dtb_u_u973) in (let dtb_u_u999 = { B_dData_dPair.f_Pair_first = ((v_countFailures dtb_u_u964) dtb_u_u997); B_dData_dPair.f_Pair_second = dtb_u_u965 } in dtb_u_u999))))))
))

# 1024 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkMembersParallel_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u967 = { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = mc2 } in dtb_u_u967)
  | _ -> (let dtb_u_u988 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u976 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u981 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u984 = (((B_dEffect_dProcess.v_processSpawn_u_udirect nProcess) ((v_checkSpawnArgs mc2) (Frontend_dPackages_dPkg.v_packageDir dtb_u_u976))) dtb_u_u981) in (let dtb_u_u986 = { B_dData_dPair.f_Pair_first = dtb_u_u976; B_dData_dPair.f_Pair_second = dtb_u_u984 } in dtb_u_u986))))))) mc0) _u_ueffTok) in (let dtb_u_u997 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u996 : (Frontend_dPackages_dPkg.t_Package, int) B_dData_dPair.t_Pair) -> ((B_dEffect_dProcess.v_processWait nProcess) (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u996))))) dtb_u_u988) _u_ueffTok) in (let dtb_u_u999 = { B_dData_dPair.f_Pair_first = ((v_countFailures mc1) dtb_u_u997); B_dData_dPair.f_Pair_second = mc2 } in dtb_u_u999)))
))

# 1010 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_runMemberLayers = (fun (dtb_u_u1001 : string) (dtb_u_u1002 : string) (dtb_u_u1003 : string) (dtb_u_u1004 : string) (dtb_u_u1005 : string) (dtb_u_u1006 : string) (dtb_u_u1007 : string) (dtb_u_u1016 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List B_dData_dList.t_List) (dtb_u_u1017 : int) (dtb_u_u1018 : t_CliOpts) -> (match dtb_u_u1016 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1019, dtb_u_u1020) -> (Obj.repr ((fun (dtb_u_u1025 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1028 = (((((((((((v_checkMembersParallel_u_udirect dtb_u_u1001) dtb_u_u1002) dtb_u_u1003) dtb_u_u1004) dtb_u_u1005) dtb_u_u1006) dtb_u_u1007) dtb_u_u1019) dtb_u_u1017) dtb_u_u1018) dtb_u_u1025) in ((Obj.magic ((((((((((v_runMemberLayers dtb_u_u1001) dtb_u_u1002) dtb_u_u1003) dtb_u_u1004) dtb_u_u1005) dtb_u_u1006) dtb_u_u1007) dtb_u_u1020) (B_dData_dPair.v_firstOf dtb_u_u1028)) (B_dData_dPair.v_secondOf dtb_u_u1028))) dtb_u_u1025)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1030 = { B_dData_dPair.f_Pair_first = dtb_u_u1017; B_dData_dPair.f_Pair_second = dtb_u_u1018 } in (Obj.repr ((fun (dtb_u_u1031 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1030))))
  | _ -> failwith "DT: impossible branch"
))
# 1010 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_runMemberLayers_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1019, dtb_u_u1020) -> (let dtb_u_u1028 = (((((((((((v_checkMembersParallel_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u1019) mc1) mc2) _u_ueffTok) in ((Obj.magic ((((((((((v_runMemberLayers nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u1020) (B_dData_dPair.v_firstOf dtb_u_u1028)) (B_dData_dPair.v_secondOf dtb_u_u1028))) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1030 = { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = mc2 } in dtb_u_u1030)
  | _ -> failwith "DT: impossible branch"
))

# 1004 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkMemberLayers = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (members : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (code : int) (o : t_CliOpts) -> (match (((Loader_dClosure.v_topoLayers v_packageNameOf) v_packageDepsOf) members) with
  | Base_dDiag.C_Check_ErrC (dtb__202) -> ((v_memberCycleError nConsole) o)
  | Base_dDiag.C_Check_OkC (dtb__203) -> ((((((((((v_runMemberLayers nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb__203) code) o)
  | _ -> failwith "DT: impossible branch"
))

# 1004 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkMemberLayers_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (members : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (code : int) (o : t_CliOpts) _u_ueffTok -> (match (((Loader_dClosure.v_topoLayers v_packageNameOf) v_packageDepsOf) members) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1050) -> ((Obj.magic ((v_memberCycleError nConsole) o)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1051) -> ((Obj.magic ((((((((((v_runMemberLayers nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u1051) code) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1349 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishFileWarnings = (fun (dtb_u_u1052 : string) (dtb_u_u1053 : string) (dtb_u_u1057 : string) (dtb_u_u1058 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (dtb_u_u1059 : t_CliOpts) -> (let dtb_u_u1060 = (if (if (if (dtb_u_u1059).f_CliOpts_optShowWarnings then true else (dtb_u_u1059).f_CliOpts_optDenyWarnings) then true else (dtb_u_u1059).f_CliOpts_optFix) then dtb_u_u1058 else B_dData_dList.C_List_Nil) in (let dtb_u_u1061 = (if (if (dtb_u_u1059).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1058) > 0) else false) then 1 else 0) in (Obj.repr ((fun (dtb_u_u1066 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1069 = ((((((v_printDiagList_u_udirect dtb_u_u1052) dtb_u_u1053) dtb_u_u1059) "") dtb_u_u1060) dtb_u_u1066) in (let dtb_u_u1071 = { B_dData_dPair.f_Pair_first = dtb_u_u1061; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1069) } in dtb_u_u1071))))))))

# 1349 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishFileWarnings_u_udirect = (fun (nFs : string) (nConsole : string) (path : string) (ws : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1060 = (if (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then true else (o).f_CliOpts_optFix) then ws else B_dData_dList.C_List_Nil) in (let dtb_u_u1061 = (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length ws) > 0) else false) then 1 else 0) in (let dtb_u_u1069 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1060) _u_ueffTok) in (let dtb_u_u1071 = { B_dData_dPair.f_Pair_first = dtb_u_u1061; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1069) } in dtb_u_u1071)))))

# 1419 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_handleEntryCheckError = (fun (dtb_u_u1073 : string) (dtb_u_u1074 : string) (dtb_u_u1075 : string) (dtb_u_u1076 : string) (dtb_u_u1082 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1083 : string) (dtb_u_u1084 : t_CliOpts) (dtb_u_u1085 : Base_dDiag.t_Diagnostic) -> (if (dtb_u_u1084).f_CliOpts_optContinueOnError then (Obj.repr ((fun (dtb_u_u1090 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1093 = ((((((Driver_dDt.v_dtCheckRecovering_u_udirect dtb_u_u1073) dtb_u_u1075) dtb_u_u1076) dtb_u_u1082) dtb_u_u1083) dtb_u_u1090) in (match dtb_u_u1093 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1094) -> (let dtb_u_u1095 = ((v_takeDiags (dtb_u_u1084).f_CliOpts_optMaxErrors) dtb_u_u1094) in (let dtb_u_u1103 = ((((((v_printDiagList_u_udirect dtb_u_u1073) dtb_u_u1074) dtb_u_u1084) "") dtb_u_u1095) dtb_u_u1090) in (if ((B_dData_dList.v_length dtb_u_u1095) = 0) then ((Obj.magic ((((v_printDiag dtb_u_u1073) dtb_u_u1074) (B_dData_dPair.v_secondOf dtb_u_u1103)) dtb_u_u1085)) dtb_u_u1090) else (let dtb_u_u1105 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1103) } in dtb_u_u1105))))
  | Base_dDiag.C_Check_ErrC (dtb_u_u1107) -> ((Obj.magic ((((v_printDiag dtb_u_u1073) dtb_u_u1074) dtb_u_u1084) dtb_u_u1085)) dtb_u_u1090)
  | _ -> failwith "DT: impossible branch"
))))) else ((((v_printDiag dtb_u_u1073) dtb_u_u1074) dtb_u_u1084) dtb_u_u1085)))

# 1419 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_handleEntryCheckError_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (e : Base_dDiag.t_Diagnostic) _u_ueffTok -> (if (o).f_CliOpts_optContinueOnError then (let dtb_u_u1093 = ((((((Driver_dDt.v_dtCheckRecovering_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1093 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1094) -> (let dtb_u_u1095 = ((v_takeDiags (o).f_CliOpts_optMaxErrors) dtb_u_u1094) in (let dtb_u_u1103 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1095) _u_ueffTok) in (if ((B_dData_dList.v_length dtb_u_u1095) = 0) then ((Obj.magic ((((v_printDiag nFs) nConsole) (B_dData_dPair.v_secondOf dtb_u_u1103)) e)) _u_ueffTok) else (let dtb_u_u1105 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1103) } in dtb_u_u1105))))
  | Base_dDiag.C_Check_ErrC (dtb_u_u1107) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) e)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else ((Obj.magic ((((v_printDiag nFs) nConsole) o) e)) _u_ueffTok)))

# 1513 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_workspaceMultiOut = (fun (workspace : Frontend_dPackages_dPkg.t_Workspace) -> (match (workspace).Frontend_dPackages_dPkg.f_Workspace_workspaceRoot with
  | B_dData_dMaybe.C_Maybe_Just (dtb__212) -> (v_isWorkspaceRoot dtb__212)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
))

# 1521 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isSingleLibraryPackage = (fun (dtb_u_u1110 : string) (dtb_u_u1113 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match dtb_u_u1113 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1114, dtb_u_u1115) -> (match dtb_u_u1115 with
  | B_dData_dList.C_List_Nil -> (Obj.repr ((fun (dtb_u_u1120 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1123 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1110) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1114)) dtb_u_u1120) in (let dtb_u_u1125 = (B_dData_dBool.v_not dtb_u_u1123) in dtb_u_u1125)))))
  | _ -> (let dtb_u_u1128 = false in (Obj.repr ((fun (dtb_u_u1129 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1128))))
)
  | _ -> (let dtb_u_u1131 = false in (Obj.repr ((fun (dtb_u_u1132 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1131))))
))

# 1521 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isSingleLibraryPackage_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1114, dtb_u_u1115) -> (match dtb_u_u1115 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1123 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1114)) _u_ueffTok) in (let dtb_u_u1125 = (B_dData_dBool.v_not dtb_u_u1123) in dtb_u_u1125))
  | _ -> (let dtb_u_u1128 = false in dtb_u_u1128)
)
  | _ -> (let dtb_u_u1131 = false in dtb_u_u1131)
))

# 1528 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_libraryOnlyMessage = (fun (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> "no package to build"
  | B_dData_dList.C_List__x58__x58_ (dtb__217, dtb__218) -> (String.concat "" ["library package "; (Frontend_dPackages_dPkg.v_packageName dtb__217); " has no app/Main.vuna (pack requires an executable package; use build for libraries)"])
  | _ -> failwith "DT: impossible branch"
))

# 1540 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_findPackageByName = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__219, dtb__220) -> (if ((Frontend_dPackages_dPkg.v_packageName dtb__219) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__219)) else ((v_findPackageByName mc0) dtb__220))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1533 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_selectBuildTargets = (fun (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__221) -> (match ((v_findPackageByName dtb__221) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_err ("no such package in workspace: " ^ dtb__221))
  | B_dData_dMaybe.C_Maybe_Just (dtb__222) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb__222, B_dData_dList.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (mc1))
  | _ -> failwith "DT: impossible branch"
))

# 1561 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_wasmBuildScript = (fun (optLevel : int) -> (let assemble = "wasm-tools parse main.wat -o main.wasm\n" in (if (optLevel <= 0) then ("#!/bin/sh\nset -eu\ncd \"$(dirname \"$0\")\"\n" ^ assemble) else (let features = "--enable-gc --enable-bulk-memory --enable-tail-call --enable-reference-types" in (let level = (string_of_int optLevel) in (let optimize = (String.concat "" ["if ! wasm-opt "; features; " -g -O"; level; " main.wasm -o main.wasm.tmp 2>opt.log; then\n  cat opt.log >&2\n  rm -f opt.log main.wasm.tmp\n  exit 1\nfi\nrm -f opt.log\nmv main.wasm.tmp main.wasm\n"]) in (String.concat "" ["#!/bin/sh\nset -eu\ncd \"$(dirname \"$0\")\"\n"; assemble; optimize])))))))

# 1575 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOutDir = (fun (mc0 : bool) (mc1 : string B_dData_dMaybe.t_Maybe) (mc2 : Frontend_dPackages_dPkg.t_Package) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Frontend_dPackages_dPkg.v_packageDir mc2) ^ "/.output")
  | B_dData_dMaybe.C_Maybe_Just (dtb__223) -> (if mc0 then (String.concat "" [dtb__223; "/"; (Frontend_dPackages_dPkg.v_packageName mc2)]) else dtb__223)
  | _ -> failwith "DT: impossible branch"
))

# 1690 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_cleanOutDir = (fun (dtb_u_u1153 : string) (dtb_u_u1156 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1157 : string) -> (match dtb_u_u1156 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1158) -> (let dtb_u_u1160 = 0 in (Obj.repr ((fun (dtb_u_u1161 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1160))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dEffect_dFs.v_fsRemoveTree dtb_u_u1153) dtb_u_u1157)
  | _ -> failwith "DT: impossible branch"
))

# 1690 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_cleanOutDir_u_udirect = (fun (nFs : string) (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : string) _u_ueffTok -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1158) -> (let dtb_u_u1160 = 0 in dtb_u_u1160)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((B_dEffect_dFs.v_fsRemoveTree nFs) mc1)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1696 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildLinked = (fun (dtb_u_u1162 : string) (dtb_u_u1163 : string) (dtb_u_u1164 : string) (dtb_u_u1165 : string) (dtb_u_u1171 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1172 : string) (dtb_u_u1173 : string) (dtb_u_u1174 : string) (dtb_u_u1175 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1180 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1183 = ((((Driver_dCompile.v_ensureDirPath_u_udirect dtb_u_u1162) dtb_u_u1165) (dtb_u_u1173 ^ "/bin")) dtb_u_u1180) in (let dtb_u_u1191 = (((((Driver_dCompile.v_runBuildScript_u_udirect dtb_u_u1165) dtb_u_u1173) ("bin/" ^ dtb_u_u1174)) dtb_u_u1174) dtb_u_u1180) in (match dtb_u_u1191 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1192) -> ((Obj.magic ((((v_printDiag dtb_u_u1162) dtb_u_u1163) dtb_u_u1175) dtb_u_u1192)) dtb_u_u1180)
  | Base_dDiag.C_Check_OkC (dtb_u_u1193) -> (let dtb_u_u1201 = (((((((Driver_dCompile_dMeta.v_writeBuildMeta_u_udirect dtb_u_u1162) dtb_u_u1164) dtb_u_u1173) dtb_u_u1171) dtb_u_u1172) true) dtb_u_u1180) in (let dtb_u_u1209 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1163) (String.concat "" ["built "; dtb_u_u1173; "/bin/"; dtb_u_u1174; "\n"])) dtb_u_u1180) in (let dtb_u_u1211 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = dtb_u_u1175 } in dtb_u_u1211)))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1696 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildLinked_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (outDir : string) (name : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1183 = ((((Driver_dCompile.v_ensureDirPath_u_udirect nFs) nProcess) (outDir ^ "/bin")) _u_ueffTok) in (let dtb_u_u1191 = (((((Driver_dCompile.v_runBuildScript_u_udirect nProcess) outDir) ("bin/" ^ name)) name) _u_ueffTok) in (match dtb_u_u1191 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1192) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1192)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1193) -> (let dtb_u_u1201 = (((((((Driver_dCompile_dMeta.v_writeBuildMeta_u_udirect nFs) nEnv) outDir) ctx) entry) true) _u_ueffTok) in (let dtb_u_u1209 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["built "; outDir; "/bin/"; name; "\n"])) _u_ueffTok) in (let dtb_u_u1211 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = o } in dtb_u_u1211)))
  | _ -> failwith "DT: impossible branch"
))))

# 1713 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripDotSlash = (fun (s : string) -> (if ((B_dData_dString.v_startsWith "./") s) then (((B_dData_dString.v_substring (bi_natFromInt 2)) (bi_natFromInt ((String.length s) - 2))) s) else s))

# 1339 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isPackageEntryPath = (fun (dtb_u_u1214 : string) (dtb_u_u1217 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1218 : string) -> (match (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1217) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1220 = false in (Obj.repr ((fun (dtb_u_u1221 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1220))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1222) -> (Obj.repr ((fun (dtb_u_u1227 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1230 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u1214) dtb_u_u1218) dtb_u_u1227) in (let dtb_u_u1232 = ((v_stripDotSlash dtb_u_u1230) = (v_stripDotSlash (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1222))) in dtb_u_u1232)))))
  | _ -> failwith "DT: impossible branch"
))

# 1339 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isPackageEntryPath_u_udirect = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1220 = false in dtb_u_u1220)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1222) -> (let dtb_u_u1230 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) path) _u_ueffTok) in (let dtb_u_u1232 = ((v_stripDotSlash dtb_u_u1230) = (v_stripDotSlash (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1222))) in dtb_u_u1232))
  | _ -> failwith "DT: impossible branch"
))

# 1333 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isModuleFileEntry = (fun (dtb_u_u1234 : string) (dtb_u_u1235 : string) (dtb_u_u1236 : string) (dtb_u_u1241 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1242 : string) -> (Obj.repr ((fun (dtb_u_u1247 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1250 = ((((v_isPackageEntryPath_u_udirect dtb_u_u1235) dtb_u_u1241) dtb_u_u1242) dtb_u_u1247) in (if dtb_u_u1250 then (let dtb_u_u1252 = false in dtb_u_u1252) else ((Obj.magic ((((Driver_dDt.v_dtFileHasModuleHeader dtb_u_u1234) dtb_u_u1235) dtb_u_u1236) dtb_u_u1242)) dtb_u_u1247)))))))

# 1333 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isModuleFileEntry_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) _u_ueffTok -> (let dtb_u_u1250 = ((((v_isPackageEntryPath_u_udirect nEnv) ctx) path) _u_ueffTok) in (if dtb_u_u1250 then (let dtb_u_u1252 = false in dtb_u_u1252) else ((Obj.magic ((((Driver_dDt.v_dtFileHasModuleHeader nFs) nEnv) nProcess) path)) _u_ueffTok))))

# 1718 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_ownedByFile = (fun (path : string) (d : Base_dDiag.t_Diagnostic) -> ((v_stripDotSlash (Base_dDiag.v_diagFileOf d)) = (v_stripDotSlash path)))

# 1371 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkModuleFileFixes = (fun (dtb_u_u1256 : string) (dtb_u_u1257 : string) (dtb_u_u1258 : string) (dtb_u_u1259 : string) (dtb_u_u1265 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1266 : string) (dtb_u_u1267 : t_CliOpts) (dtb_u_u1268 : int) -> (Obj.repr ((fun (dtb_u_u1273 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1276 = ((((((Driver_dDt.v_dtCheckModuleFile_u_udirect dtb_u_u1256) dtb_u_u1258) dtb_u_u1259) dtb_u_u1265) dtb_u_u1266) dtb_u_u1273) in (match dtb_u_u1276 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1277) -> ((Obj.magic ((((v_printDiag dtb_u_u1256) dtb_u_u1257) dtb_u_u1267) dtb_u_u1277)) dtb_u_u1273)
  | Base_dDiag.C_Check_OkC (dtb_u_u1278) -> (let dtb_u_u1279 = ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1266)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1278)) in (if (dtb_u_u1268 <= 0) then ((Obj.magic (((((v_finishFileWarnings dtb_u_u1256) dtb_u_u1257) dtb_u_u1266) dtb_u_u1279) dtb_u_u1267)) dtb_u_u1273) else (let dtb_u_u1287 = (((v_applyFixableWarnings_u_udirect dtb_u_u1256) dtb_u_u1279) dtb_u_u1273) in (let dtb_u_u1288 = dtb_u_u1287 in (match dtb_u_u1288 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1289) -> (match dtb_u_u1289 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1290; B_dData_dPair.f_Pair_second = dtb_u_u1291 } -> (if (dtb_u_u1290 = 0) then ((Obj.magic (((((v_finishFileWarnings dtb_u_u1256) dtb_u_u1257) dtb_u_u1266) dtb_u_u1279) dtb_u_u1267)) dtb_u_u1273) else ((Obj.magic ((((((((v_checkModuleFileFixes dtb_u_u1256) dtb_u_u1257) dtb_u_u1258) dtb_u_u1259) dtb_u_u1265) dtb_u_u1266) dtb_u_u1267) (dtb_u_u1268 - 1))) dtb_u_u1273))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1292) -> ((Obj.magic ((((v_printDiag dtb_u_u1256) dtb_u_u1257) dtb_u_u1267) dtb_u_u1292)) dtb_u_u1273)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
# 1371 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkModuleFileFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u1276 = ((((((Driver_dDt.v_dtCheckModuleFile_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1276 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1277) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1277)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1278) -> (let dtb_u_u1279 = ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1278)) in (if (passes <= 0) then ((Obj.magic (((((v_finishFileWarnings nFs) nConsole) path) dtb_u_u1279) o)) _u_ueffTok) else (let dtb_u_u1287 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u1279) _u_ueffTok) in (let dtb_u_u1288 = dtb_u_u1287 in (match dtb_u_u1288 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1289) -> (match dtb_u_u1289 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1290; B_dData_dPair.f_Pair_second = dtb_u_u1291 } -> (if (dtb_u_u1290 = 0) then ((Obj.magic (((((v_finishFileWarnings nFs) nConsole) path) dtb_u_u1279) o)) _u_ueffTok) else ((Obj.magic ((((((((v_checkModuleFileFixes nFs) nConsole) nEnv) nProcess) ctx) path) o) (passes - 1))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1292) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1292)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1360 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkModuleFileEntry = (fun (dtb_u_u1293 : string) (dtb_u_u1294 : string) (dtb_u_u1295 : string) (dtb_u_u1296 : string) (dtb_u_u1302 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1303 : string) (dtb_u_u1304 : t_CliOpts) -> (if (dtb_u_u1304).f_CliOpts_optFix then ((((((((v_checkModuleFileFixes dtb_u_u1293) dtb_u_u1294) dtb_u_u1295) dtb_u_u1296) dtb_u_u1302) dtb_u_u1303) dtb_u_u1304) v_checkFixPasses) else (Obj.repr ((fun (dtb_u_u1309 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1312 = ((((((Driver_dDt.v_dtCheckModuleFile_u_udirect dtb_u_u1293) dtb_u_u1295) dtb_u_u1296) dtb_u_u1302) dtb_u_u1303) dtb_u_u1309) in (match dtb_u_u1312 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1313) -> ((Obj.magic ((((v_printDiag dtb_u_u1293) dtb_u_u1294) dtb_u_u1304) dtb_u_u1313)) dtb_u_u1309)
  | Base_dDiag.C_Check_OkC (dtb_u_u1314) -> ((Obj.magic (((((v_finishFileWarnings dtb_u_u1293) dtb_u_u1294) dtb_u_u1303) ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1303)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1314))) dtb_u_u1304)) dtb_u_u1309)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1360 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkModuleFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optFix then ((Obj.magic ((((((((v_checkModuleFileFixes nFs) nConsole) nEnv) nProcess) ctx) path) o) v_checkFixPasses)) _u_ueffTok) else (let dtb_u_u1312 = ((((((Driver_dDt.v_dtCheckModuleFile_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1312 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1313) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1313)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1314) -> ((Obj.magic (((((v_finishFileWarnings nFs) nConsole) path) ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1314))) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))

# 1401 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkEntryFileFixes = (fun (dtb_u_u1315 : string) (dtb_u_u1316 : string) (dtb_u_u1317 : string) (dtb_u_u1318 : string) (dtb_u_u1324 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1325 : string) (dtb_u_u1326 : t_CliOpts) (dtb_u_u1327 : int) -> (Obj.repr ((fun (dtb_u_u1332 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1335 = ((((((Driver_dDt.v_dtCheck_u_udirect dtb_u_u1315) dtb_u_u1317) dtb_u_u1318) dtb_u_u1324) dtb_u_u1325) dtb_u_u1332) in (match dtb_u_u1335 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1336) -> ((Obj.magic ((((((((v_handleEntryCheckError dtb_u_u1315) dtb_u_u1316) dtb_u_u1317) dtb_u_u1318) dtb_u_u1324) dtb_u_u1325) dtb_u_u1326) dtb_u_u1336)) dtb_u_u1332)
  | Base_dDiag.C_Check_OkC (dtb_u_u1337) -> (let dtb_u_u1338 = ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1325)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1337)) in (if (dtb_u_u1327 <= 0) then ((Obj.magic (((((v_finishFileWarnings dtb_u_u1315) dtb_u_u1316) dtb_u_u1325) dtb_u_u1338) dtb_u_u1326)) dtb_u_u1332) else (let dtb_u_u1346 = (((v_applyFixableWarnings_u_udirect dtb_u_u1315) dtb_u_u1338) dtb_u_u1332) in (let dtb_u_u1347 = dtb_u_u1346 in (match dtb_u_u1347 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1348) -> (match dtb_u_u1348 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1349; B_dData_dPair.f_Pair_second = dtb_u_u1350 } -> (if (dtb_u_u1349 = 0) then ((Obj.magic (((((v_finishFileWarnings dtb_u_u1315) dtb_u_u1316) dtb_u_u1325) dtb_u_u1338) dtb_u_u1326)) dtb_u_u1332) else ((Obj.magic ((((((((v_checkEntryFileFixes dtb_u_u1315) dtb_u_u1316) dtb_u_u1317) dtb_u_u1318) dtb_u_u1324) dtb_u_u1325) dtb_u_u1326) (dtb_u_u1327 - 1))) dtb_u_u1332))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1351) -> ((Obj.magic ((((v_printDiag dtb_u_u1315) dtb_u_u1316) dtb_u_u1326) dtb_u_u1351)) dtb_u_u1332)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
# 1401 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkEntryFileFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u1335 = ((((((Driver_dDt.v_dtCheck_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1335 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1336) -> ((Obj.magic ((((((((v_handleEntryCheckError nFs) nConsole) nEnv) nProcess) ctx) path) o) dtb_u_u1336)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1337) -> (let dtb_u_u1338 = ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1337)) in (if (passes <= 0) then ((Obj.magic (((((v_finishFileWarnings nFs) nConsole) path) dtb_u_u1338) o)) _u_ueffTok) else (let dtb_u_u1346 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u1338) _u_ueffTok) in (let dtb_u_u1347 = dtb_u_u1346 in (match dtb_u_u1347 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1348) -> (match dtb_u_u1348 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1349; B_dData_dPair.f_Pair_second = dtb_u_u1350 } -> (if (dtb_u_u1349 = 0) then ((Obj.magic (((((v_finishFileWarnings nFs) nConsole) path) dtb_u_u1338) o)) _u_ueffTok) else ((Obj.magic ((((((((v_checkEntryFileFixes nFs) nConsole) nEnv) nProcess) ctx) path) o) (passes - 1))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1351) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1351)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1390 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkEntryFile = (fun (dtb_u_u1352 : string) (dtb_u_u1353 : string) (dtb_u_u1354 : string) (dtb_u_u1355 : string) (dtb_u_u1361 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1362 : string) (dtb_u_u1363 : t_CliOpts) -> (if (dtb_u_u1363).f_CliOpts_optFix then ((((((((v_checkEntryFileFixes dtb_u_u1352) dtb_u_u1353) dtb_u_u1354) dtb_u_u1355) dtb_u_u1361) dtb_u_u1362) dtb_u_u1363) v_checkFixPasses) else (Obj.repr ((fun (dtb_u_u1368 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1371 = ((((((Driver_dDt.v_dtCheck_u_udirect dtb_u_u1352) dtb_u_u1354) dtb_u_u1355) dtb_u_u1361) dtb_u_u1362) dtb_u_u1368) in (match dtb_u_u1371 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1372) -> ((Obj.magic ((((((((v_handleEntryCheckError dtb_u_u1352) dtb_u_u1353) dtb_u_u1354) dtb_u_u1355) dtb_u_u1361) dtb_u_u1362) dtb_u_u1363) dtb_u_u1372)) dtb_u_u1368)
  | Base_dDiag.C_Check_OkC (dtb_u_u1373) -> ((Obj.magic (((((v_finishFileWarnings dtb_u_u1352) dtb_u_u1353) dtb_u_u1362) ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1362)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1373))) dtb_u_u1363)) dtb_u_u1368)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1390 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkEntryFile_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optFix then ((Obj.magic ((((((((v_checkEntryFileFixes nFs) nConsole) nEnv) nProcess) ctx) path) o) v_checkFixPasses)) _u_ueffTok) else (let dtb_u_u1371 = ((((((Driver_dDt.v_dtCheck_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1371 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1372) -> ((Obj.magic ((((((((v_handleEntryCheckError nFs) nConsole) nEnv) nProcess) ctx) path) o) dtb_u_u1372)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1373) -> ((Obj.magic (((((v_finishFileWarnings nFs) nConsole) path) ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1373))) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))

# 1317 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkFileEntry = (fun (dtb_u_u1374 : string) (dtb_u_u1375 : string) (dtb_u_u1376 : string) (dtb_u_u1377 : string) (dtb_u_u1383 : string) (dtb_u_u1384 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1389 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1392 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect dtb_u_u1374) dtb_u_u1376) dtb_u_u1383) dtb_u_u1389) in (match dtb_u_u1392 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1393) -> ((Obj.magic ((((v_printDiag dtb_u_u1374) dtb_u_u1375) dtb_u_u1384) dtb_u_u1393)) dtb_u_u1389)
  | Base_dDiag.C_Check_OkC (dtb_u_u1394) -> (let dtb_u_u1395 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1384).f_CliOpts_optRelease) dtb_u_u1394) in (let dtb_u_u1396 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1395)) dtb_u_u1384) in (let dtb_u_u1404 = ((((((v_isModuleFileEntry_u_udirect dtb_u_u1374) dtb_u_u1376) dtb_u_u1377) dtb_u_u1395) dtb_u_u1383) dtb_u_u1389) in (if dtb_u_u1404 then ((Obj.magic (((((((v_checkModuleFileEntry dtb_u_u1374) dtb_u_u1375) dtb_u_u1376) dtb_u_u1377) dtb_u_u1395) dtb_u_u1383) dtb_u_u1396)) dtb_u_u1389) else ((Obj.magic (((((((v_checkEntryFile dtb_u_u1374) dtb_u_u1375) dtb_u_u1376) dtb_u_u1377) dtb_u_u1395) dtb_u_u1383) dtb_u_u1396)) dtb_u_u1389)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1317 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (path : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1392 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect nFs) nEnv) path) _u_ueffTok) in (match dtb_u_u1392 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1393) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1393)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1394) -> (let dtb_u_u1395 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1394) in (let dtb_u_u1396 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1395)) o) in (let dtb_u_u1404 = ((((((v_isModuleFileEntry_u_udirect nFs) nEnv) nProcess) dtb_u_u1395) path) _u_ueffTok) in (if dtb_u_u1404 then ((Obj.magic (((((((v_checkModuleFileEntry nFs) nConsole) nEnv) nProcess) dtb_u_u1395) path) dtb_u_u1396)) _u_ueffTok) else ((Obj.magic (((((((v_checkEntryFile nFs) nConsole) nEnv) nProcess) dtb_u_u1395) path) dtb_u_u1396)) _u_ueffTok)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1722 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_ownedByPackage = (fun (pkg : Frontend_dPackages_dPkg.t_Package) (d : Base_dDiag.t_Diagnostic) -> (let dir = (v_stripDotSlash (Frontend_dPackages_dPkg.v_packageDir pkg)) in (let file = (v_stripDotSlash (Base_dDiag.v_diagFileOf d)) in (let prefix = (if (if (dir = ".") then true else (dir = "")) then "" else (dir ^ "/")) in (if (if ((B_dData_dString.v_startsWith (prefix ^ "lib/")) file) then true else ((B_dData_dString.v_startsWith (prefix ^ "app/")) file)) then true else ((B_dData_dString.v_startsWith (prefix ^ "test/")) file))))))

# 1733 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishWarnings = (fun (dtb_u_u1410 : string) (dtb_u_u1411 : string) (dtb_u_u1415 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (dtb_u_u1416 : int) (dtb_u_u1417 : t_CliOpts) -> (let dtb_u_u1418 = (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1415) in (let dtb_u_u1419 = (if (if (dtb_u_u1417).f_CliOpts_optShowWarnings then true else (dtb_u_u1417).f_CliOpts_optDenyWarnings) then dtb_u_u1418 else B_dData_dList.C_List_Nil) in (Obj.repr ((fun (dtb_u_u1424 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1427 = ((((((v_printDiagList_u_udirect dtb_u_u1410) dtb_u_u1411) dtb_u_u1417) "") dtb_u_u1419) dtb_u_u1424) in (let dtb_u_u1429 = { B_dData_dPair.f_Pair_first = (if (if (dtb_u_u1417).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1418) > 0) else false) then 1 else dtb_u_u1416); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1427) } in dtb_u_u1429))))))))

# 1733 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishWarnings_u_udirect = (fun (nFs : string) (nConsole : string) (warns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (code : int) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1418 = (Base_dDiagnostics_dSink.v_dedupeWarnings warns) in (let dtb_u_u1419 = (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then dtb_u_u1418 else B_dData_dList.C_List_Nil) in (let dtb_u_u1427 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1419) _u_ueffTok) in (let dtb_u_u1429 = { B_dData_dPair.f_Pair_first = (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1418) > 0) else false) then 1 else code); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1427) } in dtb_u_u1429)))))

# 1744 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishWarningsDir = (fun (dtb_u_u1431 : string) (dtb_u_u1432 : string) (dtb_u_u1433 : string) (dtb_u_u1438 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (dtb_u_u1439 : t_CliOpts) (dtb_u_u1440 : string) (dtb_u_u1441 : int) -> (let dtb_u_u1442 = (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1438) in (let dtb_u_u1443 = (if (if (dtb_u_u1439).f_CliOpts_optShowWarnings then true else (dtb_u_u1439).f_CliOpts_optDenyWarnings) then dtb_u_u1442 else B_dData_dList.C_List_Nil) in (Obj.repr ((fun (dtb_u_u1448 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1451 = ((((((v_printDiagList_u_udirect dtb_u_u1431) dtb_u_u1432) dtb_u_u1439) "") dtb_u_u1443) dtb_u_u1448) in (if (if (dtb_u_u1439).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1442) > 0) else false) then (let dtb_u_u1459 = (((B_dEffect_dFs.v_fsRemoveTree_u_udirect dtb_u_u1431) dtb_u_u1440) dtb_u_u1448) in (let dtb_u_u1461 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1451) } in dtb_u_u1461)) else (let dtb_u_u1464 = { B_dData_dPair.f_Pair_first = dtb_u_u1441; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1451) } in dtb_u_u1464)))))))))

# 1744 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishWarningsDir_u_udirect = (fun (nFs : string) (nConsole : string) (nProcess : string) (warns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (o : t_CliOpts) (dir : string) (code : int) _u_ueffTok -> (let dtb_u_u1442 = (Base_dDiagnostics_dSink.v_dedupeWarnings warns) in (let dtb_u_u1443 = (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then dtb_u_u1442 else B_dData_dList.C_List_Nil) in (let dtb_u_u1451 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1443) _u_ueffTok) in (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1442) > 0) else false) then (let dtb_u_u1459 = (((B_dEffect_dFs.v_fsRemoveTree_u_udirect nFs) dir) _u_ueffTok) in (let dtb_u_u1461 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1451) } in dtb_u_u1461)) else (let dtb_u_u1464 = { B_dData_dPair.f_Pair_first = code; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1451) } in dtb_u_u1464))))))

# 862 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileFileEntry = (fun (dtb_u_u1466 : string) (dtb_u_u1467 : string) (dtb_u_u1468 : string) (dtb_u_u1469 : string) (dtb_u_u1470 : string) (dtb_u_u1477 : bool) (dtb_u_u1478 : string) (dtb_u_u1479 : string) (dtb_u_u1480 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1485 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1488 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect dtb_u_u1466) dtb_u_u1469) dtb_u_u1478) dtb_u_u1485) in (match dtb_u_u1488 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1489) -> ((Obj.magic ((((v_printDiag dtb_u_u1466) dtb_u_u1467) dtb_u_u1480) dtb_u_u1489)) dtb_u_u1485)
  | Base_dDiag.C_Check_OkC (dtb_u_u1490) -> (let dtb_u_u1491 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1480).f_CliOpts_optRelease) dtb_u_u1490) in (let dtb_u_u1492 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1491)) dtb_u_u1480) in (let dtb_u_u1500 = (((((((((((v_compileToTarget_u_udirect dtb_u_u1466) dtb_u_u1467) dtb_u_u1468) dtb_u_u1469) dtb_u_u1470) dtb_u_u1491) dtb_u_u1478) dtb_u_u1477) dtb_u_u1479) (dtb_u_u1480).f_CliOpts_optTarget) dtb_u_u1485) in (match dtb_u_u1500 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1501) -> ((Obj.magic ((((v_printDiag dtb_u_u1466) dtb_u_u1467) dtb_u_u1492) dtb_u_u1501)) dtb_u_u1485)
  | Base_dDiag.C_Check_OkC (dtb_u_u1502) -> ((Obj.magic (((((((v_finishWarningsDir dtb_u_u1466) dtb_u_u1467) dtb_u_u1470) (B_dData_dPair.v_secondOf dtb_u_u1502)) dtb_u_u1492) dtb_u_u1479) 0)) dtb_u_u1485)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))))

# 862 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (entry : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1488 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect nFs) nEnv) entry) _u_ueffTok) in (match dtb_u_u1488 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1489) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1489)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1490) -> (let dtb_u_u1491 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1490) in (let dtb_u_u1492 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1491)) o) in (let dtb_u_u1500 = (((((((((((v_compileToTarget_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1491) entry) printResult) outDir) (o).f_CliOpts_optTarget) _u_ueffTok) in (match dtb_u_u1500 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1501) -> ((Obj.magic ((((v_printDiag nFs) nConsole) dtb_u_u1492) dtb_u_u1501)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1502) -> ((Obj.magic (((((((v_finishWarningsDir nFs) nConsole) nProcess) (B_dData_dPair.v_secondOf dtb_u_u1502)) dtb_u_u1492) outDir) 0)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 878 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compilePkgDir = (fun (dtb_u_u1503 : string) (dtb_u_u1504 : string) (dtb_u_u1505 : string) (dtb_u_u1506 : string) (dtb_u_u1507 : string) (dtb_u_u1514 : bool) (dtb_u_u1515 : string) (dtb_u_u1516 : string) (dtb_u_u1517 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1522 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1525 = (((((v_executablePackage_u_udirect dtb_u_u1503) dtb_u_u1506) "compile") dtb_u_u1515) dtb_u_u1522) in (match dtb_u_u1525 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1526) -> ((Obj.magic ((((v_printDiag dtb_u_u1503) dtb_u_u1504) dtb_u_u1517) dtb_u_u1526)) dtb_u_u1522)
  | Base_dDiag.C_Check_OkC (dtb_u_u1527) -> (let dtb_u_u1528 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1527))) dtb_u_u1517) in (let dtb_u_u1536 = (((((((((((v_compileToTarget_u_udirect dtb_u_u1503) dtb_u_u1504) dtb_u_u1505) dtb_u_u1506) dtb_u_u1507) ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1517).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1527))) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1527)) dtb_u_u1514) dtb_u_u1516) (dtb_u_u1517).f_CliOpts_optTarget) dtb_u_u1522) in (match dtb_u_u1536 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1537) -> ((Obj.magic ((((v_printDiag dtb_u_u1503) dtb_u_u1504) dtb_u_u1528) dtb_u_u1537)) dtb_u_u1522)
  | Base_dDiag.C_Check_OkC (dtb_u_u1538) -> ((Obj.magic (((((((v_finishWarningsDir dtb_u_u1503) dtb_u_u1504) dtb_u_u1507) (B_dData_dPair.v_secondOf dtb_u_u1538)) dtb_u_u1528) dtb_u_u1516) 0)) dtb_u_u1522)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))

# 878 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compilePkgDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (dir : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1525 = (((((v_executablePackage_u_udirect nFs) nEnv) "compile") dir) _u_ueffTok) in (match dtb_u_u1525 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1526) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1526)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1527) -> (let dtb_u_u1528 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1527))) o) in (let dtb_u_u1536 = (((((((((((v_compileToTarget_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1527))) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1527)) printResult) outDir) (o).f_CliOpts_optTarget) _u_ueffTok) in (match dtb_u_u1536 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1537) -> ((Obj.magic ((((v_printDiag nFs) nConsole) dtb_u_u1528) dtb_u_u1537)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1538) -> ((Obj.magic (((((((v_finishWarningsDir nFs) nConsole) nProcess) (B_dData_dPair.v_secondOf dtb_u_u1538)) dtb_u_u1528) outDir) 0)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 837 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileRun = (fun (dtb_u_u1539 : string) (dtb_u_u1540 : string) (dtb_u_u1541 : string) (dtb_u_u1542 : string) (dtb_u_u1543 : string) (dtb_u_u1550 : bool) (dtb_u_u1551 : string) (dtb_u_u1552 : string) (dtb_u_u1553 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1558 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1561 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1539) dtb_u_u1551) dtb_u_u1558) in (if dtb_u_u1561 then (let dtb_u_u1569 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u1539) dtb_u_u1551) dtb_u_u1558) in (if dtb_u_u1569 then ((Obj.magic (((((((((v_compilePkgDir dtb_u_u1539) dtb_u_u1540) dtb_u_u1541) dtb_u_u1542) dtb_u_u1543) dtb_u_u1550) dtb_u_u1551) dtb_u_u1552) dtb_u_u1553)) dtb_u_u1558) else ((Obj.magic (((((((((v_compileFileEntry dtb_u_u1539) dtb_u_u1540) dtb_u_u1541) dtb_u_u1542) dtb_u_u1543) dtb_u_u1550) dtb_u_u1551) dtb_u_u1552) dtb_u_u1553)) dtb_u_u1558))) else ((Obj.magic ((v_withOpts dtb_u_u1553) ((v_dtPathErr dtb_u_u1540) dtb_u_u1551))) dtb_u_u1558)))))))

# 837 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileRun_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (entry : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1561 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1561 then (let dtb_u_u1569 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1569 then ((Obj.magic (((((((((v_compilePkgDir nFs) nConsole) nClock) nEnv) nProcess) printResult) entry) outDir) o)) _u_ueffTok) else ((Obj.magic (((((((((v_compileFileEntry nFs) nConsole) nClock) nEnv) nProcess) printResult) entry) outDir) o)) _u_ueffTok))) else ((Obj.magic ((v_withOpts o) ((v_dtPathErr nConsole) entry))) _u_ueffTok))))

# 830 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileFinish = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : t_CliOpts) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__300) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts mc4) ((v_usageErr nConsole) mc0))
  | B_dData_dMaybe.C_Maybe_Just (dtb__301) -> (((((((((v_compileRun nFs) nConsole) nClock) nEnv) nProcess) mc1) dtb__300) dtb__301) mc4)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts mc4) ((v_usageErr nConsole) mc0))
  | _ -> failwith "DT: impossible branch"
))

# 830 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileFinish_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : t_CliOpts) _u_ueffTok -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1586) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((v_withOpts mc4) ((v_usageErr nConsole) mc0))) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1587) -> ((Obj.magic (((((((((v_compileRun nFs) nConsole) nClock) nEnv) nProcess) mc1) dtb_u_u1586) dtb_u_u1587) mc4)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((v_withOpts mc4) ((v_usageErr nConsole) mc0))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 804 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_compileParse = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (printResult : bool) (entry : string B_dData_dMaybe.t_Maybe) (outDir : string B_dData_dMaybe.t_Maybe) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> (let nd_uscrut17 = args in (match nd_uscrut17 with
  | B_dData_dList.C_List__x58__x58_ (dtb__302, dtb__303) -> (if (dtb__302 = "--no-print") then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) false) entry) outDir) dtb__303) o) else (if (dtb__302 = "--release") then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb__303) (v_markRelease o)) else (if (dtb__302 = "--target") then (match dtb__303 with
  | B_dData_dList.C_List__x58__x58_ (dtb__304, dtb__305) -> (if (v_isKnownTarget dtb__304) then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb__305) ((v_markTarget dtb__304) o)) else ((v_withOpts o) ((v_usageErr nConsole) prog)))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb__302) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__302)) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb__302))) outDir) dtb__303) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__306) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb__302))) dtb__303) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__307) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
) else (if ((B_dData_dString.v_startsWith "-") dtb__302) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__302)) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb__302))) outDir) dtb__303) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__308) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb__302))) dtb__303) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__309) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> ((((((((((v_compileFinish nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) o)
  | _ -> failwith "DT: impossible branch"
)))
# 804 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_compileParse_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (printResult : bool) (entry : string B_dData_dMaybe.t_Maybe) (outDir : string B_dData_dMaybe.t_Maybe) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1605 = args in (match dtb_u_u1605 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1606, dtb_u_u1607) -> (if (dtb_u_u1606 = "--no-print") then ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) false) entry) outDir) dtb_u_u1607) o)) _u_ueffTok) else (if (dtb_u_u1606 = "--release") then ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1607) (v_markRelease o))) _u_ueffTok) else (if (dtb_u_u1606 = "--target") then (match dtb_u_u1607 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1608, dtb_u_u1609) -> (if (v_isKnownTarget dtb_u_u1608) then ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1609) ((v_markTarget dtb_u_u1608) o))) _u_ueffTok) else ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u1606) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u1606))) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1606))) outDir) dtb_u_u1607) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1610) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1606))) dtb_u_u1607) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1611) -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u1606) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u1606))) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1606))) outDir) dtb_u_u1607) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1612) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1606))) dtb_u_u1607) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1613) -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((((((((((v_compileFinish nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 801 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) true) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o))

# 801 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) true) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o)) _u_ueffTok))

# 1581 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildBackendOne = (fun (dtb_u_u1628 : string) (dtb_u_u1629 : string) (dtb_u_u1630 : string) (dtb_u_u1631 : string) (dtb_u_u1637 : string) (dtb_u_u1638 : bool) (dtb_u_u1639 : bool) (dtb_u_u1640 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1641 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1642 : t_CliOpts) -> (let dtb_u_u1643 = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1641) in (let dtb_u_u1644 = (dtb_u_u1637 = "native") in (let dtb_u_u1645 = (((v_buildOutDir dtb_u_u1639) dtb_u_u1640) dtb_u_u1641) in (let dtb_u_u1646 = (dtb_u_u1645 ^ "/build.sh") in (let dtb_u_u1647 = (if dtb_u_u1644 then dtb_u_u1646 else (dtb_u_u1645 ^ "/main.wat")) in (let dtb_u_u1648 = (if dtb_u_u1644 then (String.concat "" [dtb_u_u1645; "/bin/"; dtb_u_u1643]) else (dtb_u_u1645 ^ "/main.wasm")) in (Obj.repr ((fun (dtb_u_u1653 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1656 = (((((((((Driver_dTarget.v_compileBackend_u_udirect dtb_u_u1628) dtb_u_u1630) dtb_u_u1631) ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1642).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1641))) dtb_u_u1637) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1641)) true) dtb_u_u1645) dtb_u_u1653) in (match dtb_u_u1656 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1657) -> ((Obj.magic ((((v_printDiag dtb_u_u1628) dtb_u_u1629) dtb_u_u1642) dtb_u_u1657)) dtb_u_u1653)
  | Base_dDiag.C_Check_OkC (dtb_u_u1658) -> (let dtb_u_u1659 = (B_dData_dPair.v_firstOf dtb_u_u1658) in (let dtb_u_u1660 = (if dtb_u_u1644 then ((Driver_dTargetBuild.v_nativeBuildScript dtb_u_u1643) dtb_u_u1659) else (v_wasmBuildScript (dtb_u_u1642).f_CliOpts_optWasmOpt)) in (let dtb_u_u1668 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u1628) dtb_u_u1646) dtb_u_u1660) dtb_u_u1653) in (let dtb_u_u1674 = Obj.obj ((if dtb_u_u1638 then (Obj.repr ((fun (dtb_u_u1680 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1683 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1629) (String.concat "" ["wrote "; dtb_u_u1647; "\n"])) dtb_u_u1680) in (let dtb_u_u1685 = 0 in dtb_u_u1685))))) else (Obj.repr ((fun (dtb_u_u1691 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1692 = Obj.obj ((if dtb_u_u1644 then (((Driver_dCompile.v_ensureDirPath dtb_u_u1628) dtb_u_u1631) (dtb_u_u1645 ^ "/bin")) else (let dtb_u_u1695 = 0 in (Obj.repr ((fun (dtb_u_u1696 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1695)))))) in (let dtb_u_u1697 = (dtb_u_u1692 dtb_u_u1691) in (let dtb_u_u1705 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect dtb_u_u1631) dtb_u_u1645) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", B_dData_dList.C_List_Nil))))) dtb_u_u1691) in (if (dtb_u_u1705 = 0) then (let dtb_u_u1713 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1629) (String.concat "" ["wrote "; dtb_u_u1648; "\n"])) dtb_u_u1691) in (let dtb_u_u1715 = 0 in dtb_u_u1715)) else (let dtb_u_u1724 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1629) (if dtb_u_u1644 then (String.concat "" ["native link failed: cc exited "; (string_of_int dtb_u_u1705); "\n"]) else (String.concat "" ["wasm assembly failed: build.sh exited "; (string_of_int dtb_u_u1705); "\n"]))) dtb_u_u1691) in (let dtb_u_u1726 = 1 in dtb_u_u1726))))))))))) in (let dtb_u_u1728 = (dtb_u_u1674 dtb_u_u1653) in (if (dtb_u_u1728 = 0) then ((Obj.magic (((((((v_finishWarningsDir dtb_u_u1628) dtb_u_u1629) dtb_u_u1631) (B_dData_dPair.v_secondOf dtb_u_u1658)) dtb_u_u1642) dtb_u_u1645) 0)) dtb_u_u1653) else (let dtb_u_u1730 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = dtb_u_u1642 } in dtb_u_u1730)))))))
  | _ -> failwith "DT: impossible branch"
))))))))))))

# 1581 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildBackendOne_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (target : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1643 = (Frontend_dPackages_dPkg.v_packageName pkg) in (let dtb_u_u1644 = (target = "native") in (let dtb_u_u1645 = (((v_buildOutDir multiOut) outM) pkg) in (let dtb_u_u1646 = (dtb_u_u1645 ^ "/build.sh") in (let dtb_u_u1647 = (if dtb_u_u1644 then dtb_u_u1646 else (dtb_u_u1645 ^ "/main.wat")) in (let dtb_u_u1648 = (if dtb_u_u1644 then (String.concat "" [dtb_u_u1645; "/bin/"; dtb_u_u1643]) else (dtb_u_u1645 ^ "/main.wasm")) in (let dtb_u_u1656 = (((((((((Driver_dTarget.v_compileBackend_u_udirect nFs) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext pkg))) target) (Frontend_dPackages_dPkg.v_packageEntry pkg)) true) dtb_u_u1645) _u_ueffTok) in (match dtb_u_u1656 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1657) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1657)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1658) -> (let dtb_u_u1659 = (B_dData_dPair.v_firstOf dtb_u_u1658) in (let dtb_u_u1660 = (if dtb_u_u1644 then ((Driver_dTargetBuild.v_nativeBuildScript dtb_u_u1643) dtb_u_u1659) else (v_wasmBuildScript (o).f_CliOpts_optWasmOpt)) in (let dtb_u_u1668 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) dtb_u_u1646) dtb_u_u1660) _u_ueffTok) in (let dtb_u_u1674 = Obj.obj ((if noCompile then (Obj.repr ((fun (dtb_u_u1680 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1683 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["wrote "; dtb_u_u1647; "\n"])) dtb_u_u1680) in (let dtb_u_u1685 = 0 in dtb_u_u1685))))) else (Obj.repr ((fun (dtb_u_u1691 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1692 = Obj.obj ((if dtb_u_u1644 then (((Driver_dCompile.v_ensureDirPath nFs) nProcess) (dtb_u_u1645 ^ "/bin")) else (let dtb_u_u1695 = 0 in (Obj.repr ((fun (dtb_u_u1696 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1695)))))) in (let dtb_u_u1697 = (dtb_u_u1692 dtb_u_u1691) in (let dtb_u_u1705 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect nProcess) dtb_u_u1645) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", B_dData_dList.C_List_Nil))))) dtb_u_u1691) in (if (dtb_u_u1705 = 0) then (let dtb_u_u1713 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["wrote "; dtb_u_u1648; "\n"])) dtb_u_u1691) in (let dtb_u_u1715 = 0 in dtb_u_u1715)) else (let dtb_u_u1724 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (if dtb_u_u1644 then (String.concat "" ["native link failed: cc exited "; (string_of_int dtb_u_u1705); "\n"]) else (String.concat "" ["wasm assembly failed: build.sh exited "; (string_of_int dtb_u_u1705); "\n"]))) dtb_u_u1691) in (let dtb_u_u1726 = 1 in dtb_u_u1726))))))))))) in (let dtb_u_u1728 = (dtb_u_u1674 _u_ueffTok) in (if (dtb_u_u1728 = 0) then ((Obj.magic (((((((v_finishWarningsDir nFs) nConsole) nProcess) (B_dData_dPair.v_secondOf dtb_u_u1658)) o) dtb_u_u1645) 0)) _u_ueffTok) else (let dtb_u_u1730 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = o } in dtb_u_u1730)))))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1626 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOcamlOne = (fun (dtb_u_u1732 : string) (dtb_u_u1733 : string) (dtb_u_u1734 : string) (dtb_u_u1735 : string) (dtb_u_u1736 : string) (dtb_u_u1737 : string) (dtb_u_u1738 : string) (dtb_u_u1747 : bool) (dtb_u_u1748 : bool) (dtb_u_u1749 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1750 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1751 : t_CliOpts) -> (let dtb_u_u1752 = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1750) in (let dtb_u_u1753 = (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1750) in (Obj.repr ((fun (dtb_u_u1758 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1761 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1732) dtb_u_u1753) dtb_u_u1758) in (if dtb_u_u1761 then (let dtb_u_u1762 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1751).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1750)) in (let dtb_u_u1763 = (((v_buildOutDir dtb_u_u1748) dtb_u_u1749) dtb_u_u1750) in (if dtb_u_u1747 then (let dtb_u_u1771 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u1732) dtb_u_u1733) dtb_u_u1734) dtb_u_u1735) dtb_u_u1736) dtb_u_u1762) dtb_u_u1753) true) dtb_u_u1763) dtb_u_u1758) in (match dtb_u_u1771 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1772) -> ((Obj.magic ((((v_printDiag dtb_u_u1732) dtb_u_u1733) dtb_u_u1751) dtb_u_u1772)) dtb_u_u1758)
  | Base_dDiag.C_Check_OkC (dtb_u_u1773) -> ((Obj.magic (((((((v_finishWarningsDir dtb_u_u1732) dtb_u_u1733) dtb_u_u1736) (B_dData_dPair.v_secondOf dtb_u_u1773)) dtb_u_u1751) dtb_u_u1763) 0)) dtb_u_u1758)
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u1774 = (String.concat "" [dtb_u_u1763; "/bin/"; dtb_u_u1752]) in (let dtb_u_u1782 = (((((((Driver_dCompile_dMeta.v_metaUpToDate_u_udirect dtb_u_u1732) dtb_u_u1735) dtb_u_u1763) dtb_u_u1762) dtb_u_u1753) dtb_u_u1774) dtb_u_u1758) in (if dtb_u_u1782 then (let dtb_u_u1790 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1733) (String.concat "" ["up to date: "; dtb_u_u1774; "\n"])) dtb_u_u1758) in (let dtb_u_u1792 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = dtb_u_u1751 } in dtb_u_u1792)) else (let dtb_u_u1801 = ((((v_cleanOutDir_u_udirect dtb_u_u1732) dtb_u_u1749) dtb_u_u1763) dtb_u_u1758) in (let dtb_u_u1809 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u1732) dtb_u_u1733) dtb_u_u1734) dtb_u_u1735) dtb_u_u1736) dtb_u_u1762) dtb_u_u1753) true) dtb_u_u1763) dtb_u_u1758) in (match dtb_u_u1809 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1810) -> ((Obj.magic ((((v_printDiag dtb_u_u1732) dtb_u_u1733) dtb_u_u1751) dtb_u_u1810)) dtb_u_u1758)
  | Base_dDiag.C_Check_OkC (dtb_u_u1811) -> (let dtb_u_u1819 = ((((((((((v_buildLinked_u_udirect dtb_u_u1732) dtb_u_u1733) dtb_u_u1735) dtb_u_u1736) dtb_u_u1762) dtb_u_u1753) dtb_u_u1763) dtb_u_u1752) dtb_u_u1751) dtb_u_u1758) in (if ((B_dData_dPair.v_firstOf dtb_u_u1819) = 0) then ((Obj.magic (((((((v_finishWarningsDir dtb_u_u1732) dtb_u_u1733) dtb_u_u1736) (B_dData_dPair.v_secondOf dtb_u_u1811)) (B_dData_dPair.v_secondOf dtb_u_u1819)) dtb_u_u1763) 0)) dtb_u_u1758) else (let dtb_u_u1821 = dtb_u_u1819 in dtb_u_u1821)))
  | _ -> failwith "DT: impossible branch"
))))))))) else (let dtb_u_u1830 = ((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u1732) dtb_u_u1734) dtb_u_u1735) dtb_u_u1736) (dtb_u_u1751).f_CliOpts_optRelease) false) dtb_u_u1750) dtb_u_u1758) in (match dtb_u_u1830 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1831) -> ((Obj.magic ((((v_printDiag dtb_u_u1732) dtb_u_u1733) dtb_u_u1751) dtb_u_u1831)) dtb_u_u1758)
  | Base_dDiag.C_Check_OkC (dtb_u_u1832) -> (let dtb_u_u1840 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1733) (String.concat "" ["skipped (library): "; dtb_u_u1752; "\n"])) dtb_u_u1758) in (let dtb_u_u1842 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = dtb_u_u1751 } in dtb_u_u1842))
  | _ -> failwith "DT: impossible branch"
))))))))))

# 1626 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOcamlOne_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1752 = (Frontend_dPackages_dPkg.v_packageName pkg) in (let dtb_u_u1753 = (Frontend_dPackages_dPkg.v_packageEntry pkg) in (let dtb_u_u1761 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u1753) _u_ueffTok) in (if dtb_u_u1761 then (let dtb_u_u1762 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext pkg)) in (let dtb_u_u1763 = (((v_buildOutDir multiOut) outM) pkg) in (if noCompile then (let dtb_u_u1771 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1762) dtb_u_u1753) true) dtb_u_u1763) _u_ueffTok) in (match dtb_u_u1771 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1772) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1772)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1773) -> ((Obj.magic (((((((v_finishWarningsDir nFs) nConsole) nProcess) (B_dData_dPair.v_secondOf dtb_u_u1773)) o) dtb_u_u1763) 0)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u1774 = (String.concat "" [dtb_u_u1763; "/bin/"; dtb_u_u1752]) in (let dtb_u_u1782 = (((((((Driver_dCompile_dMeta.v_metaUpToDate_u_udirect nFs) nEnv) dtb_u_u1763) dtb_u_u1762) dtb_u_u1753) dtb_u_u1774) _u_ueffTok) in (if dtb_u_u1782 then (let dtb_u_u1790 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["up to date: "; dtb_u_u1774; "\n"])) _u_ueffTok) in (let dtb_u_u1792 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = o } in dtb_u_u1792)) else (let dtb_u_u1801 = ((((v_cleanOutDir_u_udirect nFs) outM) dtb_u_u1763) _u_ueffTok) in (let dtb_u_u1809 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1762) dtb_u_u1753) true) dtb_u_u1763) _u_ueffTok) in (match dtb_u_u1809 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1810) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1810)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1811) -> (let dtb_u_u1819 = ((((((((((v_buildLinked_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u1762) dtb_u_u1753) dtb_u_u1763) dtb_u_u1752) o) _u_ueffTok) in (if ((B_dData_dPair.v_firstOf dtb_u_u1819) = 0) then ((Obj.magic (((((((v_finishWarningsDir nFs) nConsole) nProcess) (B_dData_dPair.v_secondOf dtb_u_u1811)) (B_dData_dPair.v_secondOf dtb_u_u1819)) dtb_u_u1763) 0)) _u_ueffTok) else (let dtb_u_u1821 = dtb_u_u1819 in dtb_u_u1821)))
  | _ -> failwith "DT: impossible branch"
))))))))) else (let dtb_u_u1830 = ((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) false) pkg) _u_ueffTok) in (match dtb_u_u1830 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1831) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1831)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1832) -> (let dtb_u_u1840 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["skipped (library): "; dtb_u_u1752; "\n"])) _u_ueffTok) in (let dtb_u_u1842 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = o } in dtb_u_u1842))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1682 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOneGo = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) -> (if ((o).f_CliOpts_optTarget = "wasm") then ((((((((((v_buildBackendOne nFs) nConsole) nEnv) nProcess) "wasm") noCompile) multiOut) outM) pkg) o) else (if ((o).f_CliOpts_optTarget = "native") then ((((((((((v_buildBackendOne nFs) nConsole) nEnv) nProcess) "native") noCompile) multiOut) outM) pkg) o) else ((((((((((((v_buildOcamlOne nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) multiOut) outM) pkg) o))))

# 1682 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOneGo_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (if ((o).f_CliOpts_optTarget = "wasm") then ((Obj.magic ((((((((((v_buildBackendOne nFs) nConsole) nEnv) nProcess) "wasm") noCompile) multiOut) outM) pkg) o)) _u_ueffTok) else (if ((o).f_CliOpts_optTarget = "native") then ((Obj.magic ((((((((((v_buildBackendOne nFs) nConsole) nEnv) nProcess) "native") noCompile) multiOut) outM) pkg) o)) _u_ueffTok) else ((Obj.magic ((((((((((((v_buildOcamlOne nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) multiOut) outM) pkg) o)) _u_ueffTok))))

# 1673 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOne = (fun (dtb_u_u1864 : string) (dtb_u_u1865 : string) (dtb_u_u1866 : string) (dtb_u_u1867 : string) (dtb_u_u1868 : string) (dtb_u_u1869 : string) (dtb_u_u1870 : string) (dtb_u_u1879 : bool) (dtb_u_u1880 : bool) (dtb_u_u1881 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1882 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1883 : t_CliOpts) -> (if (dtb_u_u1883).f_CliOpts_optExplain then (Obj.repr ((fun (dtb_u_u1888 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1889 = Obj.obj ((if (v_isMachineFormat (dtb_u_u1883).f_CliOpts_optDiagFormat) then (let dtb_u_u1892 = 0 in (Obj.repr ((fun (dtb_u_u1893 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1892)))) else ((((((v_printExplainEff dtb_u_u1864) dtb_u_u1865) dtb_u_u1866) dtb_u_u1867) dtb_u_u1868) dtb_u_u1882))) in (let dtb_u_u1894 = (dtb_u_u1889 dtb_u_u1888) in ((Obj.magic ((((((((((((v_buildOneGo dtb_u_u1864) dtb_u_u1865) dtb_u_u1866) dtb_u_u1867) dtb_u_u1868) dtb_u_u1869) dtb_u_u1870) dtb_u_u1879) dtb_u_u1880) dtb_u_u1881) dtb_u_u1882) dtb_u_u1883)) dtb_u_u1888)))))) else ((((((((((((v_buildOneGo dtb_u_u1864) dtb_u_u1865) dtb_u_u1866) dtb_u_u1867) dtb_u_u1868) dtb_u_u1869) dtb_u_u1870) dtb_u_u1879) dtb_u_u1880) dtb_u_u1881) dtb_u_u1882) dtb_u_u1883)))

# 1673 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOne_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optExplain then (let dtb_u_u1889 = Obj.obj ((if (v_isMachineFormat (o).f_CliOpts_optDiagFormat) then (let dtb_u_u1892 = 0 in (Obj.repr ((fun (dtb_u_u1893 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1892)))) else ((((((v_printExplainEff nFs) nConsole) nClock) nEnv) nProcess) pkg))) in (let dtb_u_u1894 = (dtb_u_u1889 _u_ueffTok) in ((Obj.magic ((((((((((((v_buildOneGo nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) multiOut) outM) pkg) o)) _u_ueffTok))) else ((Obj.magic ((((((((((((v_buildOneGo nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) multiOut) outM) pkg) o)) _u_ueffTok)))

# 1546 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_buildTargets = (fun (dtb_u_u1895 : string) (dtb_u_u1896 : string) (dtb_u_u1897 : string) (dtb_u_u1898 : string) (dtb_u_u1899 : string) (dtb_u_u1900 : string) (dtb_u_u1901 : string) (dtb_u_u1910 : bool) (dtb_u_u1911 : bool) (dtb_u_u1912 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1913 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u1914 : int) (dtb_u_u1915 : t_CliOpts) -> (match dtb_u_u1913 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1916, dtb_u_u1917) -> (Obj.repr ((fun (dtb_u_u1922 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1925 = (((((((((((((v_buildOne_u_udirect dtb_u_u1895) dtb_u_u1896) dtb_u_u1897) dtb_u_u1898) dtb_u_u1899) dtb_u_u1900) dtb_u_u1901) dtb_u_u1910) dtb_u_u1911) dtb_u_u1912) dtb_u_u1916) dtb_u_u1915) dtb_u_u1922) in (let dtb_u_u1926 = (if ((B_dData_dPair.v_firstOf dtb_u_u1925) > dtb_u_u1914) then (B_dData_dPair.v_firstOf dtb_u_u1925) else dtb_u_u1914) in ((Obj.magic (((((((((((((v_buildTargets dtb_u_u1895) dtb_u_u1896) dtb_u_u1897) dtb_u_u1898) dtb_u_u1899) dtb_u_u1900) dtb_u_u1901) dtb_u_u1910) dtb_u_u1911) dtb_u_u1912) dtb_u_u1917) dtb_u_u1926) (B_dData_dPair.v_secondOf dtb_u_u1925))) dtb_u_u1922))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1928 = { B_dData_dPair.f_Pair_first = dtb_u_u1914; B_dData_dPair.f_Pair_second = dtb_u_u1915 } in (Obj.repr ((fun (dtb_u_u1929 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1928))))
  | _ -> failwith "DT: impossible branch"
))
# 1546 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_buildTargets_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : bool) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc4 : int) (mc5 : t_CliOpts) _u_ueffTok -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1916, dtb_u_u1917) -> (let dtb_u_u1925 = (((((((((((((v_buildOne_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) mc1) mc2) dtb_u_u1916) mc5) _u_ueffTok) in (let dtb_u_u1926 = (if ((B_dData_dPair.v_firstOf dtb_u_u1925) > mc4) then (B_dData_dPair.v_firstOf dtb_u_u1925) else mc4) in ((Obj.magic (((((((((((((v_buildTargets nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) mc1) mc2) dtb_u_u1917) dtb_u_u1926) (B_dData_dPair.v_secondOf dtb_u_u1925))) _u_ueffTok)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1928 = { B_dData_dPair.f_Pair_first = mc4; B_dData_dPair.f_Pair_second = mc5 } in dtb_u_u1928)
  | _ -> failwith "DT: impossible branch"
))

# 1496 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildRun = (fun (dtb_u_u1930 : string) (dtb_u_u1931 : string) (dtb_u_u1932 : string) (dtb_u_u1933 : string) (dtb_u_u1934 : string) (dtb_u_u1935 : string) (dtb_u_u1936 : string) (dtb_u_u1945 : bool) (dtb_u_u1946 : string) (dtb_u_u1947 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1948 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1949 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1954 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1957 = ((((Frontend_dPackages_dPkg.v_loadWorkspace_u_udirect dtb_u_u1930) dtb_u_u1933) dtb_u_u1946) dtb_u_u1954) in (match dtb_u_u1957 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1958) -> ((Obj.magic ((((v_printDiag dtb_u_u1930) dtb_u_u1931) dtb_u_u1949) dtb_u_u1958)) dtb_u_u1954)
  | Base_dDiag.C_Check_OkC (dtb_u_u1959) -> (let dtb_u_u1967 = (((v_isSingleLibraryPackage_u_udirect dtb_u_u1930) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u1959)) dtb_u_u1954) in (if dtb_u_u1967 then ((Obj.magic ((v_withOpts dtb_u_u1949) ((v_printErr dtb_u_u1931) (v_libraryOnlyMessage (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u1959))))) dtb_u_u1954) else (match ((v_selectBuildTargets dtb_u_u1948) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u1959)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1968) -> ((Obj.magic ((((v_printDiag dtb_u_u1930) dtb_u_u1931) dtb_u_u1949) dtb_u_u1968)) dtb_u_u1954)
  | Base_dDiag.C_Check_OkC (dtb_u_u1969) -> ((Obj.magic (((((((((((((v_buildTargets dtb_u_u1930) dtb_u_u1931) dtb_u_u1932) dtb_u_u1933) dtb_u_u1934) dtb_u_u1935) dtb_u_u1936) dtb_u_u1945) (v_workspaceMultiOut dtb_u_u1959)) dtb_u_u1947) dtb_u_u1969) 0) dtb_u_u1949)) dtb_u_u1954)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))

# 1496 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildRun_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (noCompile : bool) (dir : string) (outM : string B_dData_dMaybe.t_Maybe) (pkgM : string B_dData_dMaybe.t_Maybe) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1957 = ((((Frontend_dPackages_dPkg.v_loadWorkspace_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u1957 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1958) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1958)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1959) -> (let dtb_u_u1967 = (((v_isSingleLibraryPackage_u_udirect nFs) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u1959)) _u_ueffTok) in (if dtb_u_u1967 then ((Obj.magic ((v_withOpts o) ((v_printErr nConsole) (v_libraryOnlyMessage (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u1959))))) _u_ueffTok) else (match ((v_selectBuildTargets pkgM) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u1959)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1968) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1968)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1969) -> ((Obj.magic (((((((((((((v_buildTargets nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) (v_workspaceMultiOut dtb_u_u1959)) outM) dtb_u_u1969) 0) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 1446 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_buildParse = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (prog : string) (noCompile : bool) (out : string B_dData_dMaybe.t_Maybe) (dir : string B_dData_dMaybe.t_Maybe) (pkg : string B_dData_dMaybe.t_Maybe) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> (let nd_uscrut22 = args in (match nd_uscrut22 with
  | B_dData_dList.C_List__x58__x58_ (dtb__366, dtb__367) -> (if (dtb__366 = "--no-compile") then ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) true) out) dir) pkg) dtb__367) o) else (if (dtb__366 = "--explain") then ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb__367) (v_markExplain o)) else (if (dtb__366 = "--release") then ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb__367) (v_markRelease o)) else (if (dtb__366 = "--wasm-opt") then (match dtb__367 with
  | B_dData_dList.C_List__x58__x58_ (dtb__368, dtb__369) -> (if ((B_dData_dString.v_startsWith "-") dtb__368) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__368)) else (match (v_parseWasmOptLevel dtb__368) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__370) -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb__369) ((v_markWasmOpt dtb__370) o))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__366 = "--target") then (match dtb__367 with
  | B_dData_dList.C_List__x58__x58_ (dtb__371, dtb__372) -> (if (v_isKnownTarget dtb__371) then ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb__372) ((v_markTarget dtb__371) o)) else ((v_withOpts o) ((v_usageErr nConsole) prog)))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb__366) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__366)) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb__366))) pkg) dtb__367) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__373) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
) else (if (dtb__366 = "--out") then (match dtb__367 with
  | B_dData_dList.C_List__x58__x58_ (dtb__374, dtb__375) -> (if ((B_dData_dString.v_startsWith "-") dtb__374) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__374)) else (match out with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) (B_dData_dMaybe.C_Maybe_Just (dtb__374))) dir) pkg) dtb__375) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__376) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__366 = "--package") then (match dtb__367 with
  | B_dData_dList.C_List__x58__x58_ (dtb__377, dtb__378) -> (if ((B_dData_dString.v_startsWith "-") dtb__377) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__377)) else (match pkg with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) (B_dData_dMaybe.C_Maybe_Just (dtb__377))) dtb__378) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__379) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "-") dtb__366) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__366)) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb__366))) pkg) dtb__367) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__380) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
)))))))))
  | B_dData_dList.C_List_Nil -> ((((((((((((v_buildRun nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) (v_defaultDir dir)) out) pkg) o)
  | _ -> failwith "DT: impossible branch"
)))
# 1446 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_buildParse_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (prog : string) (noCompile : bool) (out : string B_dData_dMaybe.t_Maybe) (dir : string B_dData_dMaybe.t_Maybe) (pkg : string B_dData_dMaybe.t_Maybe) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1992 = args in (match dtb_u_u1992 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1993, dtb_u_u1994) -> (if (dtb_u_u1993 = "--no-compile") then ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) true) out) dir) pkg) dtb_u_u1994) o)) _u_ueffTok) else (if (dtb_u_u1993 = "--explain") then ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb_u_u1994) (v_markExplain o))) _u_ueffTok) else (if (dtb_u_u1993 = "--release") then ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb_u_u1994) (v_markRelease o))) _u_ueffTok) else (if (dtb_u_u1993 = "--wasm-opt") then (match dtb_u_u1994 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1995, dtb_u_u1996) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u1995) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u1995))) _u_ueffTok) else (match (v_parseWasmOptLevel dtb_u_u1995) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1997) -> ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb_u_u1996) ((v_markWasmOpt dtb_u_u1997) o))) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u1993 = "--target") then (match dtb_u_u1994 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1998, dtb_u_u1999) -> (if (v_isKnownTarget dtb_u_u1998) then ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb_u_u1999) ((v_markTarget dtb_u_u1998) o))) _u_ueffTok) else ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u1993) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u1993))) _u_ueffTok) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1993))) pkg) dtb_u_u1994) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2000) -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
) else (if (dtb_u_u1993 = "--out") then (match dtb_u_u1994 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2001, dtb_u_u2002) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2001) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u2001))) _u_ueffTok) else (match out with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2001))) dir) pkg) dtb_u_u2002) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2003) -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u1993 = "--package") then (match dtb_u_u1994 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2004, dtb_u_u2005) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2004) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u2004))) _u_ueffTok) else (match pkg with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2004))) dtb_u_u2005) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2006) -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u1993) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u1993))) _u_ueffTok) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1993))) pkg) dtb_u_u1994) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2007) -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))))
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((((((((((((v_buildRun nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) (v_defaultDir dir)) out) pkg) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1443 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) false) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o))

# 1443 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) false) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o)) _u_ueffTok))

# 1764 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_stripLangGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__381, dtb__382) -> (if (dtb__381 = "--lang") then (match dtb__382 with
  | B_dData_dList.C_List__x58__x58_ (dtb__383, dtb__384) -> (((v_stripLangGo dtb__384) mc1) dtb__383)
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc1); B_dData_dPair.f_Pair_second = mc2 }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--lang=") dtb__381) then (((v_stripLangGo dtb__382) mc1) (((B_dData_dString.v_substring (bi_natFromInt 7)) (bi_natFromInt ((String.length dtb__381) - 7))) dtb__381)) else (((v_stripLangGo dtb__382) (B_dData_dList.C_List__x58__x58_ (dtb__381, mc1))) mc2)))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc1); B_dData_dPair.f_Pair_second = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 1760 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripLang = (fun (args : string B_dData_dList.t_List) -> (((v_stripLangGo args) B_dData_dList.C_List_Nil) "en"))

# 1777 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasLangFlag = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__385, dtb__386) -> (if (if (dtb__385 = "--lang") then true else ((B_dData_dString.v_startsWith "--lang=") dtb__385)) then true else (v_hasLangFlag dtb__386))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1785 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_stripContinueGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : bool) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__387, dtb__388) -> (if (dtb__387 = "--continue-on-error") then (((v_stripContinueGo dtb__388) mc1) true) else (((v_stripContinueGo dtb__388) (B_dData_dList.C_List__x58__x58_ (dtb__387, mc1))) mc2))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc1); B_dData_dPair.f_Pair_second = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 1782 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripContinueOnError = (fun (args : string B_dData_dList.t_List) -> (((v_stripContinueGo args) B_dData_dList.C_List_Nil) false))

# 1829 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printRecovered = (fun (dtb_u_u2043 : string) (dtb_u_u2044 : string) (dtb_u_u2048 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2049 : Base_dDiag.t_Diagnostic) (dtb_u_u2050 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (dtb_u_u2051 : t_CliOpts) -> (let dtb_u_u2052 = ((v_takeDiags (dtb_u_u2051).f_CliOpts_optMaxErrors) dtb_u_u2050) in (Obj.repr ((fun (dtb_u_u2057 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2060 = ((((((v_printDiagList_u_udirect dtb_u_u2043) dtb_u_u2044) dtb_u_u2051) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2048); "] "])) dtb_u_u2052) dtb_u_u2057) in (if ((B_dData_dList.v_length dtb_u_u2052) = 0) then ((Obj.magic (((((v_printDiagWithPrefix dtb_u_u2043) dtb_u_u2044) (B_dData_dPair.v_secondOf dtb_u_u2060)) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2048); "] "])) dtb_u_u2049)) dtb_u_u2057) else (let dtb_u_u2062 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u2060) } in dtb_u_u2062))))))))

# 1829 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printRecovered_u_udirect = (fun (nFs : string) (nConsole : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiag.t_Diagnostic) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2052 = ((v_takeDiags (o).f_CliOpts_optMaxErrors) ds) in (let dtb_u_u2060 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2052) _u_ueffTok) in (if ((B_dData_dList.v_length dtb_u_u2052) = 0) then ((Obj.magic (((((v_printDiagWithPrefix nFs) nConsole) (B_dData_dPair.v_secondOf dtb_u_u2060)) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e)) _u_ueffTok) else (let dtb_u_u2062 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u2060) } in dtb_u_u2062)))))

# 1806 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecoverExe = (fun (dtb_u_u2064 : string) (dtb_u_u2065 : string) (dtb_u_u2066 : string) (dtb_u_u2067 : string) (dtb_u_u2073 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2074 : Base_dDiag.t_Diagnostic) (dtb_u_u2075 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2080 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2083 = ((((((Driver_dDt.v_dtCheckRecovering_u_udirect dtb_u_u2064) dtb_u_u2066) dtb_u_u2067) ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u2075).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u2073))) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u2073)) dtb_u_u2080) in (match dtb_u_u2083 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2084) -> ((Obj.magic ((((((v_printRecovered dtb_u_u2064) dtb_u_u2065) dtb_u_u2073) dtb_u_u2074) dtb_u_u2084) dtb_u_u2075)) dtb_u_u2080)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2085) -> ((Obj.magic (((((v_printDiagWithPrefix dtb_u_u2064) dtb_u_u2065) dtb_u_u2075) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2073); "] "])) dtb_u_u2085)) dtb_u_u2080)
  | _ -> failwith "DT: impossible branch"
))))))

# 1806 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecoverExe_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiag.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2083 = ((((((Driver_dDt.v_dtCheckRecovering_u_udirect nFs) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext pkg))) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (match dtb_u_u2083 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2084) -> ((Obj.magic ((((((v_printRecovered nFs) nConsole) pkg) e) dtb_u_u2084) o)) _u_ueffTok)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2085) -> ((Obj.magic (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2085)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1816 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecoverLib = (fun (dtb_u_u2086 : string) (dtb_u_u2087 : string) (dtb_u_u2088 : string) (dtb_u_u2089 : string) (dtb_u_u2095 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2096 : Base_dDiag.t_Diagnostic) (dtb_u_u2097 : t_CliOpts) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u2095) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2098) -> (Obj.repr ((fun (dtb_u_u2103 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2106 = ((((((Driver_dDt.v_dtCheckLibraryRecovering_u_udirect dtb_u_u2086) dtb_u_u2088) dtb_u_u2089) ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u2097).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u2095))) dtb_u_u2098) dtb_u_u2103) in (match dtb_u_u2106 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2107) -> ((Obj.magic ((((((v_printRecovered dtb_u_u2086) dtb_u_u2087) dtb_u_u2095) dtb_u_u2096) dtb_u_u2107) dtb_u_u2097)) dtb_u_u2103)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2108) -> ((Obj.magic (((((v_printDiagWithPrefix dtb_u_u2086) dtb_u_u2087) dtb_u_u2097) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2095); "] "])) dtb_u_u2108)) dtb_u_u2103)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_printDiagWithPrefix dtb_u_u2086) dtb_u_u2087) dtb_u_u2097) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2095); "] "])) dtb_u_u2096)
  | _ -> failwith "DT: impossible branch"
))

# 1816 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecoverLib_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiag.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2098) -> (let dtb_u_u2106 = ((((((Driver_dDt.v_dtCheckLibraryRecovering_u_udirect nFs) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext pkg))) dtb_u_u2098) _u_ueffTok) in (match dtb_u_u2106 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2107) -> ((Obj.magic ((((((v_printRecovered nFs) nConsole) pkg) e) dtb_u_u2107) o)) _u_ueffTok)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2108) -> ((Obj.magic (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2108)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1799 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecover = (fun (dtb_u_u2109 : string) (dtb_u_u2110 : string) (dtb_u_u2111 : string) (dtb_u_u2112 : string) (dtb_u_u2118 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2119 : Base_dDiag.t_Diagnostic) (dtb_u_u2120 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2125 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2128 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2109) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u2118)) dtb_u_u2125) in (if dtb_u_u2128 then ((Obj.magic (((((((v_packageRecoverExe dtb_u_u2109) dtb_u_u2110) dtb_u_u2111) dtb_u_u2112) dtb_u_u2118) dtb_u_u2119) dtb_u_u2120)) dtb_u_u2125) else ((Obj.magic (((((((v_packageRecoverLib dtb_u_u2109) dtb_u_u2110) dtb_u_u2111) dtb_u_u2112) dtb_u_u2118) dtb_u_u2119) dtb_u_u2120)) dtb_u_u2125)))))))

# 1799 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecover_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiag.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2128 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (if dtb_u_u2128 then ((Obj.magic (((((((v_packageRecoverExe nFs) nConsole) nEnv) nProcess) pkg) e) o)) _u_ueffTok) else ((Obj.magic (((((((v_packageRecoverLib nFs) nConsole) nEnv) nProcess) pkg) e) o)) _u_ueffTok))))

# 1790 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageErr = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiag.t_Diagnostic) (o : t_CliOpts) -> (if (o).f_CliOpts_optContinueOnError then (((((((v_packageRecover nFs) nConsole) nEnv) nProcess) pkg) e) o) else (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e)))

# 1790 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageErr_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiag.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optContinueOnError then ((Obj.magic (((((((v_packageRecover nFs) nConsole) nEnv) nProcess) pkg) e) o)) _u_ueffTok) else ((Obj.magic (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e)) _u_ueffTok)))

# 1281 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkPackageWithFixes = (fun (dtb_u_u2141 : string) (dtb_u_u2142 : string) (dtb_u_u2143 : string) (dtb_u_u2144 : string) (dtb_u_u2145 : string) (dtb_u_u2146 : string) (dtb_u_u2147 : string) (dtb_u_u2156 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2157 : bool) (dtb_u_u2158 : t_CliOpts) (dtb_u_u2159 : int) -> (Obj.repr ((fun (dtb_u_u2164 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2167 = ((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u2141) dtb_u_u2143) dtb_u_u2144) dtb_u_u2145) (dtb_u_u2158).f_CliOpts_optRelease) (if dtb_u_u2157 then true else (dtb_u_u2158).f_CliOpts_optFix)) dtb_u_u2156) dtb_u_u2164) in (match dtb_u_u2167 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2168) -> ((Obj.magic (((((((v_checkPackageErr dtb_u_u2141) dtb_u_u2142) dtb_u_u2144) dtb_u_u2145) dtb_u_u2156) dtb_u_u2168) dtb_u_u2158)) dtb_u_u2164)
  | Base_dDiag.C_Check_OkC (dtb_u_u2169) -> (let dtb_u_u2170 = ((B_dData_dList.v_filter (v_ownedByPackage dtb_u_u2156)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u2169)) in (if (dtb_u_u2159 <= 0) then ((Obj.magic (((((v_finishPackageWarnings dtb_u_u2141) dtb_u_u2142) dtb_u_u2156) dtb_u_u2170) dtb_u_u2158)) dtb_u_u2164) else (let dtb_u_u2178 = (((v_applyFixableWarnings_u_udirect dtb_u_u2141) dtb_u_u2170) dtb_u_u2164) in (let dtb_u_u2179 = dtb_u_u2178 in (match dtb_u_u2179 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2180) -> (match dtb_u_u2180 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2181; B_dData_dPair.f_Pair_second = dtb_u_u2182 } -> (if (dtb_u_u2181 = 0) then ((Obj.magic (((((v_finishPackageWarnings dtb_u_u2141) dtb_u_u2142) dtb_u_u2156) dtb_u_u2170) dtb_u_u2158)) dtb_u_u2164) else ((Obj.magic (((((((((((v_checkPackageWithFixes dtb_u_u2141) dtb_u_u2142) dtb_u_u2143) dtb_u_u2144) dtb_u_u2145) dtb_u_u2146) dtb_u_u2147) dtb_u_u2156) dtb_u_u2157) dtb_u_u2158) (dtb_u_u2159 - 1))) dtb_u_u2164))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2183) -> ((Obj.magic ((((v_printDiag dtb_u_u2141) dtb_u_u2142) dtb_u_u2158) dtb_u_u2183)) dtb_u_u2164)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
# 1281 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkPackageWithFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (pkg : Frontend_dPackages_dPkg.t_Package) (wantWarnings : bool) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u2167 = ((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) (if wantWarnings then true else (o).f_CliOpts_optFix)) pkg) _u_ueffTok) in (match dtb_u_u2167 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2168) -> ((Obj.magic (((((((v_checkPackageErr nFs) nConsole) nEnv) nProcess) pkg) dtb_u_u2168) o)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u2169) -> (let dtb_u_u2170 = ((B_dData_dList.v_filter (v_ownedByPackage pkg)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u2169)) in (if (passes <= 0) then ((Obj.magic (((((v_finishPackageWarnings nFs) nConsole) pkg) dtb_u_u2170) o)) _u_ueffTok) else (let dtb_u_u2178 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u2170) _u_ueffTok) in (let dtb_u_u2179 = dtb_u_u2178 in (match dtb_u_u2179 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2180) -> (match dtb_u_u2180 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2181; B_dData_dPair.f_Pair_second = dtb_u_u2182 } -> (if (dtb_u_u2181 = 0) then ((Obj.magic (((((v_finishPackageWarnings nFs) nConsole) pkg) dtb_u_u2170) o)) _u_ueffTok) else ((Obj.magic (((((((((((v_checkPackageWithFixes nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) pkg) wantWarnings) o) (passes - 1))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2183) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u2183)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1299 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageCode = (fun (dtb_u_u2184 : string) (dtb_u_u2185 : string) (dtb_u_u2186 : string) (dtb_u_u2187 : string) (dtb_u_u2188 : string) (dtb_u_u2189 : string) (dtb_u_u2190 : string) (dtb_u_u2199 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2200 : bool) (dtb_u_u2201 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2206 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2207 = Obj.obj ((if (if (dtb_u_u2201).f_CliOpts_optExplain then (B_dData_dBool.v_not (v_isMachineFormat (dtb_u_u2201).f_CliOpts_optDiagFormat)) else false) then ((((((v_printExplainEff dtb_u_u2184) dtb_u_u2185) dtb_u_u2186) dtb_u_u2187) dtb_u_u2188) dtb_u_u2199) else (let dtb_u_u2210 = 0 in (Obj.repr ((fun (dtb_u_u2211 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2210)))))) in (let dtb_u_u2212 = (dtb_u_u2207 dtb_u_u2206) in (if (dtb_u_u2201).f_CliOpts_optFix then ((Obj.magic (((((((((((v_checkPackageWithFixes dtb_u_u2184) dtb_u_u2185) dtb_u_u2186) dtb_u_u2187) dtb_u_u2188) dtb_u_u2189) dtb_u_u2190) dtb_u_u2199) dtb_u_u2200) dtb_u_u2201) v_checkFixPasses)) dtb_u_u2206) else (let dtb_u_u2220 = ((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u2184) dtb_u_u2186) dtb_u_u2187) dtb_u_u2188) (dtb_u_u2201).f_CliOpts_optRelease) dtb_u_u2200) dtb_u_u2199) dtb_u_u2206) in (match dtb_u_u2220 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2221) -> ((Obj.magic (((((((v_checkPackageErr dtb_u_u2184) dtb_u_u2185) dtb_u_u2187) dtb_u_u2188) dtb_u_u2199) dtb_u_u2221) dtb_u_u2201)) dtb_u_u2206)
  | Base_dDiag.C_Check_OkC (dtb_u_u2222) -> ((Obj.magic (((((v_finishPackageWarnings dtb_u_u2184) dtb_u_u2185) dtb_u_u2199) ((B_dData_dList.v_filter (v_ownedByPackage dtb_u_u2199)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u2222))) dtb_u_u2201)) dtb_u_u2206)
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1299 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageCode_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (pkg : Frontend_dPackages_dPkg.t_Package) (wantWarnings : bool) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2207 = Obj.obj ((if (if (o).f_CliOpts_optExplain then (B_dData_dBool.v_not (v_isMachineFormat (o).f_CliOpts_optDiagFormat)) else false) then ((((((v_printExplainEff nFs) nConsole) nClock) nEnv) nProcess) pkg) else (let dtb_u_u2210 = 0 in (Obj.repr ((fun (dtb_u_u2211 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2210)))))) in (let dtb_u_u2212 = (dtb_u_u2207 _u_ueffTok) in (if (o).f_CliOpts_optFix then ((Obj.magic (((((((((((v_checkPackageWithFixes nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) pkg) wantWarnings) o) v_checkFixPasses)) _u_ueffTok) else (let dtb_u_u2220 = ((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) wantWarnings) pkg) _u_ueffTok) in (match dtb_u_u2220 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2221) -> ((Obj.magic (((((((v_checkPackageErr nFs) nConsole) nEnv) nProcess) pkg) dtb_u_u2221) o)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u2222) -> ((Obj.magic (((((v_finishPackageWarnings nFs) nConsole) pkg) ((B_dData_dList.v_filter (v_ownedByPackage pkg)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u2222))) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))))

# 1060 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageSeq = (fun (dtb_u_u2223 : string) (dtb_u_u2224 : string) (dtb_u_u2225 : string) (dtb_u_u2226 : string) (dtb_u_u2227 : string) (dtb_u_u2228 : string) (dtb_u_u2229 : string) (dtb_u_u2238 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2239 : int) (dtb_u_u2240 : t_CliOpts) -> (let dtb_u_u2241 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2238))) dtb_u_u2240) in (let dtb_u_u2242 = (if (if (dtb_u_u2241).f_CliOpts_optShowWarnings then true else (dtb_u_u2241).f_CliOpts_optDenyWarnings) then true else (dtb_u_u2241).f_CliOpts_optFix) in (Obj.repr ((fun (dtb_u_u2247 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2250 = (((((((((((v_checkPackageCode_u_udirect dtb_u_u2223) dtb_u_u2224) dtb_u_u2225) dtb_u_u2226) dtb_u_u2227) dtb_u_u2228) dtb_u_u2229) dtb_u_u2238) dtb_u_u2242) dtb_u_u2241) dtb_u_u2247) in (let dtb_u_u2252 = { B_dData_dPair.f_Pair_first = (if ((B_dData_dPair.v_firstOf dtb_u_u2250) > dtb_u_u2239) then (B_dData_dPair.v_firstOf dtb_u_u2250) else dtb_u_u2239); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u2250) } in dtb_u_u2252))))))))

# 1060 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageSeq_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (pkg : Frontend_dPackages_dPkg.t_Package) (code : int) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2241 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (pkg))) o) in (let dtb_u_u2242 = (if (if (dtb_u_u2241).f_CliOpts_optShowWarnings then true else (dtb_u_u2241).f_CliOpts_optDenyWarnings) then true else (dtb_u_u2241).f_CliOpts_optFix) in (let dtb_u_u2250 = (((((((((((v_checkPackageCode_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) pkg) dtb_u_u2242) dtb_u_u2241) _u_ueffTok) in (let dtb_u_u2252 = { B_dData_dPair.f_Pair_first = (if ((B_dData_dPair.v_firstOf dtb_u_u2250) > code) then (B_dData_dPair.v_firstOf dtb_u_u2250) else code); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u2250) } in dtb_u_u2252)))))

# 1039 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkPkgsInProcess = (fun (dtb_u_u2254 : string) (dtb_u_u2255 : string) (dtb_u_u2256 : string) (dtb_u_u2257 : string) (dtb_u_u2258 : string) (dtb_u_u2259 : string) (dtb_u_u2260 : string) (dtb_u_u2269 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u2270 : int) (dtb_u_u2271 : t_CliOpts) -> (match dtb_u_u2269 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2272, dtb_u_u2273) -> (Obj.repr ((fun (dtb_u_u2278 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2281 = (((((((((((v_checkPackageSeq_u_udirect dtb_u_u2254) dtb_u_u2255) dtb_u_u2256) dtb_u_u2257) dtb_u_u2258) dtb_u_u2259) dtb_u_u2260) dtb_u_u2272) dtb_u_u2270) dtb_u_u2271) dtb_u_u2278) in ((Obj.magic ((((((((((v_checkPkgsInProcess dtb_u_u2254) dtb_u_u2255) dtb_u_u2256) dtb_u_u2257) dtb_u_u2258) dtb_u_u2259) dtb_u_u2260) dtb_u_u2273) (B_dData_dPair.v_firstOf dtb_u_u2281)) (B_dData_dPair.v_secondOf dtb_u_u2281))) dtb_u_u2278)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2283 = { B_dData_dPair.f_Pair_first = dtb_u_u2270; B_dData_dPair.f_Pair_second = dtb_u_u2271 } in (Obj.repr ((fun (dtb_u_u2284 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2283))))
  | _ -> failwith "DT: impossible branch"
))
# 1039 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkPkgsInProcess_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2272, dtb_u_u2273) -> (let dtb_u_u2281 = (((((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2272) mc1) mc2) _u_ueffTok) in ((Obj.magic ((((((((((v_checkPkgsInProcess nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2273) (B_dData_dPair.v_firstOf dtb_u_u2281)) (B_dData_dPair.v_secondOf dtb_u_u2281))) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2283 = { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = mc2 } in dtb_u_u2283)
  | _ -> failwith "DT: impossible branch"
))

# 1051 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkRootsSeq = (fun (dtb_u_u2285 : string) (dtb_u_u2286 : string) (dtb_u_u2287 : string) (dtb_u_u2288 : string) (dtb_u_u2289 : string) (dtb_u_u2290 : string) (dtb_u_u2291 : string) (dtb_u_u2300 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u2301 : int) (dtb_u_u2302 : t_CliOpts) -> (match dtb_u_u2300 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2303, dtb_u_u2304) -> (Obj.repr ((fun (dtb_u_u2309 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2312 = (((((((((((v_checkPackageSeq_u_udirect dtb_u_u2285) dtb_u_u2286) dtb_u_u2287) dtb_u_u2288) dtb_u_u2289) dtb_u_u2290) dtb_u_u2291) dtb_u_u2303) dtb_u_u2301) dtb_u_u2302) dtb_u_u2309) in (let dtb_u_u2313 = (B_dData_dPair.v_firstOf dtb_u_u2312) in (if (if (dtb_u_u2302).f_CliOpts_optFailFast then (dtb_u_u2313 <> 0) else false) then (let dtb_u_u2315 = { B_dData_dPair.f_Pair_first = dtb_u_u2313; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u2312) } in dtb_u_u2315) else ((Obj.magic ((((((((((v_checkRootsSeq dtb_u_u2285) dtb_u_u2286) dtb_u_u2287) dtb_u_u2288) dtb_u_u2289) dtb_u_u2290) dtb_u_u2291) dtb_u_u2304) dtb_u_u2313) (B_dData_dPair.v_secondOf dtb_u_u2312))) dtb_u_u2309)))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2318 = { B_dData_dPair.f_Pair_first = dtb_u_u2301; B_dData_dPair.f_Pair_second = dtb_u_u2302 } in (Obj.repr ((fun (dtb_u_u2319 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2318))))
  | _ -> failwith "DT: impossible branch"
))
# 1051 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkRootsSeq_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2303, dtb_u_u2304) -> (let dtb_u_u2312 = (((((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2303) mc1) mc2) _u_ueffTok) in (let dtb_u_u2313 = (B_dData_dPair.v_firstOf dtb_u_u2312) in (if (if (mc2).f_CliOpts_optFailFast then (dtb_u_u2313 <> 0) else false) then (let dtb_u_u2315 = { B_dData_dPair.f_Pair_first = dtb_u_u2313; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u2312) } in dtb_u_u2315) else ((Obj.magic ((((((((((v_checkRootsSeq nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2304) dtb_u_u2313) (B_dData_dPair.v_secondOf dtb_u_u2312))) _u_ueffTok))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2318 = { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = mc2 } in dtb_u_u2318)
  | _ -> failwith "DT: impossible branch"
))

# 984 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackagesSpawn = (fun (dtb_u_u2320 : string) (dtb_u_u2321 : string) (dtb_u_u2322 : string) (dtb_u_u2323 : string) (dtb_u_u2324 : string) (dtb_u_u2325 : string) (dtb_u_u2326 : string) (dtb_u_u2335 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u2336 : int) (dtb_u_u2337 : t_CliOpts) -> (match dtb_u_u2335 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2339 = { B_dData_dPair.f_Pair_first = dtb_u_u2336; B_dData_dPair.f_Pair_second = dtb_u_u2337 } in (Obj.repr ((fun (dtb_u_u2340 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2339))))
  | _ -> (let dtb_u_u2341 = ((B_dData_dList.v_filter (fun (dtb_u_u2352 : Frontend_dPackages_dPkg.t_Package) -> (B_dData_dBool.v_not (v_isWorkspaceRoot dtb_u_u2352)))) dtb_u_u2335) in (let dtb_u_u2342 = ((B_dData_dList.v_filter v_isWorkspaceRoot) dtb_u_u2335) in (let dtb_u_u2343 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) dtb_u_u2341) in (Obj.repr ((fun (dtb_u_u2348 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2351 = (((((((((((v_checkRootsSeq_u_udirect dtb_u_u2320) dtb_u_u2321) dtb_u_u2322) dtb_u_u2323) dtb_u_u2324) dtb_u_u2325) dtb_u_u2326) dtb_u_u2342) dtb_u_u2336) dtb_u_u2337) dtb_u_u2348) in ((Obj.magic ((((((((((v_checkMemberLayers dtb_u_u2320) dtb_u_u2321) dtb_u_u2322) dtb_u_u2323) dtb_u_u2324) dtb_u_u2325) dtb_u_u2326) dtb_u_u2341) (B_dData_dPair.v_firstOf dtb_u_u2351)) (B_dData_dPair.v_secondOf dtb_u_u2351))) dtb_u_u2348))))))))
))

# 984 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackagesSpawn_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2339 = { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = mc2 } in dtb_u_u2339)
  | _ -> (let dtb_u_u2341 = ((B_dData_dList.v_filter (fun (dtb_u_u2352 : Frontend_dPackages_dPkg.t_Package) -> (B_dData_dBool.v_not (v_isWorkspaceRoot dtb_u_u2352)))) mc0) in (let dtb_u_u2342 = ((B_dData_dList.v_filter v_isWorkspaceRoot) mc0) in (let dtb_u_u2343 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) dtb_u_u2341) in (let dtb_u_u2351 = (((((((((((v_checkRootsSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2342) mc1) mc2) _u_ueffTok) in ((Obj.magic ((((((((((v_checkMemberLayers nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2341) (B_dData_dPair.v_firstOf dtb_u_u2351)) (B_dData_dPair.v_secondOf dtb_u_u2351))) _u_ueffTok)))))
))

# 964 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackages = (fun (dtb_u_u2353 : string) (dtb_u_u2354 : string) (dtb_u_u2355 : string) (dtb_u_u2356 : string) (dtb_u_u2357 : string) (dtb_u_u2358 : string) (dtb_u_u2359 : string) (dtb_u_u2368 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u2369 : int) (dtb_u_u2370 : t_CliOpts) -> (match dtb_u_u2368 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2371, dtb_u_u2372) -> (match dtb_u_u2372 with
  | B_dData_dList.C_List_Nil -> ((((((((((v_checkPackageSeq dtb_u_u2353) dtb_u_u2354) dtb_u_u2355) dtb_u_u2356) dtb_u_u2357) dtb_u_u2358) dtb_u_u2359) dtb_u_u2371) dtb_u_u2369) dtb_u_u2370)
  | _ -> (let dtb_u_u2373 = (v_markFormatExplicit dtb_u_u2370) in (if (v_isMachineFormat (dtb_u_u2370).f_CliOpts_optDiagFormat) then ((((((((((v_checkPkgsInProcess dtb_u_u2353) dtb_u_u2354) dtb_u_u2355) dtb_u_u2356) dtb_u_u2357) dtb_u_u2358) dtb_u_u2359) dtb_u_u2368) dtb_u_u2369) dtb_u_u2373) else ((((((((((v_checkPackagesSpawn dtb_u_u2353) dtb_u_u2354) dtb_u_u2355) dtb_u_u2356) dtb_u_u2357) dtb_u_u2358) dtb_u_u2359) dtb_u_u2368) dtb_u_u2369) dtb_u_u2370)))
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2375 = { B_dData_dPair.f_Pair_first = dtb_u_u2369; B_dData_dPair.f_Pair_second = dtb_u_u2370 } in (Obj.repr ((fun (dtb_u_u2376 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2375))))
  | _ -> failwith "DT: impossible branch"
))

# 964 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackages_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2371, dtb_u_u2372) -> (match dtb_u_u2372 with
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((((((((((v_checkPackageSeq nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2371) mc1) mc2)) _u_ueffTok)
  | _ -> (let dtb_u_u2373 = (v_markFormatExplicit mc2) in (if (v_isMachineFormat (mc2).f_CliOpts_optDiagFormat) then ((Obj.magic ((((((((((v_checkPkgsInProcess nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) mc1) dtb_u_u2373)) _u_ueffTok) else ((Obj.magic ((((((((((v_checkPackagesSpawn nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) mc1) mc2)) _u_ueffTok)))
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2375 = { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = mc2 } in dtb_u_u2375)
  | _ -> failwith "DT: impossible branch"
))

# 922 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPkgDir = (fun (dtb_u_u2377 : string) (dtb_u_u2378 : string) (dtb_u_u2379 : string) (dtb_u_u2380 : string) (dtb_u_u2381 : string) (dtb_u_u2382 : string) (dtb_u_u2383 : string) (dtb_u_u2392 : string) (dtb_u_u2393 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2398 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2401 = ((((Frontend_dPackages_dPkg.v_workspacePackages_u_udirect dtb_u_u2377) dtb_u_u2380) dtb_u_u2392) dtb_u_u2398) in (match dtb_u_u2401 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2402) -> ((Obj.magic ((((v_printDiag dtb_u_u2377) dtb_u_u2378) dtb_u_u2393) dtb_u_u2402)) dtb_u_u2398)
  | Base_dDiag.C_Check_OkC (dtb_u_u2403) -> ((Obj.magic ((((((((((v_checkPackages dtb_u_u2377) dtb_u_u2378) dtb_u_u2379) dtb_u_u2380) dtb_u_u2381) dtb_u_u2382) dtb_u_u2383) dtb_u_u2403) 0) dtb_u_u2393)) dtb_u_u2398)
  | _ -> failwith "DT: impossible branch"
))))))

# 922 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPkgDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (dir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2401 = ((((Frontend_dPackages_dPkg.v_workspacePackages_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u2401 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2402) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u2402)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u2403) -> ((Obj.magic ((((((((((v_checkPackages nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2403) 0) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 911 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkEmit = (fun (dtb_u_u2404 : string) (dtb_u_u2405 : string) (dtb_u_u2406 : string) (dtb_u_u2407 : string) (dtb_u_u2408 : string) (dtb_u_u2409 : string) (dtb_u_u2410 : string) (dtb_u_u2419 : string) (dtb_u_u2420 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2425 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2428 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2404) dtb_u_u2419) dtb_u_u2425) in (if dtb_u_u2428 then (let dtb_u_u2436 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u2404) dtb_u_u2419) dtb_u_u2425) in (if dtb_u_u2436 then ((Obj.magic (((((((((v_checkPkgDir dtb_u_u2404) dtb_u_u2405) dtb_u_u2406) dtb_u_u2407) dtb_u_u2408) dtb_u_u2409) dtb_u_u2410) dtb_u_u2419) dtb_u_u2420)) dtb_u_u2425) else ((Obj.magic ((((((v_checkFileEntry dtb_u_u2404) dtb_u_u2405) dtb_u_u2407) dtb_u_u2408) dtb_u_u2419) dtb_u_u2420)) dtb_u_u2425))) else ((Obj.magic ((v_withOpts dtb_u_u2420) ((v_dtPathErr dtb_u_u2405) dtb_u_u2419))) dtb_u_u2425)))))))

# 911 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkEmit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (path : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2428 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u2428 then (let dtb_u_u2436 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u2436 then ((Obj.magic (((((((((v_checkPkgDir nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) path) o)) _u_ueffTok) else ((Obj.magic ((((((v_checkFileEntry nFs) nConsole) nEnv) nProcess) path) o)) _u_ueffTok))) else ((Obj.magic ((v_withOpts o) ((v_dtPathErr nConsole) path))) _u_ueffTok))))

# 897 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : t_CliOpts) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__440, dtb__441) -> (if (dtb__440 = "--release") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb__441) (v_markRelease mc2)) else (if (dtb__440 = "--explain") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb__441) (v_markExplain mc2)) else (if (dtb__440 = "--fix") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb__441) (v_markFix mc2)) else (if ((B_dData_dString.v_startsWith "-") dtb__440) then ((v_withOpts mc2) (((v_removedFlag nConsole) mc0) dtb__440)) else (match dtb__441 with
  | B_dData_dList.C_List_Nil -> (((((((((v_checkEmit nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb__440) mc2)
  | _ -> ((v_withOpts mc2) ((v_usageErr nConsole) mc0))
)))))
  | B_dData_dList.C_List_Nil -> ((v_withOpts mc2) ((v_usageErr nConsole) mc0))
  | _ -> failwith "DT: impossible branch"
))
# 897 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : t_CliOpts) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2455, dtb_u_u2456) -> (if (dtb_u_u2455 = "--release") then ((Obj.magic ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb_u_u2456) (v_markRelease mc2))) _u_ueffTok) else (if (dtb_u_u2455 = "--explain") then ((Obj.magic ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb_u_u2456) (v_markExplain mc2))) _u_ueffTok) else (if (dtb_u_u2455 = "--fix") then ((Obj.magic ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb_u_u2456) (v_markFix mc2))) _u_ueffTok) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2455) then ((Obj.magic ((v_withOpts mc2) (((v_removedFlag nConsole) mc0) dtb_u_u2455))) _u_ueffTok) else (match dtb_u_u2456 with
  | B_dData_dList.C_List_Nil -> ((Obj.magic (((((((((v_checkEmit nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2455) mc2)) _u_ueffTok)
  | _ -> ((Obj.magic ((v_withOpts mc2) ((v_usageErr nConsole) mc0))) _u_ueffTok)
)))))
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((v_withOpts mc2) ((v_usageErr nConsole) mc0))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 586 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCliFor1 = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (nTty : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> (match args with
  | B_dData_dList.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | B_dData_dList.C_List__x58__x58_ (dtb__442, dtb__443) -> (if (dtb__442 = "compile") then ((((((((v_compileArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__443) o) else (if (dtb__442 = "check") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb__443) o) else (if (dtb__442 = "build") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb__443) o) else (if (dtb__442 = "pack") then ((((((((((v_buildArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb__443) o) else (if (dtb__442 = "version") then ((v_withOpts o) ((v_printVersion nConsole) 0)) else (if (dtb__442 = "--version") then ((v_withOpts o) ((v_printVersion nConsole) 0)) else (if (dtb__442 = "seed") then ((v_withOpts o) ((((v_removedCommand nConsole) prog) "seed") "use pack --out OUT [DIR] or compile DIR OUT")) else (if (dtb__442 = "help") then ((v_withOpts o) ((v_helpFor nConsole) prog)) else (if ((B_dData_dString.v_startsWith "-") dtb__442) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__442)) else ((v_withOpts o) (((v_unknownCommand nConsole) prog) dtb__442)))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 586 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCliFor1_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (nTty : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (match args with
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2477, dtb_u_u2478) -> (if (dtb_u_u2477 = "compile") then ((Obj.magic ((((((((v_compileArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2478) o)) _u_ueffTok) else (if (dtb_u_u2477 = "check") then ((Obj.magic ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb_u_u2478) o)) _u_ueffTok) else (if (dtb_u_u2477 = "build") then ((Obj.magic ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb_u_u2478) o)) _u_ueffTok) else (if (dtb_u_u2477 = "pack") then ((Obj.magic ((((((((((v_buildArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb_u_u2478) o)) _u_ueffTok) else (if (dtb_u_u2477 = "version") then ((Obj.magic ((v_withOpts o) ((v_printVersion nConsole) 0))) _u_ueffTok) else (if (dtb_u_u2477 = "--version") then ((Obj.magic ((v_withOpts o) ((v_printVersion nConsole) 0))) _u_ueffTok) else (if (dtb_u_u2477 = "seed") then ((Obj.magic ((v_withOpts o) ((((v_removedCommand nConsole) prog) "seed") "use pack --out OUT [DIR] or compile DIR OUT"))) _u_ueffTok) else (if (dtb_u_u2477 = "help") then ((Obj.magic ((v_withOpts o) ((v_helpFor nConsole) prog))) _u_ueffTok) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2477) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u2477))) _u_ueffTok) else ((Obj.magic ((v_withOpts o) (((v_unknownCommand nConsole) prog) dtb_u_u2477))) _u_ueffTok))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 520 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCliFor = (fun (dtb_u_u2479 : string) (dtb_u_u2480 : string) (dtb_u_u2481 : string) (dtb_u_u2482 : string) (dtb_u_u2483 : string) (dtb_u_u2484 : string) (dtb_u_u2485 : string) (dtb_u_u2486 : string) (dtb_u_u2496 : string) (dtb_u_u2497 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2502 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2505 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u2482) "VUNA_RELEASE") dtb_u_u2502) in (let dtb_u_u2513 = ((B_dEffect_dTty.v_ttyIsTty_u_udirect dtb_u_u2486) dtb_u_u2502) in (let dtb_u_u2514 = (v_stripDiagFormat dtb_u_u2497) in (let dtb_u_u2515 = (v_stripLang (B_dData_dPair.v_firstOf dtb_u_u2514)) in (let dtb_u_u2516 = (v_stripMaxErrors (B_dData_dPair.v_firstOf dtb_u_u2515)) in (let dtb_u_u2517 = (v_stripDenyWarnings (B_dData_dPair.v_firstOf dtb_u_u2516)) in (let dtb_u_u2518 = (v_stripContinueOnError dtb_u_u2517) in (let dtb_u_u2519 = (B_dData_dPair.v_secondOf dtb_u_u2515) in (let dtb_u_u2520 = (match (B_dData_dPair.v_secondOf dtb_u_u2514) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2530) -> dtb_u_u2530
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u2519 = "en") then (if dtb_u_u2513 then "human" else "short") else "human")
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u2521 = { f_CliOpts_optDiagFormat = dtb_u_u2520; f_CliOpts_optDiagLang = dtb_u_u2519; f_CliOpts_optLangExplicit = (v_hasLangFlag dtb_u_u2497); f_CliOpts_optDenyWarnings = (v_hasDenyWarnings dtb_u_u2497); f_CliOpts_optShowWarnings = (if (v_hasDenyWarnings dtb_u_u2497) then true else (v_hasShowWarnings dtb_u_u2497)); f_CliOpts_optFormatExplicit = (v_hasFormatFlag dtb_u_u2497); f_CliOpts_optWarningsExplicit = (if (v_hasDenyWarnings dtb_u_u2497) then true else (v_hasShowWarnings dtb_u_u2497)); f_CliOpts_optDenyExplicit = (v_hasDenyWarnings dtb_u_u2497); f_CliOpts_optMaxErrors = (B_dData_dPair.v_secondOf dtb_u_u2516); f_CliOpts_optContinueOnError = (B_dData_dPair.v_secondOf dtb_u_u2518); f_CliOpts_optSarifItems = B_dData_dList.C_List_Nil; f_CliOpts_optRelease = (dtb_u_u2505 = "1"); f_CliOpts_optShowCascade = (v_hasShowCascade dtb_u_u2497); f_CliOpts_optWithSources = (v_hasWithSources dtb_u_u2497); f_CliOpts_optFailFast = (v_hasFailFast dtb_u_u2497); f_CliOpts_optTarget = "ocaml"; f_CliOpts_optWasmOpt = 3; f_CliOpts_optExplain = false; f_CliOpts_optFix = false } in (if (v_anyHelp (B_dData_dPair.v_firstOf dtb_u_u2518)) then ((Obj.magic ((v_helpFor dtb_u_u2480) dtb_u_u2496)) dtb_u_u2502) else (let dtb_u_u2529 = ((((((((((((v_runCompilerCliFor1_u_udirect dtb_u_u2479) dtb_u_u2480) dtb_u_u2481) dtb_u_u2482) dtb_u_u2483) dtb_u_u2484) dtb_u_u2485) dtb_u_u2486) dtb_u_u2496) (v_stripFailFast (v_stripWithSources (v_stripShowCascade (B_dData_dPair.v_firstOf dtb_u_u2518))))) dtb_u_u2521) dtb_u_u2502) in ((Obj.magic (((((v_flushSarif dtb_u_u2479) dtb_u_u2480) dtb_u_u2482) (B_dData_dPair.v_firstOf dtb_u_u2529)) (B_dData_dPair.v_secondOf dtb_u_u2529))) dtb_u_u2502)))))))))))))))))

# 520 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCliFor_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (nTty : string) (prog : string) (args : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2505 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_RELEASE") _u_ueffTok) in (let dtb_u_u2513 = ((B_dEffect_dTty.v_ttyIsTty_u_udirect nTty) _u_ueffTok) in (let dtb_u_u2514 = (v_stripDiagFormat args) in (let dtb_u_u2515 = (v_stripLang (B_dData_dPair.v_firstOf dtb_u_u2514)) in (let dtb_u_u2516 = (v_stripMaxErrors (B_dData_dPair.v_firstOf dtb_u_u2515)) in (let dtb_u_u2517 = (v_stripDenyWarnings (B_dData_dPair.v_firstOf dtb_u_u2516)) in (let dtb_u_u2518 = (v_stripContinueOnError dtb_u_u2517) in (let dtb_u_u2519 = (B_dData_dPair.v_secondOf dtb_u_u2515) in (let dtb_u_u2520 = (match (B_dData_dPair.v_secondOf dtb_u_u2514) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2530) -> dtb_u_u2530
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u2519 = "en") then (if dtb_u_u2513 then "human" else "short") else "human")
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u2521 = { f_CliOpts_optDiagFormat = dtb_u_u2520; f_CliOpts_optDiagLang = dtb_u_u2519; f_CliOpts_optLangExplicit = (v_hasLangFlag args); f_CliOpts_optDenyWarnings = (v_hasDenyWarnings args); f_CliOpts_optShowWarnings = (if (v_hasDenyWarnings args) then true else (v_hasShowWarnings args)); f_CliOpts_optFormatExplicit = (v_hasFormatFlag args); f_CliOpts_optWarningsExplicit = (if (v_hasDenyWarnings args) then true else (v_hasShowWarnings args)); f_CliOpts_optDenyExplicit = (v_hasDenyWarnings args); f_CliOpts_optMaxErrors = (B_dData_dPair.v_secondOf dtb_u_u2516); f_CliOpts_optContinueOnError = (B_dData_dPair.v_secondOf dtb_u_u2518); f_CliOpts_optSarifItems = B_dData_dList.C_List_Nil; f_CliOpts_optRelease = (dtb_u_u2505 = "1"); f_CliOpts_optShowCascade = (v_hasShowCascade args); f_CliOpts_optWithSources = (v_hasWithSources args); f_CliOpts_optFailFast = (v_hasFailFast args); f_CliOpts_optTarget = "ocaml"; f_CliOpts_optWasmOpt = 3; f_CliOpts_optExplain = false; f_CliOpts_optFix = false } in (if (v_anyHelp (B_dData_dPair.v_firstOf dtb_u_u2518)) then ((Obj.magic ((v_helpFor nConsole) prog)) _u_ueffTok) else (let dtb_u_u2529 = ((((((((((((v_runCompilerCliFor1_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) nTty) prog) (v_stripFailFast (v_stripWithSources (v_stripShowCascade (B_dData_dPair.v_firstOf dtb_u_u2518))))) dtb_u_u2521) _u_ueffTok) in ((Obj.magic (((((v_flushSarif nFs) nConsole) nEnv) (B_dData_dPair.v_firstOf dtb_u_u2529)) (B_dData_dPair.v_secondOf dtb_u_u2529))) _u_ueffTok))))))))))))))

# 68 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCli = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (nTty : string) (args : string B_dData_dList.t_List) -> ((((((((((v_runCompilerCliFor nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) nTty) "vuna") args))

# 68 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCli_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (nTty : string) (args : string B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((((((((((v_runCompilerCliFor nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) nTty) "vuna") args)) _u_ueffTok))

# 72 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optDiagFormat = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__451; f_CliOpts_optDiagLang = dtb__452; f_CliOpts_optLangExplicit = dtb__453; f_CliOpts_optDenyWarnings = dtb__454; f_CliOpts_optShowWarnings = dtb__455; f_CliOpts_optFormatExplicit = dtb__456; f_CliOpts_optWarningsExplicit = dtb__457; f_CliOpts_optDenyExplicit = dtb__458; f_CliOpts_optMaxErrors = dtb__459; f_CliOpts_optContinueOnError = dtb__460; f_CliOpts_optSarifItems = dtb__461; f_CliOpts_optRelease = dtb__462; f_CliOpts_optShowCascade = dtb__463; f_CliOpts_optWithSources = dtb__464; f_CliOpts_optFailFast = dtb__465; f_CliOpts_optTarget = dtb__466; f_CliOpts_optWasmOpt = dtb__467; f_CliOpts_optExplain = dtb__468; f_CliOpts_optFix = dtb__469 } -> dtb__451
  | _ -> failwith "DT: impossible branch"
))

# 73 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optDiagLang = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__470; f_CliOpts_optDiagLang = dtb__471; f_CliOpts_optLangExplicit = dtb__472; f_CliOpts_optDenyWarnings = dtb__473; f_CliOpts_optShowWarnings = dtb__474; f_CliOpts_optFormatExplicit = dtb__475; f_CliOpts_optWarningsExplicit = dtb__476; f_CliOpts_optDenyExplicit = dtb__477; f_CliOpts_optMaxErrors = dtb__478; f_CliOpts_optContinueOnError = dtb__479; f_CliOpts_optSarifItems = dtb__480; f_CliOpts_optRelease = dtb__481; f_CliOpts_optShowCascade = dtb__482; f_CliOpts_optWithSources = dtb__483; f_CliOpts_optFailFast = dtb__484; f_CliOpts_optTarget = dtb__485; f_CliOpts_optWasmOpt = dtb__486; f_CliOpts_optExplain = dtb__487; f_CliOpts_optFix = dtb__488 } -> dtb__471
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optLangExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__489; f_CliOpts_optDiagLang = dtb__490; f_CliOpts_optLangExplicit = dtb__491; f_CliOpts_optDenyWarnings = dtb__492; f_CliOpts_optShowWarnings = dtb__493; f_CliOpts_optFormatExplicit = dtb__494; f_CliOpts_optWarningsExplicit = dtb__495; f_CliOpts_optDenyExplicit = dtb__496; f_CliOpts_optMaxErrors = dtb__497; f_CliOpts_optContinueOnError = dtb__498; f_CliOpts_optSarifItems = dtb__499; f_CliOpts_optRelease = dtb__500; f_CliOpts_optShowCascade = dtb__501; f_CliOpts_optWithSources = dtb__502; f_CliOpts_optFailFast = dtb__503; f_CliOpts_optTarget = dtb__504; f_CliOpts_optWasmOpt = dtb__505; f_CliOpts_optExplain = dtb__506; f_CliOpts_optFix = dtb__507 } -> dtb__491
  | _ -> failwith "DT: impossible branch"
))

# 75 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optDenyWarnings = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__508; f_CliOpts_optDiagLang = dtb__509; f_CliOpts_optLangExplicit = dtb__510; f_CliOpts_optDenyWarnings = dtb__511; f_CliOpts_optShowWarnings = dtb__512; f_CliOpts_optFormatExplicit = dtb__513; f_CliOpts_optWarningsExplicit = dtb__514; f_CliOpts_optDenyExplicit = dtb__515; f_CliOpts_optMaxErrors = dtb__516; f_CliOpts_optContinueOnError = dtb__517; f_CliOpts_optSarifItems = dtb__518; f_CliOpts_optRelease = dtb__519; f_CliOpts_optShowCascade = dtb__520; f_CliOpts_optWithSources = dtb__521; f_CliOpts_optFailFast = dtb__522; f_CliOpts_optTarget = dtb__523; f_CliOpts_optWasmOpt = dtb__524; f_CliOpts_optExplain = dtb__525; f_CliOpts_optFix = dtb__526 } -> dtb__511
  | _ -> failwith "DT: impossible branch"
))

# 76 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optShowWarnings = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__527; f_CliOpts_optDiagLang = dtb__528; f_CliOpts_optLangExplicit = dtb__529; f_CliOpts_optDenyWarnings = dtb__530; f_CliOpts_optShowWarnings = dtb__531; f_CliOpts_optFormatExplicit = dtb__532; f_CliOpts_optWarningsExplicit = dtb__533; f_CliOpts_optDenyExplicit = dtb__534; f_CliOpts_optMaxErrors = dtb__535; f_CliOpts_optContinueOnError = dtb__536; f_CliOpts_optSarifItems = dtb__537; f_CliOpts_optRelease = dtb__538; f_CliOpts_optShowCascade = dtb__539; f_CliOpts_optWithSources = dtb__540; f_CliOpts_optFailFast = dtb__541; f_CliOpts_optTarget = dtb__542; f_CliOpts_optWasmOpt = dtb__543; f_CliOpts_optExplain = dtb__544; f_CliOpts_optFix = dtb__545 } -> dtb__531
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optFormatExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__546; f_CliOpts_optDiagLang = dtb__547; f_CliOpts_optLangExplicit = dtb__548; f_CliOpts_optDenyWarnings = dtb__549; f_CliOpts_optShowWarnings = dtb__550; f_CliOpts_optFormatExplicit = dtb__551; f_CliOpts_optWarningsExplicit = dtb__552; f_CliOpts_optDenyExplicit = dtb__553; f_CliOpts_optMaxErrors = dtb__554; f_CliOpts_optContinueOnError = dtb__555; f_CliOpts_optSarifItems = dtb__556; f_CliOpts_optRelease = dtb__557; f_CliOpts_optShowCascade = dtb__558; f_CliOpts_optWithSources = dtb__559; f_CliOpts_optFailFast = dtb__560; f_CliOpts_optTarget = dtb__561; f_CliOpts_optWasmOpt = dtb__562; f_CliOpts_optExplain = dtb__563; f_CliOpts_optFix = dtb__564 } -> dtb__551
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optWarningsExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__565; f_CliOpts_optDiagLang = dtb__566; f_CliOpts_optLangExplicit = dtb__567; f_CliOpts_optDenyWarnings = dtb__568; f_CliOpts_optShowWarnings = dtb__569; f_CliOpts_optFormatExplicit = dtb__570; f_CliOpts_optWarningsExplicit = dtb__571; f_CliOpts_optDenyExplicit = dtb__572; f_CliOpts_optMaxErrors = dtb__573; f_CliOpts_optContinueOnError = dtb__574; f_CliOpts_optSarifItems = dtb__575; f_CliOpts_optRelease = dtb__576; f_CliOpts_optShowCascade = dtb__577; f_CliOpts_optWithSources = dtb__578; f_CliOpts_optFailFast = dtb__579; f_CliOpts_optTarget = dtb__580; f_CliOpts_optWasmOpt = dtb__581; f_CliOpts_optExplain = dtb__582; f_CliOpts_optFix = dtb__583 } -> dtb__571
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optDenyExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__584; f_CliOpts_optDiagLang = dtb__585; f_CliOpts_optLangExplicit = dtb__586; f_CliOpts_optDenyWarnings = dtb__587; f_CliOpts_optShowWarnings = dtb__588; f_CliOpts_optFormatExplicit = dtb__589; f_CliOpts_optWarningsExplicit = dtb__590; f_CliOpts_optDenyExplicit = dtb__591; f_CliOpts_optMaxErrors = dtb__592; f_CliOpts_optContinueOnError = dtb__593; f_CliOpts_optSarifItems = dtb__594; f_CliOpts_optRelease = dtb__595; f_CliOpts_optShowCascade = dtb__596; f_CliOpts_optWithSources = dtb__597; f_CliOpts_optFailFast = dtb__598; f_CliOpts_optTarget = dtb__599; f_CliOpts_optWasmOpt = dtb__600; f_CliOpts_optExplain = dtb__601; f_CliOpts_optFix = dtb__602 } -> dtb__591
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optMaxErrors = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__603; f_CliOpts_optDiagLang = dtb__604; f_CliOpts_optLangExplicit = dtb__605; f_CliOpts_optDenyWarnings = dtb__606; f_CliOpts_optShowWarnings = dtb__607; f_CliOpts_optFormatExplicit = dtb__608; f_CliOpts_optWarningsExplicit = dtb__609; f_CliOpts_optDenyExplicit = dtb__610; f_CliOpts_optMaxErrors = dtb__611; f_CliOpts_optContinueOnError = dtb__612; f_CliOpts_optSarifItems = dtb__613; f_CliOpts_optRelease = dtb__614; f_CliOpts_optShowCascade = dtb__615; f_CliOpts_optWithSources = dtb__616; f_CliOpts_optFailFast = dtb__617; f_CliOpts_optTarget = dtb__618; f_CliOpts_optWasmOpt = dtb__619; f_CliOpts_optExplain = dtb__620; f_CliOpts_optFix = dtb__621 } -> dtb__611
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optContinueOnError = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__622; f_CliOpts_optDiagLang = dtb__623; f_CliOpts_optLangExplicit = dtb__624; f_CliOpts_optDenyWarnings = dtb__625; f_CliOpts_optShowWarnings = dtb__626; f_CliOpts_optFormatExplicit = dtb__627; f_CliOpts_optWarningsExplicit = dtb__628; f_CliOpts_optDenyExplicit = dtb__629; f_CliOpts_optMaxErrors = dtb__630; f_CliOpts_optContinueOnError = dtb__631; f_CliOpts_optSarifItems = dtb__632; f_CliOpts_optRelease = dtb__633; f_CliOpts_optShowCascade = dtb__634; f_CliOpts_optWithSources = dtb__635; f_CliOpts_optFailFast = dtb__636; f_CliOpts_optTarget = dtb__637; f_CliOpts_optWasmOpt = dtb__638; f_CliOpts_optExplain = dtb__639; f_CliOpts_optFix = dtb__640 } -> dtb__631
  | _ -> failwith "DT: impossible branch"
))

# 82 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optSarifItems = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__641; f_CliOpts_optDiagLang = dtb__642; f_CliOpts_optLangExplicit = dtb__643; f_CliOpts_optDenyWarnings = dtb__644; f_CliOpts_optShowWarnings = dtb__645; f_CliOpts_optFormatExplicit = dtb__646; f_CliOpts_optWarningsExplicit = dtb__647; f_CliOpts_optDenyExplicit = dtb__648; f_CliOpts_optMaxErrors = dtb__649; f_CliOpts_optContinueOnError = dtb__650; f_CliOpts_optSarifItems = dtb__651; f_CliOpts_optRelease = dtb__652; f_CliOpts_optShowCascade = dtb__653; f_CliOpts_optWithSources = dtb__654; f_CliOpts_optFailFast = dtb__655; f_CliOpts_optTarget = dtb__656; f_CliOpts_optWasmOpt = dtb__657; f_CliOpts_optExplain = dtb__658; f_CliOpts_optFix = dtb__659 } -> dtb__651
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optRelease = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__660; f_CliOpts_optDiagLang = dtb__661; f_CliOpts_optLangExplicit = dtb__662; f_CliOpts_optDenyWarnings = dtb__663; f_CliOpts_optShowWarnings = dtb__664; f_CliOpts_optFormatExplicit = dtb__665; f_CliOpts_optWarningsExplicit = dtb__666; f_CliOpts_optDenyExplicit = dtb__667; f_CliOpts_optMaxErrors = dtb__668; f_CliOpts_optContinueOnError = dtb__669; f_CliOpts_optSarifItems = dtb__670; f_CliOpts_optRelease = dtb__671; f_CliOpts_optShowCascade = dtb__672; f_CliOpts_optWithSources = dtb__673; f_CliOpts_optFailFast = dtb__674; f_CliOpts_optTarget = dtb__675; f_CliOpts_optWasmOpt = dtb__676; f_CliOpts_optExplain = dtb__677; f_CliOpts_optFix = dtb__678 } -> dtb__671
  | _ -> failwith "DT: impossible branch"
))

# 84 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optShowCascade = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__679; f_CliOpts_optDiagLang = dtb__680; f_CliOpts_optLangExplicit = dtb__681; f_CliOpts_optDenyWarnings = dtb__682; f_CliOpts_optShowWarnings = dtb__683; f_CliOpts_optFormatExplicit = dtb__684; f_CliOpts_optWarningsExplicit = dtb__685; f_CliOpts_optDenyExplicit = dtb__686; f_CliOpts_optMaxErrors = dtb__687; f_CliOpts_optContinueOnError = dtb__688; f_CliOpts_optSarifItems = dtb__689; f_CliOpts_optRelease = dtb__690; f_CliOpts_optShowCascade = dtb__691; f_CliOpts_optWithSources = dtb__692; f_CliOpts_optFailFast = dtb__693; f_CliOpts_optTarget = dtb__694; f_CliOpts_optWasmOpt = dtb__695; f_CliOpts_optExplain = dtb__696; f_CliOpts_optFix = dtb__697 } -> dtb__691
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optWithSources = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__698; f_CliOpts_optDiagLang = dtb__699; f_CliOpts_optLangExplicit = dtb__700; f_CliOpts_optDenyWarnings = dtb__701; f_CliOpts_optShowWarnings = dtb__702; f_CliOpts_optFormatExplicit = dtb__703; f_CliOpts_optWarningsExplicit = dtb__704; f_CliOpts_optDenyExplicit = dtb__705; f_CliOpts_optMaxErrors = dtb__706; f_CliOpts_optContinueOnError = dtb__707; f_CliOpts_optSarifItems = dtb__708; f_CliOpts_optRelease = dtb__709; f_CliOpts_optShowCascade = dtb__710; f_CliOpts_optWithSources = dtb__711; f_CliOpts_optFailFast = dtb__712; f_CliOpts_optTarget = dtb__713; f_CliOpts_optWasmOpt = dtb__714; f_CliOpts_optExplain = dtb__715; f_CliOpts_optFix = dtb__716 } -> dtb__711
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optFailFast = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__717; f_CliOpts_optDiagLang = dtb__718; f_CliOpts_optLangExplicit = dtb__719; f_CliOpts_optDenyWarnings = dtb__720; f_CliOpts_optShowWarnings = dtb__721; f_CliOpts_optFormatExplicit = dtb__722; f_CliOpts_optWarningsExplicit = dtb__723; f_CliOpts_optDenyExplicit = dtb__724; f_CliOpts_optMaxErrors = dtb__725; f_CliOpts_optContinueOnError = dtb__726; f_CliOpts_optSarifItems = dtb__727; f_CliOpts_optRelease = dtb__728; f_CliOpts_optShowCascade = dtb__729; f_CliOpts_optWithSources = dtb__730; f_CliOpts_optFailFast = dtb__731; f_CliOpts_optTarget = dtb__732; f_CliOpts_optWasmOpt = dtb__733; f_CliOpts_optExplain = dtb__734; f_CliOpts_optFix = dtb__735 } -> dtb__731
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optTarget = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__736; f_CliOpts_optDiagLang = dtb__737; f_CliOpts_optLangExplicit = dtb__738; f_CliOpts_optDenyWarnings = dtb__739; f_CliOpts_optShowWarnings = dtb__740; f_CliOpts_optFormatExplicit = dtb__741; f_CliOpts_optWarningsExplicit = dtb__742; f_CliOpts_optDenyExplicit = dtb__743; f_CliOpts_optMaxErrors = dtb__744; f_CliOpts_optContinueOnError = dtb__745; f_CliOpts_optSarifItems = dtb__746; f_CliOpts_optRelease = dtb__747; f_CliOpts_optShowCascade = dtb__748; f_CliOpts_optWithSources = dtb__749; f_CliOpts_optFailFast = dtb__750; f_CliOpts_optTarget = dtb__751; f_CliOpts_optWasmOpt = dtb__752; f_CliOpts_optExplain = dtb__753; f_CliOpts_optFix = dtb__754 } -> dtb__751
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optWasmOpt = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__755; f_CliOpts_optDiagLang = dtb__756; f_CliOpts_optLangExplicit = dtb__757; f_CliOpts_optDenyWarnings = dtb__758; f_CliOpts_optShowWarnings = dtb__759; f_CliOpts_optFormatExplicit = dtb__760; f_CliOpts_optWarningsExplicit = dtb__761; f_CliOpts_optDenyExplicit = dtb__762; f_CliOpts_optMaxErrors = dtb__763; f_CliOpts_optContinueOnError = dtb__764; f_CliOpts_optSarifItems = dtb__765; f_CliOpts_optRelease = dtb__766; f_CliOpts_optShowCascade = dtb__767; f_CliOpts_optWithSources = dtb__768; f_CliOpts_optFailFast = dtb__769; f_CliOpts_optTarget = dtb__770; f_CliOpts_optWasmOpt = dtb__771; f_CliOpts_optExplain = dtb__772; f_CliOpts_optFix = dtb__773 } -> dtb__771
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optExplain = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__774; f_CliOpts_optDiagLang = dtb__775; f_CliOpts_optLangExplicit = dtb__776; f_CliOpts_optDenyWarnings = dtb__777; f_CliOpts_optShowWarnings = dtb__778; f_CliOpts_optFormatExplicit = dtb__779; f_CliOpts_optWarningsExplicit = dtb__780; f_CliOpts_optDenyExplicit = dtb__781; f_CliOpts_optMaxErrors = dtb__782; f_CliOpts_optContinueOnError = dtb__783; f_CliOpts_optSarifItems = dtb__784; f_CliOpts_optRelease = dtb__785; f_CliOpts_optShowCascade = dtb__786; f_CliOpts_optWithSources = dtb__787; f_CliOpts_optFailFast = dtb__788; f_CliOpts_optTarget = dtb__789; f_CliOpts_optWasmOpt = dtb__790; f_CliOpts_optExplain = dtb__791; f_CliOpts_optFix = dtb__792 } -> dtb__791
  | _ -> failwith "DT: impossible branch"
))

# 91 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optFix = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__793; f_CliOpts_optDiagLang = dtb__794; f_CliOpts_optLangExplicit = dtb__795; f_CliOpts_optDenyWarnings = dtb__796; f_CliOpts_optShowWarnings = dtb__797; f_CliOpts_optFormatExplicit = dtb__798; f_CliOpts_optWarningsExplicit = dtb__799; f_CliOpts_optDenyExplicit = dtb__800; f_CliOpts_optMaxErrors = dtb__801; f_CliOpts_optContinueOnError = dtb__802; f_CliOpts_optSarifItems = dtb__803; f_CliOpts_optRelease = dtb__804; f_CliOpts_optShowCascade = dtb__805; f_CliOpts_optWithSources = dtb__806; f_CliOpts_optFailFast = dtb__807; f_CliOpts_optTarget = dtb__808; f_CliOpts_optWasmOpt = dtb__809; f_CliOpts_optExplain = dtb__810; f_CliOpts_optFix = dtb__811 } -> dtb__811
  | _ -> failwith "DT: impossible branch"
))

# 1122 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_reStart = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__812; f_RangeEdit_reEnd = dtb__813; f_RangeEdit_reText = dtb__814 } -> dtb__812
  | _ -> failwith "DT: impossible branch"
))

# 1123 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_reEnd = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__815; f_RangeEdit_reEnd = dtb__816; f_RangeEdit_reText = dtb__817 } -> dtb__816
  | _ -> failwith "DT: impossible branch"
))

# 1124 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_reText = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__818; f_RangeEdit_reEnd = dtb__819; f_RangeEdit_reText = dtb__820 } -> dtb__820
  | _ -> failwith "DT: impossible branch"
))

# 1208 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_pfPath = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__821; f_PreparedFix_pfText = dtb__822; f_PreparedFix_pfCount = dtb__823 } -> dtb__821
  | _ -> failwith "DT: impossible branch"
))

# 1209 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_pfText = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__824; f_PreparedFix_pfText = dtb__825; f_PreparedFix_pfCount = dtb__826 } -> dtb__825
  | _ -> failwith "DT: impossible branch"
))

# 1210 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_pfCount = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__827; f_PreparedFix_pfText = dtb__828; f_PreparedFix_pfCount = dtb__829 } -> dtb__829
  | _ -> failwith "DT: impossible branch"
))
