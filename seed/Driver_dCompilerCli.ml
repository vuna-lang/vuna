open Vuna_runtime
type t_CliOpts = { f_CliOpts_optDiagFormat : string; f_CliOpts_optDiagLang : string; f_CliOpts_optLangExplicit : bool; f_CliOpts_optDenyWarnings : bool; f_CliOpts_optShowWarnings : bool; f_CliOpts_optFormatExplicit : bool; f_CliOpts_optWarningsExplicit : bool; f_CliOpts_optDenyExplicit : bool; f_CliOpts_optMaxErrors : int; f_CliOpts_optContinueOnError : bool; f_CliOpts_optSarifItems : Base_dDiag.t_Diagnostic B_dData_dList.t_List; f_CliOpts_optRelease : bool; f_CliOpts_optShowCascade : bool; f_CliOpts_optWithSources : bool; f_CliOpts_optFailFast : bool; f_CliOpts_optTarget : string; f_CliOpts_optWasmOpt : int; f_CliOpts_optExplain : bool }

# 46 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compilerUsageLines = (fun (prog : string) -> (String.concat "" ["  "; prog; " compile [--no-print] [--release] [--target ocaml|wasm|native] (<entry.vuna> | <package-dir>) <out-dir>\n  "; prog; " check [--release] [--continue-on-error] (<file.vuna> | <package-dir>)\n  <file.vuna>            \229\184\166 module \229\164\180\230\151\182\230\140\137\229\186\147\230\168\161\229\157\151\230\163\128\230\159\165\239\188\136\229\140\133\228\184\138\228\184\139\230\150\135\239\188\137\239\188\140\229\144\166\229\136\153\230\140\137\229\133\165\229\143\163\230\150\135\228\187\182\n  "; prog; " build [--release] [--continue-on-error] (<file.vuna> | <package-dir>)\n  "; prog; " pack [--release] [--no-compile] [--out DIR] [--package NAME] [--target ocaml|wasm|native] [--wasm-opt N] [DIR]\n  --no-print             \231\188\150\232\175\145\231\148\159\230\136\144\231\154\132\231\168\139\229\186\143\228\184\141\230\137\147\229\141\176 main \231\187\147\230\158\156\239\188\136\233\187\152\232\174\164\230\137\147\229\141\176\239\188\137\n  --release              \229\143\145\229\184\131\230\158\132\229\187\186\239\188\154\230\139\146\231\187\157 assert / todo \231\173\137\232\176\131\232\175\149\228\184\147\231\148\168\230\158\132\233\128\160\n  --wasm-opt N           wasm \228\186\167\231\137\169\231\154\132 binaryen \228\188\152\229\140\150\231\186\167\229\136\171\239\188\1360\226\128\1473\239\188\140\233\187\152\232\174\164 3\239\188\1550 = \228\184\141\228\188\152\229\140\150\239\188\137\n  --continue-on-error    \229\164\154\233\148\153\232\175\175\239\188\154\233\128\144\228\184\170\229\174\154\228\185\137\230\148\182\233\155\134\239\188\136\229\164\177\232\180\165\229\174\154\228\185\137\229\155\158\230\187\154\229\144\142\232\183\179\232\191\135\239\188\155\228\187\133\229\133\165\229\143\163\230\150\135\228\187\182\230\136\150\229\186\147\229\140\133\239\188\137\n  "; prog; " version, --version  \230\152\190\231\164\186\231\137\136\230\156\172\n  "; prog; " help, -h\n"]))

# 60 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compilerUsage = (fun (prog : string) -> ("usage:\n" ^ (v_compilerUsageLines prog)))

# 89 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_defaultCliOpts = { f_CliOpts_optDiagFormat = "short"; f_CliOpts_optDiagLang = "en"; f_CliOpts_optLangExplicit = false; f_CliOpts_optDenyWarnings = false; f_CliOpts_optShowWarnings = false; f_CliOpts_optFormatExplicit = false; f_CliOpts_optWarningsExplicit = false; f_CliOpts_optDenyExplicit = false; f_CliOpts_optMaxErrors = 20; f_CliOpts_optContinueOnError = false; f_CliOpts_optSarifItems = B_dData_dList.C_List_Nil; f_CliOpts_optRelease = false; f_CliOpts_optShowCascade = false; f_CliOpts_optWithSources = false; f_CliOpts_optFailFast = false; f_CliOpts_optTarget = "ocaml"; f_CliOpts_optWasmOpt = 3; f_CliOpts_optExplain = false }

# 112 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markRelease = (fun (o : t_CliOpts) -> { o with f_CliOpts_optRelease = true })

# 116 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markExplain = (fun (o : t_CliOpts) -> { o with f_CliOpts_optExplain = true })

# 120 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markWasmOpt = (fun (n : int) (o : t_CliOpts) -> { o with f_CliOpts_optWasmOpt = n })

# 124 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markTarget = (fun (t : string) (o : t_CliOpts) -> { f_CliOpts_optDiagFormat = (o).f_CliOpts_optDiagFormat; f_CliOpts_optDiagLang = (o).f_CliOpts_optDiagLang; f_CliOpts_optLangExplicit = (o).f_CliOpts_optLangExplicit; f_CliOpts_optDenyWarnings = (o).f_CliOpts_optDenyWarnings; f_CliOpts_optShowWarnings = (o).f_CliOpts_optShowWarnings; f_CliOpts_optFormatExplicit = (o).f_CliOpts_optFormatExplicit; f_CliOpts_optWarningsExplicit = (o).f_CliOpts_optWarningsExplicit; f_CliOpts_optDenyExplicit = (o).f_CliOpts_optDenyExplicit; f_CliOpts_optMaxErrors = (o).f_CliOpts_optMaxErrors; f_CliOpts_optContinueOnError = (o).f_CliOpts_optContinueOnError; f_CliOpts_optSarifItems = (o).f_CliOpts_optSarifItems; f_CliOpts_optRelease = (o).f_CliOpts_optRelease; f_CliOpts_optShowCascade = (o).f_CliOpts_optShowCascade; f_CliOpts_optWithSources = (o).f_CliOpts_optWithSources; f_CliOpts_optFailFast = (o).f_CliOpts_optFailFast; f_CliOpts_optTarget = t; f_CliOpts_optWasmOpt = (o).f_CliOpts_optWasmOpt; f_CliOpts_optExplain = (o).f_CliOpts_optExplain })

# 148 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markFormatExplicit = (fun (o : t_CliOpts) -> { f_CliOpts_optDiagFormat = (o).f_CliOpts_optDiagFormat; f_CliOpts_optDiagLang = (o).f_CliOpts_optDiagLang; f_CliOpts_optLangExplicit = (o).f_CliOpts_optLangExplicit; f_CliOpts_optDenyWarnings = (o).f_CliOpts_optDenyWarnings; f_CliOpts_optShowWarnings = (o).f_CliOpts_optShowWarnings; f_CliOpts_optFormatExplicit = true; f_CliOpts_optWarningsExplicit = (o).f_CliOpts_optWarningsExplicit; f_CliOpts_optDenyExplicit = (o).f_CliOpts_optDenyExplicit; f_CliOpts_optMaxErrors = (o).f_CliOpts_optMaxErrors; f_CliOpts_optContinueOnError = (o).f_CliOpts_optContinueOnError; f_CliOpts_optSarifItems = (o).f_CliOpts_optSarifItems; f_CliOpts_optRelease = (o).f_CliOpts_optRelease; f_CliOpts_optShowCascade = (o).f_CliOpts_optShowCascade; f_CliOpts_optWithSources = (o).f_CliOpts_optWithSources; f_CliOpts_optFailFast = (o).f_CliOpts_optFailFast; f_CliOpts_optTarget = (o).f_CliOpts_optTarget; f_CliOpts_optWasmOpt = (o).f_CliOpts_optWasmOpt; f_CliOpts_optExplain = (o).f_CliOpts_optExplain })

# 171 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_withOpts = (fun (dtb_u_u11 : t_CliOpts) (dtb_u_u12 : int B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u17 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u18 = Obj.obj (dtb_u_u12) in (let dtb_u_u20 = (dtb_u_u18 dtb_u_u17) in (let dtb_u_u22 = { B_dData_dPair.f_Pair_first = dtb_u_u20; B_dData_dPair.f_Pair_second = dtb_u_u11 } in dtb_u_u22)))))))

# 171 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_withOpts_u_udirect = (fun (o : t_CliOpts) (m : int B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u18 = Obj.obj (m) in (let dtb_u_u20 = (dtb_u_u18 _u_ueffTok) in (let dtb_u_u22 = { B_dData_dPair.f_Pair_first = dtb_u_u20; B_dData_dPair.f_Pair_second = o } in dtb_u_u22))))

# 177 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_diagExitFor = (fun (d : Base_dDiag.t_Diagnostic) -> (if (d).Base_dDiag.f_Diagnostic_diagInternal then 70 else (match (d).Base_dDiag.f_Diagnostic_diagSeverity with
  | Base_dDiag.C_Severity_SevError -> 1
  | _ -> 0
)))

# 213 "Vuna/Compiler/Driver/CompilerCli.vuna"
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
) in { f_CliOpts_optDiagFormat = fmt; f_CliOpts_optDiagLang = lang; f_CliOpts_optLangExplicit = (mc1).f_CliOpts_optLangExplicit; f_CliOpts_optDenyWarnings = deny; f_CliOpts_optShowWarnings = showW2; f_CliOpts_optFormatExplicit = (mc1).f_CliOpts_optFormatExplicit; f_CliOpts_optWarningsExplicit = (mc1).f_CliOpts_optWarningsExplicit; f_CliOpts_optDenyExplicit = (mc1).f_CliOpts_optDenyExplicit; f_CliOpts_optMaxErrors = maxE; f_CliOpts_optContinueOnError = (mc1).f_CliOpts_optContinueOnError; f_CliOpts_optSarifItems = (mc1).f_CliOpts_optSarifItems; f_CliOpts_optRelease = (mc1).f_CliOpts_optRelease; f_CliOpts_optShowCascade = (mc1).f_CliOpts_optShowCascade; f_CliOpts_optWithSources = (mc1).f_CliOpts_optWithSources; f_CliOpts_optFailFast = (mc1).f_CliOpts_optFailFast; f_CliOpts_optTarget = (mc1).f_CliOpts_optTarget; f_CliOpts_optWasmOpt = (mc1).f_CliOpts_optWasmOpt; f_CliOpts_optExplain = (mc1).f_CliOpts_optExplain }))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 210 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_applyDiagConfig = (fun (m : Frontend_dPackages_dPkg.t_Package B_dData_dMaybe.t_Maybe) (o : t_CliOpts) -> ((v_applyManifestOpts m) o))

# 275 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_maxErrorsOf = (fun (o : t_CliOpts) -> (if (o).f_CliOpts_optFailFast then 1 else (o).f_CliOpts_optMaxErrors))

# 283 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_takeDiagsGo = (fun (mc0 : int) (mc1 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__9) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (dtb__8, ((v_takeDiagsGo (mc0 - 1)) dtb__9))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 279 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_takeDiags = (fun (n : int) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (if (n <= 0) then ds else ((v_takeDiagsGo n) ds)))

# 288 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripDenyWarnings = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__10, dtb__11) -> (if (if (if (dtb__10 = "--deny-warnings") then true else (dtb__10 = "--warnings")) then true else (dtb__10 = "-W")) then (v_stripDenyWarnings dtb__11) else (B_dData_dList.C_List__x58__x58_ (dtb__10, (v_stripDenyWarnings dtb__11))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 297 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasDenyWarnings = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__12, dtb__13) -> (if (dtb__12 = "--deny-warnings") then true else (v_hasDenyWarnings dtb__13))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 302 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasShowCascade = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__14, dtb__15) -> (if (dtb__14 = "--show-cascade") then true else (v_hasShowCascade dtb__15))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 306 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripShowCascade = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__16, dtb__17) -> (if (dtb__16 = "--show-cascade") then (v_stripShowCascade dtb__17) else (B_dData_dList.C_List__x58__x58_ (dtb__16, (v_stripShowCascade dtb__17))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 311 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasWithSources = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__18, dtb__19) -> (if (dtb__18 = "--with-sources") then true else (v_hasWithSources dtb__19))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 315 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasFailFast = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__20, dtb__21) -> (if (dtb__20 = "--fail-fast") then true else (v_hasFailFast dtb__21))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 319 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripFailFast = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__22, dtb__23) -> (if (dtb__22 = "--fail-fast") then (v_stripFailFast dtb__23) else (B_dData_dList.C_List__x58__x58_ (dtb__22, (v_stripFailFast dtb__23))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 324 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripWithSources = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__24, dtb__25) -> (if (dtb__24 = "--with-sources") then (v_stripWithSources dtb__25) else (B_dData_dList.C_List__x58__x58_ (dtb__24, (v_stripWithSources dtb__25))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 343 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_memStr = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__26, dtb__27) -> (if (mc0 = dtb__26) then true else ((v_memStr mc0) dtb__27))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 334 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_labelFiles = (fun (mc0 : Base_dDiag.t_Label B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__28, dtb__29) -> ((v_labelFiles dtb__29) (match (dtb__28).Base_dDiag.f_Label_labelSpan with
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | B_dData_dMaybe.C_Maybe_Just (dtb__30) -> (if (if ((dtb__30).Base_dSource.f_Span_spanFile = "") then true else ((v_memStr (dtb__30).Base_dSource.f_Span_spanFile) mc1)) then mc1 else (B_dData_dList.C_List__x58__x58_ ((dtb__30).Base_dSource.f_Span_spanFile, mc1)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 330 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_collectLabelFiles = (fun (mc0 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__31, dtb__32) -> ((v_collectLabelFiles dtb__32) ((v_labelFiles (dtb__31).Base_dDiag.f_Diagnostic_diagLabels) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 348 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_lastSlashGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__33, dtb__34) -> (((v_lastSlashGo dtb__34) (mc1 + 1)) (if (dtb__33 = 47) then mc1 else mc2))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 352 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_lastSlashIndexOf = (fun (s : string) -> (((v_lastSlashGo (B_dData_dList.dtp_unpack s)) 0) (0 - 1)))

# 355 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_dirOf = (fun (path : string) -> (let n = (v_lastSlashIndexOf path) in (if (n < 0) then "." else (if (n = 0) then "/" else (((B_dData_dString.v_substring 0) (bi_natFromInt n)) path)))))

# 361 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripPathPrefix = (fun (base : string) (file : string) -> (if ((B_dData_dString.v_startsWith (base ^ "/")) file) then (((B_dData_dString.v_substring (bi_natFromInt ((String.length base) + 1))) (bi_natFromInt (((String.length file) - (String.length base)) - 1))) file) else file))

# 374 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_splitSlashGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__35, dtb__36) -> (if (dtb__35 = 47) then (((v_splitSlashGo dtb__36) B_dData_dList.C_List_Nil) (B_dData_dList.C_List__x58__x58_ ((B_dData_dList.dtp_pack (B_dData_dList.v_reverse mc1)), mc2))) else (((v_splitSlashGo dtb__36) (B_dData_dList.C_List__x58__x58_ (dtb__35, mc1))) mc2))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ ((B_dData_dList.dtp_pack (B_dData_dList.v_reverse mc1)), mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 371 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_splitSlash = (fun (s : string) -> (((v_splitSlashGo (B_dData_dList.dtp_unpack s)) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil))

# 382 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_moduleOfRel = (fun (rel : string) -> (let rel1 = (if ((B_dData_dString.v_startsWith "lib/") rel) then (((B_dData_dString.v_substring (bi_natFromInt 4)) (bi_natFromInt ((String.length rel) - 4))) rel) else (if ((B_dData_dString.v_startsWith "app/") rel) then (((B_dData_dString.v_substring (bi_natFromInt 4)) (bi_natFromInt ((String.length rel) - 4))) rel) else rel)) in (let rel2 = (if ((B_dData_dString.v_endsWith ".vuna") rel1) then (((B_dData_dString.v_substring 0) (bi_natFromInt ((String.length rel1) - 5))) rel1) else rel1) in ((B_dData_dString.v_join ".") (v_splitSlash rel2)))))

# 396 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_findPkgRootGo = (fun (dtb_u_u106 : string) (dtb_u_u109 : int) (dtb_u_u110 : string) -> (if (dtb_u_u109 <= 0) then (let dtb_u_u112 = { B_dData_dPair.f_Pair_first = ""; B_dData_dPair.f_Pair_second = "" } in (Obj.repr ((fun (dtb_u_u113 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u112)))) else (let dtb_u_u114 = (if (dtb_u_u110 = "/") then "/vuna.toml" else (dtb_u_u110 ^ "/vuna.toml")) in (Obj.repr ((fun (dtb_u_u119 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u122 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u106) dtb_u_u114) dtb_u_u119) in (if dtb_u_u122 then (let dtb_u_u130 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u106) dtb_u_u114) dtb_u_u119) in (let dtb_u_u131 = (match ((Frontend_dManifest.v_parseManifest dtb_u_u114) dtb_u_u130) with
  | Base_dDiag.C_Check_OkC (dtb_u_u135) -> (match (dtb_u_u135).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u136) -> dtb_u_u136
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u137) -> ""
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u133 = { B_dData_dPair.f_Pair_first = dtb_u_u110; B_dData_dPair.f_Pair_second = dtb_u_u131 } in dtb_u_u133))) else (if (if (dtb_u_u110 = "/") then true else (dtb_u_u110 = ".")) then (let dtb_u_u139 = { B_dData_dPair.f_Pair_first = ""; B_dData_dPair.f_Pair_second = "" } in dtb_u_u139) else ((Obj.magic (((v_findPkgRootGo dtb_u_u106) (dtb_u_u109 - 1)) (v_dirOf dtb_u_u110))) dtb_u_u119))))))))))
# 396 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_findPkgRootGo_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u112 = { B_dData_dPair.f_Pair_first = ""; B_dData_dPair.f_Pair_second = "" } in dtb_u_u112) else (let dtb_u_u114 = (if (dir = "/") then "/vuna.toml" else (dir ^ "/vuna.toml")) in (let dtb_u_u122 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u114) _u_ueffTok) in (if dtb_u_u122 then (let dtb_u_u130 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u114) _u_ueffTok) in (let dtb_u_u131 = (match ((Frontend_dManifest.v_parseManifest dtb_u_u114) dtb_u_u130) with
  | Base_dDiag.C_Check_OkC (dtb_u_u135) -> (match (dtb_u_u135).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u136) -> dtb_u_u136
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u137) -> ""
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u133 = { B_dData_dPair.f_Pair_first = dir; B_dData_dPair.f_Pair_second = dtb_u_u131 } in dtb_u_u133))) else (if (if (dir = "/") then true else (dir = ".")) then (let dtb_u_u139 = { B_dData_dPair.f_Pair_first = ""; B_dData_dPair.f_Pair_second = "" } in dtb_u_u139) else ((Obj.magic (((v_findPkgRootGo nFs) (fuel - 1)) (v_dirOf dir))) _u_ueffTok)))))))

# 419 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_sourceRefEff = (fun (dtb_u_u141 : string) (dtb_u_u142 : string) (dtb_u_u146 : string) -> (Obj.repr ((fun (dtb_u_u151 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u154 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u142) dtb_u_u146) dtb_u_u151) in (let dtb_u_u162 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u141) dtb_u_u154) dtb_u_u151) in (let dtb_u_u168 = Obj.obj ((if dtb_u_u162 then (Obj.repr ((fun (dtb_u_u174 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u177 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u141) dtb_u_u154) dtb_u_u174) in (let dtb_u_u179 = (string_of_int (Loader_dFingerprint.v_textHashOf dtb_u_u177)) in dtb_u_u179))))) else (let dtb_u_u182 = "" in (Obj.repr ((fun (dtb_u_u183 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u182)))))) in (let dtb_u_u184 = (dtb_u_u168 dtb_u_u151) in (let dtb_u_u192 = ((((v_findPkgRootGo_u_udirect dtb_u_u141) 12) (v_dirOf dtb_u_u154)) dtb_u_u151) in (let dtb_u_u193 = (B_dData_dPair.v_firstOf dtb_u_u192) in (let dtb_u_u194 = (B_dData_dPair.v_secondOf dtb_u_u192) in (let dtb_u_u195 = (if (dtb_u_u193 = "") then dtb_u_u146 else ((v_stripPathPrefix dtb_u_u193) dtb_u_u154)) in (let dtb_u_u197 = { Base_dDiag_dFormat.f_SourceRef_srcFile = dtb_u_u146; Base_dDiag_dFormat.f_SourceRef_srcDigest = dtb_u_u184; Base_dDiag_dFormat.f_SourceRef_srcPackage = dtb_u_u194; Base_dDiag_dFormat.f_SourceRef_srcModule = (v_moduleOfRel dtb_u_u195); Base_dDiag_dFormat.f_SourceRef_srcRelPath = dtb_u_u195 } in dtb_u_u197)))))))))))))

# 419 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_sourceRefEff_u_udirect = (fun (nFs : string) (nEnv : string) (file : string) _u_ueffTok -> (let dtb_u_u154 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) file) _u_ueffTok) in (let dtb_u_u162 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u154) _u_ueffTok) in (let dtb_u_u168 = Obj.obj ((if dtb_u_u162 then (Obj.repr ((fun (dtb_u_u174 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u177 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u154) dtb_u_u174) in (let dtb_u_u179 = (string_of_int (Loader_dFingerprint.v_textHashOf dtb_u_u177)) in dtb_u_u179))))) else (let dtb_u_u182 = "" in (Obj.repr ((fun (dtb_u_u183 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u182)))))) in (let dtb_u_u184 = (dtb_u_u168 _u_ueffTok) in (let dtb_u_u192 = ((((v_findPkgRootGo_u_udirect nFs) 12) (v_dirOf dtb_u_u154)) _u_ueffTok) in (let dtb_u_u193 = (B_dData_dPair.v_firstOf dtb_u_u192) in (let dtb_u_u194 = (B_dData_dPair.v_secondOf dtb_u_u192) in (let dtb_u_u195 = (if (dtb_u_u193 = "") then file else ((v_stripPathPrefix dtb_u_u193) dtb_u_u154)) in (let dtb_u_u197 = { Base_dDiag_dFormat.f_SourceRef_srcFile = file; Base_dDiag_dFormat.f_SourceRef_srcDigest = dtb_u_u184; Base_dDiag_dFormat.f_SourceRef_srcPackage = dtb_u_u194; Base_dDiag_dFormat.f_SourceRef_srcModule = (v_moduleOfRel dtb_u_u195); Base_dDiag_dFormat.f_SourceRef_srcRelPath = dtb_u_u195 } in dtb_u_u197))))))))))

# 438 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_sourcePairsEff = (fun (dtb_u_u199 : string) (dtb_u_u200 : string) (dtb_u_u204 : string B_dData_dList.t_List) -> (match dtb_u_u204 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u205, dtb_u_u206) -> (Obj.repr ((fun (dtb_u_u211 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u214 = ((((v_sourcePairsEff_u_udirect dtb_u_u199) dtb_u_u200) dtb_u_u206) dtb_u_u211) in (let dtb_u_u222 = ((((v_sourceRefEff_u_udirect dtb_u_u199) dtb_u_u200) dtb_u_u205) dtb_u_u211) in (let dtb_u_u224 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u222, dtb_u_u214)) in dtb_u_u224))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u227 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u228 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u227))))
  | _ -> failwith "DT: impossible branch"
))
# 438 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_sourcePairsEff_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : string B_dData_dList.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u205, dtb_u_u206) -> (let dtb_u_u214 = ((((v_sourcePairsEff_u_udirect nFs) nEnv) dtb_u_u206) _u_ueffTok) in (let dtb_u_u222 = ((((v_sourceRefEff_u_udirect nFs) nEnv) dtb_u_u205) _u_ueffTok) in (let dtb_u_u224 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u222, dtb_u_u214)) in dtb_u_u224)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u227 = B_dData_dList.C_List_Nil in dtb_u_u227)
  | _ -> failwith "DT: impossible branch"
))

# 187 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_flushSarif = (fun (dtb_u_u229 : string) (dtb_u_u230 : string) (dtb_u_u231 : string) (dtb_u_u236 : int) (dtb_u_u237 : t_CliOpts) -> (let dtb_u_u238 = ((v_takeDiags (dtb_u_u237).f_CliOpts_optMaxErrors) (dtb_u_u237).f_CliOpts_optSarifItems) in (if ((dtb_u_u237).f_CliOpts_optDiagFormat = "sarif") then (Obj.repr ((fun (dtb_u_u243 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u246 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u230) ((Base_dDiag_dFormat.v_renderSarif dtb_u_u238) ^ "\n")) dtb_u_u243) in (let dtb_u_u248 = dtb_u_u236 in dtb_u_u248))))) else (if ((dtb_u_u237).f_CliOpts_optDiagFormat = "json") then (if (dtb_u_u237).f_CliOpts_optWithSources then (Obj.repr ((fun (dtb_u_u254 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u257 = ((((v_sourcePairsEff_u_udirect dtb_u_u229) dtb_u_u231) (B_dData_dList.v_reverse ((v_collectLabelFiles dtb_u_u238) B_dData_dList.C_List_Nil))) dtb_u_u254) in (let dtb_u_u265 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u230) ((((Base_dDiag_dFormat.v_renderJsonListWithSources (dtb_u_u237).f_CliOpts_optDiagLang) dtb_u_u238) dtb_u_u257) ^ "\n")) dtb_u_u254) in (let dtb_u_u267 = dtb_u_u236 in dtb_u_u267)))))) else (Obj.repr ((fun (dtb_u_u273 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u276 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u230) (((Base_dDiag_dFormat.v_renderJsonList (dtb_u_u237).f_CliOpts_optDiagLang) dtb_u_u238) ^ "\n")) dtb_u_u273) in (let dtb_u_u278 = dtb_u_u236 in dtb_u_u278)))))) else (let dtb_u_u281 = dtb_u_u236 in (Obj.repr ((fun (dtb_u_u282 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u281))))))))

# 187 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_flushSarif_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (code : int) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u238 = ((v_takeDiags (o).f_CliOpts_optMaxErrors) (o).f_CliOpts_optSarifItems) in (if ((o).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u246 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) ((Base_dDiag_dFormat.v_renderSarif dtb_u_u238) ^ "\n")) _u_ueffTok) in (let dtb_u_u248 = code in dtb_u_u248)) else (if ((o).f_CliOpts_optDiagFormat = "json") then (if (o).f_CliOpts_optWithSources then (let dtb_u_u257 = ((((v_sourcePairsEff_u_udirect nFs) nEnv) (B_dData_dList.v_reverse ((v_collectLabelFiles dtb_u_u238) B_dData_dList.C_List_Nil))) _u_ueffTok) in (let dtb_u_u265 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) ((((Base_dDiag_dFormat.v_renderJsonListWithSources (o).f_CliOpts_optDiagLang) dtb_u_u238) dtb_u_u257) ^ "\n")) _u_ueffTok) in (let dtb_u_u267 = code in dtb_u_u267))) else (let dtb_u_u276 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (((Base_dDiag_dFormat.v_renderJsonList (o).f_CliOpts_optDiagLang) dtb_u_u238) ^ "\n")) _u_ueffTok) in (let dtb_u_u278 = code in dtb_u_u278))) else (let dtb_u_u281 = code in dtb_u_u281)))))

# 446 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isCascadeDiag = (fun (d : Base_dDiag.t_Diagnostic) -> (match (d).Base_dDiag.f_Diagnostic_diagOrigin with
  | Base_dDiag.C_Origin_OriginCascade (dtb__68) -> true
  | Base_dDiag.C_Origin_OriginDirect -> false
  | _ -> failwith "DT: impossible branch"
))

# 453 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isTextDiagFormat = (fun (f : string) -> (if (f = "short") then true else (f = "human")))

# 456 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_visibleDiags = (fun (o : t_CliOpts) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (if (if (o).f_CliOpts_optShowCascade then true else (B_dData_dBool.v_not (v_isTextDiagFormat (o).f_CliOpts_optDiagFormat))) then ds else (let kept = ((B_dData_dList.v_filter (fun (d : Base_dDiag.t_Diagnostic) -> (B_dData_dBool.v_not (v_isCascadeDiag d)))) ds) in (if (if ((B_dData_dList.v_length kept) = 0) then ((B_dData_dList.v_length ds) > 0) else false) then ds else kept))))

# 466 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasShowWarnings = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__69, dtb__70) -> (if (if (dtb__69 = "--warnings") then true else (dtb__69 = "-W")) then true else (v_hasShowWarnings dtb__70))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 472 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasFormatFlag = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__71, dtb__72) -> (if (if (if (dtb__71 = "--json") then true else ((B_dData_dString.v_startsWith "--error-format") dtb__71)) then true else ((B_dData_dString.v_startsWith "--message-format") dtb__71)) then true else (v_hasFormatFlag dtb__72))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 485 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_stripDiagFormatGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__73, dtb__74) -> (if (dtb__73 = "--json") then (((v_stripDiagFormatGo dtb__74) mc1) (B_dData_dMaybe.C_Maybe_Just ("json"))) else (if (dtb__73 = "--error-format") then (match dtb__74 with
  | B_dData_dList.C_List__x58__x58_ (dtb__75, dtb__76) -> (((v_stripDiagFormatGo dtb__76) mc1) (B_dData_dMaybe.C_Maybe_Just (dtb__75)))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc1); B_dData_dPair.f_Pair_second = (B_dData_dMaybe.C_Maybe_Just ("short")) }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--error-format=") dtb__73) then (((v_stripDiagFormatGo dtb__74) mc1) (B_dData_dMaybe.C_Maybe_Just ((((B_dData_dString.v_substring (bi_natFromInt 15)) (bi_natFromInt ((String.length dtb__73) - 15))) dtb__73)))) else (if ((B_dData_dString.v_startsWith "--message-format=") dtb__73) then (((v_stripDiagFormatGo dtb__74) mc1) (B_dData_dMaybe.C_Maybe_Just ((((B_dData_dString.v_substring (bi_natFromInt 17)) (bi_natFromInt ((String.length dtb__73) - 17))) dtb__73)))) else (((v_stripDiagFormatGo dtb__74) (B_dData_dList.C_List__x58__x58_ (dtb__73, mc1))) mc2)))))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc1); B_dData_dPair.f_Pair_second = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 481 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripDiagFormat = (fun (args : string B_dData_dList.t_List) -> (((v_stripDiagFormatGo args) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing))

# 538 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_parseIntChars = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) (mc2 : int) (mc3 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__77, dtb__78) -> (if (if (dtb__77 >= 48) then (dtb__77 <= 57) else false) then ((((v_parseIntChars dtb__78) ((mc1 * 10) + (dtb__77 - 48))) (mc2 + 1)) mc3) else (if (mc2 = 0) then mc3 else mc1))
  | B_dData_dList.C_List_Nil -> (if (mc2 = 0) then mc3 else mc1)
  | _ -> failwith "DT: impossible branch"
))

# 534 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_parseIntOr = (fun (s : string) (fallback : int) -> ((((v_parseIntChars (B_dData_dList.dtp_unpack s)) 0) 0) fallback))

# 546 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_parseWasmOptLevel = (fun (s : string) -> (let n = ((v_parseIntOr s) (0 - 1)) in (if (if (n >= 0) then (n <= 3) else false) then (B_dData_dMaybe.C_Maybe_Just (n)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 557 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_stripMaxErrorsGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__79, dtb__80) -> (if (dtb__79 = "--max-errors") then (match dtb__80 with
  | B_dData_dList.C_List__x58__x58_ (dtb__81, dtb__82) -> (((v_stripMaxErrorsGo dtb__82) mc1) ((v_parseIntOr dtb__81) mc2))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc1); B_dData_dPair.f_Pair_second = mc2 }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--max-errors=") dtb__79) then (((v_stripMaxErrorsGo dtb__80) mc1) ((v_parseIntOr (((B_dData_dString.v_substring (bi_natFromInt 13)) (bi_natFromInt ((String.length dtb__79) - 13))) dtb__79)) mc2)) else (((v_stripMaxErrorsGo dtb__80) (B_dData_dList.C_List__x58__x58_ (dtb__79, mc1))) mc2)))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc1); B_dData_dPair.f_Pair_second = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 553 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripMaxErrors = (fun (args : string B_dData_dList.t_List) -> (((v_stripMaxErrorsGo args) B_dData_dList.C_List_Nil) 20))

# 594 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printVersion = (fun (dtb_u_u322 : string) (dtb_u_u325 : int) -> (Obj.repr ((fun (dtb_u_u330 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u333 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u322) (String.concat "" ["vuna-compiler "; Base_dVersion.v_vunaVersion; "\n"])) dtb_u_u330) in (let dtb_u_u335 = 0 in dtb_u_u335))))))

# 594 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printVersion_u_udirect = (fun (nConsole : string) (_u : int) _u_ueffTok -> (let dtb_u_u333 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["vuna-compiler "; Base_dVersion.v_vunaVersion; "\n"])) _u_ueffTok) in (let dtb_u_u335 = 0 in dtb_u_u335)))

# 601 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_anyHelp = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__85, dtb__86) -> (if (if (dtb__85 = "-h") then true else (dtb__85 = "--help")) then true else (v_anyHelp dtb__86))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 606 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_helpFor = (fun (dtb_u_u340 : string) (dtb_u_u343 : string) -> (Obj.repr ((fun (dtb_u_u348 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u351 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u340) (v_compilerUsage dtb_u_u343)) dtb_u_u348) in (let dtb_u_u353 = 0 in dtb_u_u353))))))

# 606 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_helpFor_u_udirect = (fun (nConsole : string) (prog : string) _u_ueffTok -> (let dtb_u_u351 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (v_compilerUsage prog)) _u_ueffTok) in (let dtb_u_u353 = 0 in dtb_u_u353)))

# 613 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_usageErr = (fun (dtb_u_u355 : string) (dtb_u_u358 : string) -> (Obj.repr ((fun (dtb_u_u363 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u366 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u355) (v_compilerUsage dtb_u_u358)) dtb_u_u363) in (let dtb_u_u368 = 2 in dtb_u_u368))))))

# 613 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_usageErr_u_udirect = (fun (nConsole : string) (prog : string) _u_ueffTok -> (let dtb_u_u366 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (v_compilerUsage prog)) _u_ueffTok) in (let dtb_u_u368 = 2 in dtb_u_u368)))

# 620 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_unknownCommand = (fun (dtb_u_u370 : string) (dtb_u_u373 : string) (dtb_u_u374 : string) -> (Obj.repr ((fun (dtb_u_u379 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u382 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u370) (String.concat "" ["error: unknown command "; dtb_u_u374; "\nrun "; dtb_u_u373; " help for the command list\n"])) dtb_u_u379) in (let dtb_u_u384 = 2 in dtb_u_u384))))))

# 620 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_unknownCommand_u_udirect = (fun (nConsole : string) (prog : string) (arg : string) _u_ueffTok -> (let dtb_u_u382 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: unknown command "; arg; "\nrun "; prog; " help for the command list\n"])) _u_ueffTok) in (let dtb_u_u384 = 2 in dtb_u_u384)))

# 626 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_removedCommand = (fun (dtb_u_u386 : string) (dtb_u_u389 : string) (dtb_u_u390 : string) (dtb_u_u391 : string) -> (Obj.repr ((fun (dtb_u_u396 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u399 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u386) (String.concat "" ["error: "; dtb_u_u390; " has been removed; "; dtb_u_u391; "\n"])) dtb_u_u396) in (let dtb_u_u401 = 2 in dtb_u_u401))))))

# 626 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_removedCommand_u_udirect = (fun (nConsole : string) (prog : string) (cmd : string) (hint : string) _u_ueffTok -> (let dtb_u_u399 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: "; cmd; " has been removed; "; hint; "\n"])) _u_ueffTok) in (let dtb_u_u401 = 2 in dtb_u_u401)))

# 634 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_dashFlag = (fun (name : string) -> ("--" ^ name))

# 637 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_removedFlagHint = (fun (flag : string) -> (if (flag = (v_dashFlag "dt")) then (B_dData_dMaybe.C_Maybe_Just ("DT is the only path; drop the flag")) else (if (flag = (v_dashFlag "package")) then (B_dData_dMaybe.C_Maybe_Just ("use build or compile")) else (if (flag = (v_dashFlag "split")) then (B_dData_dMaybe.C_Maybe_Just ("split is the only output model; use build --out OUT [DIR] or compile <pkg-dir> OUT")) else (if (flag = (v_dashFlag "root")) then (B_dData_dMaybe.C_Maybe_Just ("module resolution is decided by the nearest vuna.toml; set VUNA_BASE for standalone files")) else (if (flag = (v_dashFlag "out")) then (B_dData_dMaybe.C_Maybe_Just ("pass OUTDIR positionally to compile; build accepts --out DIR")) else (if (flag = (v_dashFlag "no-typecheck")) then (B_dData_dMaybe.C_Maybe_Just ("checking is always enabled")) else (if (flag = (v_dashFlag "typecheck")) then (B_dData_dMaybe.C_Maybe_Just ("checking is always enabled")) else (if (flag = (v_dashFlag "typed")) then (B_dData_dMaybe.C_Maybe_Just ("DT is the only path")) else B_dData_dMaybe.C_Maybe_Nothing)))))))))

# 656 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_removedFlag = (fun (dtb_u_u405 : string) (dtb_u_u408 : string) (dtb_u_u409 : string) -> (match (v_removedFlagHint dtb_u_u409) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_usageErr dtb_u_u405) dtb_u_u408)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u410) -> (Obj.repr ((fun (dtb_u_u415 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u418 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u405) (String.concat "" ["error: "; dtb_u_u409; " has been removed; "; dtb_u_u410; "\n"])) dtb_u_u415) in (let dtb_u_u420 = 2 in dtb_u_u420)))))
  | _ -> failwith "DT: impossible branch"
))

# 656 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_removedFlag_u_udirect = (fun (nConsole : string) (prog : string) (flag : string) _u_ueffTok -> (match (v_removedFlagHint flag) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((v_usageErr nConsole) prog)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u410) -> (let dtb_u_u418 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: "; flag; " has been removed; "; dtb_u_u410; "\n"])) _u_ueffTok) in (let dtb_u_u420 = 2 in dtb_u_u420))
  | _ -> failwith "DT: impossible branch"
))

# 668 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printErrText = (fun (dtb_u_u422 : string) (dtb_u_u425 : string) -> (Obj.repr ((fun (dtb_u_u430 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u433 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u422) dtb_u_u425) dtb_u_u430) in (let dtb_u_u435 = 1 in dtb_u_u435))))))

# 668 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printErrText_u_udirect = (fun (nConsole : string) (e : string) _u_ueffTok -> (let dtb_u_u433 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) e) _u_ueffTok) in (let dtb_u_u435 = 1 in dtb_u_u435)))

# 675 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_severityLabelOf = (fun (d : Base_dDiag.t_Diagnostic) -> (match (d).Base_dDiag.f_Diagnostic_diagSeverity with
  | Base_dDiag.C_Severity_SevError -> "error"
  | Base_dDiag.C_Severity_SevWarning -> "warning"
  | Base_dDiag.C_Severity_SevNote -> "note"
  | Base_dDiag.C_Severity_SevHelp -> "help"
  | _ -> failwith "DT: impossible branch"
))

# 708 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_collectSarifIn = (fun (o : t_CliOpts) (d : Base_dDiag.t_Diagnostic) -> { o with f_CliOpts_optSarifItems = ((B_dData_dList.v_append (o).f_CliOpts_optSarifItems) (B_dData_dList.C_List__x58__x58_ (d, B_dData_dList.C_List_Nil))) })

# 684 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_emitDiag = (fun (dtb_u_u440 : string) (dtb_u_u441 : string) (dtb_u_u445 : t_CliOpts) (dtb_u_u446 : string) (dtb_u_u447 : Base_dDiag.t_Diagnostic) -> (if ((dtb_u_u445).f_CliOpts_optDiagFormat = "json") then (let dtb_u_u449 = { B_dData_dPair.f_Pair_first = (v_diagExitFor dtb_u_u447); B_dData_dPair.f_Pair_second = ((v_collectSarifIn dtb_u_u445) dtb_u_u447) } in (Obj.repr ((fun (dtb_u_u450 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u449)))) else (if ((dtb_u_u445).f_CliOpts_optDiagFormat = "human") then (Obj.repr ((fun (dtb_u_u455 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u458 = ((((Base_dDiag_dFormat.v_renderHuman_u_udirect dtb_u_u440) (dtb_u_u445).f_CliOpts_optDiagLang) dtb_u_u447) dtb_u_u455) in (let dtb_u_u466 = (((v_printErrText_u_udirect dtb_u_u441) (dtb_u_u458 ^ "\n")) dtb_u_u455) in (let dtb_u_u468 = { B_dData_dPair.f_Pair_first = (v_diagExitFor dtb_u_u447); B_dData_dPair.f_Pair_second = dtb_u_u445 } in dtb_u_u468)))))) else (if ((dtb_u_u445).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u471 = { B_dData_dPair.f_Pair_first = (v_diagExitFor dtb_u_u447); B_dData_dPair.f_Pair_second = ((v_collectSarifIn dtb_u_u445) dtb_u_u447) } in (Obj.repr ((fun (dtb_u_u472 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u471)))) else (if ((dtb_u_u445).f_CliOpts_optDiagFormat = "github") then (Obj.repr ((fun (dtb_u_u477 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u480 = (((v_printErrText_u_udirect dtb_u_u441) ((Base_dDiag_dFormat.v_renderGithub dtb_u_u447) ^ "\n")) dtb_u_u477) in (let dtb_u_u482 = { B_dData_dPair.f_Pair_first = (v_diagExitFor dtb_u_u447); B_dData_dPair.f_Pair_second = dtb_u_u445 } in dtb_u_u482))))) else (Obj.repr ((fun (dtb_u_u488 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u491 = (((Base_dDiag_dFormat.v_renderShortSnippetEff_u_udirect dtb_u_u440) dtb_u_u447) dtb_u_u488) in (let dtb_u_u499 = (((v_printErrText_u_udirect dtb_u_u441) (String.concat "" [(v_severityLabelOf dtb_u_u447); ": "; dtb_u_u446; (Base_dDiag_dFormat.v_renderShort dtb_u_u447); dtb_u_u491; (Base_dDiag_dFormat.v_callFieldSuffix (dtb_u_u447).Base_dDiag.f_Diagnostic_diagFields); "\n"])) dtb_u_u488) in (let dtb_u_u501 = { B_dData_dPair.f_Pair_first = (v_diagExitFor dtb_u_u447); B_dData_dPair.f_Pair_second = dtb_u_u445 } in dtb_u_u501)))))))))))

# 684 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_emitDiag_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (d : Base_dDiag.t_Diagnostic) _u_ueffTok -> (if ((o).f_CliOpts_optDiagFormat = "json") then (let dtb_u_u449 = { B_dData_dPair.f_Pair_first = (v_diagExitFor d); B_dData_dPair.f_Pair_second = ((v_collectSarifIn o) d) } in dtb_u_u449) else (if ((o).f_CliOpts_optDiagFormat = "human") then (let dtb_u_u458 = ((((Base_dDiag_dFormat.v_renderHuman_u_udirect nFs) (o).f_CliOpts_optDiagLang) d) _u_ueffTok) in (let dtb_u_u466 = (((v_printErrText_u_udirect nConsole) (dtb_u_u458 ^ "\n")) _u_ueffTok) in (let dtb_u_u468 = { B_dData_dPair.f_Pair_first = (v_diagExitFor d); B_dData_dPair.f_Pair_second = o } in dtb_u_u468))) else (if ((o).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u471 = { B_dData_dPair.f_Pair_first = (v_diagExitFor d); B_dData_dPair.f_Pair_second = ((v_collectSarifIn o) d) } in dtb_u_u471) else (if ((o).f_CliOpts_optDiagFormat = "github") then (let dtb_u_u480 = (((v_printErrText_u_udirect nConsole) ((Base_dDiag_dFormat.v_renderGithub d) ^ "\n")) _u_ueffTok) in (let dtb_u_u482 = { B_dData_dPair.f_Pair_first = (v_diagExitFor d); B_dData_dPair.f_Pair_second = o } in dtb_u_u482)) else (let dtb_u_u491 = (((Base_dDiag_dFormat.v_renderShortSnippetEff_u_udirect nFs) d) _u_ueffTok) in (let dtb_u_u499 = (((v_printErrText_u_udirect nConsole) (String.concat "" [(v_severityLabelOf d); ": "; extra; (Base_dDiag_dFormat.v_renderShort d); dtb_u_u491; (Base_dDiag_dFormat.v_callFieldSuffix (d).Base_dDiag.f_Diagnostic_diagFields); "\n"])) _u_ueffTok) in (let dtb_u_u501 = { B_dData_dPair.f_Pair_first = (v_diagExitFor d); B_dData_dPair.f_Pair_second = o } in dtb_u_u501))))))))

# 715 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_emitDiagSeq = (fun (dtb_u_u503 : string) (dtb_u_u504 : string) (dtb_u_u508 : t_CliOpts) (dtb_u_u509 : string) (dtb_u_u510 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (match dtb_u_u510 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u511, dtb_u_u512) -> (Obj.repr ((fun (dtb_u_u517 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u520 = ((((((v_emitDiag_u_udirect dtb_u_u503) dtb_u_u504) dtb_u_u508) dtb_u_u509) dtb_u_u511) dtb_u_u517) in ((Obj.magic (((((v_emitDiagSeq dtb_u_u503) dtb_u_u504) (B_dData_dPair.v_secondOf dtb_u_u520)) dtb_u_u509) dtb_u_u512)) dtb_u_u517)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u522 = dtb_u_u508 in (Obj.repr ((fun (dtb_u_u523 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u522))))
  | _ -> failwith "DT: impossible branch"
))
# 715 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_emitDiagSeq_u_udirect = (fun (nFs : string) (nConsole : string) (mc0 : t_CliOpts) (mc1 : string) (mc2 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) _u_ueffTok -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u511, dtb_u_u512) -> (let dtb_u_u520 = ((((((v_emitDiag_u_udirect nFs) nConsole) mc0) mc1) dtb_u_u511) _u_ueffTok) in ((Obj.magic (((((v_emitDiagSeq nFs) nConsole) (B_dData_dPair.v_secondOf dtb_u_u520)) mc1) dtb_u_u512)) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u522 = mc0 in dtb_u_u522)
  | _ -> failwith "DT: impossible branch"
))

# 712 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_emitDiagRevSeq = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (((((v_emitDiagSeq nFs) nConsole) o) extra) (B_dData_dList.v_reverse ds)))

# 712 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_emitDiagRevSeq_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic (((((v_emitDiagSeq nFs) nConsole) o) extra) (B_dData_dList.v_reverse ds))) _u_ueffTok))

# 722 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiagWithPrefix = (fun (dtb_u_u532 : string) (dtb_u_u533 : string) (dtb_u_u537 : t_CliOpts) (dtb_u_u538 : string) (dtb_u_u539 : Base_dDiag.t_Diagnostic) -> (match (dtb_u_u539).Base_dDiag.f_Diagnostic_diagChildren with
  | B_dData_dList.C_List_Nil -> (((((v_emitDiag dtb_u_u532) dtb_u_u533) dtb_u_u537) dtb_u_u538) dtb_u_u539)
  | _ -> (let dtb_u_u540 = ((v_takeDiags (v_maxErrorsOf dtb_u_u537)) (B_dData_dList.C_List__x58__x58_ (dtb_u_u539, ((v_visibleDiags dtb_u_u537) (dtb_u_u539).Base_dDiag.f_Diagnostic_diagChildren)))) in (Obj.repr ((fun (dtb_u_u545 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u548 = ((((((v_emitDiagRevSeq_u_udirect dtb_u_u532) dtb_u_u533) dtb_u_u537) dtb_u_u538) dtb_u_u540) dtb_u_u545) in (let dtb_u_u550 = { B_dData_dPair.f_Pair_first = (v_diagExitFor dtb_u_u539); B_dData_dPair.f_Pair_second = dtb_u_u548 } in dtb_u_u550))))))
))

# 722 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiagWithPrefix_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (d : Base_dDiag.t_Diagnostic) _u_ueffTok -> (match (d).Base_dDiag.f_Diagnostic_diagChildren with
  | B_dData_dList.C_List_Nil -> ((Obj.magic (((((v_emitDiag nFs) nConsole) o) extra) d)) _u_ueffTok)
  | _ -> (let dtb_u_u540 = ((v_takeDiags (v_maxErrorsOf o)) (B_dData_dList.C_List__x58__x58_ (d, ((v_visibleDiags o) (d).Base_dDiag.f_Diagnostic_diagChildren)))) in (let dtb_u_u548 = ((((((v_emitDiagRevSeq_u_udirect nFs) nConsole) o) extra) dtb_u_u540) _u_ueffTok) in (let dtb_u_u550 = { B_dData_dPair.f_Pair_first = (v_diagExitFor d); B_dData_dPair.f_Pair_second = dtb_u_u548 } in dtb_u_u550)))
))

# 734 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiag = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (d : Base_dDiag.t_Diagnostic) -> (((((v_printDiagWithPrefix nFs) nConsole) o) "") d))

# 734 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiag_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (d : Base_dDiag.t_Diagnostic) _u_ueffTok -> ((Obj.magic (((((v_printDiagWithPrefix nFs) nConsole) o) "") d)) _u_ueffTok))

# 738 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printErr = (fun (nConsole : string) (e : string) -> ((v_printErrText nConsole) (String.concat "" ["error: "; e; "\n"])))

# 738 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printErr_u_udirect = (fun (nConsole : string) (e : string) _u_ueffTok -> ((Obj.magic ((v_printErrText nConsole) (String.concat "" ["error: "; e; "\n"]))) _u_ueffTok))

# 742 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiagList = (fun (dtb_u_u563 : string) (dtb_u_u564 : string) (dtb_u_u568 : t_CliOpts) (dtb_u_u569 : string) (dtb_u_u570 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (let dtb_u_u571 = ((v_takeDiags (v_maxErrorsOf dtb_u_u568)) ((v_visibleDiags dtb_u_u568) dtb_u_u570)) in (Obj.repr ((fun (dtb_u_u576 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u579 = ((((((v_emitDiagRevSeq_u_udirect dtb_u_u563) dtb_u_u564) dtb_u_u568) dtb_u_u569) dtb_u_u571) dtb_u_u576) in (let dtb_u_u581 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = dtb_u_u579 } in dtb_u_u581)))))))

# 742 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiagList_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u571 = ((v_takeDiags (v_maxErrorsOf o)) ((v_visibleDiags o) ds)) in (let dtb_u_u579 = ((((((v_emitDiagRevSeq_u_udirect nFs) nConsole) o) extra) dtb_u_u571) _u_ueffTok) in (let dtb_u_u581 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = dtb_u_u579 } in dtb_u_u581))))

# 750 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_defaultDir = (fun (mc0 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> "."
  | B_dData_dMaybe.C_Maybe_Just (dtb__118) -> dtb__118
  | _ -> failwith "DT: impossible branch"
))

# 757 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_dtPathErr = (fun (nConsole : string) (path : string) -> ((v_printErr nConsole) ("no such file or package directory: " ^ path)))

# 757 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_dtPathErr_u_udirect = (fun (nConsole : string) (path : string) _u_ueffTok -> ((Obj.magic ((v_printErr nConsole) ("no such file or package directory: " ^ path))) _u_ueffTok))

# 772 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_executablePackageAt = (fun (dtb_u_u589 : string) (dtb_u_u590 : string) (dtb_u_u594 : string) (dtb_u_u595 : string) -> (Obj.repr ((fun (dtb_u_u600 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u603 = ((((Frontend_dPackages_dPkg.v_loadPackage_u_udirect dtb_u_u589) dtb_u_u590) dtb_u_u595) dtb_u_u600) in (match dtb_u_u603 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u604) -> (let dtb_u_u606 = (Base_dDiag.C_Check_ErrC (dtb_u_u604)) in dtb_u_u606)
  | Base_dDiag.C_Check_OkC (dtb_u_u608) -> (let dtb_u_u616 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u589) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u608)) dtb_u_u600) in (if dtb_u_u616 then (let dtb_u_u618 = (Base_dDiag.C_Check_OkC (dtb_u_u608)) in dtb_u_u618) else (let dtb_u_u621 = (Base_dDiag.v_err (String.concat "" [dtb_u_u594; ": library package "; (Frontend_dPackages_dPkg.v_packageName dtb_u_u608); " has no app/Main.vuna (an executable package is required)"])) in dtb_u_u621)))
  | _ -> failwith "DT: impossible branch"
))))))

# 772 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_executablePackageAt_u_udirect = (fun (nFs : string) (nEnv : string) (label : string) (dir : string) _u_ueffTok -> (let dtb_u_u603 = ((((Frontend_dPackages_dPkg.v_loadPackage_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u603 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u604) -> (let dtb_u_u606 = (Base_dDiag.C_Check_ErrC (dtb_u_u604)) in dtb_u_u606)
  | Base_dDiag.C_Check_OkC (dtb_u_u608) -> (let dtb_u_u616 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u608)) _u_ueffTok) in (if dtb_u_u616 then (let dtb_u_u618 = (Base_dDiag.C_Check_OkC (dtb_u_u608)) in dtb_u_u618) else (let dtb_u_u621 = (Base_dDiag.v_err (String.concat "" [label; ": library package "; (Frontend_dPackages_dPkg.v_packageName dtb_u_u608); " has no app/Main.vuna (an executable package is required)"])) in dtb_u_u621)))
  | _ -> failwith "DT: impossible branch"
)))

# 761 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_executablePackage = (fun (dtb_u_u623 : string) (dtb_u_u624 : string) (dtb_u_u628 : string) (dtb_u_u629 : string) -> (Obj.repr ((fun (dtb_u_u634 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u637 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u623) dtb_u_u629) dtb_u_u634) in (if dtb_u_u637 then (let dtb_u_u645 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u623) dtb_u_u629) dtb_u_u634) in (if dtb_u_u645 then ((Obj.magic ((((v_executablePackageAt dtb_u_u623) dtb_u_u624) dtb_u_u628) dtb_u_u629)) dtb_u_u634) else (let dtb_u_u647 = (Base_dDiag.v_err (String.concat "" [dtb_u_u628; ": expected a package directory, not a file: "; dtb_u_u629])) in dtb_u_u647))) else (let dtb_u_u650 = (Base_dDiag.v_err ("no such file or package directory: " ^ dtb_u_u629)) in dtb_u_u650)))))))

# 761 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_executablePackage_u_udirect = (fun (nFs : string) (nEnv : string) (label : string) (dir : string) _u_ueffTok -> (let dtb_u_u637 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dir) _u_ueffTok) in (if dtb_u_u637 then (let dtb_u_u645 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) dir) _u_ueffTok) in (if dtb_u_u645 then ((Obj.magic ((((v_executablePackageAt nFs) nEnv) label) dir)) _u_ueffTok) else (let dtb_u_u647 = (Base_dDiag.v_err (String.concat "" [label; ": expected a package directory, not a file: "; dir])) in dtb_u_u647))) else (let dtb_u_u650 = (Base_dDiag.v_err ("no such file or package directory: " ^ dir)) in dtb_u_u650))))

# 814 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isKnownTarget = (fun (t : string) -> (if (if (t = "ocaml") then true else (t = "wasm")) then true else (t = "native")))

# 836 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileToTarget = (fun (dtb_u_u653 : string) (dtb_u_u654 : string) (dtb_u_u655 : string) (dtb_u_u656 : string) (dtb_u_u657 : string) (dtb_u_u664 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u665 : string) (dtb_u_u666 : bool) (dtb_u_u667 : string) (dtb_u_u668 : string) -> (if (dtb_u_u668 = "ocaml") then (Obj.repr ((fun (dtb_u_u673 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u676 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u653) dtb_u_u654) dtb_u_u655) dtb_u_u656) dtb_u_u657) dtb_u_u664) dtb_u_u665) dtb_u_u666) dtb_u_u667) dtb_u_u673) in (let dtb_u_u678 = (match dtb_u_u676 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u680) -> (Base_dDiag.C_Check_ErrC (dtb_u_u680))
  | Base_dDiag.C_Check_OkC (dtb_u_u681) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u681) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u678))))) else ((((((((Driver_dTarget.v_compileBackend dtb_u_u653) dtb_u_u656) dtb_u_u657) dtb_u_u664) dtb_u_u668) dtb_u_u665) dtb_u_u666) dtb_u_u667)))

# 836 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileToTarget_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) (target : string) _u_ueffTok -> (if (target = "ocaml") then (let dtb_u_u676 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) entry) printResult) outDir) _u_ueffTok) in (let dtb_u_u678 = (match dtb_u_u676 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u680) -> (Base_dDiag.C_Check_ErrC (dtb_u_u680))
  | Base_dDiag.C_Check_OkC (dtb_u_u681) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u681) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u678)) else ((Obj.magic ((((((((Driver_dTarget.v_compileBackend nFs) nEnv) nProcess) ctx) target) entry) printResult) outDir)) _u_ueffTok)))

# 923 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkSpawnArgs = (fun (o : t_CliOpts) (dir : string) -> (let head0 = (if (o).f_CliOpts_optRelease then (B_dData_dList.C_List__x58__x58_ ("check", (B_dData_dList.C_List__x58__x58_ ("--release", B_dData_dList.C_List_Nil)))) else (B_dData_dList.C_List__x58__x58_ ("check", B_dData_dList.C_List_Nil))) in (let base = (if ((o).f_CliOpts_optDiagFormat = "short") then ((B_dData_dList.v_append head0) (B_dData_dList.C_List__x58__x58_ (dir, B_dData_dList.C_List_Nil))) else ((B_dData_dList.v_append head0) (B_dData_dList.C_List__x58__x58_ ("--error-format", (B_dData_dList.C_List__x58__x58_ ((o).f_CliOpts_optDiagFormat, (B_dData_dList.C_List__x58__x58_ (dir, B_dData_dList.C_List_Nil)))))))) in (let base2 = (if (o).f_CliOpts_optShowWarnings then ((B_dData_dList.v_append base) (B_dData_dList.C_List__x58__x58_ ("--warnings", B_dData_dList.C_List_Nil))) else base) in (let base3 = (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_append base2) (B_dData_dList.C_List__x58__x58_ ("--deny-warnings", B_dData_dList.C_List_Nil))) else base2) in (let langArgs = (if (o).f_CliOpts_optLangExplicit then (B_dData_dList.C_List__x58__x58_ ("--lang", (B_dData_dList.C_List__x58__x58_ ((o).f_CliOpts_optDiagLang, B_dData_dList.C_List_Nil)))) else B_dData_dList.C_List_Nil) in (let cascadeArgs = (if (o).f_CliOpts_optShowCascade then (B_dData_dList.C_List__x58__x58_ ("--show-cascade", B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil) in (let sourceArgs = (if (o).f_CliOpts_optWithSources then (B_dData_dList.C_List__x58__x58_ ("--with-sources", B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil) in (let failFastArgs = (if (o).f_CliOpts_optFailFast then (B_dData_dList.C_List__x58__x58_ ("--fail-fast", B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil) in (let explainArgs = (if (o).f_CliOpts_optExplain then (B_dData_dList.C_List__x58__x58_ ("--explain", B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil) in (let maxArgs = (if ((o).f_CliOpts_optMaxErrors > 0) then (B_dData_dList.C_List__x58__x58_ ("--max-errors", (B_dData_dList.C_List__x58__x58_ ((string_of_int (o).f_CliOpts_optMaxErrors), B_dData_dList.C_List_Nil)))) else B_dData_dList.C_List_Nil) in ((B_dData_dList.v_append base3) ((B_dData_dList.v_append langArgs) ((B_dData_dList.v_append maxArgs) ((B_dData_dList.v_append cascadeArgs) ((B_dData_dList.v_append sourceArgs) ((B_dData_dList.v_append failFastArgs) explainArgs)))))))))))))))))

# 946 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isMachineFormat = (fun (f : string) -> (if (f = "json") then true else (f = "sarif")))

# 982 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_memberCycleError = (fun (dtb_u_u695 : string) (dtb_u_u698 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u703 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u706 = (((B_dEffect_dConsole.v_consoleEprint_u_udirect dtb_u_u695) "error: workspace member dependency cycle: no runnable level\n") dtb_u_u703) in (let dtb_u_u708 = { B_dData_dPair.f_Pair_first = 2; B_dData_dPair.f_Pair_second = dtb_u_u698 } in dtb_u_u708))))))

# 982 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_memberCycleError_u_udirect = (fun (nConsole : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u706 = (((B_dEffect_dConsole.v_consoleEprint_u_udirect nConsole) "error: workspace member dependency cycle: no runnable level\n") _u_ueffTok) in (let dtb_u_u708 = { B_dData_dPair.f_Pair_first = 2; B_dData_dPair.f_Pair_second = o } in dtb_u_u708)))

# 1002 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageNameOf = (fun (p : Frontend_dPackages_dPkg.t_Package) -> (Frontend_dPackages_dPkg.v_packageName p))

# 1005 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageDepsOf = (fun (p : Frontend_dPackages_dPkg.t_Package) -> ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) (p).Frontend_dPackages_dPkg.f_Package_packageDependencies))

# 1033 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isWorkspaceRoot = (fun (pkg : Frontend_dPackages_dPkg.t_Package) -> ((pkg).Frontend_dPackages_dPkg.f_Package_packageManifest).Frontend_dManifest.f_Manifest_manifestIsWorkspace)

# 1056 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_printExplainLines = (fun (dtb_u_u713 : string) (dtb_u_u716 : string B_dData_dList.t_List) -> (match dtb_u_u716 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u717, dtb_u_u718) -> (Obj.repr ((fun (dtb_u_u723 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u726 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u713) (dtb_u_u717 ^ "\n")) dtb_u_u723) in ((Obj.magic ((v_printExplainLines dtb_u_u713) dtb_u_u718)) dtb_u_u723)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u728 = 0 in (Obj.repr ((fun (dtb_u_u729 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u728))))
  | _ -> failwith "DT: impossible branch"
))
# 1056 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_printExplainLines_u_udirect = (fun (nConsole : string) (mc0 : string B_dData_dList.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u717, dtb_u_u718) -> (let dtb_u_u726 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (dtb_u_u717 ^ "\n")) _u_ueffTok) in ((Obj.magic ((v_printExplainLines nConsole) dtb_u_u718)) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u728 = 0 in dtb_u_u728)
  | _ -> failwith "DT: impossible branch"
))

# 1063 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printExplainEff = (fun (dtb_u_u730 : string) (dtb_u_u731 : string) (dtb_u_u732 : string) (dtb_u_u733 : string) (dtb_u_u734 : string) (dtb_u_u741 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u746 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u749 = ((((((Driver_dCompile.v_explainPackageEff_u_udirect dtb_u_u730) dtb_u_u732) dtb_u_u733) dtb_u_u734) dtb_u_u741) dtb_u_u746) in ((Obj.magic ((v_printExplainLines dtb_u_u731) dtb_u_u749)) dtb_u_u746))))))

# 1063 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printExplainEff_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u749 = ((((((Driver_dCompile.v_explainPackageEff_u_udirect nFs) nClock) nEnv) nProcess) pkg) _u_ueffTok) in ((Obj.magic ((v_printExplainLines nConsole) dtb_u_u749)) _u_ueffTok)))

# 1086 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_countFailures = (fun (mc0 : int) (mc1 : int B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__141, dtb__142) -> (if (dtb__141 = 0) then ((v_countFailures mc0) dtb__142) else ((v_countFailures 1) dtb__142))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1009 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkMembersParallel = (fun (dtb_u_u754 : string) (dtb_u_u755 : string) (dtb_u_u756 : string) (dtb_u_u757 : string) (dtb_u_u758 : string) (dtb_u_u759 : string) (dtb_u_u760 : string) (dtb_u_u769 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u770 : int) (dtb_u_u771 : t_CliOpts) -> (match dtb_u_u769 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u773 = { B_dData_dPair.f_Pair_first = dtb_u_u770; B_dData_dPair.f_Pair_second = dtb_u_u771 } in (Obj.repr ((fun (dtb_u_u774 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u773))))
  | _ -> (Obj.repr ((fun (dtb_u_u779 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u794 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u782 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u787 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u790 = (((B_dEffect_dProcess.v_processSpawn_u_udirect dtb_u_u758) ((v_checkSpawnArgs dtb_u_u771) (Frontend_dPackages_dPkg.v_packageDir dtb_u_u782))) dtb_u_u787) in (let dtb_u_u792 = { B_dData_dPair.f_Pair_first = dtb_u_u782; B_dData_dPair.f_Pair_second = dtb_u_u790 } in dtb_u_u792))))))) dtb_u_u769) dtb_u_u779) in (let dtb_u_u803 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u802 : (Frontend_dPackages_dPkg.t_Package, int) B_dData_dPair.t_Pair) -> ((B_dEffect_dProcess.v_processWait dtb_u_u758) (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u802))))) dtb_u_u794) dtb_u_u779) in (let dtb_u_u805 = { B_dData_dPair.f_Pair_first = ((v_countFailures dtb_u_u770) dtb_u_u803); B_dData_dPair.f_Pair_second = dtb_u_u771 } in dtb_u_u805))))))
))

# 1009 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkMembersParallel_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u773 = { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = mc2 } in dtb_u_u773)
  | _ -> (let dtb_u_u794 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u782 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u787 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u790 = (((B_dEffect_dProcess.v_processSpawn_u_udirect nProcess) ((v_checkSpawnArgs mc2) (Frontend_dPackages_dPkg.v_packageDir dtb_u_u782))) dtb_u_u787) in (let dtb_u_u792 = { B_dData_dPair.f_Pair_first = dtb_u_u782; B_dData_dPair.f_Pair_second = dtb_u_u790 } in dtb_u_u792))))))) mc0) _u_ueffTok) in (let dtb_u_u803 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u802 : (Frontend_dPackages_dPkg.t_Package, int) B_dData_dPair.t_Pair) -> ((B_dEffect_dProcess.v_processWait nProcess) (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u802))))) dtb_u_u794) _u_ueffTok) in (let dtb_u_u805 = { B_dData_dPair.f_Pair_first = ((v_countFailures mc1) dtb_u_u803); B_dData_dPair.f_Pair_second = mc2 } in dtb_u_u805)))
))

# 995 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_runMemberLayers = (fun (dtb_u_u807 : string) (dtb_u_u808 : string) (dtb_u_u809 : string) (dtb_u_u810 : string) (dtb_u_u811 : string) (dtb_u_u812 : string) (dtb_u_u813 : string) (dtb_u_u822 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List B_dData_dList.t_List) (dtb_u_u823 : int) (dtb_u_u824 : t_CliOpts) -> (match dtb_u_u822 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u825, dtb_u_u826) -> (Obj.repr ((fun (dtb_u_u831 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u834 = (((((((((((v_checkMembersParallel_u_udirect dtb_u_u807) dtb_u_u808) dtb_u_u809) dtb_u_u810) dtb_u_u811) dtb_u_u812) dtb_u_u813) dtb_u_u825) dtb_u_u823) dtb_u_u824) dtb_u_u831) in ((Obj.magic ((((((((((v_runMemberLayers dtb_u_u807) dtb_u_u808) dtb_u_u809) dtb_u_u810) dtb_u_u811) dtb_u_u812) dtb_u_u813) dtb_u_u826) (B_dData_dPair.v_firstOf dtb_u_u834)) (B_dData_dPair.v_secondOf dtb_u_u834))) dtb_u_u831)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u836 = { B_dData_dPair.f_Pair_first = dtb_u_u823; B_dData_dPair.f_Pair_second = dtb_u_u824 } in (Obj.repr ((fun (dtb_u_u837 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u836))))
  | _ -> failwith "DT: impossible branch"
))
# 995 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_runMemberLayers_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u825, dtb_u_u826) -> (let dtb_u_u834 = (((((((((((v_checkMembersParallel_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u825) mc1) mc2) _u_ueffTok) in ((Obj.magic ((((((((((v_runMemberLayers nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u826) (B_dData_dPair.v_firstOf dtb_u_u834)) (B_dData_dPair.v_secondOf dtb_u_u834))) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u836 = { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = mc2 } in dtb_u_u836)
  | _ -> failwith "DT: impossible branch"
))

# 989 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkMemberLayers = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (members : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (code : int) (o : t_CliOpts) -> (match (((Loader_dClosure.v_topoLayers v_packageNameOf) v_packageDepsOf) members) with
  | Base_dDiag.C_Check_ErrC (dtb__153) -> ((v_memberCycleError nConsole) o)
  | Base_dDiag.C_Check_OkC (dtb__154) -> ((((((((((v_runMemberLayers nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb__154) code) o)
  | _ -> failwith "DT: impossible branch"
))

# 989 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkMemberLayers_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (members : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (code : int) (o : t_CliOpts) _u_ueffTok -> (match (((Loader_dClosure.v_topoLayers v_packageNameOf) v_packageDepsOf) members) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u856) -> ((Obj.magic ((v_memberCycleError nConsole) o)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u857) -> ((Obj.magic ((((((((((v_runMemberLayers nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u857) code) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1243 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_workspaceMultiOut = (fun (workspace : Frontend_dPackages_dPkg.t_Workspace) -> (match (workspace).Frontend_dPackages_dPkg.f_Workspace_workspaceRoot with
  | B_dData_dMaybe.C_Maybe_Just (dtb__155) -> (v_isWorkspaceRoot dtb__155)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
))

# 1251 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isSingleLibraryPackage = (fun (dtb_u_u860 : string) (dtb_u_u863 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match dtb_u_u863 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u864, dtb_u_u865) -> (match dtb_u_u865 with
  | B_dData_dList.C_List_Nil -> (Obj.repr ((fun (dtb_u_u870 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u873 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u860) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u864)) dtb_u_u870) in (let dtb_u_u875 = (B_dData_dBool.v_not dtb_u_u873) in dtb_u_u875)))))
  | _ -> (let dtb_u_u878 = false in (Obj.repr ((fun (dtb_u_u879 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u878))))
)
  | _ -> (let dtb_u_u881 = false in (Obj.repr ((fun (dtb_u_u882 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u881))))
))

# 1251 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isSingleLibraryPackage_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u864, dtb_u_u865) -> (match dtb_u_u865 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u873 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u864)) _u_ueffTok) in (let dtb_u_u875 = (B_dData_dBool.v_not dtb_u_u873) in dtb_u_u875))
  | _ -> (let dtb_u_u878 = false in dtb_u_u878)
)
  | _ -> (let dtb_u_u881 = false in dtb_u_u881)
))

# 1258 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_libraryOnlyMessage = (fun (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> "no package to build"
  | B_dData_dList.C_List__x58__x58_ (dtb__160, dtb__161) -> (String.concat "" ["library package "; (Frontend_dPackages_dPkg.v_packageName dtb__160); " has no app/Main.vuna (pack requires an executable package; use build for libraries)"])
  | _ -> failwith "DT: impossible branch"
))

# 1270 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_findPackageByName = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__162, dtb__163) -> (if ((Frontend_dPackages_dPkg.v_packageName dtb__162) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__162)) else ((v_findPackageByName mc0) dtb__163))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1263 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_selectBuildTargets = (fun (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__164) -> (match ((v_findPackageByName dtb__164) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_err ("no such package in workspace: " ^ dtb__164))
  | B_dData_dMaybe.C_Maybe_Just (dtb__165) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb__165, B_dData_dList.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (mc1))
  | _ -> failwith "DT: impossible branch"
))

# 1291 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_wasmBuildScript = (fun (optLevel : int) -> (let assemble = "wasm-tools parse main.wat -o main.wasm\n" in (if (optLevel <= 0) then ("#!/bin/sh\nset -eu\ncd \"$(dirname \"$0\")\"\n" ^ assemble) else (let features = "--enable-gc --enable-bulk-memory --enable-tail-call --enable-reference-types" in (let level = (string_of_int optLevel) in (let optimize = (String.concat "" ["if ! wasm-opt "; features; " -g -O"; level; " main.wasm -o main.wasm.tmp 2>opt.log; then\n  cat opt.log >&2\n  rm -f opt.log main.wasm.tmp\n  exit 1\nfi\nrm -f opt.log\nmv main.wasm.tmp main.wasm\n"]) in (String.concat "" ["#!/bin/sh\nset -eu\ncd \"$(dirname \"$0\")\"\n"; assemble; optimize])))))))

# 1305 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOutDir = (fun (mc0 : bool) (mc1 : string B_dData_dMaybe.t_Maybe) (mc2 : Frontend_dPackages_dPkg.t_Package) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Frontend_dPackages_dPkg.v_packageDir mc2) ^ "/.output")
  | B_dData_dMaybe.C_Maybe_Just (dtb__166) -> (if mc0 then (String.concat "" [dtb__166; "/"; (Frontend_dPackages_dPkg.v_packageName mc2)]) else dtb__166)
  | _ -> failwith "DT: impossible branch"
))

# 1420 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_cleanOutDir = (fun (dtb_u_u903 : string) (dtb_u_u906 : string B_dData_dMaybe.t_Maybe) (dtb_u_u907 : string) -> (match dtb_u_u906 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u908) -> (let dtb_u_u910 = 0 in (Obj.repr ((fun (dtb_u_u911 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u910))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dEffect_dFs.v_fsRemoveTree dtb_u_u903) dtb_u_u907)
  | _ -> failwith "DT: impossible branch"
))

# 1420 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_cleanOutDir_u_udirect = (fun (nFs : string) (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : string) _u_ueffTok -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u908) -> (let dtb_u_u910 = 0 in dtb_u_u910)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((B_dEffect_dFs.v_fsRemoveTree nFs) mc1)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1426 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildLinked = (fun (dtb_u_u912 : string) (dtb_u_u913 : string) (dtb_u_u914 : string) (dtb_u_u915 : string) (dtb_u_u921 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u922 : string) (dtb_u_u923 : string) (dtb_u_u924 : string) (dtb_u_u925 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u930 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u933 = ((((Driver_dCompile.v_ensureDirPath_u_udirect dtb_u_u912) dtb_u_u915) (dtb_u_u923 ^ "/bin")) dtb_u_u930) in (let dtb_u_u941 = (((((Driver_dCompile.v_runBuildScript_u_udirect dtb_u_u915) dtb_u_u923) ("bin/" ^ dtb_u_u924)) dtb_u_u924) dtb_u_u930) in (match dtb_u_u941 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u942) -> ((Obj.magic ((((v_printDiag dtb_u_u912) dtb_u_u913) dtb_u_u925) dtb_u_u942)) dtb_u_u930)
  | Base_dDiag.C_Check_OkC (dtb_u_u943) -> (let dtb_u_u951 = (((((((Driver_dCompile_dMeta.v_writeBuildMeta_u_udirect dtb_u_u912) dtb_u_u914) dtb_u_u923) dtb_u_u921) dtb_u_u922) true) dtb_u_u930) in (let dtb_u_u959 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u913) (String.concat "" ["built "; dtb_u_u923; "/bin/"; dtb_u_u924; "\n"])) dtb_u_u930) in (let dtb_u_u961 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = dtb_u_u925 } in dtb_u_u961)))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1426 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildLinked_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (outDir : string) (name : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u933 = ((((Driver_dCompile.v_ensureDirPath_u_udirect nFs) nProcess) (outDir ^ "/bin")) _u_ueffTok) in (let dtb_u_u941 = (((((Driver_dCompile.v_runBuildScript_u_udirect nProcess) outDir) ("bin/" ^ name)) name) _u_ueffTok) in (match dtb_u_u941 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u942) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u942)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u943) -> (let dtb_u_u951 = (((((((Driver_dCompile_dMeta.v_writeBuildMeta_u_udirect nFs) nEnv) outDir) ctx) entry) true) _u_ueffTok) in (let dtb_u_u959 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["built "; outDir; "/bin/"; name; "\n"])) _u_ueffTok) in (let dtb_u_u961 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = o } in dtb_u_u961)))
  | _ -> failwith "DT: impossible branch"
))))

# 1443 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripDotSlash = (fun (s : string) -> (if ((B_dData_dString.v_startsWith "./") s) then (((B_dData_dString.v_substring (bi_natFromInt 2)) (bi_natFromInt ((String.length s) - 2))) s) else s))

# 1112 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isPackageEntryPath = (fun (dtb_u_u964 : string) (dtb_u_u967 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u968 : string) -> (match (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u967) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u970 = false in (Obj.repr ((fun (dtb_u_u971 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u970))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u972) -> (Obj.repr ((fun (dtb_u_u977 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u980 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u964) dtb_u_u968) dtb_u_u977) in (let dtb_u_u982 = ((v_stripDotSlash dtb_u_u980) = (v_stripDotSlash (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u972))) in dtb_u_u982)))))
  | _ -> failwith "DT: impossible branch"
))

# 1112 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isPackageEntryPath_u_udirect = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u970 = false in dtb_u_u970)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u972) -> (let dtb_u_u980 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) path) _u_ueffTok) in (let dtb_u_u982 = ((v_stripDotSlash dtb_u_u980) = (v_stripDotSlash (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u972))) in dtb_u_u982))
  | _ -> failwith "DT: impossible branch"
))

# 1106 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isModuleFileEntry = (fun (dtb_u_u984 : string) (dtb_u_u985 : string) (dtb_u_u986 : string) (dtb_u_u991 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u992 : string) -> (Obj.repr ((fun (dtb_u_u997 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1000 = ((((v_isPackageEntryPath_u_udirect dtb_u_u985) dtb_u_u991) dtb_u_u992) dtb_u_u997) in (if dtb_u_u1000 then (let dtb_u_u1002 = false in dtb_u_u1002) else ((Obj.magic ((((Driver_dDt.v_dtFileHasModuleHeader dtb_u_u984) dtb_u_u985) dtb_u_u986) dtb_u_u992)) dtb_u_u997)))))))

# 1106 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isModuleFileEntry_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) _u_ueffTok -> (let dtb_u_u1000 = ((((v_isPackageEntryPath_u_udirect nEnv) ctx) path) _u_ueffTok) in (if dtb_u_u1000 then (let dtb_u_u1002 = false in dtb_u_u1002) else ((Obj.magic ((((Driver_dDt.v_dtFileHasModuleHeader nFs) nEnv) nProcess) path)) _u_ueffTok))))

# 1448 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_ownedByFile = (fun (path : string) (d : Base_dDiag.t_Diagnostic) -> ((v_stripDotSlash (Base_dDiag.v_diagFileOf d)) = (v_stripDotSlash path)))

# 1123 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkModuleFileEntry = (fun (dtb_u_u1006 : string) (dtb_u_u1007 : string) (dtb_u_u1008 : string) (dtb_u_u1009 : string) (dtb_u_u1015 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1016 : string) (dtb_u_u1017 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1022 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1025 = ((((((Driver_dDt.v_dtCheckModuleFile_u_udirect dtb_u_u1006) dtb_u_u1008) dtb_u_u1009) dtb_u_u1015) dtb_u_u1016) dtb_u_u1022) in (match dtb_u_u1025 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1026) -> ((Obj.magic ((((v_printDiag dtb_u_u1006) dtb_u_u1007) dtb_u_u1017) dtb_u_u1026)) dtb_u_u1022)
  | Base_dDiag.C_Check_OkC (dtb_u_u1027) -> (let dtb_u_u1028 = ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1016)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1027)) in (let dtb_u_u1029 = (if (if (dtb_u_u1017).f_CliOpts_optShowWarnings then true else (dtb_u_u1017).f_CliOpts_optDenyWarnings) then dtb_u_u1028 else B_dData_dList.C_List_Nil) in (let dtb_u_u1037 = ((((((v_printDiagList_u_udirect dtb_u_u1006) dtb_u_u1007) dtb_u_u1017) "") dtb_u_u1029) dtb_u_u1022) in (let dtb_u_u1039 = { B_dData_dPair.f_Pair_first = (if (if (dtb_u_u1017).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1028) > 0) else false) then 1 else 0); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1037) } in dtb_u_u1039))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1123 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkModuleFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1025 = ((((((Driver_dDt.v_dtCheckModuleFile_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1025 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1026) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1026)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1027) -> (let dtb_u_u1028 = ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1027)) in (let dtb_u_u1029 = (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then dtb_u_u1028 else B_dData_dList.C_List_Nil) in (let dtb_u_u1037 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1029) _u_ueffTok) in (let dtb_u_u1039 = { B_dData_dPair.f_Pair_first = (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1028) > 0) else false) then 1 else 0); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1037) } in dtb_u_u1039))))
  | _ -> failwith "DT: impossible branch"
)))

# 1138 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkEntryFile = (fun (dtb_u_u1041 : string) (dtb_u_u1042 : string) (dtb_u_u1043 : string) (dtb_u_u1044 : string) (dtb_u_u1050 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1051 : string) (dtb_u_u1052 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1057 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1060 = ((((((Driver_dDt.v_dtCheck_u_udirect dtb_u_u1041) dtb_u_u1043) dtb_u_u1044) dtb_u_u1050) dtb_u_u1051) dtb_u_u1057) in (match dtb_u_u1060 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1061) -> (if (dtb_u_u1052).f_CliOpts_optContinueOnError then (let dtb_u_u1069 = ((((((Driver_dDt.v_dtCheckRecovering_u_udirect dtb_u_u1041) dtb_u_u1043) dtb_u_u1044) dtb_u_u1050) dtb_u_u1051) dtb_u_u1057) in (match dtb_u_u1069 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1070) -> (let dtb_u_u1071 = ((v_takeDiags (dtb_u_u1052).f_CliOpts_optMaxErrors) dtb_u_u1070) in (let dtb_u_u1079 = ((((((v_printDiagList_u_udirect dtb_u_u1041) dtb_u_u1042) dtb_u_u1052) "") dtb_u_u1071) dtb_u_u1057) in (if ((B_dData_dList.v_length dtb_u_u1071) = 0) then ((Obj.magic ((((v_printDiag dtb_u_u1041) dtb_u_u1042) (B_dData_dPair.v_secondOf dtb_u_u1079)) dtb_u_u1061)) dtb_u_u1057) else (let dtb_u_u1081 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1079) } in dtb_u_u1081))))
  | Base_dDiag.C_Check_ErrC (dtb_u_u1083) -> ((Obj.magic ((((v_printDiag dtb_u_u1041) dtb_u_u1042) dtb_u_u1052) dtb_u_u1061)) dtb_u_u1057)
  | _ -> failwith "DT: impossible branch"
)) else ((Obj.magic ((((v_printDiag dtb_u_u1041) dtb_u_u1042) dtb_u_u1052) dtb_u_u1061)) dtb_u_u1057))
  | Base_dDiag.C_Check_OkC (dtb_u_u1084) -> (let dtb_u_u1085 = ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1051)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1084)) in (let dtb_u_u1086 = (if (if (dtb_u_u1052).f_CliOpts_optShowWarnings then true else (dtb_u_u1052).f_CliOpts_optDenyWarnings) then dtb_u_u1085 else B_dData_dList.C_List_Nil) in (let dtb_u_u1094 = ((((((v_printDiagList_u_udirect dtb_u_u1041) dtb_u_u1042) dtb_u_u1052) "") dtb_u_u1086) dtb_u_u1057) in (let dtb_u_u1096 = { B_dData_dPair.f_Pair_first = (if (if (dtb_u_u1052).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1085) > 0) else false) then 1 else 0); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1094) } in dtb_u_u1096))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1138 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkEntryFile_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1060 = ((((((Driver_dDt.v_dtCheck_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1060 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1061) -> (if (o).f_CliOpts_optContinueOnError then (let dtb_u_u1069 = ((((((Driver_dDt.v_dtCheckRecovering_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1069 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1070) -> (let dtb_u_u1071 = ((v_takeDiags (o).f_CliOpts_optMaxErrors) dtb_u_u1070) in (let dtb_u_u1079 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1071) _u_ueffTok) in (if ((B_dData_dList.v_length dtb_u_u1071) = 0) then ((Obj.magic ((((v_printDiag nFs) nConsole) (B_dData_dPair.v_secondOf dtb_u_u1079)) dtb_u_u1061)) _u_ueffTok) else (let dtb_u_u1081 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1079) } in dtb_u_u1081))))
  | Base_dDiag.C_Check_ErrC (dtb_u_u1083) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1061)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1061)) _u_ueffTok))
  | Base_dDiag.C_Check_OkC (dtb_u_u1084) -> (let dtb_u_u1085 = ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1084)) in (let dtb_u_u1086 = (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then dtb_u_u1085 else B_dData_dList.C_List_Nil) in (let dtb_u_u1094 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1086) _u_ueffTok) in (let dtb_u_u1096 = { B_dData_dPair.f_Pair_first = (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1085) > 0) else false) then 1 else 0); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1094) } in dtb_u_u1096))))
  | _ -> failwith "DT: impossible branch"
)))

# 1090 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkFileEntry = (fun (dtb_u_u1098 : string) (dtb_u_u1099 : string) (dtb_u_u1100 : string) (dtb_u_u1101 : string) (dtb_u_u1107 : string) (dtb_u_u1108 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1113 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1116 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect dtb_u_u1098) dtb_u_u1100) dtb_u_u1107) dtb_u_u1113) in (match dtb_u_u1116 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1117) -> ((Obj.magic ((((v_printDiag dtb_u_u1098) dtb_u_u1099) dtb_u_u1108) dtb_u_u1117)) dtb_u_u1113)
  | Base_dDiag.C_Check_OkC (dtb_u_u1118) -> (let dtb_u_u1119 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1108).f_CliOpts_optRelease) dtb_u_u1118) in (let dtb_u_u1120 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1119)) dtb_u_u1108) in (let dtb_u_u1128 = ((((((v_isModuleFileEntry_u_udirect dtb_u_u1098) dtb_u_u1100) dtb_u_u1101) dtb_u_u1119) dtb_u_u1107) dtb_u_u1113) in (if dtb_u_u1128 then ((Obj.magic (((((((v_checkModuleFileEntry dtb_u_u1098) dtb_u_u1099) dtb_u_u1100) dtb_u_u1101) dtb_u_u1119) dtb_u_u1107) dtb_u_u1120)) dtb_u_u1113) else ((Obj.magic (((((((v_checkEntryFile dtb_u_u1098) dtb_u_u1099) dtb_u_u1100) dtb_u_u1101) dtb_u_u1119) dtb_u_u1107) dtb_u_u1120)) dtb_u_u1113)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1090 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (path : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1116 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect nFs) nEnv) path) _u_ueffTok) in (match dtb_u_u1116 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1117) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1117)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1118) -> (let dtb_u_u1119 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1118) in (let dtb_u_u1120 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1119)) o) in (let dtb_u_u1128 = ((((((v_isModuleFileEntry_u_udirect nFs) nEnv) nProcess) dtb_u_u1119) path) _u_ueffTok) in (if dtb_u_u1128 then ((Obj.magic (((((((v_checkModuleFileEntry nFs) nConsole) nEnv) nProcess) dtb_u_u1119) path) dtb_u_u1120)) _u_ueffTok) else ((Obj.magic (((((((v_checkEntryFile nFs) nConsole) nEnv) nProcess) dtb_u_u1119) path) dtb_u_u1120)) _u_ueffTok)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1452 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_ownedByPackage = (fun (pkg : Frontend_dPackages_dPkg.t_Package) (d : Base_dDiag.t_Diagnostic) -> (let dir = (v_stripDotSlash (Frontend_dPackages_dPkg.v_packageDir pkg)) in (let file = (v_stripDotSlash (Base_dDiag.v_diagFileOf d)) in (let prefix = (if (if (dir = ".") then true else (dir = "")) then "" else (dir ^ "/")) in (if (if ((B_dData_dString.v_startsWith (prefix ^ "lib/")) file) then true else ((B_dData_dString.v_startsWith (prefix ^ "app/")) file)) then true else ((B_dData_dString.v_startsWith (prefix ^ "test/")) file))))))

# 1463 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishWarnings = (fun (dtb_u_u1134 : string) (dtb_u_u1135 : string) (dtb_u_u1139 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (dtb_u_u1140 : int) (dtb_u_u1141 : t_CliOpts) -> (let dtb_u_u1142 = (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1139) in (let dtb_u_u1143 = (if (if (dtb_u_u1141).f_CliOpts_optShowWarnings then true else (dtb_u_u1141).f_CliOpts_optDenyWarnings) then dtb_u_u1142 else B_dData_dList.C_List_Nil) in (Obj.repr ((fun (dtb_u_u1148 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1151 = ((((((v_printDiagList_u_udirect dtb_u_u1134) dtb_u_u1135) dtb_u_u1141) "") dtb_u_u1143) dtb_u_u1148) in (let dtb_u_u1153 = { B_dData_dPair.f_Pair_first = (if (if (dtb_u_u1141).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1142) > 0) else false) then 1 else dtb_u_u1140); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1151) } in dtb_u_u1153))))))))

# 1463 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishWarnings_u_udirect = (fun (nFs : string) (nConsole : string) (warns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (code : int) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1142 = (Base_dDiagnostics_dSink.v_dedupeWarnings warns) in (let dtb_u_u1143 = (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then dtb_u_u1142 else B_dData_dList.C_List_Nil) in (let dtb_u_u1151 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1143) _u_ueffTok) in (let dtb_u_u1153 = { B_dData_dPair.f_Pair_first = (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1142) > 0) else false) then 1 else code); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1151) } in dtb_u_u1153)))))

# 1474 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishWarningsDir = (fun (dtb_u_u1155 : string) (dtb_u_u1156 : string) (dtb_u_u1157 : string) (dtb_u_u1162 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (dtb_u_u1163 : t_CliOpts) (dtb_u_u1164 : string) (dtb_u_u1165 : int) -> (let dtb_u_u1166 = (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1162) in (let dtb_u_u1167 = (if (if (dtb_u_u1163).f_CliOpts_optShowWarnings then true else (dtb_u_u1163).f_CliOpts_optDenyWarnings) then dtb_u_u1166 else B_dData_dList.C_List_Nil) in (Obj.repr ((fun (dtb_u_u1172 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1175 = ((((((v_printDiagList_u_udirect dtb_u_u1155) dtb_u_u1156) dtb_u_u1163) "") dtb_u_u1167) dtb_u_u1172) in (if (if (dtb_u_u1163).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1166) > 0) else false) then (let dtb_u_u1183 = (((B_dEffect_dFs.v_fsRemoveTree_u_udirect dtb_u_u1155) dtb_u_u1164) dtb_u_u1172) in (let dtb_u_u1185 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1175) } in dtb_u_u1185)) else (let dtb_u_u1188 = { B_dData_dPair.f_Pair_first = dtb_u_u1165; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1175) } in dtb_u_u1188)))))))))

# 1474 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishWarningsDir_u_udirect = (fun (nFs : string) (nConsole : string) (nProcess : string) (warns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (o : t_CliOpts) (dir : string) (code : int) _u_ueffTok -> (let dtb_u_u1166 = (Base_dDiagnostics_dSink.v_dedupeWarnings warns) in (let dtb_u_u1167 = (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then dtb_u_u1166 else B_dData_dList.C_List_Nil) in (let dtb_u_u1175 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1167) _u_ueffTok) in (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1166) > 0) else false) then (let dtb_u_u1183 = (((B_dEffect_dFs.v_fsRemoveTree_u_udirect nFs) dir) _u_ueffTok) in (let dtb_u_u1185 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1175) } in dtb_u_u1185)) else (let dtb_u_u1188 = { B_dData_dPair.f_Pair_first = code; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1175) } in dtb_u_u1188))))))

# 849 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileFileEntry = (fun (dtb_u_u1190 : string) (dtb_u_u1191 : string) (dtb_u_u1192 : string) (dtb_u_u1193 : string) (dtb_u_u1194 : string) (dtb_u_u1201 : bool) (dtb_u_u1202 : string) (dtb_u_u1203 : string) (dtb_u_u1204 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1209 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1212 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect dtb_u_u1190) dtb_u_u1193) dtb_u_u1202) dtb_u_u1209) in (match dtb_u_u1212 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1213) -> ((Obj.magic ((((v_printDiag dtb_u_u1190) dtb_u_u1191) dtb_u_u1204) dtb_u_u1213)) dtb_u_u1209)
  | Base_dDiag.C_Check_OkC (dtb_u_u1214) -> (let dtb_u_u1215 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1204).f_CliOpts_optRelease) dtb_u_u1214) in (let dtb_u_u1216 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1215)) dtb_u_u1204) in (let dtb_u_u1224 = (((((((((((v_compileToTarget_u_udirect dtb_u_u1190) dtb_u_u1191) dtb_u_u1192) dtb_u_u1193) dtb_u_u1194) dtb_u_u1215) dtb_u_u1202) dtb_u_u1201) dtb_u_u1203) (dtb_u_u1204).f_CliOpts_optTarget) dtb_u_u1209) in (match dtb_u_u1224 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1225) -> ((Obj.magic ((((v_printDiag dtb_u_u1190) dtb_u_u1191) dtb_u_u1216) dtb_u_u1225)) dtb_u_u1209)
  | Base_dDiag.C_Check_OkC (dtb_u_u1226) -> ((Obj.magic (((((((v_finishWarningsDir dtb_u_u1190) dtb_u_u1191) dtb_u_u1194) (B_dData_dPair.v_secondOf dtb_u_u1226)) dtb_u_u1216) dtb_u_u1203) 0)) dtb_u_u1209)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))))

# 849 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (entry : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1212 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect nFs) nEnv) entry) _u_ueffTok) in (match dtb_u_u1212 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1213) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1213)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1214) -> (let dtb_u_u1215 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1214) in (let dtb_u_u1216 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1215)) o) in (let dtb_u_u1224 = (((((((((((v_compileToTarget_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1215) entry) printResult) outDir) (o).f_CliOpts_optTarget) _u_ueffTok) in (match dtb_u_u1224 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1225) -> ((Obj.magic ((((v_printDiag nFs) nConsole) dtb_u_u1216) dtb_u_u1225)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1226) -> ((Obj.magic (((((((v_finishWarningsDir nFs) nConsole) nProcess) (B_dData_dPair.v_secondOf dtb_u_u1226)) dtb_u_u1216) outDir) 0)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 865 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compilePkgDir = (fun (dtb_u_u1227 : string) (dtb_u_u1228 : string) (dtb_u_u1229 : string) (dtb_u_u1230 : string) (dtb_u_u1231 : string) (dtb_u_u1238 : bool) (dtb_u_u1239 : string) (dtb_u_u1240 : string) (dtb_u_u1241 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1246 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1249 = (((((v_executablePackage_u_udirect dtb_u_u1227) dtb_u_u1230) "compile") dtb_u_u1239) dtb_u_u1246) in (match dtb_u_u1249 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1250) -> ((Obj.magic ((((v_printDiag dtb_u_u1227) dtb_u_u1228) dtb_u_u1241) dtb_u_u1250)) dtb_u_u1246)
  | Base_dDiag.C_Check_OkC (dtb_u_u1251) -> (let dtb_u_u1252 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1251))) dtb_u_u1241) in (let dtb_u_u1260 = (((((((((((v_compileToTarget_u_udirect dtb_u_u1227) dtb_u_u1228) dtb_u_u1229) dtb_u_u1230) dtb_u_u1231) ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1241).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1251))) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1251)) dtb_u_u1238) dtb_u_u1240) (dtb_u_u1241).f_CliOpts_optTarget) dtb_u_u1246) in (match dtb_u_u1260 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1261) -> ((Obj.magic ((((v_printDiag dtb_u_u1227) dtb_u_u1228) dtb_u_u1252) dtb_u_u1261)) dtb_u_u1246)
  | Base_dDiag.C_Check_OkC (dtb_u_u1262) -> ((Obj.magic (((((((v_finishWarningsDir dtb_u_u1227) dtb_u_u1228) dtb_u_u1231) (B_dData_dPair.v_secondOf dtb_u_u1262)) dtb_u_u1252) dtb_u_u1240) 0)) dtb_u_u1246)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))

# 865 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compilePkgDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (dir : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1249 = (((((v_executablePackage_u_udirect nFs) nEnv) "compile") dir) _u_ueffTok) in (match dtb_u_u1249 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1250) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1250)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1251) -> (let dtb_u_u1252 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1251))) o) in (let dtb_u_u1260 = (((((((((((v_compileToTarget_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1251))) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1251)) printResult) outDir) (o).f_CliOpts_optTarget) _u_ueffTok) in (match dtb_u_u1260 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1261) -> ((Obj.magic ((((v_printDiag nFs) nConsole) dtb_u_u1252) dtb_u_u1261)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1262) -> ((Obj.magic (((((((v_finishWarningsDir nFs) nConsole) nProcess) (B_dData_dPair.v_secondOf dtb_u_u1262)) dtb_u_u1252) outDir) 0)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 824 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileRun = (fun (dtb_u_u1263 : string) (dtb_u_u1264 : string) (dtb_u_u1265 : string) (dtb_u_u1266 : string) (dtb_u_u1267 : string) (dtb_u_u1274 : bool) (dtb_u_u1275 : string) (dtb_u_u1276 : string) (dtb_u_u1277 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1282 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1285 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1263) dtb_u_u1275) dtb_u_u1282) in (if dtb_u_u1285 then (let dtb_u_u1293 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u1263) dtb_u_u1275) dtb_u_u1282) in (if dtb_u_u1293 then ((Obj.magic (((((((((v_compilePkgDir dtb_u_u1263) dtb_u_u1264) dtb_u_u1265) dtb_u_u1266) dtb_u_u1267) dtb_u_u1274) dtb_u_u1275) dtb_u_u1276) dtb_u_u1277)) dtb_u_u1282) else ((Obj.magic (((((((((v_compileFileEntry dtb_u_u1263) dtb_u_u1264) dtb_u_u1265) dtb_u_u1266) dtb_u_u1267) dtb_u_u1274) dtb_u_u1275) dtb_u_u1276) dtb_u_u1277)) dtb_u_u1282))) else ((Obj.magic ((v_withOpts dtb_u_u1277) ((v_dtPathErr dtb_u_u1264) dtb_u_u1275))) dtb_u_u1282)))))))

# 824 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileRun_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (entry : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1285 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1285 then (let dtb_u_u1293 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1293 then ((Obj.magic (((((((((v_compilePkgDir nFs) nConsole) nClock) nEnv) nProcess) printResult) entry) outDir) o)) _u_ueffTok) else ((Obj.magic (((((((((v_compileFileEntry nFs) nConsole) nClock) nEnv) nProcess) printResult) entry) outDir) o)) _u_ueffTok))) else ((Obj.magic ((v_withOpts o) ((v_dtPathErr nConsole) entry))) _u_ueffTok))))

# 817 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileFinish = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : t_CliOpts) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__233) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts mc4) ((v_usageErr nConsole) mc0))
  | B_dData_dMaybe.C_Maybe_Just (dtb__234) -> (((((((((v_compileRun nFs) nConsole) nClock) nEnv) nProcess) mc1) dtb__233) dtb__234) mc4)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts mc4) ((v_usageErr nConsole) mc0))
  | _ -> failwith "DT: impossible branch"
))

# 817 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileFinish_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : t_CliOpts) _u_ueffTok -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1310) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((v_withOpts mc4) ((v_usageErr nConsole) mc0))) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1311) -> ((Obj.magic (((((((((v_compileRun nFs) nConsole) nClock) nEnv) nProcess) mc1) dtb_u_u1310) dtb_u_u1311) mc4)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((v_withOpts mc4) ((v_usageErr nConsole) mc0))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 791 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_compileParse = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (printResult : bool) (entry : string B_dData_dMaybe.t_Maybe) (outDir : string B_dData_dMaybe.t_Maybe) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> (let nd_uscrut17 = args in (match nd_uscrut17 with
  | B_dData_dList.C_List__x58__x58_ (dtb__235, dtb__236) -> (if (dtb__235 = "--no-print") then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) false) entry) outDir) dtb__236) o) else (if (dtb__235 = "--release") then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb__236) (v_markRelease o)) else (if (dtb__235 = "--target") then (match dtb__236 with
  | B_dData_dList.C_List__x58__x58_ (dtb__237, dtb__238) -> (if (v_isKnownTarget dtb__237) then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb__238) ((v_markTarget dtb__237) o)) else ((v_withOpts o) ((v_usageErr nConsole) prog)))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb__235) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__235)) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb__235))) outDir) dtb__236) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__239) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb__235))) dtb__236) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__240) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
) else (if ((B_dData_dString.v_startsWith "-") dtb__235) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__235)) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb__235))) outDir) dtb__236) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__241) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb__235))) dtb__236) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__242) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> ((((((((((v_compileFinish nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) o)
  | _ -> failwith "DT: impossible branch"
)))
# 791 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_compileParse_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (printResult : bool) (entry : string B_dData_dMaybe.t_Maybe) (outDir : string B_dData_dMaybe.t_Maybe) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1329 = args in (match dtb_u_u1329 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1330, dtb_u_u1331) -> (if (dtb_u_u1330 = "--no-print") then ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) false) entry) outDir) dtb_u_u1331) o)) _u_ueffTok) else (if (dtb_u_u1330 = "--release") then ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1331) (v_markRelease o))) _u_ueffTok) else (if (dtb_u_u1330 = "--target") then (match dtb_u_u1331 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1332, dtb_u_u1333) -> (if (v_isKnownTarget dtb_u_u1332) then ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1333) ((v_markTarget dtb_u_u1332) o))) _u_ueffTok) else ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u1330) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u1330))) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1330))) outDir) dtb_u_u1331) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1334) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1330))) dtb_u_u1331) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1335) -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u1330) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u1330))) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1330))) outDir) dtb_u_u1331) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1336) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1330))) dtb_u_u1331) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1337) -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((((((((((v_compileFinish nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 788 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) true) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o))

# 788 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) true) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o)) _u_ueffTok))

# 1311 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildBackendOne = (fun (dtb_u_u1352 : string) (dtb_u_u1353 : string) (dtb_u_u1354 : string) (dtb_u_u1355 : string) (dtb_u_u1361 : string) (dtb_u_u1362 : bool) (dtb_u_u1363 : bool) (dtb_u_u1364 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1365 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1366 : t_CliOpts) -> (let dtb_u_u1367 = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1365) in (let dtb_u_u1368 = (dtb_u_u1361 = "native") in (let dtb_u_u1369 = (((v_buildOutDir dtb_u_u1363) dtb_u_u1364) dtb_u_u1365) in (let dtb_u_u1370 = (dtb_u_u1369 ^ "/build.sh") in (let dtb_u_u1371 = (if dtb_u_u1368 then dtb_u_u1370 else (dtb_u_u1369 ^ "/main.wat")) in (let dtb_u_u1372 = (if dtb_u_u1368 then (String.concat "" [dtb_u_u1369; "/bin/"; dtb_u_u1367]) else (dtb_u_u1369 ^ "/main.wasm")) in (Obj.repr ((fun (dtb_u_u1377 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1380 = (((((((((Driver_dTarget.v_compileBackend_u_udirect dtb_u_u1352) dtb_u_u1354) dtb_u_u1355) ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1366).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1365))) dtb_u_u1361) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1365)) true) dtb_u_u1369) dtb_u_u1377) in (match dtb_u_u1380 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1381) -> ((Obj.magic ((((v_printDiag dtb_u_u1352) dtb_u_u1353) dtb_u_u1366) dtb_u_u1381)) dtb_u_u1377)
  | Base_dDiag.C_Check_OkC (dtb_u_u1382) -> (let dtb_u_u1383 = (B_dData_dPair.v_firstOf dtb_u_u1382) in (let dtb_u_u1384 = (if dtb_u_u1368 then ((Driver_dTargetBuild.v_nativeBuildScript dtb_u_u1367) dtb_u_u1383) else (v_wasmBuildScript (dtb_u_u1366).f_CliOpts_optWasmOpt)) in (let dtb_u_u1392 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u1352) dtb_u_u1370) dtb_u_u1384) dtb_u_u1377) in (let dtb_u_u1398 = Obj.obj ((if dtb_u_u1362 then (Obj.repr ((fun (dtb_u_u1404 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1407 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1353) (String.concat "" ["wrote "; dtb_u_u1371; "\n"])) dtb_u_u1404) in (let dtb_u_u1409 = 0 in dtb_u_u1409))))) else (Obj.repr ((fun (dtb_u_u1415 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1416 = Obj.obj ((if dtb_u_u1368 then (((Driver_dCompile.v_ensureDirPath dtb_u_u1352) dtb_u_u1355) (dtb_u_u1369 ^ "/bin")) else (let dtb_u_u1419 = 0 in (Obj.repr ((fun (dtb_u_u1420 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1419)))))) in (let dtb_u_u1421 = (dtb_u_u1416 dtb_u_u1415) in (let dtb_u_u1429 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect dtb_u_u1355) dtb_u_u1369) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", B_dData_dList.C_List_Nil))))) dtb_u_u1415) in (if (dtb_u_u1429 = 0) then (let dtb_u_u1437 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1353) (String.concat "" ["wrote "; dtb_u_u1372; "\n"])) dtb_u_u1415) in (let dtb_u_u1439 = 0 in dtb_u_u1439)) else (let dtb_u_u1448 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1353) (if dtb_u_u1368 then (String.concat "" ["native link failed: cc exited "; (string_of_int dtb_u_u1429); "\n"]) else (String.concat "" ["wasm assembly failed: build.sh exited "; (string_of_int dtb_u_u1429); "\n"]))) dtb_u_u1415) in (let dtb_u_u1450 = 1 in dtb_u_u1450))))))))))) in (let dtb_u_u1452 = (dtb_u_u1398 dtb_u_u1377) in (if (dtb_u_u1452 = 0) then ((Obj.magic (((((((v_finishWarningsDir dtb_u_u1352) dtb_u_u1353) dtb_u_u1355) (B_dData_dPair.v_secondOf dtb_u_u1382)) dtb_u_u1366) dtb_u_u1369) 0)) dtb_u_u1377) else (let dtb_u_u1454 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = dtb_u_u1366 } in dtb_u_u1454)))))))
  | _ -> failwith "DT: impossible branch"
))))))))))))

# 1311 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildBackendOne_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (target : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1367 = (Frontend_dPackages_dPkg.v_packageName pkg) in (let dtb_u_u1368 = (target = "native") in (let dtb_u_u1369 = (((v_buildOutDir multiOut) outM) pkg) in (let dtb_u_u1370 = (dtb_u_u1369 ^ "/build.sh") in (let dtb_u_u1371 = (if dtb_u_u1368 then dtb_u_u1370 else (dtb_u_u1369 ^ "/main.wat")) in (let dtb_u_u1372 = (if dtb_u_u1368 then (String.concat "" [dtb_u_u1369; "/bin/"; dtb_u_u1367]) else (dtb_u_u1369 ^ "/main.wasm")) in (let dtb_u_u1380 = (((((((((Driver_dTarget.v_compileBackend_u_udirect nFs) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext pkg))) target) (Frontend_dPackages_dPkg.v_packageEntry pkg)) true) dtb_u_u1369) _u_ueffTok) in (match dtb_u_u1380 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1381) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1381)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1382) -> (let dtb_u_u1383 = (B_dData_dPair.v_firstOf dtb_u_u1382) in (let dtb_u_u1384 = (if dtb_u_u1368 then ((Driver_dTargetBuild.v_nativeBuildScript dtb_u_u1367) dtb_u_u1383) else (v_wasmBuildScript (o).f_CliOpts_optWasmOpt)) in (let dtb_u_u1392 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) dtb_u_u1370) dtb_u_u1384) _u_ueffTok) in (let dtb_u_u1398 = Obj.obj ((if noCompile then (Obj.repr ((fun (dtb_u_u1404 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1407 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["wrote "; dtb_u_u1371; "\n"])) dtb_u_u1404) in (let dtb_u_u1409 = 0 in dtb_u_u1409))))) else (Obj.repr ((fun (dtb_u_u1415 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1416 = Obj.obj ((if dtb_u_u1368 then (((Driver_dCompile.v_ensureDirPath nFs) nProcess) (dtb_u_u1369 ^ "/bin")) else (let dtb_u_u1419 = 0 in (Obj.repr ((fun (dtb_u_u1420 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1419)))))) in (let dtb_u_u1421 = (dtb_u_u1416 dtb_u_u1415) in (let dtb_u_u1429 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect nProcess) dtb_u_u1369) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", B_dData_dList.C_List_Nil))))) dtb_u_u1415) in (if (dtb_u_u1429 = 0) then (let dtb_u_u1437 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["wrote "; dtb_u_u1372; "\n"])) dtb_u_u1415) in (let dtb_u_u1439 = 0 in dtb_u_u1439)) else (let dtb_u_u1448 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (if dtb_u_u1368 then (String.concat "" ["native link failed: cc exited "; (string_of_int dtb_u_u1429); "\n"]) else (String.concat "" ["wasm assembly failed: build.sh exited "; (string_of_int dtb_u_u1429); "\n"]))) dtb_u_u1415) in (let dtb_u_u1450 = 1 in dtb_u_u1450))))))))))) in (let dtb_u_u1452 = (dtb_u_u1398 _u_ueffTok) in (if (dtb_u_u1452 = 0) then ((Obj.magic (((((((v_finishWarningsDir nFs) nConsole) nProcess) (B_dData_dPair.v_secondOf dtb_u_u1382)) o) dtb_u_u1369) 0)) _u_ueffTok) else (let dtb_u_u1454 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = o } in dtb_u_u1454)))))))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1356 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOcamlOne = (fun (dtb_u_u1456 : string) (dtb_u_u1457 : string) (dtb_u_u1458 : string) (dtb_u_u1459 : string) (dtb_u_u1460 : string) (dtb_u_u1461 : string) (dtb_u_u1462 : string) (dtb_u_u1471 : bool) (dtb_u_u1472 : bool) (dtb_u_u1473 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1474 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1475 : t_CliOpts) -> (let dtb_u_u1476 = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1474) in (let dtb_u_u1477 = (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1474) in (Obj.repr ((fun (dtb_u_u1482 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1485 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1456) dtb_u_u1477) dtb_u_u1482) in (if dtb_u_u1485 then (let dtb_u_u1486 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1475).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1474)) in (let dtb_u_u1487 = (((v_buildOutDir dtb_u_u1472) dtb_u_u1473) dtb_u_u1474) in (if dtb_u_u1471 then (let dtb_u_u1495 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u1456) dtb_u_u1457) dtb_u_u1458) dtb_u_u1459) dtb_u_u1460) dtb_u_u1486) dtb_u_u1477) true) dtb_u_u1487) dtb_u_u1482) in (match dtb_u_u1495 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1496) -> ((Obj.magic ((((v_printDiag dtb_u_u1456) dtb_u_u1457) dtb_u_u1475) dtb_u_u1496)) dtb_u_u1482)
  | Base_dDiag.C_Check_OkC (dtb_u_u1497) -> ((Obj.magic (((((((v_finishWarningsDir dtb_u_u1456) dtb_u_u1457) dtb_u_u1460) (B_dData_dPair.v_secondOf dtb_u_u1497)) dtb_u_u1475) dtb_u_u1487) 0)) dtb_u_u1482)
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u1498 = (String.concat "" [dtb_u_u1487; "/bin/"; dtb_u_u1476]) in (let dtb_u_u1506 = (((((((Driver_dCompile_dMeta.v_metaUpToDate_u_udirect dtb_u_u1456) dtb_u_u1459) dtb_u_u1487) dtb_u_u1486) dtb_u_u1477) dtb_u_u1498) dtb_u_u1482) in (if dtb_u_u1506 then (let dtb_u_u1514 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1457) (String.concat "" ["up to date: "; dtb_u_u1498; "\n"])) dtb_u_u1482) in (let dtb_u_u1516 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = dtb_u_u1475 } in dtb_u_u1516)) else (let dtb_u_u1525 = ((((v_cleanOutDir_u_udirect dtb_u_u1456) dtb_u_u1473) dtb_u_u1487) dtb_u_u1482) in (let dtb_u_u1533 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u1456) dtb_u_u1457) dtb_u_u1458) dtb_u_u1459) dtb_u_u1460) dtb_u_u1486) dtb_u_u1477) true) dtb_u_u1487) dtb_u_u1482) in (match dtb_u_u1533 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1534) -> ((Obj.magic ((((v_printDiag dtb_u_u1456) dtb_u_u1457) dtb_u_u1475) dtb_u_u1534)) dtb_u_u1482)
  | Base_dDiag.C_Check_OkC (dtb_u_u1535) -> (let dtb_u_u1543 = ((((((((((v_buildLinked_u_udirect dtb_u_u1456) dtb_u_u1457) dtb_u_u1459) dtb_u_u1460) dtb_u_u1486) dtb_u_u1477) dtb_u_u1487) dtb_u_u1476) dtb_u_u1475) dtb_u_u1482) in (if ((B_dData_dPair.v_firstOf dtb_u_u1543) = 0) then ((Obj.magic (((((((v_finishWarningsDir dtb_u_u1456) dtb_u_u1457) dtb_u_u1460) (B_dData_dPair.v_secondOf dtb_u_u1535)) (B_dData_dPair.v_secondOf dtb_u_u1543)) dtb_u_u1487) 0)) dtb_u_u1482) else (let dtb_u_u1545 = dtb_u_u1543 in dtb_u_u1545)))
  | _ -> failwith "DT: impossible branch"
))))))))) else (let dtb_u_u1554 = ((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u1456) dtb_u_u1458) dtb_u_u1459) dtb_u_u1460) (dtb_u_u1475).f_CliOpts_optRelease) false) dtb_u_u1474) dtb_u_u1482) in (match dtb_u_u1554 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1555) -> ((Obj.magic ((((v_printDiag dtb_u_u1456) dtb_u_u1457) dtb_u_u1475) dtb_u_u1555)) dtb_u_u1482)
  | Base_dDiag.C_Check_OkC (dtb_u_u1556) -> (let dtb_u_u1564 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1457) (String.concat "" ["skipped (library): "; dtb_u_u1476; "\n"])) dtb_u_u1482) in (let dtb_u_u1566 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = dtb_u_u1475 } in dtb_u_u1566))
  | _ -> failwith "DT: impossible branch"
))))))))))

# 1356 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOcamlOne_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1476 = (Frontend_dPackages_dPkg.v_packageName pkg) in (let dtb_u_u1477 = (Frontend_dPackages_dPkg.v_packageEntry pkg) in (let dtb_u_u1485 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u1477) _u_ueffTok) in (if dtb_u_u1485 then (let dtb_u_u1486 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext pkg)) in (let dtb_u_u1487 = (((v_buildOutDir multiOut) outM) pkg) in (if noCompile then (let dtb_u_u1495 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1486) dtb_u_u1477) true) dtb_u_u1487) _u_ueffTok) in (match dtb_u_u1495 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1496) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1496)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1497) -> ((Obj.magic (((((((v_finishWarningsDir nFs) nConsole) nProcess) (B_dData_dPair.v_secondOf dtb_u_u1497)) o) dtb_u_u1487) 0)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u1498 = (String.concat "" [dtb_u_u1487; "/bin/"; dtb_u_u1476]) in (let dtb_u_u1506 = (((((((Driver_dCompile_dMeta.v_metaUpToDate_u_udirect nFs) nEnv) dtb_u_u1487) dtb_u_u1486) dtb_u_u1477) dtb_u_u1498) _u_ueffTok) in (if dtb_u_u1506 then (let dtb_u_u1514 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["up to date: "; dtb_u_u1498; "\n"])) _u_ueffTok) in (let dtb_u_u1516 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = o } in dtb_u_u1516)) else (let dtb_u_u1525 = ((((v_cleanOutDir_u_udirect nFs) outM) dtb_u_u1487) _u_ueffTok) in (let dtb_u_u1533 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1486) dtb_u_u1477) true) dtb_u_u1487) _u_ueffTok) in (match dtb_u_u1533 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1534) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1534)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1535) -> (let dtb_u_u1543 = ((((((((((v_buildLinked_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u1486) dtb_u_u1477) dtb_u_u1487) dtb_u_u1476) o) _u_ueffTok) in (if ((B_dData_dPair.v_firstOf dtb_u_u1543) = 0) then ((Obj.magic (((((((v_finishWarningsDir nFs) nConsole) nProcess) (B_dData_dPair.v_secondOf dtb_u_u1535)) (B_dData_dPair.v_secondOf dtb_u_u1543)) dtb_u_u1487) 0)) _u_ueffTok) else (let dtb_u_u1545 = dtb_u_u1543 in dtb_u_u1545)))
  | _ -> failwith "DT: impossible branch"
))))))))) else (let dtb_u_u1554 = ((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) false) pkg) _u_ueffTok) in (match dtb_u_u1554 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1555) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1555)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1556) -> (let dtb_u_u1564 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["skipped (library): "; dtb_u_u1476; "\n"])) _u_ueffTok) in (let dtb_u_u1566 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = o } in dtb_u_u1566))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1412 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOneGo = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) -> (if ((o).f_CliOpts_optTarget = "wasm") then ((((((((((v_buildBackendOne nFs) nConsole) nEnv) nProcess) "wasm") noCompile) multiOut) outM) pkg) o) else (if ((o).f_CliOpts_optTarget = "native") then ((((((((((v_buildBackendOne nFs) nConsole) nEnv) nProcess) "native") noCompile) multiOut) outM) pkg) o) else ((((((((((((v_buildOcamlOne nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) multiOut) outM) pkg) o))))

# 1412 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOneGo_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (if ((o).f_CliOpts_optTarget = "wasm") then ((Obj.magic ((((((((((v_buildBackendOne nFs) nConsole) nEnv) nProcess) "wasm") noCompile) multiOut) outM) pkg) o)) _u_ueffTok) else (if ((o).f_CliOpts_optTarget = "native") then ((Obj.magic ((((((((((v_buildBackendOne nFs) nConsole) nEnv) nProcess) "native") noCompile) multiOut) outM) pkg) o)) _u_ueffTok) else ((Obj.magic ((((((((((((v_buildOcamlOne nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) multiOut) outM) pkg) o)) _u_ueffTok))))

# 1403 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOne = (fun (dtb_u_u1588 : string) (dtb_u_u1589 : string) (dtb_u_u1590 : string) (dtb_u_u1591 : string) (dtb_u_u1592 : string) (dtb_u_u1593 : string) (dtb_u_u1594 : string) (dtb_u_u1603 : bool) (dtb_u_u1604 : bool) (dtb_u_u1605 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1606 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1607 : t_CliOpts) -> (if (dtb_u_u1607).f_CliOpts_optExplain then (Obj.repr ((fun (dtb_u_u1612 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1613 = Obj.obj ((if (v_isMachineFormat (dtb_u_u1607).f_CliOpts_optDiagFormat) then (let dtb_u_u1616 = 0 in (Obj.repr ((fun (dtb_u_u1617 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1616)))) else ((((((v_printExplainEff dtb_u_u1588) dtb_u_u1589) dtb_u_u1590) dtb_u_u1591) dtb_u_u1592) dtb_u_u1606))) in (let dtb_u_u1618 = (dtb_u_u1613 dtb_u_u1612) in ((Obj.magic ((((((((((((v_buildOneGo dtb_u_u1588) dtb_u_u1589) dtb_u_u1590) dtb_u_u1591) dtb_u_u1592) dtb_u_u1593) dtb_u_u1594) dtb_u_u1603) dtb_u_u1604) dtb_u_u1605) dtb_u_u1606) dtb_u_u1607)) dtb_u_u1612)))))) else ((((((((((((v_buildOneGo dtb_u_u1588) dtb_u_u1589) dtb_u_u1590) dtb_u_u1591) dtb_u_u1592) dtb_u_u1593) dtb_u_u1594) dtb_u_u1603) dtb_u_u1604) dtb_u_u1605) dtb_u_u1606) dtb_u_u1607)))

# 1403 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOne_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optExplain then (let dtb_u_u1613 = Obj.obj ((if (v_isMachineFormat (o).f_CliOpts_optDiagFormat) then (let dtb_u_u1616 = 0 in (Obj.repr ((fun (dtb_u_u1617 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1616)))) else ((((((v_printExplainEff nFs) nConsole) nClock) nEnv) nProcess) pkg))) in (let dtb_u_u1618 = (dtb_u_u1613 _u_ueffTok) in ((Obj.magic ((((((((((((v_buildOneGo nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) multiOut) outM) pkg) o)) _u_ueffTok))) else ((Obj.magic ((((((((((((v_buildOneGo nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) multiOut) outM) pkg) o)) _u_ueffTok)))

# 1276 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_buildTargets = (fun (dtb_u_u1619 : string) (dtb_u_u1620 : string) (dtb_u_u1621 : string) (dtb_u_u1622 : string) (dtb_u_u1623 : string) (dtb_u_u1624 : string) (dtb_u_u1625 : string) (dtb_u_u1634 : bool) (dtb_u_u1635 : bool) (dtb_u_u1636 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1637 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u1638 : int) (dtb_u_u1639 : t_CliOpts) -> (match dtb_u_u1637 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1640, dtb_u_u1641) -> (Obj.repr ((fun (dtb_u_u1646 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1649 = (((((((((((((v_buildOne_u_udirect dtb_u_u1619) dtb_u_u1620) dtb_u_u1621) dtb_u_u1622) dtb_u_u1623) dtb_u_u1624) dtb_u_u1625) dtb_u_u1634) dtb_u_u1635) dtb_u_u1636) dtb_u_u1640) dtb_u_u1639) dtb_u_u1646) in (let dtb_u_u1650 = (if ((B_dData_dPair.v_firstOf dtb_u_u1649) > dtb_u_u1638) then (B_dData_dPair.v_firstOf dtb_u_u1649) else dtb_u_u1638) in ((Obj.magic (((((((((((((v_buildTargets dtb_u_u1619) dtb_u_u1620) dtb_u_u1621) dtb_u_u1622) dtb_u_u1623) dtb_u_u1624) dtb_u_u1625) dtb_u_u1634) dtb_u_u1635) dtb_u_u1636) dtb_u_u1641) dtb_u_u1650) (B_dData_dPair.v_secondOf dtb_u_u1649))) dtb_u_u1646))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1652 = { B_dData_dPair.f_Pair_first = dtb_u_u1638; B_dData_dPair.f_Pair_second = dtb_u_u1639 } in (Obj.repr ((fun (dtb_u_u1653 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1652))))
  | _ -> failwith "DT: impossible branch"
))
# 1276 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_buildTargets_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : bool) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc4 : int) (mc5 : t_CliOpts) _u_ueffTok -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1640, dtb_u_u1641) -> (let dtb_u_u1649 = (((((((((((((v_buildOne_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) mc1) mc2) dtb_u_u1640) mc5) _u_ueffTok) in (let dtb_u_u1650 = (if ((B_dData_dPair.v_firstOf dtb_u_u1649) > mc4) then (B_dData_dPair.v_firstOf dtb_u_u1649) else mc4) in ((Obj.magic (((((((((((((v_buildTargets nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) mc1) mc2) dtb_u_u1641) dtb_u_u1650) (B_dData_dPair.v_secondOf dtb_u_u1649))) _u_ueffTok)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1652 = { B_dData_dPair.f_Pair_first = mc4; B_dData_dPair.f_Pair_second = mc5 } in dtb_u_u1652)
  | _ -> failwith "DT: impossible branch"
))

# 1226 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildRun = (fun (dtb_u_u1654 : string) (dtb_u_u1655 : string) (dtb_u_u1656 : string) (dtb_u_u1657 : string) (dtb_u_u1658 : string) (dtb_u_u1659 : string) (dtb_u_u1660 : string) (dtb_u_u1669 : bool) (dtb_u_u1670 : string) (dtb_u_u1671 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1672 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1673 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1678 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1681 = ((((Frontend_dPackages_dPkg.v_loadWorkspace_u_udirect dtb_u_u1654) dtb_u_u1657) dtb_u_u1670) dtb_u_u1678) in (match dtb_u_u1681 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1682) -> ((Obj.magic ((((v_printDiag dtb_u_u1654) dtb_u_u1655) dtb_u_u1673) dtb_u_u1682)) dtb_u_u1678)
  | Base_dDiag.C_Check_OkC (dtb_u_u1683) -> (let dtb_u_u1691 = (((v_isSingleLibraryPackage_u_udirect dtb_u_u1654) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u1683)) dtb_u_u1678) in (if dtb_u_u1691 then ((Obj.magic ((v_withOpts dtb_u_u1673) ((v_printErr dtb_u_u1655) (v_libraryOnlyMessage (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u1683))))) dtb_u_u1678) else (match ((v_selectBuildTargets dtb_u_u1672) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u1683)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1692) -> ((Obj.magic ((((v_printDiag dtb_u_u1654) dtb_u_u1655) dtb_u_u1673) dtb_u_u1692)) dtb_u_u1678)
  | Base_dDiag.C_Check_OkC (dtb_u_u1693) -> ((Obj.magic (((((((((((((v_buildTargets dtb_u_u1654) dtb_u_u1655) dtb_u_u1656) dtb_u_u1657) dtb_u_u1658) dtb_u_u1659) dtb_u_u1660) dtb_u_u1669) (v_workspaceMultiOut dtb_u_u1683)) dtb_u_u1671) dtb_u_u1693) 0) dtb_u_u1673)) dtb_u_u1678)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))

# 1226 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildRun_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (noCompile : bool) (dir : string) (outM : string B_dData_dMaybe.t_Maybe) (pkgM : string B_dData_dMaybe.t_Maybe) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1681 = ((((Frontend_dPackages_dPkg.v_loadWorkspace_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u1681 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1682) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1682)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1683) -> (let dtb_u_u1691 = (((v_isSingleLibraryPackage_u_udirect nFs) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u1683)) _u_ueffTok) in (if dtb_u_u1691 then ((Obj.magic ((v_withOpts o) ((v_printErr nConsole) (v_libraryOnlyMessage (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u1683))))) _u_ueffTok) else (match ((v_selectBuildTargets pkgM) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u1683)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1692) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1692)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1693) -> ((Obj.magic (((((((((((((v_buildTargets nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) (v_workspaceMultiOut dtb_u_u1683)) outM) dtb_u_u1693) 0) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 1176 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_buildParse = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (prog : string) (noCompile : bool) (out : string B_dData_dMaybe.t_Maybe) (dir : string B_dData_dMaybe.t_Maybe) (pkg : string B_dData_dMaybe.t_Maybe) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> (let nd_uscrut22 = args in (match nd_uscrut22 with
  | B_dData_dList.C_List__x58__x58_ (dtb__299, dtb__300) -> (if (dtb__299 = "--no-compile") then ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) true) out) dir) pkg) dtb__300) o) else (if (dtb__299 = "--explain") then ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb__300) (v_markExplain o)) else (if (dtb__299 = "--release") then ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb__300) (v_markRelease o)) else (if (dtb__299 = "--wasm-opt") then (match dtb__300 with
  | B_dData_dList.C_List__x58__x58_ (dtb__301, dtb__302) -> (if ((B_dData_dString.v_startsWith "-") dtb__301) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__301)) else (match (v_parseWasmOptLevel dtb__301) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__303) -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb__302) ((v_markWasmOpt dtb__303) o))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__299 = "--target") then (match dtb__300 with
  | B_dData_dList.C_List__x58__x58_ (dtb__304, dtb__305) -> (if (v_isKnownTarget dtb__304) then ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb__305) ((v_markTarget dtb__304) o)) else ((v_withOpts o) ((v_usageErr nConsole) prog)))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb__299) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__299)) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb__299))) pkg) dtb__300) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__306) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
) else (if (dtb__299 = "--out") then (match dtb__300 with
  | B_dData_dList.C_List__x58__x58_ (dtb__307, dtb__308) -> (if ((B_dData_dString.v_startsWith "-") dtb__307) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__307)) else (match out with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) (B_dData_dMaybe.C_Maybe_Just (dtb__307))) dir) pkg) dtb__308) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__309) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__299 = "--package") then (match dtb__300 with
  | B_dData_dList.C_List__x58__x58_ (dtb__310, dtb__311) -> (if ((B_dData_dString.v_startsWith "-") dtb__310) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__310)) else (match pkg with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) (B_dData_dMaybe.C_Maybe_Just (dtb__310))) dtb__311) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__312) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "-") dtb__299) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__299)) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb__299))) pkg) dtb__300) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__313) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
)))))))))
  | B_dData_dList.C_List_Nil -> ((((((((((((v_buildRun nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) (v_defaultDir dir)) out) pkg) o)
  | _ -> failwith "DT: impossible branch"
)))
# 1176 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_buildParse_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (prog : string) (noCompile : bool) (out : string B_dData_dMaybe.t_Maybe) (dir : string B_dData_dMaybe.t_Maybe) (pkg : string B_dData_dMaybe.t_Maybe) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1716 = args in (match dtb_u_u1716 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1717, dtb_u_u1718) -> (if (dtb_u_u1717 = "--no-compile") then ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) true) out) dir) pkg) dtb_u_u1718) o)) _u_ueffTok) else (if (dtb_u_u1717 = "--explain") then ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb_u_u1718) (v_markExplain o))) _u_ueffTok) else (if (dtb_u_u1717 = "--release") then ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb_u_u1718) (v_markRelease o))) _u_ueffTok) else (if (dtb_u_u1717 = "--wasm-opt") then (match dtb_u_u1718 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1719, dtb_u_u1720) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u1719) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u1719))) _u_ueffTok) else (match (v_parseWasmOptLevel dtb_u_u1719) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1721) -> ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb_u_u1720) ((v_markWasmOpt dtb_u_u1721) o))) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u1717 = "--target") then (match dtb_u_u1718 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1722, dtb_u_u1723) -> (if (v_isKnownTarget dtb_u_u1722) then ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb_u_u1723) ((v_markTarget dtb_u_u1722) o))) _u_ueffTok) else ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u1717) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u1717))) _u_ueffTok) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1717))) pkg) dtb_u_u1718) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1724) -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
) else (if (dtb_u_u1717 = "--out") then (match dtb_u_u1718 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1725, dtb_u_u1726) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u1725) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u1725))) _u_ueffTok) else (match out with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1725))) dir) pkg) dtb_u_u1726) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1727) -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u1717 = "--package") then (match dtb_u_u1718 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1728, dtb_u_u1729) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u1728) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u1728))) _u_ueffTok) else (match pkg with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1728))) dtb_u_u1729) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1730) -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u1717) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u1717))) _u_ueffTok) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1717))) pkg) dtb_u_u1718) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1731) -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))))
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((((((((((((v_buildRun nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) (v_defaultDir dir)) out) pkg) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1173 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) false) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o))

# 1173 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) false) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o)) _u_ueffTok))

# 1494 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_stripLangGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__314, dtb__315) -> (if (dtb__314 = "--lang") then (match dtb__315 with
  | B_dData_dList.C_List__x58__x58_ (dtb__316, dtb__317) -> (((v_stripLangGo dtb__317) mc1) dtb__316)
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc1); B_dData_dPair.f_Pair_second = mc2 }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--lang=") dtb__314) then (((v_stripLangGo dtb__315) mc1) (((B_dData_dString.v_substring (bi_natFromInt 7)) (bi_natFromInt ((String.length dtb__314) - 7))) dtb__314)) else (((v_stripLangGo dtb__315) (B_dData_dList.C_List__x58__x58_ (dtb__314, mc1))) mc2)))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc1); B_dData_dPair.f_Pair_second = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 1490 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripLang = (fun (args : string B_dData_dList.t_List) -> (((v_stripLangGo args) B_dData_dList.C_List_Nil) "en"))

# 1507 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasLangFlag = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__318, dtb__319) -> (if (if (dtb__318 = "--lang") then true else ((B_dData_dString.v_startsWith "--lang=") dtb__318)) then true else (v_hasLangFlag dtb__319))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1515 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_stripContinueGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : bool) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__320, dtb__321) -> (if (dtb__320 = "--continue-on-error") then (((v_stripContinueGo dtb__321) mc1) true) else (((v_stripContinueGo dtb__321) (B_dData_dList.C_List__x58__x58_ (dtb__320, mc1))) mc2))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc1); B_dData_dPair.f_Pair_second = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 1512 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripContinueOnError = (fun (args : string B_dData_dList.t_List) -> (((v_stripContinueGo args) B_dData_dList.C_List_Nil) false))

# 1559 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printRecovered = (fun (dtb_u_u1767 : string) (dtb_u_u1768 : string) (dtb_u_u1772 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1773 : Base_dDiag.t_Diagnostic) (dtb_u_u1774 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (dtb_u_u1775 : t_CliOpts) -> (let dtb_u_u1776 = ((v_takeDiags (dtb_u_u1775).f_CliOpts_optMaxErrors) dtb_u_u1774) in (Obj.repr ((fun (dtb_u_u1781 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1784 = ((((((v_printDiagList_u_udirect dtb_u_u1767) dtb_u_u1768) dtb_u_u1775) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u1772); "] "])) dtb_u_u1776) dtb_u_u1781) in (if ((B_dData_dList.v_length dtb_u_u1776) = 0) then ((Obj.magic (((((v_printDiagWithPrefix dtb_u_u1767) dtb_u_u1768) (B_dData_dPair.v_secondOf dtb_u_u1784)) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u1772); "] "])) dtb_u_u1773)) dtb_u_u1781) else (let dtb_u_u1786 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1784) } in dtb_u_u1786))))))))

# 1559 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printRecovered_u_udirect = (fun (nFs : string) (nConsole : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiag.t_Diagnostic) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1776 = ((v_takeDiags (o).f_CliOpts_optMaxErrors) ds) in (let dtb_u_u1784 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u1776) _u_ueffTok) in (if ((B_dData_dList.v_length dtb_u_u1776) = 0) then ((Obj.magic (((((v_printDiagWithPrefix nFs) nConsole) (B_dData_dPair.v_secondOf dtb_u_u1784)) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e)) _u_ueffTok) else (let dtb_u_u1786 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1784) } in dtb_u_u1786)))))

# 1536 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecoverExe = (fun (dtb_u_u1788 : string) (dtb_u_u1789 : string) (dtb_u_u1790 : string) (dtb_u_u1791 : string) (dtb_u_u1797 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1798 : Base_dDiag.t_Diagnostic) (dtb_u_u1799 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1804 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1807 = ((((((Driver_dDt.v_dtCheckRecovering_u_udirect dtb_u_u1788) dtb_u_u1790) dtb_u_u1791) ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1799).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1797))) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1797)) dtb_u_u1804) in (match dtb_u_u1807 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1808) -> ((Obj.magic ((((((v_printRecovered dtb_u_u1788) dtb_u_u1789) dtb_u_u1797) dtb_u_u1798) dtb_u_u1808) dtb_u_u1799)) dtb_u_u1804)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1809) -> ((Obj.magic (((((v_printDiagWithPrefix dtb_u_u1788) dtb_u_u1789) dtb_u_u1799) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u1797); "] "])) dtb_u_u1809)) dtb_u_u1804)
  | _ -> failwith "DT: impossible branch"
))))))

# 1536 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecoverExe_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiag.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1807 = ((((((Driver_dDt.v_dtCheckRecovering_u_udirect nFs) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext pkg))) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (match dtb_u_u1807 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1808) -> ((Obj.magic ((((((v_printRecovered nFs) nConsole) pkg) e) dtb_u_u1808) o)) _u_ueffTok)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1809) -> ((Obj.magic (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u1809)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1546 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecoverLib = (fun (dtb_u_u1810 : string) (dtb_u_u1811 : string) (dtb_u_u1812 : string) (dtb_u_u1813 : string) (dtb_u_u1819 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1820 : Base_dDiag.t_Diagnostic) (dtb_u_u1821 : t_CliOpts) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u1819) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1822) -> (Obj.repr ((fun (dtb_u_u1827 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1830 = ((((((Driver_dDt.v_dtCheckLibraryRecovering_u_udirect dtb_u_u1810) dtb_u_u1812) dtb_u_u1813) ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1821).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1819))) dtb_u_u1822) dtb_u_u1827) in (match dtb_u_u1830 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1831) -> ((Obj.magic ((((((v_printRecovered dtb_u_u1810) dtb_u_u1811) dtb_u_u1819) dtb_u_u1820) dtb_u_u1831) dtb_u_u1821)) dtb_u_u1827)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1832) -> ((Obj.magic (((((v_printDiagWithPrefix dtb_u_u1810) dtb_u_u1811) dtb_u_u1821) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u1819); "] "])) dtb_u_u1832)) dtb_u_u1827)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_printDiagWithPrefix dtb_u_u1810) dtb_u_u1811) dtb_u_u1821) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u1819); "] "])) dtb_u_u1820)
  | _ -> failwith "DT: impossible branch"
))

# 1546 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecoverLib_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiag.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1822) -> (let dtb_u_u1830 = ((((((Driver_dDt.v_dtCheckLibraryRecovering_u_udirect nFs) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext pkg))) dtb_u_u1822) _u_ueffTok) in (match dtb_u_u1830 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1831) -> ((Obj.magic ((((((v_printRecovered nFs) nConsole) pkg) e) dtb_u_u1831) o)) _u_ueffTok)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1832) -> ((Obj.magic (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u1832)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1529 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecover = (fun (dtb_u_u1833 : string) (dtb_u_u1834 : string) (dtb_u_u1835 : string) (dtb_u_u1836 : string) (dtb_u_u1842 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1843 : Base_dDiag.t_Diagnostic) (dtb_u_u1844 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1849 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1852 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1833) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1842)) dtb_u_u1849) in (if dtb_u_u1852 then ((Obj.magic (((((((v_packageRecoverExe dtb_u_u1833) dtb_u_u1834) dtb_u_u1835) dtb_u_u1836) dtb_u_u1842) dtb_u_u1843) dtb_u_u1844)) dtb_u_u1849) else ((Obj.magic (((((((v_packageRecoverLib dtb_u_u1833) dtb_u_u1834) dtb_u_u1835) dtb_u_u1836) dtb_u_u1842) dtb_u_u1843) dtb_u_u1844)) dtb_u_u1849)))))))

# 1529 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecover_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiag.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1852 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (if dtb_u_u1852 then ((Obj.magic (((((((v_packageRecoverExe nFs) nConsole) nEnv) nProcess) pkg) e) o)) _u_ueffTok) else ((Obj.magic (((((((v_packageRecoverLib nFs) nConsole) nEnv) nProcess) pkg) e) o)) _u_ueffTok))))

# 1520 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageErr = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiag.t_Diagnostic) (o : t_CliOpts) -> (if (o).f_CliOpts_optContinueOnError then (((((((v_packageRecover nFs) nConsole) nEnv) nProcess) pkg) e) o) else (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e)))

# 1520 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageErr_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiag.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optContinueOnError then ((Obj.magic (((((((v_packageRecover nFs) nConsole) nEnv) nProcess) pkg) e) o)) _u_ueffTok) else ((Obj.magic (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e)) _u_ueffTok)))

# 1069 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageCode = (fun (dtb_u_u1865 : string) (dtb_u_u1866 : string) (dtb_u_u1867 : string) (dtb_u_u1868 : string) (dtb_u_u1869 : string) (dtb_u_u1870 : string) (dtb_u_u1871 : string) (dtb_u_u1880 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1881 : bool) (dtb_u_u1882 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1887 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1888 = Obj.obj ((if (if (dtb_u_u1882).f_CliOpts_optExplain then (B_dData_dBool.v_not (v_isMachineFormat (dtb_u_u1882).f_CliOpts_optDiagFormat)) else false) then ((((((v_printExplainEff dtb_u_u1865) dtb_u_u1866) dtb_u_u1867) dtb_u_u1868) dtb_u_u1869) dtb_u_u1880) else (let dtb_u_u1891 = 0 in (Obj.repr ((fun (dtb_u_u1892 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1891)))))) in (let dtb_u_u1893 = (dtb_u_u1888 dtb_u_u1887) in (let dtb_u_u1901 = ((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u1865) dtb_u_u1867) dtb_u_u1868) dtb_u_u1869) (dtb_u_u1882).f_CliOpts_optRelease) dtb_u_u1881) dtb_u_u1880) dtb_u_u1887) in (match dtb_u_u1901 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1902) -> ((Obj.magic (((((((v_checkPackageErr dtb_u_u1865) dtb_u_u1866) dtb_u_u1868) dtb_u_u1869) dtb_u_u1880) dtb_u_u1902) dtb_u_u1882)) dtb_u_u1887)
  | Base_dDiag.C_Check_OkC (dtb_u_u1903) -> (let dtb_u_u1904 = ((B_dData_dList.v_filter (v_ownedByPackage dtb_u_u1880)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1903)) in (let dtb_u_u1905 = (if (if (dtb_u_u1882).f_CliOpts_optShowWarnings then true else (dtb_u_u1882).f_CliOpts_optDenyWarnings) then dtb_u_u1904 else B_dData_dList.C_List_Nil) in (let dtb_u_u1906 = (if (if (dtb_u_u1882).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1904) > 0) else false) then 1 else 0) in (let dtb_u_u1914 = ((((((v_printDiagList_u_udirect dtb_u_u1865) dtb_u_u1866) dtb_u_u1882) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u1880); "] "])) dtb_u_u1905) dtb_u_u1887) in (let dtb_u_u1916 = { B_dData_dPair.f_Pair_first = dtb_u_u1906; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1914) } in dtb_u_u1916)))))
  | _ -> failwith "DT: impossible branch"
))))))))

# 1069 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageCode_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (pkg : Frontend_dPackages_dPkg.t_Package) (wantWarnings : bool) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1888 = Obj.obj ((if (if (o).f_CliOpts_optExplain then (B_dData_dBool.v_not (v_isMachineFormat (o).f_CliOpts_optDiagFormat)) else false) then ((((((v_printExplainEff nFs) nConsole) nClock) nEnv) nProcess) pkg) else (let dtb_u_u1891 = 0 in (Obj.repr ((fun (dtb_u_u1892 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1891)))))) in (let dtb_u_u1893 = (dtb_u_u1888 _u_ueffTok) in (let dtb_u_u1901 = ((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) wantWarnings) pkg) _u_ueffTok) in (match dtb_u_u1901 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1902) -> ((Obj.magic (((((((v_checkPackageErr nFs) nConsole) nEnv) nProcess) pkg) dtb_u_u1902) o)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1903) -> (let dtb_u_u1904 = ((B_dData_dList.v_filter (v_ownedByPackage pkg)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1903)) in (let dtb_u_u1905 = (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then dtb_u_u1904 else B_dData_dList.C_List_Nil) in (let dtb_u_u1906 = (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1904) > 0) else false) then 1 else 0) in (let dtb_u_u1914 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u1905) _u_ueffTok) in (let dtb_u_u1916 = { B_dData_dPair.f_Pair_first = dtb_u_u1906; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1914) } in dtb_u_u1916)))))
  | _ -> failwith "DT: impossible branch"
)))))

# 1045 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageSeq = (fun (dtb_u_u1918 : string) (dtb_u_u1919 : string) (dtb_u_u1920 : string) (dtb_u_u1921 : string) (dtb_u_u1922 : string) (dtb_u_u1923 : string) (dtb_u_u1924 : string) (dtb_u_u1933 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1934 : int) (dtb_u_u1935 : t_CliOpts) -> (let dtb_u_u1936 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1933))) dtb_u_u1935) in (let dtb_u_u1937 = (if (dtb_u_u1936).f_CliOpts_optShowWarnings then true else (dtb_u_u1936).f_CliOpts_optDenyWarnings) in (Obj.repr ((fun (dtb_u_u1942 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1945 = (((((((((((v_checkPackageCode_u_udirect dtb_u_u1918) dtb_u_u1919) dtb_u_u1920) dtb_u_u1921) dtb_u_u1922) dtb_u_u1923) dtb_u_u1924) dtb_u_u1933) dtb_u_u1937) dtb_u_u1936) dtb_u_u1942) in (let dtb_u_u1947 = { B_dData_dPair.f_Pair_first = (if ((B_dData_dPair.v_firstOf dtb_u_u1945) > dtb_u_u1934) then (B_dData_dPair.v_firstOf dtb_u_u1945) else dtb_u_u1934); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1945) } in dtb_u_u1947))))))))

# 1045 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageSeq_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (pkg : Frontend_dPackages_dPkg.t_Package) (code : int) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1936 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (pkg))) o) in (let dtb_u_u1937 = (if (dtb_u_u1936).f_CliOpts_optShowWarnings then true else (dtb_u_u1936).f_CliOpts_optDenyWarnings) in (let dtb_u_u1945 = (((((((((((v_checkPackageCode_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) pkg) dtb_u_u1937) dtb_u_u1936) _u_ueffTok) in (let dtb_u_u1947 = { B_dData_dPair.f_Pair_first = (if ((B_dData_dPair.v_firstOf dtb_u_u1945) > code) then (B_dData_dPair.v_firstOf dtb_u_u1945) else code); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1945) } in dtb_u_u1947)))))

# 1024 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkPkgsInProcess = (fun (dtb_u_u1949 : string) (dtb_u_u1950 : string) (dtb_u_u1951 : string) (dtb_u_u1952 : string) (dtb_u_u1953 : string) (dtb_u_u1954 : string) (dtb_u_u1955 : string) (dtb_u_u1964 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u1965 : int) (dtb_u_u1966 : t_CliOpts) -> (match dtb_u_u1964 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1967, dtb_u_u1968) -> (Obj.repr ((fun (dtb_u_u1973 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1976 = (((((((((((v_checkPackageSeq_u_udirect dtb_u_u1949) dtb_u_u1950) dtb_u_u1951) dtb_u_u1952) dtb_u_u1953) dtb_u_u1954) dtb_u_u1955) dtb_u_u1967) dtb_u_u1965) dtb_u_u1966) dtb_u_u1973) in ((Obj.magic ((((((((((v_checkPkgsInProcess dtb_u_u1949) dtb_u_u1950) dtb_u_u1951) dtb_u_u1952) dtb_u_u1953) dtb_u_u1954) dtb_u_u1955) dtb_u_u1968) (B_dData_dPair.v_firstOf dtb_u_u1976)) (B_dData_dPair.v_secondOf dtb_u_u1976))) dtb_u_u1973)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1978 = { B_dData_dPair.f_Pair_first = dtb_u_u1965; B_dData_dPair.f_Pair_second = dtb_u_u1966 } in (Obj.repr ((fun (dtb_u_u1979 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1978))))
  | _ -> failwith "DT: impossible branch"
))
# 1024 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkPkgsInProcess_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1967, dtb_u_u1968) -> (let dtb_u_u1976 = (((((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u1967) mc1) mc2) _u_ueffTok) in ((Obj.magic ((((((((((v_checkPkgsInProcess nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u1968) (B_dData_dPair.v_firstOf dtb_u_u1976)) (B_dData_dPair.v_secondOf dtb_u_u1976))) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1978 = { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = mc2 } in dtb_u_u1978)
  | _ -> failwith "DT: impossible branch"
))

# 1036 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkRootsSeq = (fun (dtb_u_u1980 : string) (dtb_u_u1981 : string) (dtb_u_u1982 : string) (dtb_u_u1983 : string) (dtb_u_u1984 : string) (dtb_u_u1985 : string) (dtb_u_u1986 : string) (dtb_u_u1995 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u1996 : int) (dtb_u_u1997 : t_CliOpts) -> (match dtb_u_u1995 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1998, dtb_u_u1999) -> (Obj.repr ((fun (dtb_u_u2004 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2007 = (((((((((((v_checkPackageSeq_u_udirect dtb_u_u1980) dtb_u_u1981) dtb_u_u1982) dtb_u_u1983) dtb_u_u1984) dtb_u_u1985) dtb_u_u1986) dtb_u_u1998) dtb_u_u1996) dtb_u_u1997) dtb_u_u2004) in (let dtb_u_u2008 = (B_dData_dPair.v_firstOf dtb_u_u2007) in (if (if (dtb_u_u1997).f_CliOpts_optFailFast then (dtb_u_u2008 <> 0) else false) then (let dtb_u_u2010 = { B_dData_dPair.f_Pair_first = dtb_u_u2008; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u2007) } in dtb_u_u2010) else ((Obj.magic ((((((((((v_checkRootsSeq dtb_u_u1980) dtb_u_u1981) dtb_u_u1982) dtb_u_u1983) dtb_u_u1984) dtb_u_u1985) dtb_u_u1986) dtb_u_u1999) dtb_u_u2008) (B_dData_dPair.v_secondOf dtb_u_u2007))) dtb_u_u2004)))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2013 = { B_dData_dPair.f_Pair_first = dtb_u_u1996; B_dData_dPair.f_Pair_second = dtb_u_u1997 } in (Obj.repr ((fun (dtb_u_u2014 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2013))))
  | _ -> failwith "DT: impossible branch"
))
# 1036 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkRootsSeq_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1998, dtb_u_u1999) -> (let dtb_u_u2007 = (((((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u1998) mc1) mc2) _u_ueffTok) in (let dtb_u_u2008 = (B_dData_dPair.v_firstOf dtb_u_u2007) in (if (if (mc2).f_CliOpts_optFailFast then (dtb_u_u2008 <> 0) else false) then (let dtb_u_u2010 = { B_dData_dPair.f_Pair_first = dtb_u_u2008; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u2007) } in dtb_u_u2010) else ((Obj.magic ((((((((((v_checkRootsSeq nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u1999) dtb_u_u2008) (B_dData_dPair.v_secondOf dtb_u_u2007))) _u_ueffTok))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2013 = { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = mc2 } in dtb_u_u2013)
  | _ -> failwith "DT: impossible branch"
))

# 969 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackagesSpawn = (fun (dtb_u_u2015 : string) (dtb_u_u2016 : string) (dtb_u_u2017 : string) (dtb_u_u2018 : string) (dtb_u_u2019 : string) (dtb_u_u2020 : string) (dtb_u_u2021 : string) (dtb_u_u2030 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u2031 : int) (dtb_u_u2032 : t_CliOpts) -> (match dtb_u_u2030 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2034 = { B_dData_dPair.f_Pair_first = dtb_u_u2031; B_dData_dPair.f_Pair_second = dtb_u_u2032 } in (Obj.repr ((fun (dtb_u_u2035 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2034))))
  | _ -> (let dtb_u_u2036 = ((B_dData_dList.v_filter (fun (dtb_u_u2047 : Frontend_dPackages_dPkg.t_Package) -> (B_dData_dBool.v_not (v_isWorkspaceRoot dtb_u_u2047)))) dtb_u_u2030) in (let dtb_u_u2037 = ((B_dData_dList.v_filter v_isWorkspaceRoot) dtb_u_u2030) in (let dtb_u_u2038 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) dtb_u_u2036) in (Obj.repr ((fun (dtb_u_u2043 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2046 = (((((((((((v_checkRootsSeq_u_udirect dtb_u_u2015) dtb_u_u2016) dtb_u_u2017) dtb_u_u2018) dtb_u_u2019) dtb_u_u2020) dtb_u_u2021) dtb_u_u2037) dtb_u_u2031) dtb_u_u2032) dtb_u_u2043) in ((Obj.magic ((((((((((v_checkMemberLayers dtb_u_u2015) dtb_u_u2016) dtb_u_u2017) dtb_u_u2018) dtb_u_u2019) dtb_u_u2020) dtb_u_u2021) dtb_u_u2036) (B_dData_dPair.v_firstOf dtb_u_u2046)) (B_dData_dPair.v_secondOf dtb_u_u2046))) dtb_u_u2043))))))))
))

# 969 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackagesSpawn_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2034 = { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = mc2 } in dtb_u_u2034)
  | _ -> (let dtb_u_u2036 = ((B_dData_dList.v_filter (fun (dtb_u_u2047 : Frontend_dPackages_dPkg.t_Package) -> (B_dData_dBool.v_not (v_isWorkspaceRoot dtb_u_u2047)))) mc0) in (let dtb_u_u2037 = ((B_dData_dList.v_filter v_isWorkspaceRoot) mc0) in (let dtb_u_u2038 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) dtb_u_u2036) in (let dtb_u_u2046 = (((((((((((v_checkRootsSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2037) mc1) mc2) _u_ueffTok) in ((Obj.magic ((((((((((v_checkMemberLayers nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2036) (B_dData_dPair.v_firstOf dtb_u_u2046)) (B_dData_dPair.v_secondOf dtb_u_u2046))) _u_ueffTok)))))
))

# 949 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackages = (fun (dtb_u_u2048 : string) (dtb_u_u2049 : string) (dtb_u_u2050 : string) (dtb_u_u2051 : string) (dtb_u_u2052 : string) (dtb_u_u2053 : string) (dtb_u_u2054 : string) (dtb_u_u2063 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u2064 : int) (dtb_u_u2065 : t_CliOpts) -> (match dtb_u_u2063 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2066, dtb_u_u2067) -> (match dtb_u_u2067 with
  | B_dData_dList.C_List_Nil -> ((((((((((v_checkPackageSeq dtb_u_u2048) dtb_u_u2049) dtb_u_u2050) dtb_u_u2051) dtb_u_u2052) dtb_u_u2053) dtb_u_u2054) dtb_u_u2066) dtb_u_u2064) dtb_u_u2065)
  | _ -> (let dtb_u_u2068 = (v_markFormatExplicit dtb_u_u2065) in (if (v_isMachineFormat (dtb_u_u2065).f_CliOpts_optDiagFormat) then ((((((((((v_checkPkgsInProcess dtb_u_u2048) dtb_u_u2049) dtb_u_u2050) dtb_u_u2051) dtb_u_u2052) dtb_u_u2053) dtb_u_u2054) dtb_u_u2063) dtb_u_u2064) dtb_u_u2068) else ((((((((((v_checkPackagesSpawn dtb_u_u2048) dtb_u_u2049) dtb_u_u2050) dtb_u_u2051) dtb_u_u2052) dtb_u_u2053) dtb_u_u2054) dtb_u_u2063) dtb_u_u2064) dtb_u_u2065)))
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2070 = { B_dData_dPair.f_Pair_first = dtb_u_u2064; B_dData_dPair.f_Pair_second = dtb_u_u2065 } in (Obj.repr ((fun (dtb_u_u2071 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2070))))
  | _ -> failwith "DT: impossible branch"
))

# 949 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackages_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2066, dtb_u_u2067) -> (match dtb_u_u2067 with
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((((((((((v_checkPackageSeq nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2066) mc1) mc2)) _u_ueffTok)
  | _ -> (let dtb_u_u2068 = (v_markFormatExplicit mc2) in (if (v_isMachineFormat (mc2).f_CliOpts_optDiagFormat) then ((Obj.magic ((((((((((v_checkPkgsInProcess nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) mc1) dtb_u_u2068)) _u_ueffTok) else ((Obj.magic ((((((((((v_checkPackagesSpawn nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) mc1) mc2)) _u_ueffTok)))
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2070 = { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = mc2 } in dtb_u_u2070)
  | _ -> failwith "DT: impossible branch"
))

# 908 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPkgDir = (fun (dtb_u_u2072 : string) (dtb_u_u2073 : string) (dtb_u_u2074 : string) (dtb_u_u2075 : string) (dtb_u_u2076 : string) (dtb_u_u2077 : string) (dtb_u_u2078 : string) (dtb_u_u2087 : string) (dtb_u_u2088 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2093 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2096 = ((((Frontend_dPackages_dPkg.v_workspacePackages_u_udirect dtb_u_u2072) dtb_u_u2075) dtb_u_u2087) dtb_u_u2093) in (match dtb_u_u2096 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2097) -> ((Obj.magic ((((v_printDiag dtb_u_u2072) dtb_u_u2073) dtb_u_u2088) dtb_u_u2097)) dtb_u_u2093)
  | Base_dDiag.C_Check_OkC (dtb_u_u2098) -> ((Obj.magic ((((((((((v_checkPackages dtb_u_u2072) dtb_u_u2073) dtb_u_u2074) dtb_u_u2075) dtb_u_u2076) dtb_u_u2077) dtb_u_u2078) dtb_u_u2098) 0) dtb_u_u2088)) dtb_u_u2093)
  | _ -> failwith "DT: impossible branch"
))))))

# 908 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPkgDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (dir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2096 = ((((Frontend_dPackages_dPkg.v_workspacePackages_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u2096 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2097) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u2097)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u2098) -> ((Obj.magic ((((((((((v_checkPackages nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2098) 0) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 897 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkEmit = (fun (dtb_u_u2099 : string) (dtb_u_u2100 : string) (dtb_u_u2101 : string) (dtb_u_u2102 : string) (dtb_u_u2103 : string) (dtb_u_u2104 : string) (dtb_u_u2105 : string) (dtb_u_u2114 : string) (dtb_u_u2115 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2120 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2123 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2099) dtb_u_u2114) dtb_u_u2120) in (if dtb_u_u2123 then (let dtb_u_u2131 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u2099) dtb_u_u2114) dtb_u_u2120) in (if dtb_u_u2131 then ((Obj.magic (((((((((v_checkPkgDir dtb_u_u2099) dtb_u_u2100) dtb_u_u2101) dtb_u_u2102) dtb_u_u2103) dtb_u_u2104) dtb_u_u2105) dtb_u_u2114) dtb_u_u2115)) dtb_u_u2120) else ((Obj.magic ((((((v_checkFileEntry dtb_u_u2099) dtb_u_u2100) dtb_u_u2102) dtb_u_u2103) dtb_u_u2114) dtb_u_u2115)) dtb_u_u2120))) else ((Obj.magic ((v_withOpts dtb_u_u2115) ((v_dtPathErr dtb_u_u2100) dtb_u_u2114))) dtb_u_u2120)))))))

# 897 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkEmit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (path : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2123 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u2123 then (let dtb_u_u2131 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u2131 then ((Obj.magic (((((((((v_checkPkgDir nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) path) o)) _u_ueffTok) else ((Obj.magic ((((((v_checkFileEntry nFs) nConsole) nEnv) nProcess) path) o)) _u_ueffTok))) else ((Obj.magic ((v_withOpts o) ((v_dtPathErr nConsole) path))) _u_ueffTok))))

# 884 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : t_CliOpts) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__365, dtb__366) -> (if (dtb__365 = "--release") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb__366) (v_markRelease mc2)) else (if (dtb__365 = "--explain") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb__366) (v_markExplain mc2)) else (if ((B_dData_dString.v_startsWith "-") dtb__365) then ((v_withOpts mc2) (((v_removedFlag nConsole) mc0) dtb__365)) else (match dtb__366 with
  | B_dData_dList.C_List_Nil -> (((((((((v_checkEmit nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb__365) mc2)
  | _ -> ((v_withOpts mc2) ((v_usageErr nConsole) mc0))
))))
  | B_dData_dList.C_List_Nil -> ((v_withOpts mc2) ((v_usageErr nConsole) mc0))
  | _ -> failwith "DT: impossible branch"
))
# 884 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : t_CliOpts) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2150, dtb_u_u2151) -> (if (dtb_u_u2150 = "--release") then ((Obj.magic ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb_u_u2151) (v_markRelease mc2))) _u_ueffTok) else (if (dtb_u_u2150 = "--explain") then ((Obj.magic ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb_u_u2151) (v_markExplain mc2))) _u_ueffTok) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2150) then ((Obj.magic ((v_withOpts mc2) (((v_removedFlag nConsole) mc0) dtb_u_u2150))) _u_ueffTok) else (match dtb_u_u2151 with
  | B_dData_dList.C_List_Nil -> ((Obj.magic (((((((((v_checkEmit nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2150) mc2)) _u_ueffTok)
  | _ -> ((Obj.magic ((v_withOpts mc2) ((v_usageErr nConsole) mc0))) _u_ueffTok)
))))
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((v_withOpts mc2) ((v_usageErr nConsole) mc0))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 573 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCliFor1 = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (nTty : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> (match args with
  | B_dData_dList.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | B_dData_dList.C_List__x58__x58_ (dtb__367, dtb__368) -> (if (dtb__367 = "compile") then ((((((((v_compileArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__368) o) else (if (dtb__367 = "check") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb__368) o) else (if (dtb__367 = "build") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb__368) o) else (if (dtb__367 = "pack") then ((((((((((v_buildArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb__368) o) else (if (dtb__367 = "version") then ((v_withOpts o) ((v_printVersion nConsole) 0)) else (if (dtb__367 = "--version") then ((v_withOpts o) ((v_printVersion nConsole) 0)) else (if (dtb__367 = "seed") then ((v_withOpts o) ((((v_removedCommand nConsole) prog) "seed") "use pack --out OUT [DIR] or compile DIR OUT")) else (if (dtb__367 = "help") then ((v_withOpts o) ((v_helpFor nConsole) prog)) else (if ((B_dData_dString.v_startsWith "-") dtb__367) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__367)) else ((v_withOpts o) (((v_unknownCommand nConsole) prog) dtb__367)))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 573 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCliFor1_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (nTty : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (match args with
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2172, dtb_u_u2173) -> (if (dtb_u_u2172 = "compile") then ((Obj.magic ((((((((v_compileArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2173) o)) _u_ueffTok) else (if (dtb_u_u2172 = "check") then ((Obj.magic ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb_u_u2173) o)) _u_ueffTok) else (if (dtb_u_u2172 = "build") then ((Obj.magic ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb_u_u2173) o)) _u_ueffTok) else (if (dtb_u_u2172 = "pack") then ((Obj.magic ((((((((((v_buildArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb_u_u2173) o)) _u_ueffTok) else (if (dtb_u_u2172 = "version") then ((Obj.magic ((v_withOpts o) ((v_printVersion nConsole) 0))) _u_ueffTok) else (if (dtb_u_u2172 = "--version") then ((Obj.magic ((v_withOpts o) ((v_printVersion nConsole) 0))) _u_ueffTok) else (if (dtb_u_u2172 = "seed") then ((Obj.magic ((v_withOpts o) ((((v_removedCommand nConsole) prog) "seed") "use pack --out OUT [DIR] or compile DIR OUT"))) _u_ueffTok) else (if (dtb_u_u2172 = "help") then ((Obj.magic ((v_withOpts o) ((v_helpFor nConsole) prog))) _u_ueffTok) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2172) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u2172))) _u_ueffTok) else ((Obj.magic ((v_withOpts o) (((v_unknownCommand nConsole) prog) dtb_u_u2172))) _u_ueffTok))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 507 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCliFor = (fun (dtb_u_u2174 : string) (dtb_u_u2175 : string) (dtb_u_u2176 : string) (dtb_u_u2177 : string) (dtb_u_u2178 : string) (dtb_u_u2179 : string) (dtb_u_u2180 : string) (dtb_u_u2181 : string) (dtb_u_u2191 : string) (dtb_u_u2192 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2197 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2200 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u2177) "VUNA_RELEASE") dtb_u_u2197) in (let dtb_u_u2208 = ((B_dEffect_dTty.v_ttyIsTty_u_udirect dtb_u_u2181) dtb_u_u2197) in (let dtb_u_u2209 = (v_stripDiagFormat dtb_u_u2192) in (let dtb_u_u2210 = (v_stripLang (B_dData_dPair.v_firstOf dtb_u_u2209)) in (let dtb_u_u2211 = (v_stripMaxErrors (B_dData_dPair.v_firstOf dtb_u_u2210)) in (let dtb_u_u2212 = (v_stripDenyWarnings (B_dData_dPair.v_firstOf dtb_u_u2211)) in (let dtb_u_u2213 = (v_stripContinueOnError dtb_u_u2212) in (let dtb_u_u2214 = (B_dData_dPair.v_secondOf dtb_u_u2210) in (let dtb_u_u2215 = (match (B_dData_dPair.v_secondOf dtb_u_u2209) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2225) -> dtb_u_u2225
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u2214 = "en") then (if dtb_u_u2208 then "human" else "short") else "human")
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u2216 = { f_CliOpts_optDiagFormat = dtb_u_u2215; f_CliOpts_optDiagLang = dtb_u_u2214; f_CliOpts_optLangExplicit = (v_hasLangFlag dtb_u_u2192); f_CliOpts_optDenyWarnings = (v_hasDenyWarnings dtb_u_u2192); f_CliOpts_optShowWarnings = (if (v_hasDenyWarnings dtb_u_u2192) then true else (v_hasShowWarnings dtb_u_u2192)); f_CliOpts_optFormatExplicit = (v_hasFormatFlag dtb_u_u2192); f_CliOpts_optWarningsExplicit = (if (v_hasDenyWarnings dtb_u_u2192) then true else (v_hasShowWarnings dtb_u_u2192)); f_CliOpts_optDenyExplicit = (v_hasDenyWarnings dtb_u_u2192); f_CliOpts_optMaxErrors = (B_dData_dPair.v_secondOf dtb_u_u2211); f_CliOpts_optContinueOnError = (B_dData_dPair.v_secondOf dtb_u_u2213); f_CliOpts_optSarifItems = B_dData_dList.C_List_Nil; f_CliOpts_optRelease = (dtb_u_u2200 = "1"); f_CliOpts_optShowCascade = (v_hasShowCascade dtb_u_u2192); f_CliOpts_optWithSources = (v_hasWithSources dtb_u_u2192); f_CliOpts_optFailFast = (v_hasFailFast dtb_u_u2192); f_CliOpts_optTarget = "ocaml"; f_CliOpts_optWasmOpt = 3; f_CliOpts_optExplain = false } in (if (v_anyHelp (B_dData_dPair.v_firstOf dtb_u_u2213)) then ((Obj.magic ((v_helpFor dtb_u_u2175) dtb_u_u2191)) dtb_u_u2197) else (let dtb_u_u2224 = ((((((((((((v_runCompilerCliFor1_u_udirect dtb_u_u2174) dtb_u_u2175) dtb_u_u2176) dtb_u_u2177) dtb_u_u2178) dtb_u_u2179) dtb_u_u2180) dtb_u_u2181) dtb_u_u2191) (v_stripFailFast (v_stripWithSources (v_stripShowCascade (B_dData_dPair.v_firstOf dtb_u_u2213))))) dtb_u_u2216) dtb_u_u2197) in ((Obj.magic (((((v_flushSarif dtb_u_u2174) dtb_u_u2175) dtb_u_u2177) (B_dData_dPair.v_firstOf dtb_u_u2224)) (B_dData_dPair.v_secondOf dtb_u_u2224))) dtb_u_u2197)))))))))))))))))

# 507 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCliFor_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (nTty : string) (prog : string) (args : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2200 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_RELEASE") _u_ueffTok) in (let dtb_u_u2208 = ((B_dEffect_dTty.v_ttyIsTty_u_udirect nTty) _u_ueffTok) in (let dtb_u_u2209 = (v_stripDiagFormat args) in (let dtb_u_u2210 = (v_stripLang (B_dData_dPair.v_firstOf dtb_u_u2209)) in (let dtb_u_u2211 = (v_stripMaxErrors (B_dData_dPair.v_firstOf dtb_u_u2210)) in (let dtb_u_u2212 = (v_stripDenyWarnings (B_dData_dPair.v_firstOf dtb_u_u2211)) in (let dtb_u_u2213 = (v_stripContinueOnError dtb_u_u2212) in (let dtb_u_u2214 = (B_dData_dPair.v_secondOf dtb_u_u2210) in (let dtb_u_u2215 = (match (B_dData_dPair.v_secondOf dtb_u_u2209) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2225) -> dtb_u_u2225
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u2214 = "en") then (if dtb_u_u2208 then "human" else "short") else "human")
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u2216 = { f_CliOpts_optDiagFormat = dtb_u_u2215; f_CliOpts_optDiagLang = dtb_u_u2214; f_CliOpts_optLangExplicit = (v_hasLangFlag args); f_CliOpts_optDenyWarnings = (v_hasDenyWarnings args); f_CliOpts_optShowWarnings = (if (v_hasDenyWarnings args) then true else (v_hasShowWarnings args)); f_CliOpts_optFormatExplicit = (v_hasFormatFlag args); f_CliOpts_optWarningsExplicit = (if (v_hasDenyWarnings args) then true else (v_hasShowWarnings args)); f_CliOpts_optDenyExplicit = (v_hasDenyWarnings args); f_CliOpts_optMaxErrors = (B_dData_dPair.v_secondOf dtb_u_u2211); f_CliOpts_optContinueOnError = (B_dData_dPair.v_secondOf dtb_u_u2213); f_CliOpts_optSarifItems = B_dData_dList.C_List_Nil; f_CliOpts_optRelease = (dtb_u_u2200 = "1"); f_CliOpts_optShowCascade = (v_hasShowCascade args); f_CliOpts_optWithSources = (v_hasWithSources args); f_CliOpts_optFailFast = (v_hasFailFast args); f_CliOpts_optTarget = "ocaml"; f_CliOpts_optWasmOpt = 3; f_CliOpts_optExplain = false } in (if (v_anyHelp (B_dData_dPair.v_firstOf dtb_u_u2213)) then ((Obj.magic ((v_helpFor nConsole) prog)) _u_ueffTok) else (let dtb_u_u2224 = ((((((((((((v_runCompilerCliFor1_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) nTty) prog) (v_stripFailFast (v_stripWithSources (v_stripShowCascade (B_dData_dPair.v_firstOf dtb_u_u2213))))) dtb_u_u2216) _u_ueffTok) in ((Obj.magic (((((v_flushSarif nFs) nConsole) nEnv) (B_dData_dPair.v_firstOf dtb_u_u2224)) (B_dData_dPair.v_secondOf dtb_u_u2224))) _u_ueffTok))))))))))))))

# 65 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCli = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (nTty : string) (args : string B_dData_dList.t_List) -> ((((((((((v_runCompilerCliFor nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) nTty) "vuna") args))

# 65 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCli_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (nTty : string) (args : string B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((((((((((v_runCompilerCliFor nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) nTty) "vuna") args)) _u_ueffTok))

# 69 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optDiagFormat = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__376; f_CliOpts_optDiagLang = dtb__377; f_CliOpts_optLangExplicit = dtb__378; f_CliOpts_optDenyWarnings = dtb__379; f_CliOpts_optShowWarnings = dtb__380; f_CliOpts_optFormatExplicit = dtb__381; f_CliOpts_optWarningsExplicit = dtb__382; f_CliOpts_optDenyExplicit = dtb__383; f_CliOpts_optMaxErrors = dtb__384; f_CliOpts_optContinueOnError = dtb__385; f_CliOpts_optSarifItems = dtb__386; f_CliOpts_optRelease = dtb__387; f_CliOpts_optShowCascade = dtb__388; f_CliOpts_optWithSources = dtb__389; f_CliOpts_optFailFast = dtb__390; f_CliOpts_optTarget = dtb__391; f_CliOpts_optWasmOpt = dtb__392; f_CliOpts_optExplain = dtb__393 } -> dtb__376
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optDiagLang = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__394; f_CliOpts_optDiagLang = dtb__395; f_CliOpts_optLangExplicit = dtb__396; f_CliOpts_optDenyWarnings = dtb__397; f_CliOpts_optShowWarnings = dtb__398; f_CliOpts_optFormatExplicit = dtb__399; f_CliOpts_optWarningsExplicit = dtb__400; f_CliOpts_optDenyExplicit = dtb__401; f_CliOpts_optMaxErrors = dtb__402; f_CliOpts_optContinueOnError = dtb__403; f_CliOpts_optSarifItems = dtb__404; f_CliOpts_optRelease = dtb__405; f_CliOpts_optShowCascade = dtb__406; f_CliOpts_optWithSources = dtb__407; f_CliOpts_optFailFast = dtb__408; f_CliOpts_optTarget = dtb__409; f_CliOpts_optWasmOpt = dtb__410; f_CliOpts_optExplain = dtb__411 } -> dtb__395
  | _ -> failwith "DT: impossible branch"
))

# 71 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optLangExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__412; f_CliOpts_optDiagLang = dtb__413; f_CliOpts_optLangExplicit = dtb__414; f_CliOpts_optDenyWarnings = dtb__415; f_CliOpts_optShowWarnings = dtb__416; f_CliOpts_optFormatExplicit = dtb__417; f_CliOpts_optWarningsExplicit = dtb__418; f_CliOpts_optDenyExplicit = dtb__419; f_CliOpts_optMaxErrors = dtb__420; f_CliOpts_optContinueOnError = dtb__421; f_CliOpts_optSarifItems = dtb__422; f_CliOpts_optRelease = dtb__423; f_CliOpts_optShowCascade = dtb__424; f_CliOpts_optWithSources = dtb__425; f_CliOpts_optFailFast = dtb__426; f_CliOpts_optTarget = dtb__427; f_CliOpts_optWasmOpt = dtb__428; f_CliOpts_optExplain = dtb__429 } -> dtb__414
  | _ -> failwith "DT: impossible branch"
))

# 72 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optDenyWarnings = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__430; f_CliOpts_optDiagLang = dtb__431; f_CliOpts_optLangExplicit = dtb__432; f_CliOpts_optDenyWarnings = dtb__433; f_CliOpts_optShowWarnings = dtb__434; f_CliOpts_optFormatExplicit = dtb__435; f_CliOpts_optWarningsExplicit = dtb__436; f_CliOpts_optDenyExplicit = dtb__437; f_CliOpts_optMaxErrors = dtb__438; f_CliOpts_optContinueOnError = dtb__439; f_CliOpts_optSarifItems = dtb__440; f_CliOpts_optRelease = dtb__441; f_CliOpts_optShowCascade = dtb__442; f_CliOpts_optWithSources = dtb__443; f_CliOpts_optFailFast = dtb__444; f_CliOpts_optTarget = dtb__445; f_CliOpts_optWasmOpt = dtb__446; f_CliOpts_optExplain = dtb__447 } -> dtb__433
  | _ -> failwith "DT: impossible branch"
))

# 73 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optShowWarnings = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__448; f_CliOpts_optDiagLang = dtb__449; f_CliOpts_optLangExplicit = dtb__450; f_CliOpts_optDenyWarnings = dtb__451; f_CliOpts_optShowWarnings = dtb__452; f_CliOpts_optFormatExplicit = dtb__453; f_CliOpts_optWarningsExplicit = dtb__454; f_CliOpts_optDenyExplicit = dtb__455; f_CliOpts_optMaxErrors = dtb__456; f_CliOpts_optContinueOnError = dtb__457; f_CliOpts_optSarifItems = dtb__458; f_CliOpts_optRelease = dtb__459; f_CliOpts_optShowCascade = dtb__460; f_CliOpts_optWithSources = dtb__461; f_CliOpts_optFailFast = dtb__462; f_CliOpts_optTarget = dtb__463; f_CliOpts_optWasmOpt = dtb__464; f_CliOpts_optExplain = dtb__465 } -> dtb__452
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optFormatExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__466; f_CliOpts_optDiagLang = dtb__467; f_CliOpts_optLangExplicit = dtb__468; f_CliOpts_optDenyWarnings = dtb__469; f_CliOpts_optShowWarnings = dtb__470; f_CliOpts_optFormatExplicit = dtb__471; f_CliOpts_optWarningsExplicit = dtb__472; f_CliOpts_optDenyExplicit = dtb__473; f_CliOpts_optMaxErrors = dtb__474; f_CliOpts_optContinueOnError = dtb__475; f_CliOpts_optSarifItems = dtb__476; f_CliOpts_optRelease = dtb__477; f_CliOpts_optShowCascade = dtb__478; f_CliOpts_optWithSources = dtb__479; f_CliOpts_optFailFast = dtb__480; f_CliOpts_optTarget = dtb__481; f_CliOpts_optWasmOpt = dtb__482; f_CliOpts_optExplain = dtb__483 } -> dtb__471
  | _ -> failwith "DT: impossible branch"
))

# 75 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optWarningsExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__484; f_CliOpts_optDiagLang = dtb__485; f_CliOpts_optLangExplicit = dtb__486; f_CliOpts_optDenyWarnings = dtb__487; f_CliOpts_optShowWarnings = dtb__488; f_CliOpts_optFormatExplicit = dtb__489; f_CliOpts_optWarningsExplicit = dtb__490; f_CliOpts_optDenyExplicit = dtb__491; f_CliOpts_optMaxErrors = dtb__492; f_CliOpts_optContinueOnError = dtb__493; f_CliOpts_optSarifItems = dtb__494; f_CliOpts_optRelease = dtb__495; f_CliOpts_optShowCascade = dtb__496; f_CliOpts_optWithSources = dtb__497; f_CliOpts_optFailFast = dtb__498; f_CliOpts_optTarget = dtb__499; f_CliOpts_optWasmOpt = dtb__500; f_CliOpts_optExplain = dtb__501 } -> dtb__490
  | _ -> failwith "DT: impossible branch"
))

# 76 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optDenyExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__502; f_CliOpts_optDiagLang = dtb__503; f_CliOpts_optLangExplicit = dtb__504; f_CliOpts_optDenyWarnings = dtb__505; f_CliOpts_optShowWarnings = dtb__506; f_CliOpts_optFormatExplicit = dtb__507; f_CliOpts_optWarningsExplicit = dtb__508; f_CliOpts_optDenyExplicit = dtb__509; f_CliOpts_optMaxErrors = dtb__510; f_CliOpts_optContinueOnError = dtb__511; f_CliOpts_optSarifItems = dtb__512; f_CliOpts_optRelease = dtb__513; f_CliOpts_optShowCascade = dtb__514; f_CliOpts_optWithSources = dtb__515; f_CliOpts_optFailFast = dtb__516; f_CliOpts_optTarget = dtb__517; f_CliOpts_optWasmOpt = dtb__518; f_CliOpts_optExplain = dtb__519 } -> dtb__509
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optMaxErrors = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__520; f_CliOpts_optDiagLang = dtb__521; f_CliOpts_optLangExplicit = dtb__522; f_CliOpts_optDenyWarnings = dtb__523; f_CliOpts_optShowWarnings = dtb__524; f_CliOpts_optFormatExplicit = dtb__525; f_CliOpts_optWarningsExplicit = dtb__526; f_CliOpts_optDenyExplicit = dtb__527; f_CliOpts_optMaxErrors = dtb__528; f_CliOpts_optContinueOnError = dtb__529; f_CliOpts_optSarifItems = dtb__530; f_CliOpts_optRelease = dtb__531; f_CliOpts_optShowCascade = dtb__532; f_CliOpts_optWithSources = dtb__533; f_CliOpts_optFailFast = dtb__534; f_CliOpts_optTarget = dtb__535; f_CliOpts_optWasmOpt = dtb__536; f_CliOpts_optExplain = dtb__537 } -> dtb__528
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optContinueOnError = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__538; f_CliOpts_optDiagLang = dtb__539; f_CliOpts_optLangExplicit = dtb__540; f_CliOpts_optDenyWarnings = dtb__541; f_CliOpts_optShowWarnings = dtb__542; f_CliOpts_optFormatExplicit = dtb__543; f_CliOpts_optWarningsExplicit = dtb__544; f_CliOpts_optDenyExplicit = dtb__545; f_CliOpts_optMaxErrors = dtb__546; f_CliOpts_optContinueOnError = dtb__547; f_CliOpts_optSarifItems = dtb__548; f_CliOpts_optRelease = dtb__549; f_CliOpts_optShowCascade = dtb__550; f_CliOpts_optWithSources = dtb__551; f_CliOpts_optFailFast = dtb__552; f_CliOpts_optTarget = dtb__553; f_CliOpts_optWasmOpt = dtb__554; f_CliOpts_optExplain = dtb__555 } -> dtb__547
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optSarifItems = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__556; f_CliOpts_optDiagLang = dtb__557; f_CliOpts_optLangExplicit = dtb__558; f_CliOpts_optDenyWarnings = dtb__559; f_CliOpts_optShowWarnings = dtb__560; f_CliOpts_optFormatExplicit = dtb__561; f_CliOpts_optWarningsExplicit = dtb__562; f_CliOpts_optDenyExplicit = dtb__563; f_CliOpts_optMaxErrors = dtb__564; f_CliOpts_optContinueOnError = dtb__565; f_CliOpts_optSarifItems = dtb__566; f_CliOpts_optRelease = dtb__567; f_CliOpts_optShowCascade = dtb__568; f_CliOpts_optWithSources = dtb__569; f_CliOpts_optFailFast = dtb__570; f_CliOpts_optTarget = dtb__571; f_CliOpts_optWasmOpt = dtb__572; f_CliOpts_optExplain = dtb__573 } -> dtb__566
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optRelease = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__574; f_CliOpts_optDiagLang = dtb__575; f_CliOpts_optLangExplicit = dtb__576; f_CliOpts_optDenyWarnings = dtb__577; f_CliOpts_optShowWarnings = dtb__578; f_CliOpts_optFormatExplicit = dtb__579; f_CliOpts_optWarningsExplicit = dtb__580; f_CliOpts_optDenyExplicit = dtb__581; f_CliOpts_optMaxErrors = dtb__582; f_CliOpts_optContinueOnError = dtb__583; f_CliOpts_optSarifItems = dtb__584; f_CliOpts_optRelease = dtb__585; f_CliOpts_optShowCascade = dtb__586; f_CliOpts_optWithSources = dtb__587; f_CliOpts_optFailFast = dtb__588; f_CliOpts_optTarget = dtb__589; f_CliOpts_optWasmOpt = dtb__590; f_CliOpts_optExplain = dtb__591 } -> dtb__585
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optShowCascade = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__592; f_CliOpts_optDiagLang = dtb__593; f_CliOpts_optLangExplicit = dtb__594; f_CliOpts_optDenyWarnings = dtb__595; f_CliOpts_optShowWarnings = dtb__596; f_CliOpts_optFormatExplicit = dtb__597; f_CliOpts_optWarningsExplicit = dtb__598; f_CliOpts_optDenyExplicit = dtb__599; f_CliOpts_optMaxErrors = dtb__600; f_CliOpts_optContinueOnError = dtb__601; f_CliOpts_optSarifItems = dtb__602; f_CliOpts_optRelease = dtb__603; f_CliOpts_optShowCascade = dtb__604; f_CliOpts_optWithSources = dtb__605; f_CliOpts_optFailFast = dtb__606; f_CliOpts_optTarget = dtb__607; f_CliOpts_optWasmOpt = dtb__608; f_CliOpts_optExplain = dtb__609 } -> dtb__604
  | _ -> failwith "DT: impossible branch"
))

# 82 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optWithSources = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__610; f_CliOpts_optDiagLang = dtb__611; f_CliOpts_optLangExplicit = dtb__612; f_CliOpts_optDenyWarnings = dtb__613; f_CliOpts_optShowWarnings = dtb__614; f_CliOpts_optFormatExplicit = dtb__615; f_CliOpts_optWarningsExplicit = dtb__616; f_CliOpts_optDenyExplicit = dtb__617; f_CliOpts_optMaxErrors = dtb__618; f_CliOpts_optContinueOnError = dtb__619; f_CliOpts_optSarifItems = dtb__620; f_CliOpts_optRelease = dtb__621; f_CliOpts_optShowCascade = dtb__622; f_CliOpts_optWithSources = dtb__623; f_CliOpts_optFailFast = dtb__624; f_CliOpts_optTarget = dtb__625; f_CliOpts_optWasmOpt = dtb__626; f_CliOpts_optExplain = dtb__627 } -> dtb__623
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optFailFast = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__628; f_CliOpts_optDiagLang = dtb__629; f_CliOpts_optLangExplicit = dtb__630; f_CliOpts_optDenyWarnings = dtb__631; f_CliOpts_optShowWarnings = dtb__632; f_CliOpts_optFormatExplicit = dtb__633; f_CliOpts_optWarningsExplicit = dtb__634; f_CliOpts_optDenyExplicit = dtb__635; f_CliOpts_optMaxErrors = dtb__636; f_CliOpts_optContinueOnError = dtb__637; f_CliOpts_optSarifItems = dtb__638; f_CliOpts_optRelease = dtb__639; f_CliOpts_optShowCascade = dtb__640; f_CliOpts_optWithSources = dtb__641; f_CliOpts_optFailFast = dtb__642; f_CliOpts_optTarget = dtb__643; f_CliOpts_optWasmOpt = dtb__644; f_CliOpts_optExplain = dtb__645 } -> dtb__642
  | _ -> failwith "DT: impossible branch"
))

# 84 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optTarget = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__646; f_CliOpts_optDiagLang = dtb__647; f_CliOpts_optLangExplicit = dtb__648; f_CliOpts_optDenyWarnings = dtb__649; f_CliOpts_optShowWarnings = dtb__650; f_CliOpts_optFormatExplicit = dtb__651; f_CliOpts_optWarningsExplicit = dtb__652; f_CliOpts_optDenyExplicit = dtb__653; f_CliOpts_optMaxErrors = dtb__654; f_CliOpts_optContinueOnError = dtb__655; f_CliOpts_optSarifItems = dtb__656; f_CliOpts_optRelease = dtb__657; f_CliOpts_optShowCascade = dtb__658; f_CliOpts_optWithSources = dtb__659; f_CliOpts_optFailFast = dtb__660; f_CliOpts_optTarget = dtb__661; f_CliOpts_optWasmOpt = dtb__662; f_CliOpts_optExplain = dtb__663 } -> dtb__661
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optWasmOpt = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__664; f_CliOpts_optDiagLang = dtb__665; f_CliOpts_optLangExplicit = dtb__666; f_CliOpts_optDenyWarnings = dtb__667; f_CliOpts_optShowWarnings = dtb__668; f_CliOpts_optFormatExplicit = dtb__669; f_CliOpts_optWarningsExplicit = dtb__670; f_CliOpts_optDenyExplicit = dtb__671; f_CliOpts_optMaxErrors = dtb__672; f_CliOpts_optContinueOnError = dtb__673; f_CliOpts_optSarifItems = dtb__674; f_CliOpts_optRelease = dtb__675; f_CliOpts_optShowCascade = dtb__676; f_CliOpts_optWithSources = dtb__677; f_CliOpts_optFailFast = dtb__678; f_CliOpts_optTarget = dtb__679; f_CliOpts_optWasmOpt = dtb__680; f_CliOpts_optExplain = dtb__681 } -> dtb__680
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optExplain = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__682; f_CliOpts_optDiagLang = dtb__683; f_CliOpts_optLangExplicit = dtb__684; f_CliOpts_optDenyWarnings = dtb__685; f_CliOpts_optShowWarnings = dtb__686; f_CliOpts_optFormatExplicit = dtb__687; f_CliOpts_optWarningsExplicit = dtb__688; f_CliOpts_optDenyExplicit = dtb__689; f_CliOpts_optMaxErrors = dtb__690; f_CliOpts_optContinueOnError = dtb__691; f_CliOpts_optSarifItems = dtb__692; f_CliOpts_optRelease = dtb__693; f_CliOpts_optShowCascade = dtb__694; f_CliOpts_optWithSources = dtb__695; f_CliOpts_optFailFast = dtb__696; f_CliOpts_optTarget = dtb__697; f_CliOpts_optWasmOpt = dtb__698; f_CliOpts_optExplain = dtb__699 } -> dtb__699
  | _ -> failwith "DT: impossible branch"
))
