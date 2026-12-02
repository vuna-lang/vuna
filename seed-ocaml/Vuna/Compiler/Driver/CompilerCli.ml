open Vuna_runtime
type t_CliOpts = { f_CliOpts_optDiagFormat : string; f_CliOpts_optDiagLang : string; f_CliOpts_optLangExplicit : bool; f_CliOpts_optDenyWarnings : bool; f_CliOpts_optShowWarnings : bool; f_CliOpts_optFormatExplicit : bool; f_CliOpts_optWarningsExplicit : bool; f_CliOpts_optDenyExplicit : bool; f_CliOpts_optMaxErrors : int; f_CliOpts_optContinueOnError : bool; f_CliOpts_optSarifItems : Base_dDiag.t_Diagnostic B_dData_dList.t_List; f_CliOpts_optRelease : bool; f_CliOpts_optShowCascade : bool; f_CliOpts_optWithSources : bool; f_CliOpts_optFailFast : bool; f_CliOpts_optTarget : string; f_CliOpts_optWasmOpt : int; f_CliOpts_optExplain : bool; f_CliOpts_optFix : bool }
and t_RangeEdit = { f_RangeEdit_reStart : int; f_RangeEdit_reEnd : int; f_RangeEdit_reText : string }
and t_PreparedFix = { f_PreparedFix_pfPath : string; f_PreparedFix_pfText : string; f_PreparedFix_pfCount : int }
and t_BackendBuild = { f_BackendBuild_bbTarget : string; f_BackendBuild_bbNoCompile : bool; f_BackendBuild_bbMultiOut : bool; f_BackendBuild_bbOutM : string B_dData_dMaybe.t_Maybe; f_BackendBuild_bbPkg : Frontend_dPackages_dPkg.t_Package; f_BackendBuild_bbOpts : t_CliOpts }

# 49 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compilerUsageLines = (fun (prog : string) -> (String.concat "" ["  "; prog; " compile [--no-print] [--release] [--target ocaml|wasm|native] (<entry.vuna> | <package-dir>) <out-dir>\n  "; prog; " check [--release] [--continue-on-error] [--fix] (<file.vuna> | <package-dir>)\n  <file.vuna>            \229\184\166 module \229\164\180\230\151\182\230\140\137\229\186\147\230\168\161\229\157\151\230\163\128\230\159\165\239\188\136\229\140\133\228\184\138\228\184\139\230\150\135\239\188\137\239\188\140\229\144\166\229\136\153\230\140\137\229\133\165\229\143\163\230\150\135\228\187\182\n  --fix                  \229\186\148\231\148\168\229\143\175\229\174\137\229\133\168\232\135\170\229\138\168\228\191\174\229\164\141\231\154\132 warning suggestion\239\188\136\229\189\147\229\137\141\239\188\154\230\156\170\228\189\191\231\148\168 import\239\188\137\n  "; prog; " build [--release] [--continue-on-error] (<file.vuna> | <package-dir>)\n  "; prog; " pack [--release] [--no-compile] [--out DIR] [--package NAME] [--target ocaml|wasm|native] [--wasm-opt N] [DIR]\n  --no-print             \231\188\150\232\175\145\231\148\159\230\136\144\231\154\132\231\168\139\229\186\143\228\184\141\230\137\147\229\141\176 main \231\187\147\230\158\156\239\188\136\233\187\152\232\174\164\230\137\147\229\141\176\239\188\137\n  --release              \229\143\145\229\184\131\230\158\132\229\187\186\239\188\154\230\139\146\231\187\157 assert / todo \231\173\137\232\176\131\232\175\149\228\184\147\231\148\168\230\158\132\233\128\160\n  --wasm-opt N           wasm \228\186\167\231\137\169\231\154\132 binaryen \228\188\152\229\140\150\231\186\167\229\136\171\239\188\1360\226\128\1473\239\188\140\233\187\152\232\174\164 3\239\188\1550 = \228\184\141\228\188\152\229\140\150\239\188\137\n  --continue-on-error    \229\164\154\233\148\153\232\175\175\239\188\154\233\128\144\228\184\170\229\174\154\228\185\137\230\148\182\233\155\134\239\188\136\229\164\177\232\180\165\229\174\154\228\185\137\229\155\158\230\187\154\229\144\142\232\183\179\232\191\135\239\188\155\228\187\133\229\133\165\229\143\163\230\150\135\228\187\182\230\136\150\229\186\147\229\140\133\239\188\137\n  "; prog; " version, --version  \230\152\190\231\164\186\231\137\136\230\156\172\n  "; prog; " help, -h\n"]))

# 64 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compilerUsage = (fun (prog : string) -> ("usage:\n" ^ (v_compilerUsageLines prog)))

# 96 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markRelease = (fun (o : t_CliOpts) -> { o with f_CliOpts_optRelease = true })

# 100 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markExplain = (fun (o : t_CliOpts) -> { o with f_CliOpts_optExplain = true })

# 104 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markFix = (fun (o : t_CliOpts) -> { o with f_CliOpts_optFix = true })

# 108 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markWasmOpt = (fun (n : int) (o : t_CliOpts) -> { o with f_CliOpts_optWasmOpt = n })

# 112 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markTarget = (fun (t : string) (o : t_CliOpts) -> { f_CliOpts_optDiagFormat = (o).f_CliOpts_optDiagFormat; f_CliOpts_optDiagLang = (o).f_CliOpts_optDiagLang; f_CliOpts_optLangExplicit = (o).f_CliOpts_optLangExplicit; f_CliOpts_optDenyWarnings = (o).f_CliOpts_optDenyWarnings; f_CliOpts_optShowWarnings = (o).f_CliOpts_optShowWarnings; f_CliOpts_optFormatExplicit = (o).f_CliOpts_optFormatExplicit; f_CliOpts_optWarningsExplicit = (o).f_CliOpts_optWarningsExplicit; f_CliOpts_optDenyExplicit = (o).f_CliOpts_optDenyExplicit; f_CliOpts_optMaxErrors = (o).f_CliOpts_optMaxErrors; f_CliOpts_optContinueOnError = (o).f_CliOpts_optContinueOnError; f_CliOpts_optSarifItems = (o).f_CliOpts_optSarifItems; f_CliOpts_optRelease = (o).f_CliOpts_optRelease; f_CliOpts_optShowCascade = (o).f_CliOpts_optShowCascade; f_CliOpts_optWithSources = (o).f_CliOpts_optWithSources; f_CliOpts_optFailFast = (o).f_CliOpts_optFailFast; f_CliOpts_optTarget = t; f_CliOpts_optWasmOpt = (o).f_CliOpts_optWasmOpt; f_CliOpts_optExplain = (o).f_CliOpts_optExplain; f_CliOpts_optFix = (o).f_CliOpts_optFix })

# 137 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markFormatExplicit = (fun (o : t_CliOpts) -> { f_CliOpts_optDiagFormat = (o).f_CliOpts_optDiagFormat; f_CliOpts_optDiagLang = (o).f_CliOpts_optDiagLang; f_CliOpts_optLangExplicit = (o).f_CliOpts_optLangExplicit; f_CliOpts_optDenyWarnings = (o).f_CliOpts_optDenyWarnings; f_CliOpts_optShowWarnings = (o).f_CliOpts_optShowWarnings; f_CliOpts_optFormatExplicit = true; f_CliOpts_optWarningsExplicit = (o).f_CliOpts_optWarningsExplicit; f_CliOpts_optDenyExplicit = (o).f_CliOpts_optDenyExplicit; f_CliOpts_optMaxErrors = (o).f_CliOpts_optMaxErrors; f_CliOpts_optContinueOnError = (o).f_CliOpts_optContinueOnError; f_CliOpts_optSarifItems = (o).f_CliOpts_optSarifItems; f_CliOpts_optRelease = (o).f_CliOpts_optRelease; f_CliOpts_optShowCascade = (o).f_CliOpts_optShowCascade; f_CliOpts_optWithSources = (o).f_CliOpts_optWithSources; f_CliOpts_optFailFast = (o).f_CliOpts_optFailFast; f_CliOpts_optTarget = (o).f_CliOpts_optTarget; f_CliOpts_optWasmOpt = (o).f_CliOpts_optWasmOpt; f_CliOpts_optExplain = (o).f_CliOpts_optExplain; f_CliOpts_optFix = (o).f_CliOpts_optFix })

# 161 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_withOpts = (fun (dtb_u_u12 : t_CliOpts) (dtb_u_u13 : int B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u18 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u19 = Obj.obj (dtb_u_u13) in (let dtb_u_u21 = (dtb_u_u19 dtb_u_u18) in (let dtb_u_u23 = { B_dData_dPair.f_Pair_first = dtb_u_u21; B_dData_dPair.f_Pair_second = dtb_u_u12 } in dtb_u_u23)))))))

# 161 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_withOpts_u_udirect = (fun (o : t_CliOpts) (m : int B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u19 = Obj.obj (m) in (let dtb_u_u21 = (dtb_u_u19 _u_ueffTok) in (let dtb_u_u23 = { B_dData_dPair.f_Pair_first = dtb_u_u21; B_dData_dPair.f_Pair_second = o } in dtb_u_u23))))

# 167 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_diagExitFor = (fun (d : Base_dDiag.t_Diagnostic) -> (if (d).Base_dDiag.f_Diagnostic_diagInternal then 70 else (match (d).Base_dDiag.f_Diagnostic_diagSeverity with
  | Base_dDiag.C_Severity_SevError -> 1
  | _ -> 0
)))

# 203 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_applyManifestOpts = (fun (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dMaybe.t_Maybe) (mc1 : t_CliOpts) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2) -> (let man = (dtb__2).Frontend_dPackages_dPkg.f_Package_packageManifest in (let fmt0 = (match (man).Frontend_dManifest.f_Manifest_manifestDiagFormat with
  | B_dData_dMaybe.C_Maybe_Just (dtb__7) -> dtb__7
  | B_dData_dMaybe.C_Maybe_Nothing -> (mc1).f_CliOpts_optDiagFormat
  | _ -> failwith "DT: impossible branch"
) in (let lang = (if (mc1).f_CliOpts_optLangExplicit then (mc1).f_CliOpts_optDiagLang else (match (man).Frontend_dManifest.f_Manifest_manifestDiagLang with
  | B_dData_dMaybe.C_Maybe_Just (dtb__6) -> dtb__6
  | B_dData_dMaybe.C_Maybe_Nothing -> (mc1).f_CliOpts_optDiagLang
  | _ -> failwith "DT: impossible branch"
)) in (let fmt = (if (mc1).f_CliOpts_optFormatExplicit then (mc1).f_CliOpts_optDiagFormat else (if (lang = "en") then fmt0 else (if (((B_dClass_dEq.v__x61__x61_ (B_dData_dMaybe.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua B_dData_dString.v_Eq_u3a1097edcb32d251_uString)) (man).Frontend_dManifest.f_Manifest_manifestDiagFormat) B_dData_dMaybe.C_Maybe_Nothing) then "human" else fmt0))) in (let showW = (if (mc1).f_CliOpts_optWarningsExplicit then (mc1).f_CliOpts_optShowWarnings else (match (man).Frontend_dManifest.f_Manifest_manifestDiagWarnings with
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

# 200 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_applyDiagConfig = (fun (m : Frontend_dPackages_dPkg.t_Package B_dData_dMaybe.t_Maybe) (o : t_CliOpts) -> ((v_applyManifestOpts m) o))

# 266 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_maxErrorsOf = (fun (o : t_CliOpts) -> (if (o).f_CliOpts_optFailFast then 1 else (o).f_CliOpts_optMaxErrors))

# 274 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_takeDiagsGo = (fun (mc0 : int) (mc1 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__9) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (dtb__8, ((v_takeDiagsGo (mc0 - 1)) dtb__9))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 270 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_takeDiags = (fun (n : int) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (if (n <= 0) then ds else ((v_takeDiagsGo n) ds)))

# 291 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isErrorDiag = (fun (d : Base_dDiag.t_Diagnostic) -> (match (d).Base_dDiag.f_Diagnostic_diagSeverity with
  | Base_dDiag.C_Severity_SevError -> true
  | _ -> false
))

# 283 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_takeErrorDiagsGo = (fun (mc0 : int) (mc1 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__10, dtb__11) -> (if (v_isErrorDiag dtb__10) then (if (mc0 <= 0) then ((v_takeErrorDiagsGo 0) dtb__11) else (B_dData_dList.C_List__x58__x58_ (dtb__10, ((v_takeErrorDiagsGo (mc0 - 1)) dtb__11)))) else (B_dData_dList.C_List__x58__x58_ (dtb__10, ((v_takeErrorDiagsGo mc0) dtb__11))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 279 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_takeErrorDiags = (fun (n : int) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (if (n <= 0) then ds else ((v_takeErrorDiagsGo n) ds)))

# 298 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripDenyWarnings = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__12, dtb__13) -> (if (if (if (dtb__12 = "--deny-warnings") then true else (dtb__12 = "--warnings")) then true else (dtb__12 = "-W")) then (v_stripDenyWarnings dtb__13) else (B_dData_dList.C_List__x58__x58_ (dtb__12, (v_stripDenyWarnings dtb__13))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 307 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasDenyWarnings = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__14, dtb__15) -> (if (dtb__14 = "--deny-warnings") then true else (v_hasDenyWarnings dtb__15))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 312 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasShowCascade = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__16, dtb__17) -> (if (dtb__16 = "--show-cascade") then true else (v_hasShowCascade dtb__17))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 316 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripShowCascade = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__18, dtb__19) -> (if (dtb__18 = "--show-cascade") then (v_stripShowCascade dtb__19) else (B_dData_dList.C_List__x58__x58_ (dtb__18, (v_stripShowCascade dtb__19))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 321 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasWithSources = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__20, dtb__21) -> (if (dtb__20 = "--with-sources") then true else (v_hasWithSources dtb__21))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 325 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasFailFast = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__22, dtb__23) -> (if (dtb__22 = "--fail-fast") then true else (v_hasFailFast dtb__23))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 329 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripFailFast = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__24, dtb__25) -> (if (dtb__24 = "--fail-fast") then (v_stripFailFast dtb__25) else (B_dData_dList.C_List__x58__x58_ (dtb__24, (v_stripFailFast dtb__25))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 334 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripWithSources = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__26, dtb__27) -> (if (dtb__26 = "--with-sources") then (v_stripWithSources dtb__27) else (B_dData_dList.C_List__x58__x58_ (dtb__26, (v_stripWithSources dtb__27))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 353 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_memStr = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__28, dtb__29) -> (if (mc0 = dtb__28) then true else ((v_memStr mc0) dtb__29))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 344 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_labelFiles = (fun (mc0 : Base_dDiag.t_Label B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__30, dtb__31) -> ((v_labelFiles dtb__31) (match (dtb__30).Base_dDiag.f_Label_labelSpan with
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | B_dData_dMaybe.C_Maybe_Just (dtb__32) -> (if (if ((dtb__32).Base_dSource.f_Span_spanFile = "") then true else ((v_memStr (dtb__32).Base_dSource.f_Span_spanFile) mc1)) then mc1 else (B_dData_dList.C_List__x58__x58_ ((dtb__32).Base_dSource.f_Span_spanFile, mc1)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 340 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_collectLabelFiles = (fun (mc0 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__33, dtb__34) -> ((v_collectLabelFiles dtb__34) ((v_labelFiles (dtb__33).Base_dDiag.f_Diagnostic_diagLabels) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 358 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_lastSlashGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__35, dtb__36) -> (((v_lastSlashGo dtb__36) (mc1 + 1)) (if (dtb__35 = 47) then mc1 else mc2))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 362 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_lastSlashIndexOf = (fun (s : string) -> (((v_lastSlashGo (B_dData_dList.dtp_unpack s)) 0) (0 - 1)))

# 365 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_dirOf = (fun (path : string) -> (let n = (v_lastSlashIndexOf path) in (if (n < 0) then "." else (if (n = 0) then "/" else (((B_dData_dString.v_substring 0) (bi_natFromInt n)) path)))))

# 371 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripPathPrefix = (fun (base : string) (file : string) -> (if ((B_dData_dString.v_startsWith (base ^ "/")) file) then (((B_dData_dString.v_substring (bi_natFromInt ((String.length base) + 1))) (bi_natFromInt (((String.length file) - (String.length base)) - 1))) file) else file))

# 384 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_splitSlashGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__37, dtb__38) -> (if (dtb__37 = 47) then (((v_splitSlashGo dtb__38) B_dData_dList.C_List_Nil) (B_dData_dList.C_List__x58__x58_ ((B_dData_dList.dtp_pack (B_dData_dList.v_reverse mc1)), mc2))) else (((v_splitSlashGo dtb__38) (B_dData_dList.C_List__x58__x58_ (dtb__37, mc1))) mc2))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ ((B_dData_dList.dtp_pack (B_dData_dList.v_reverse mc1)), mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 381 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_splitSlash = (fun (s : string) -> (((v_splitSlashGo (B_dData_dList.dtp_unpack s)) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil))

# 392 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_moduleOfRel = (fun (rel : string) -> (let rel1 = (if ((B_dData_dString.v_startsWith "lib/") rel) then (((B_dData_dString.v_substring (bi_natFromInt 4)) (bi_natFromInt ((String.length rel) - 4))) rel) else (if ((B_dData_dString.v_startsWith "app/") rel) then (((B_dData_dString.v_substring (bi_natFromInt 4)) (bi_natFromInt ((String.length rel) - 4))) rel) else rel)) in (let rel2 = (if ((B_dData_dString.v_endsWith ".vuna") rel1) then (((B_dData_dString.v_substring 0) (bi_natFromInt ((String.length rel1) - 5))) rel1) else rel1) in ((B_dData_dString.v_join ".") (v_splitSlash rel2)))))

# 406 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_findPkgRootGo = (fun (dtb_u_u114 : string) (dtb_u_u117 : int) (dtb_u_u118 : string) -> (if (dtb_u_u117 <= 0) then (let dtb_u_u120 = { B_dData_dPair.f_Pair_first = ""; B_dData_dPair.f_Pair_second = "" } in (Obj.repr ((fun (dtb_u_u121 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u120)))) else (let dtb_u_u122 = (if (dtb_u_u118 = "/") then "/vuna.toml" else (dtb_u_u118 ^ "/vuna.toml")) in (Obj.repr ((fun (dtb_u_u127 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u130 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u114) dtb_u_u122) dtb_u_u127) in (if dtb_u_u130 then (let dtb_u_u138 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u114) dtb_u_u122) dtb_u_u127) in (let dtb_u_u139 = (match ((Frontend_dManifest.v_parseManifest dtb_u_u122) dtb_u_u138) with
  | Base_dDiag.C_Check_OkC (dtb_u_u143) -> (match (dtb_u_u143).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u144) -> dtb_u_u144
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u145) -> ""
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u141 = { B_dData_dPair.f_Pair_first = dtb_u_u118; B_dData_dPair.f_Pair_second = dtb_u_u139 } in dtb_u_u141))) else (if (if (dtb_u_u118 = "/") then true else (dtb_u_u118 = ".")) then (let dtb_u_u147 = { B_dData_dPair.f_Pair_first = ""; B_dData_dPair.f_Pair_second = "" } in dtb_u_u147) else ((Obj.magic (((v_findPkgRootGo dtb_u_u114) (dtb_u_u117 - 1)) (v_dirOf dtb_u_u118))) dtb_u_u127))))))))))
# 406 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_findPkgRootGo_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u120 = { B_dData_dPair.f_Pair_first = ""; B_dData_dPair.f_Pair_second = "" } in dtb_u_u120) else (let dtb_u_u122 = (if (dir = "/") then "/vuna.toml" else (dir ^ "/vuna.toml")) in (let dtb_u_u130 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u122) _u_ueffTok) in (if dtb_u_u130 then (let dtb_u_u138 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u122) _u_ueffTok) in (let dtb_u_u139 = (match ((Frontend_dManifest.v_parseManifest dtb_u_u122) dtb_u_u138) with
  | Base_dDiag.C_Check_OkC (dtb_u_u143) -> (match (dtb_u_u143).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u144) -> dtb_u_u144
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u145) -> ""
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u141 = { B_dData_dPair.f_Pair_first = dir; B_dData_dPair.f_Pair_second = dtb_u_u139 } in dtb_u_u141))) else (if (if (dir = "/") then true else (dir = ".")) then (let dtb_u_u147 = { B_dData_dPair.f_Pair_first = ""; B_dData_dPair.f_Pair_second = "" } in dtb_u_u147) else ((Obj.magic (((v_findPkgRootGo nFs) (fuel - 1)) (v_dirOf dir))) _u_ueffTok)))))))

# 429 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_sourceRefEff = (fun (dtb_u_u149 : string) (dtb_u_u150 : string) (dtb_u_u154 : string) -> (Obj.repr ((fun (dtb_u_u159 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u162 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u150) dtb_u_u154) dtb_u_u159) in (let dtb_u_u170 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u149) dtb_u_u162) dtb_u_u159) in (let dtb_u_u176 = Obj.obj ((if dtb_u_u170 then (Obj.repr ((fun (dtb_u_u182 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u185 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u149) dtb_u_u162) dtb_u_u182) in (let dtb_u_u187 = (string_of_int (Loader_dFingerprint.v_textHashOf dtb_u_u185)) in dtb_u_u187))))) else (let dtb_u_u190 = "" in (Obj.repr ((fun (dtb_u_u191 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u190)))))) in (let dtb_u_u192 = (dtb_u_u176 dtb_u_u159) in (let dtb_u_u200 = ((((v_findPkgRootGo_u_udirect dtb_u_u149) 12) (v_dirOf dtb_u_u162)) dtb_u_u159) in (let dtb_u_u201 = (B_dData_dPair.v_firstOf dtb_u_u200) in (let dtb_u_u202 = (B_dData_dPair.v_secondOf dtb_u_u200) in (let dtb_u_u203 = (if (dtb_u_u201 = "") then dtb_u_u154 else ((v_stripPathPrefix dtb_u_u201) dtb_u_u162)) in (let dtb_u_u205 = { Base_dDiag_dFormat.f_SourceRef_srcFile = dtb_u_u154; Base_dDiag_dFormat.f_SourceRef_srcDigest = dtb_u_u192; Base_dDiag_dFormat.f_SourceRef_srcPackage = dtb_u_u202; Base_dDiag_dFormat.f_SourceRef_srcModule = (v_moduleOfRel dtb_u_u203); Base_dDiag_dFormat.f_SourceRef_srcRelPath = dtb_u_u203 } in dtb_u_u205)))))))))))))

# 429 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_sourceRefEff_u_udirect = (fun (nFs : string) (nEnv : string) (file : string) _u_ueffTok -> (let dtb_u_u162 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) file) _u_ueffTok) in (let dtb_u_u170 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u162) _u_ueffTok) in (let dtb_u_u176 = Obj.obj ((if dtb_u_u170 then (Obj.repr ((fun (dtb_u_u182 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u185 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u162) dtb_u_u182) in (let dtb_u_u187 = (string_of_int (Loader_dFingerprint.v_textHashOf dtb_u_u185)) in dtb_u_u187))))) else (let dtb_u_u190 = "" in (Obj.repr ((fun (dtb_u_u191 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u190)))))) in (let dtb_u_u192 = (dtb_u_u176 _u_ueffTok) in (let dtb_u_u200 = ((((v_findPkgRootGo_u_udirect nFs) 12) (v_dirOf dtb_u_u162)) _u_ueffTok) in (let dtb_u_u201 = (B_dData_dPair.v_firstOf dtb_u_u200) in (let dtb_u_u202 = (B_dData_dPair.v_secondOf dtb_u_u200) in (let dtb_u_u203 = (if (dtb_u_u201 = "") then file else ((v_stripPathPrefix dtb_u_u201) dtb_u_u162)) in (let dtb_u_u205 = { Base_dDiag_dFormat.f_SourceRef_srcFile = file; Base_dDiag_dFormat.f_SourceRef_srcDigest = dtb_u_u192; Base_dDiag_dFormat.f_SourceRef_srcPackage = dtb_u_u202; Base_dDiag_dFormat.f_SourceRef_srcModule = (v_moduleOfRel dtb_u_u203); Base_dDiag_dFormat.f_SourceRef_srcRelPath = dtb_u_u203 } in dtb_u_u205))))))))))

# 448 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_sourcePairsEff = (fun (dtb_u_u207 : string) (dtb_u_u208 : string) (dtb_u_u212 : string B_dData_dList.t_List) -> (match dtb_u_u212 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u213, dtb_u_u214) -> (Obj.repr ((fun (dtb_u_u219 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u222 = ((((v_sourcePairsEff_u_udirect dtb_u_u207) dtb_u_u208) dtb_u_u214) dtb_u_u219) in (let dtb_u_u230 = ((((v_sourceRefEff_u_udirect dtb_u_u207) dtb_u_u208) dtb_u_u213) dtb_u_u219) in (let dtb_u_u232 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u230, dtb_u_u222)) in dtb_u_u232))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u235 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u236 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u235))))
  | _ -> failwith "DT: impossible branch"
))
# 448 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_sourcePairsEff_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : string B_dData_dList.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u213, dtb_u_u214) -> (let dtb_u_u222 = ((((v_sourcePairsEff_u_udirect nFs) nEnv) dtb_u_u214) _u_ueffTok) in (let dtb_u_u230 = ((((v_sourceRefEff_u_udirect nFs) nEnv) dtb_u_u213) _u_ueffTok) in (let dtb_u_u232 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u230, dtb_u_u222)) in dtb_u_u232)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u235 = B_dData_dList.C_List_Nil in dtb_u_u235)
  | _ -> failwith "DT: impossible branch"
))

# 177 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_flushSarif = (fun (dtb_u_u237 : string) (dtb_u_u238 : string) (dtb_u_u239 : string) (dtb_u_u244 : int) (dtb_u_u245 : t_CliOpts) -> (let dtb_u_u246 = ((v_takeErrorDiags (dtb_u_u245).f_CliOpts_optMaxErrors) (dtb_u_u245).f_CliOpts_optSarifItems) in (if ((dtb_u_u245).f_CliOpts_optDiagFormat = "sarif") then (Obj.repr ((fun (dtb_u_u251 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u254 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u238) ((Base_dDiag_dFormat.v_renderSarif dtb_u_u246) ^ "\n")) dtb_u_u251) in (let dtb_u_u256 = dtb_u_u244 in dtb_u_u256))))) else (if ((dtb_u_u245).f_CliOpts_optDiagFormat = "json") then (if (dtb_u_u245).f_CliOpts_optWithSources then (Obj.repr ((fun (dtb_u_u262 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u265 = ((((v_sourcePairsEff_u_udirect dtb_u_u237) dtb_u_u239) (B_dData_dList.v_reverse ((v_collectLabelFiles dtb_u_u246) B_dData_dList.C_List_Nil))) dtb_u_u262) in (let dtb_u_u273 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u238) ((((Base_dDiag_dFormat.v_renderJsonListWithSources (dtb_u_u245).f_CliOpts_optDiagLang) dtb_u_u246) dtb_u_u265) ^ "\n")) dtb_u_u262) in (let dtb_u_u275 = dtb_u_u244 in dtb_u_u275)))))) else (Obj.repr ((fun (dtb_u_u281 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u284 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u238) (((Base_dDiag_dFormat.v_renderJsonList (dtb_u_u245).f_CliOpts_optDiagLang) dtb_u_u246) ^ "\n")) dtb_u_u281) in (let dtb_u_u286 = dtb_u_u244 in dtb_u_u286)))))) else (let dtb_u_u289 = dtb_u_u244 in (Obj.repr ((fun (dtb_u_u290 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u289))))))))

# 177 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_flushSarif_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (code : int) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u246 = ((v_takeErrorDiags (o).f_CliOpts_optMaxErrors) (o).f_CliOpts_optSarifItems) in (if ((o).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u254 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) ((Base_dDiag_dFormat.v_renderSarif dtb_u_u246) ^ "\n")) _u_ueffTok) in (let dtb_u_u256 = code in dtb_u_u256)) else (if ((o).f_CliOpts_optDiagFormat = "json") then (if (o).f_CliOpts_optWithSources then (let dtb_u_u265 = ((((v_sourcePairsEff_u_udirect nFs) nEnv) (B_dData_dList.v_reverse ((v_collectLabelFiles dtb_u_u246) B_dData_dList.C_List_Nil))) _u_ueffTok) in (let dtb_u_u273 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) ((((Base_dDiag_dFormat.v_renderJsonListWithSources (o).f_CliOpts_optDiagLang) dtb_u_u246) dtb_u_u265) ^ "\n")) _u_ueffTok) in (let dtb_u_u275 = code in dtb_u_u275))) else (let dtb_u_u284 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (((Base_dDiag_dFormat.v_renderJsonList (o).f_CliOpts_optDiagLang) dtb_u_u246) ^ "\n")) _u_ueffTok) in (let dtb_u_u286 = code in dtb_u_u286))) else (let dtb_u_u289 = code in dtb_u_u289)))))

# 456 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isCascadeDiag = (fun (d : Base_dDiag.t_Diagnostic) -> (match (d).Base_dDiag.f_Diagnostic_diagOrigin with
  | Base_dDiag.C_Origin_OriginCascade (dtb__70) -> true
  | Base_dDiag.C_Origin_OriginDirect -> false
  | _ -> failwith "DT: impossible branch"
))

# 463 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isTextDiagFormat = (fun (f : string) -> (if (f = "short") then true else (f = "human")))

# 466 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_visibleDiags = (fun (o : t_CliOpts) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (if (if (o).f_CliOpts_optShowCascade then true else (B_dData_dBool.v_not (v_isTextDiagFormat (o).f_CliOpts_optDiagFormat))) then ds else (let kept = ((B_dData_dList.v_filter (fun (d : Base_dDiag.t_Diagnostic) -> (B_dData_dBool.v_not (v_isCascadeDiag d)))) ds) in (if (if ((B_dData_dList.v_length kept) = 0) then ((B_dData_dList.v_length ds) > 0) else false) then ds else kept))))

# 476 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasShowWarnings = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__71, dtb__72) -> (if (if (dtb__71 = "--warnings") then true else (dtb__71 = "-W")) then true else (v_hasShowWarnings dtb__72))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 482 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasFormatFlag = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__73, dtb__74) -> (if (if (if (dtb__73 = "--json") then true else ((B_dData_dString.v_startsWith "--error-format") dtb__73)) then true else ((B_dData_dString.v_startsWith "--message-format") dtb__73)) then true else (v_hasFormatFlag dtb__74))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 495 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_stripDiagFormatGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__75, dtb__76) -> (if (dtb__75 = "--json") then (((v_stripDiagFormatGo dtb__76) mc1) (B_dData_dMaybe.C_Maybe_Just ("json"))) else (if (dtb__75 = "--error-format") then (match dtb__76 with
  | B_dData_dList.C_List__x58__x58_ (dtb__77, dtb__78) -> (((v_stripDiagFormatGo dtb__78) mc1) (B_dData_dMaybe.C_Maybe_Just (dtb__77)))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc1); B_dData_dPair.f_Pair_second = (B_dData_dMaybe.C_Maybe_Just ("short")) }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--error-format=") dtb__75) then (((v_stripDiagFormatGo dtb__76) mc1) (B_dData_dMaybe.C_Maybe_Just ((((B_dData_dString.v_substring (bi_natFromInt 15)) (bi_natFromInt ((String.length dtb__75) - 15))) dtb__75)))) else (if ((B_dData_dString.v_startsWith "--message-format=") dtb__75) then (((v_stripDiagFormatGo dtb__76) mc1) (B_dData_dMaybe.C_Maybe_Just ((((B_dData_dString.v_substring (bi_natFromInt 17)) (bi_natFromInt ((String.length dtb__75) - 17))) dtb__75)))) else (((v_stripDiagFormatGo dtb__76) (B_dData_dList.C_List__x58__x58_ (dtb__75, mc1))) mc2)))))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc1); B_dData_dPair.f_Pair_second = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 491 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripDiagFormat = (fun (args : string B_dData_dList.t_List) -> (((v_stripDiagFormatGo args) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing))

# 548 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_parseIntChars = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) (mc2 : int) (mc3 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__79, dtb__80) -> (if (if (dtb__79 >= 48) then (dtb__79 <= 57) else false) then ((((v_parseIntChars dtb__80) ((mc1 * 10) + (dtb__79 - 48))) (mc2 + 1)) mc3) else (if (mc2 = 0) then mc3 else mc1))
  | B_dData_dList.C_List_Nil -> (if (mc2 = 0) then mc3 else mc1)
  | _ -> failwith "DT: impossible branch"
))

# 544 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_parseIntOr = (fun (s : string) (fallback : int) -> ((((v_parseIntChars (B_dData_dList.dtp_unpack s)) 0) 0) fallback))

# 556 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_parseWasmOptLevel = (fun (s : string) -> (let n = ((v_parseIntOr s) (0 - 1)) in (if (if (n >= 0) then (n <= 3) else false) then (B_dData_dMaybe.C_Maybe_Just (n)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 567 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_stripMaxErrorsGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__81, dtb__82) -> (if (dtb__81 = "--max-errors") then (match dtb__82 with
  | B_dData_dList.C_List__x58__x58_ (dtb__83, dtb__84) -> (((v_stripMaxErrorsGo dtb__84) mc1) ((v_parseIntOr dtb__83) mc2))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc1); B_dData_dPair.f_Pair_second = mc2 }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--max-errors=") dtb__81) then (((v_stripMaxErrorsGo dtb__82) mc1) ((v_parseIntOr (((B_dData_dString.v_substring (bi_natFromInt 13)) (bi_natFromInt ((String.length dtb__81) - 13))) dtb__81)) mc2)) else (((v_stripMaxErrorsGo dtb__82) (B_dData_dList.C_List__x58__x58_ (dtb__81, mc1))) mc2)))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc1); B_dData_dPair.f_Pair_second = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 563 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripMaxErrors = (fun (args : string B_dData_dList.t_List) -> (((v_stripMaxErrorsGo args) B_dData_dList.C_List_Nil) 20))

# 604 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printVersion = (fun (dtb_u_u330 : string) (dtb_u_u333 : int) -> (Obj.repr ((fun (dtb_u_u338 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u341 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u330) (String.concat "" ["vuna-compiler "; Base_dVersion.v_vunaVersion; "\n"])) dtb_u_u338) in (let dtb_u_u343 = 0 in dtb_u_u343))))))

# 604 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printVersion_u_udirect = (fun (nConsole : string) (_u : int) _u_ueffTok -> (let dtb_u_u341 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["vuna-compiler "; Base_dVersion.v_vunaVersion; "\n"])) _u_ueffTok) in (let dtb_u_u343 = 0 in dtb_u_u343)))

# 611 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_anyHelp = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__87, dtb__88) -> (if (if (dtb__87 = "-h") then true else (dtb__87 = "--help")) then true else (v_anyHelp dtb__88))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 616 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_helpFor = (fun (dtb_u_u348 : string) (dtb_u_u351 : string) -> (Obj.repr ((fun (dtb_u_u356 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u359 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u348) (v_compilerUsage dtb_u_u351)) dtb_u_u356) in (let dtb_u_u361 = 0 in dtb_u_u361))))))

# 616 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_helpFor_u_udirect = (fun (nConsole : string) (prog : string) _u_ueffTok -> (let dtb_u_u359 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (v_compilerUsage prog)) _u_ueffTok) in (let dtb_u_u361 = 0 in dtb_u_u361)))

# 623 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_usageErr = (fun (dtb_u_u363 : string) (dtb_u_u366 : string) -> (Obj.repr ((fun (dtb_u_u371 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u374 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u363) (v_compilerUsage dtb_u_u366)) dtb_u_u371) in (let dtb_u_u376 = 2 in dtb_u_u376))))))

# 623 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_usageErr_u_udirect = (fun (nConsole : string) (prog : string) _u_ueffTok -> (let dtb_u_u374 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (v_compilerUsage prog)) _u_ueffTok) in (let dtb_u_u376 = 2 in dtb_u_u376)))

# 630 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_unknownCommand = (fun (dtb_u_u378 : string) (dtb_u_u381 : string) (dtb_u_u382 : string) -> (Obj.repr ((fun (dtb_u_u387 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u390 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u378) (String.concat "" ["error: unknown command "; dtb_u_u382; "\nrun "; dtb_u_u381; " help for the command list\n"])) dtb_u_u387) in (let dtb_u_u392 = 2 in dtb_u_u392))))))

# 630 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_unknownCommand_u_udirect = (fun (nConsole : string) (prog : string) (arg : string) _u_ueffTok -> (let dtb_u_u390 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: unknown command "; arg; "\nrun "; prog; " help for the command list\n"])) _u_ueffTok) in (let dtb_u_u392 = 2 in dtb_u_u392)))

# 636 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_removedCommand = (fun (dtb_u_u394 : string) (dtb_u_u397 : string) (dtb_u_u398 : string) (dtb_u_u399 : string) -> (Obj.repr ((fun (dtb_u_u404 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u407 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u394) (String.concat "" ["error: "; dtb_u_u398; " has been removed; "; dtb_u_u399; "\n"])) dtb_u_u404) in (let dtb_u_u409 = 2 in dtb_u_u409))))))

# 636 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_removedCommand_u_udirect = (fun (nConsole : string) (_uprog : string) (cmd : string) (hint : string) _u_ueffTok -> (let dtb_u_u407 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: "; cmd; " has been removed; "; hint; "\n"])) _u_ueffTok) in (let dtb_u_u409 = 2 in dtb_u_u409)))

# 644 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_dashFlag = (fun (name : string) -> ("--" ^ name))

# 647 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_removedFlagHint = (fun (flag : string) -> (if (flag = (v_dashFlag "dt")) then (B_dData_dMaybe.C_Maybe_Just ("DT is the only path; drop the flag")) else (if (flag = (v_dashFlag "package")) then (B_dData_dMaybe.C_Maybe_Just ("use build or compile")) else (if (flag = (v_dashFlag "split")) then (B_dData_dMaybe.C_Maybe_Just ("split is the only output model; use build --out OUT [DIR] or compile <pkg-dir> OUT")) else (if (flag = (v_dashFlag "root")) then (B_dData_dMaybe.C_Maybe_Just ("module resolution is decided by the nearest vuna.toml; set VUNA_BASE for standalone files")) else (if (flag = (v_dashFlag "out")) then (B_dData_dMaybe.C_Maybe_Just ("pass OUTDIR positionally to compile; build accepts --out DIR")) else (if (flag = (v_dashFlag "no-typecheck")) then (B_dData_dMaybe.C_Maybe_Just ("checking is always enabled")) else (if (flag = (v_dashFlag "typecheck")) then (B_dData_dMaybe.C_Maybe_Just ("checking is always enabled")) else (if (flag = (v_dashFlag "typed")) then (B_dData_dMaybe.C_Maybe_Just ("DT is the only path")) else B_dData_dMaybe.C_Maybe_Nothing)))))))))

# 666 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_removedFlag = (fun (dtb_u_u413 : string) (dtb_u_u416 : string) (dtb_u_u417 : string) -> (match (v_removedFlagHint dtb_u_u417) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_usageErr dtb_u_u413) dtb_u_u416)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u418) -> (Obj.repr ((fun (dtb_u_u423 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u426 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u413) (String.concat "" ["error: "; dtb_u_u417; " has been removed; "; dtb_u_u418; "\n"])) dtb_u_u423) in (let dtb_u_u428 = 2 in dtb_u_u428)))))
  | _ -> failwith "DT: impossible branch"
))

# 666 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_removedFlag_u_udirect = (fun (nConsole : string) (prog : string) (flag : string) _u_ueffTok -> (match (v_removedFlagHint flag) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((v_usageErr nConsole) prog)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u418) -> (let dtb_u_u426 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: "; flag; " has been removed; "; dtb_u_u418; "\n"])) _u_ueffTok) in (let dtb_u_u428 = 2 in dtb_u_u428))
  | _ -> failwith "DT: impossible branch"
))

# 678 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printErrText = (fun (dtb_u_u430 : string) (dtb_u_u433 : string) -> (Obj.repr ((fun (dtb_u_u438 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u441 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u430) dtb_u_u433) dtb_u_u438) in (let dtb_u_u443 = 1 in dtb_u_u443))))))

# 678 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printErrText_u_udirect = (fun (nConsole : string) (e : string) _u_ueffTok -> (let dtb_u_u441 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) e) _u_ueffTok) in (let dtb_u_u443 = 1 in dtb_u_u443)))

# 685 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_severityLabelOf = (fun (d : Base_dDiag.t_Diagnostic) -> (match (d).Base_dDiag.f_Diagnostic_diagSeverity with
  | Base_dDiag.C_Severity_SevError -> "error"
  | Base_dDiag.C_Severity_SevWarning -> "warning"
  | Base_dDiag.C_Severity_SevNote -> "note"
  | Base_dDiag.C_Severity_SevHelp -> "help"
  | _ -> failwith "DT: impossible branch"
))

# 718 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_collectSarifIn = (fun (o : t_CliOpts) (d : Base_dDiag.t_Diagnostic) -> { o with f_CliOpts_optSarifItems = ((B_dData_dList.v_append (o).f_CliOpts_optSarifItems) (B_dData_dList.C_List__x58__x58_ (d, B_dData_dList.C_List_Nil))) })

# 694 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_emitDiag = (fun (dtb_u_u448 : string) (dtb_u_u449 : string) (dtb_u_u453 : t_CliOpts) (dtb_u_u454 : string) (dtb_u_u455 : Base_dDiag.t_Diagnostic) -> (if ((dtb_u_u453).f_CliOpts_optDiagFormat = "json") then (let dtb_u_u457 = { B_dData_dPair.f_Pair_first = (v_diagExitFor dtb_u_u455); B_dData_dPair.f_Pair_second = ((v_collectSarifIn dtb_u_u453) dtb_u_u455) } in (Obj.repr ((fun (dtb_u_u458 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u457)))) else (if ((dtb_u_u453).f_CliOpts_optDiagFormat = "human") then (Obj.repr ((fun (dtb_u_u463 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u466 = ((((Base_dDiag_dFormat.v_renderHuman_u_udirect dtb_u_u448) (dtb_u_u453).f_CliOpts_optDiagLang) dtb_u_u455) dtb_u_u463) in (let dtb_u_u474 = (((v_printErrText_u_udirect dtb_u_u449) (dtb_u_u466 ^ "\n")) dtb_u_u463) in (let dtb_u_u476 = { B_dData_dPair.f_Pair_first = (v_diagExitFor dtb_u_u455); B_dData_dPair.f_Pair_second = dtb_u_u453 } in dtb_u_u476)))))) else (if ((dtb_u_u453).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u479 = { B_dData_dPair.f_Pair_first = (v_diagExitFor dtb_u_u455); B_dData_dPair.f_Pair_second = ((v_collectSarifIn dtb_u_u453) dtb_u_u455) } in (Obj.repr ((fun (dtb_u_u480 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u479)))) else (if ((dtb_u_u453).f_CliOpts_optDiagFormat = "github") then (Obj.repr ((fun (dtb_u_u485 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u488 = (((v_printErrText_u_udirect dtb_u_u449) ((Base_dDiag_dFormat.v_renderGithub dtb_u_u455) ^ "\n")) dtb_u_u485) in (let dtb_u_u490 = { B_dData_dPair.f_Pair_first = (v_diagExitFor dtb_u_u455); B_dData_dPair.f_Pair_second = dtb_u_u453 } in dtb_u_u490))))) else (Obj.repr ((fun (dtb_u_u496 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u499 = (((Base_dDiag_dFormat.v_renderShortSnippetEff_u_udirect dtb_u_u448) dtb_u_u455) dtb_u_u496) in (let dtb_u_u507 = (((v_printErrText_u_udirect dtb_u_u449) (String.concat "" [(v_severityLabelOf dtb_u_u455); ": "; dtb_u_u454; (Base_dDiag_dFormat.v_renderShort dtb_u_u455); dtb_u_u499; (Base_dDiag_dFormat.v_callFieldSuffix (dtb_u_u455).Base_dDiag.f_Diagnostic_diagFields); "\n"])) dtb_u_u496) in (let dtb_u_u509 = { B_dData_dPair.f_Pair_first = (v_diagExitFor dtb_u_u455); B_dData_dPair.f_Pair_second = dtb_u_u453 } in dtb_u_u509)))))))))))

# 694 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_emitDiag_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (d : Base_dDiag.t_Diagnostic) _u_ueffTok -> (if ((o).f_CliOpts_optDiagFormat = "json") then (let dtb_u_u457 = { B_dData_dPair.f_Pair_first = (v_diagExitFor d); B_dData_dPair.f_Pair_second = ((v_collectSarifIn o) d) } in dtb_u_u457) else (if ((o).f_CliOpts_optDiagFormat = "human") then (let dtb_u_u466 = ((((Base_dDiag_dFormat.v_renderHuman_u_udirect nFs) (o).f_CliOpts_optDiagLang) d) _u_ueffTok) in (let dtb_u_u474 = (((v_printErrText_u_udirect nConsole) (dtb_u_u466 ^ "\n")) _u_ueffTok) in (let dtb_u_u476 = { B_dData_dPair.f_Pair_first = (v_diagExitFor d); B_dData_dPair.f_Pair_second = o } in dtb_u_u476))) else (if ((o).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u479 = { B_dData_dPair.f_Pair_first = (v_diagExitFor d); B_dData_dPair.f_Pair_second = ((v_collectSarifIn o) d) } in dtb_u_u479) else (if ((o).f_CliOpts_optDiagFormat = "github") then (let dtb_u_u488 = (((v_printErrText_u_udirect nConsole) ((Base_dDiag_dFormat.v_renderGithub d) ^ "\n")) _u_ueffTok) in (let dtb_u_u490 = { B_dData_dPair.f_Pair_first = (v_diagExitFor d); B_dData_dPair.f_Pair_second = o } in dtb_u_u490)) else (let dtb_u_u499 = (((Base_dDiag_dFormat.v_renderShortSnippetEff_u_udirect nFs) d) _u_ueffTok) in (let dtb_u_u507 = (((v_printErrText_u_udirect nConsole) (String.concat "" [(v_severityLabelOf d); ": "; extra; (Base_dDiag_dFormat.v_renderShort d); dtb_u_u499; (Base_dDiag_dFormat.v_callFieldSuffix (d).Base_dDiag.f_Diagnostic_diagFields); "\n"])) _u_ueffTok) in (let dtb_u_u509 = { B_dData_dPair.f_Pair_first = (v_diagExitFor d); B_dData_dPair.f_Pair_second = o } in dtb_u_u509))))))))

# 725 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_emitDiagSeq = (fun (dtb_u_u511 : string) (dtb_u_u512 : string) (dtb_u_u516 : t_CliOpts) (dtb_u_u517 : string) (dtb_u_u518 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (match dtb_u_u518 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u519, dtb_u_u520) -> (Obj.repr ((fun (dtb_u_u525 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u528 = ((((((v_emitDiag_u_udirect dtb_u_u511) dtb_u_u512) dtb_u_u516) dtb_u_u517) dtb_u_u519) dtb_u_u525) in ((Obj.magic (((((v_emitDiagSeq dtb_u_u511) dtb_u_u512) (B_dData_dPair.v_secondOf dtb_u_u528)) dtb_u_u517) dtb_u_u520)) dtb_u_u525)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u530 = dtb_u_u516 in (Obj.repr ((fun (dtb_u_u531 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u530))))
  | _ -> failwith "DT: impossible branch"
))
# 725 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_emitDiagSeq_u_udirect = (fun (nFs : string) (nConsole : string) (mc0 : t_CliOpts) (mc1 : string) (mc2 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) _u_ueffTok -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u519, dtb_u_u520) -> (let dtb_u_u528 = ((((((v_emitDiag_u_udirect nFs) nConsole) mc0) mc1) dtb_u_u519) _u_ueffTok) in ((Obj.magic (((((v_emitDiagSeq nFs) nConsole) (B_dData_dPair.v_secondOf dtb_u_u528)) mc1) dtb_u_u520)) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u530 = mc0 in dtb_u_u530)
  | _ -> failwith "DT: impossible branch"
))

# 722 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_emitDiagRevSeq = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (((((v_emitDiagSeq nFs) nConsole) o) extra) (B_dData_dList.v_reverse ds)))

# 722 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_emitDiagRevSeq_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic (((((v_emitDiagSeq nFs) nConsole) o) extra) (B_dData_dList.v_reverse ds))) _u_ueffTok))

# 732 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiagWithPrefix = (fun (dtb_u_u540 : string) (dtb_u_u541 : string) (dtb_u_u545 : t_CliOpts) (dtb_u_u546 : string) (dtb_u_u547 : Base_dDiag.t_Diagnostic) -> (match (dtb_u_u547).Base_dDiag.f_Diagnostic_diagChildren with
  | B_dData_dList.C_List_Nil -> (((((v_emitDiag dtb_u_u540) dtb_u_u541) dtb_u_u545) dtb_u_u546) dtb_u_u547)
  | _ -> (let dtb_u_u548 = ((v_takeErrorDiags (v_maxErrorsOf dtb_u_u545)) (B_dData_dList.C_List__x58__x58_ (dtb_u_u547, ((v_visibleDiags dtb_u_u545) (dtb_u_u547).Base_dDiag.f_Diagnostic_diagChildren)))) in (Obj.repr ((fun (dtb_u_u553 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u556 = ((((((v_emitDiagRevSeq_u_udirect dtb_u_u540) dtb_u_u541) dtb_u_u545) dtb_u_u546) dtb_u_u548) dtb_u_u553) in (let dtb_u_u558 = { B_dData_dPair.f_Pair_first = (v_diagExitFor dtb_u_u547); B_dData_dPair.f_Pair_second = dtb_u_u556 } in dtb_u_u558))))))
))

# 732 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiagWithPrefix_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (d : Base_dDiag.t_Diagnostic) _u_ueffTok -> (match (d).Base_dDiag.f_Diagnostic_diagChildren with
  | B_dData_dList.C_List_Nil -> ((Obj.magic (((((v_emitDiag nFs) nConsole) o) extra) d)) _u_ueffTok)
  | _ -> (let dtb_u_u548 = ((v_takeErrorDiags (v_maxErrorsOf o)) (B_dData_dList.C_List__x58__x58_ (d, ((v_visibleDiags o) (d).Base_dDiag.f_Diagnostic_diagChildren)))) in (let dtb_u_u556 = ((((((v_emitDiagRevSeq_u_udirect nFs) nConsole) o) extra) dtb_u_u548) _u_ueffTok) in (let dtb_u_u558 = { B_dData_dPair.f_Pair_first = (v_diagExitFor d); B_dData_dPair.f_Pair_second = dtb_u_u556 } in dtb_u_u558)))
))

# 744 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiag = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (d : Base_dDiag.t_Diagnostic) -> (((((v_printDiagWithPrefix nFs) nConsole) o) "") d))

# 744 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiag_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (d : Base_dDiag.t_Diagnostic) _u_ueffTok -> ((Obj.magic (((((v_printDiagWithPrefix nFs) nConsole) o) "") d)) _u_ueffTok))

# 748 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printErr = (fun (nConsole : string) (e : string) -> ((v_printErrText nConsole) (String.concat "" ["error: "; e; "\n"])))

# 748 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printErr_u_udirect = (fun (nConsole : string) (e : string) _u_ueffTok -> ((Obj.magic ((v_printErrText nConsole) (String.concat "" ["error: "; e; "\n"]))) _u_ueffTok))

# 752 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiagList = (fun (dtb_u_u571 : string) (dtb_u_u572 : string) (dtb_u_u576 : t_CliOpts) (dtb_u_u577 : string) (dtb_u_u578 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (let dtb_u_u579 = ((v_takeErrorDiags (v_maxErrorsOf dtb_u_u576)) ((v_visibleDiags dtb_u_u576) dtb_u_u578)) in (Obj.repr ((fun (dtb_u_u584 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u587 = ((((((v_emitDiagRevSeq_u_udirect dtb_u_u571) dtb_u_u572) dtb_u_u576) dtb_u_u577) dtb_u_u579) dtb_u_u584) in (let dtb_u_u589 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = dtb_u_u587 } in dtb_u_u589)))))))

# 752 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiagList_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u579 = ((v_takeErrorDiags (v_maxErrorsOf o)) ((v_visibleDiags o) ds)) in (let dtb_u_u587 = ((((((v_emitDiagRevSeq_u_udirect nFs) nConsole) o) extra) dtb_u_u579) _u_ueffTok) in (let dtb_u_u589 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = dtb_u_u587 } in dtb_u_u589))))

# 760 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_defaultDir = (fun (mc0 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> "."
  | B_dData_dMaybe.C_Maybe_Just (dtb__120) -> dtb__120
  | _ -> failwith "DT: impossible branch"
))

# 767 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_dtPathErr = (fun (nConsole : string) (path : string) -> ((v_printErr nConsole) ("no such file or package directory: " ^ path)))

# 767 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_dtPathErr_u_udirect = (fun (nConsole : string) (path : string) _u_ueffTok -> ((Obj.magic ((v_printErr nConsole) ("no such file or package directory: " ^ path))) _u_ueffTok))

# 782 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_executablePackageAt = (fun (dtb_u_u597 : string) (dtb_u_u598 : string) (dtb_u_u602 : string) (dtb_u_u603 : string) -> (Obj.repr ((fun (dtb_u_u608 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u611 = ((((Frontend_dPackages_dPkg.v_loadPackage_u_udirect dtb_u_u597) dtb_u_u598) dtb_u_u603) dtb_u_u608) in (match dtb_u_u611 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u612) -> (let dtb_u_u614 = (Base_dDiag.C_Check_ErrC (dtb_u_u612)) in dtb_u_u614)
  | Base_dDiag.C_Check_OkC (dtb_u_u616) -> (let dtb_u_u624 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u597) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u616)) dtb_u_u608) in (if dtb_u_u624 then (let dtb_u_u626 = (Base_dDiag.C_Check_OkC (dtb_u_u616)) in dtb_u_u626) else (let dtb_u_u629 = (Base_dDiag.v_err (String.concat "" [dtb_u_u602; ": library package "; (Frontend_dPackages_dPkg.v_packageName dtb_u_u616); " has no app/Main.vuna (an executable package is required)"])) in dtb_u_u629)))
  | _ -> failwith "DT: impossible branch"
))))))

# 782 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_executablePackageAt_u_udirect = (fun (nFs : string) (nEnv : string) (label : string) (dir : string) _u_ueffTok -> (let dtb_u_u611 = ((((Frontend_dPackages_dPkg.v_loadPackage_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u611 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u612) -> (let dtb_u_u614 = (Base_dDiag.C_Check_ErrC (dtb_u_u612)) in dtb_u_u614)
  | Base_dDiag.C_Check_OkC (dtb_u_u616) -> (let dtb_u_u624 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u616)) _u_ueffTok) in (if dtb_u_u624 then (let dtb_u_u626 = (Base_dDiag.C_Check_OkC (dtb_u_u616)) in dtb_u_u626) else (let dtb_u_u629 = (Base_dDiag.v_err (String.concat "" [label; ": library package "; (Frontend_dPackages_dPkg.v_packageName dtb_u_u616); " has no app/Main.vuna (an executable package is required)"])) in dtb_u_u629)))
  | _ -> failwith "DT: impossible branch"
)))

# 771 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_executablePackage = (fun (dtb_u_u631 : string) (dtb_u_u632 : string) (dtb_u_u636 : string) (dtb_u_u637 : string) -> (Obj.repr ((fun (dtb_u_u642 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u645 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u631) dtb_u_u637) dtb_u_u642) in (if dtb_u_u645 then (let dtb_u_u653 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u631) dtb_u_u637) dtb_u_u642) in (if dtb_u_u653 then ((Obj.magic ((((v_executablePackageAt dtb_u_u631) dtb_u_u632) dtb_u_u636) dtb_u_u637)) dtb_u_u642) else (let dtb_u_u655 = (Base_dDiag.v_err (String.concat "" [dtb_u_u636; ": expected a package directory, not a file: "; dtb_u_u637])) in dtb_u_u655))) else (let dtb_u_u658 = (Base_dDiag.v_err ("no such file or package directory: " ^ dtb_u_u637)) in dtb_u_u658)))))))

# 771 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_executablePackage_u_udirect = (fun (nFs : string) (nEnv : string) (label : string) (dir : string) _u_ueffTok -> (let dtb_u_u645 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dir) _u_ueffTok) in (if dtb_u_u645 then (let dtb_u_u653 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) dir) _u_ueffTok) in (if dtb_u_u653 then ((Obj.magic ((((v_executablePackageAt nFs) nEnv) label) dir)) _u_ueffTok) else (let dtb_u_u655 = (Base_dDiag.v_err (String.concat "" [label; ": expected a package directory, not a file: "; dir])) in dtb_u_u655))) else (let dtb_u_u658 = (Base_dDiag.v_err ("no such file or package directory: " ^ dir)) in dtb_u_u658))))

# 824 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isKnownTarget = (fun (t : string) -> (if (if (t = "ocaml") then true else (t = "wasm")) then true else (t = "native")))

# 846 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileToTarget = (fun (dtb_u_u661 : string) (dtb_u_u662 : string) (dtb_u_u663 : string) (dtb_u_u664 : string) (dtb_u_u665 : string) (dtb_u_u672 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u673 : string) (dtb_u_u674 : bool) (dtb_u_u675 : string) (dtb_u_u676 : string) -> (if (dtb_u_u676 = "ocaml") then (Obj.repr ((fun (dtb_u_u681 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u684 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u661) dtb_u_u662) dtb_u_u663) dtb_u_u664) dtb_u_u665) dtb_u_u672) dtb_u_u673) dtb_u_u674) dtb_u_u675) dtb_u_u681) in (let dtb_u_u686 = (match dtb_u_u684 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u688) -> (Base_dDiag.C_Check_ErrC (dtb_u_u688))
  | Base_dDiag.C_Check_OkC (dtb_u_u689) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u689) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u686))))) else ((((((((Driver_dTarget.v_compileBackend dtb_u_u661) dtb_u_u664) dtb_u_u665) dtb_u_u672) dtb_u_u676) dtb_u_u673) dtb_u_u674) dtb_u_u675)))

# 846 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileToTarget_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) (target : string) _u_ueffTok -> (if (target = "ocaml") then (let dtb_u_u684 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) entry) printResult) outDir) _u_ueffTok) in (let dtb_u_u686 = (match dtb_u_u684 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u688) -> (Base_dDiag.C_Check_ErrC (dtb_u_u688))
  | Base_dDiag.C_Check_OkC (dtb_u_u689) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u689) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u686)) else ((Obj.magic ((((((((Driver_dTarget.v_compileBackend nFs) nEnv) nProcess) ctx) target) entry) printResult) outDir)) _u_ueffTok)))

# 934 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkSpawnArgs = (fun (o : t_CliOpts) (dir : string) -> (let head0 = (if (o).f_CliOpts_optRelease then (B_dData_dList.C_List__x58__x58_ ("check", (B_dData_dList.C_List__x58__x58_ ("--release", B_dData_dList.C_List_Nil)))) else (B_dData_dList.C_List__x58__x58_ ("check", B_dData_dList.C_List_Nil))) in (let head1 = (if (o).f_CliOpts_optFix then ((B_dData_dList.v_append head0) (B_dData_dList.C_List__x58__x58_ ("--fix", B_dData_dList.C_List_Nil))) else head0) in (let base = (if ((o).f_CliOpts_optDiagFormat = "short") then ((B_dData_dList.v_append head1) (B_dData_dList.C_List__x58__x58_ (dir, B_dData_dList.C_List_Nil))) else ((B_dData_dList.v_append head1) (B_dData_dList.C_List__x58__x58_ ("--error-format", (B_dData_dList.C_List__x58__x58_ ((o).f_CliOpts_optDiagFormat, (B_dData_dList.C_List__x58__x58_ (dir, B_dData_dList.C_List_Nil)))))))) in (let base2 = (if (o).f_CliOpts_optShowWarnings then ((B_dData_dList.v_append base) (B_dData_dList.C_List__x58__x58_ ("--warnings", B_dData_dList.C_List_Nil))) else base) in (let base3 = (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_append base2) (B_dData_dList.C_List__x58__x58_ ("--deny-warnings", B_dData_dList.C_List_Nil))) else base2) in (let langArgs = (if (o).f_CliOpts_optLangExplicit then (B_dData_dList.C_List__x58__x58_ ("--lang", (B_dData_dList.C_List__x58__x58_ ((o).f_CliOpts_optDiagLang, B_dData_dList.C_List_Nil)))) else B_dData_dList.C_List_Nil) in (let cascadeArgs = (if (o).f_CliOpts_optShowCascade then (B_dData_dList.C_List__x58__x58_ ("--show-cascade", B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil) in (let sourceArgs = (if (o).f_CliOpts_optWithSources then (B_dData_dList.C_List__x58__x58_ ("--with-sources", B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil) in (let failFastArgs = (if (o).f_CliOpts_optFailFast then (B_dData_dList.C_List__x58__x58_ ("--fail-fast", B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil) in (let explainArgs = (if (o).f_CliOpts_optExplain then (B_dData_dList.C_List__x58__x58_ ("--explain", B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil) in (let maxArgs = (if ((o).f_CliOpts_optMaxErrors > 0) then (B_dData_dList.C_List__x58__x58_ ("--max-errors", (B_dData_dList.C_List__x58__x58_ ((string_of_int (o).f_CliOpts_optMaxErrors), B_dData_dList.C_List_Nil)))) else B_dData_dList.C_List_Nil) in ((B_dData_dList.v_append base3) ((B_dData_dList.v_append langArgs) ((B_dData_dList.v_append maxArgs) ((B_dData_dList.v_append cascadeArgs) ((B_dData_dList.v_append sourceArgs) ((B_dData_dList.v_append failFastArgs) explainArgs))))))))))))))))))

# 958 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isMachineFormat = (fun (f : string) -> (if (f = "json") then true else (f = "sarif")))

# 994 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_memberCycleError = (fun (dtb_u_u704 : string) (dtb_u_u707 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u712 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u715 = (((B_dEffect_dConsole.v_consoleEprint_u_udirect dtb_u_u704) "error: workspace member dependency cycle: no runnable level\n") dtb_u_u712) in (let dtb_u_u717 = { B_dData_dPair.f_Pair_first = 2; B_dData_dPair.f_Pair_second = dtb_u_u707 } in dtb_u_u717))))))

# 994 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_memberCycleError_u_udirect = (fun (nConsole : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u715 = (((B_dEffect_dConsole.v_consoleEprint_u_udirect nConsole) "error: workspace member dependency cycle: no runnable level\n") _u_ueffTok) in (let dtb_u_u717 = { B_dData_dPair.f_Pair_first = 2; B_dData_dPair.f_Pair_second = o } in dtb_u_u717)))

# 1014 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageNameOf = (fun (p : Frontend_dPackages_dPkg.t_Package) -> (Frontend_dPackages_dPkg.v_packageName p))

# 1017 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageDepsOf = (fun (p : Frontend_dPackages_dPkg.t_Package) -> ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) (p).Frontend_dPackages_dPkg.f_Package_packageDependencies))

# 1045 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isWorkspaceRoot = (fun (pkg : Frontend_dPackages_dPkg.t_Package) -> ((pkg).Frontend_dPackages_dPkg.f_Package_packageManifest).Frontend_dManifest.f_Manifest_manifestIsWorkspace)

# 1068 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_printExplainLines = (fun (dtb_u_u722 : string) (dtb_u_u725 : string B_dData_dList.t_List) -> (match dtb_u_u725 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u726, dtb_u_u727) -> (Obj.repr ((fun (dtb_u_u732 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u735 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u722) (dtb_u_u726 ^ "\n")) dtb_u_u732) in ((Obj.magic ((v_printExplainLines dtb_u_u722) dtb_u_u727)) dtb_u_u732)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u737 = 0 in (Obj.repr ((fun (dtb_u_u738 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u737))))
  | _ -> failwith "DT: impossible branch"
))
# 1068 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_printExplainLines_u_udirect = (fun (nConsole : string) (mc0 : string B_dData_dList.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u726, dtb_u_u727) -> (let dtb_u_u735 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (dtb_u_u726 ^ "\n")) _u_ueffTok) in ((Obj.magic ((v_printExplainLines nConsole) dtb_u_u727)) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u737 = 0 in dtb_u_u737)
  | _ -> failwith "DT: impossible branch"
))

# 1075 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printExplainEff = (fun (dtb_u_u739 : string) (dtb_u_u740 : string) (dtb_u_u741 : string) (dtb_u_u742 : string) (dtb_u_u743 : string) (dtb_u_u750 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u755 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u758 = ((((((Driver_dCompile.v_explainPackageEff_u_udirect dtb_u_u739) dtb_u_u741) dtb_u_u742) dtb_u_u743) dtb_u_u750) dtb_u_u755) in ((Obj.magic ((v_printExplainLines dtb_u_u740) dtb_u_u758)) dtb_u_u755))))))

# 1075 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printExplainEff_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u758 = ((((((Driver_dCompile.v_explainPackageEff_u_udirect nFs) nClock) nEnv) nProcess) pkg) _u_ueffTok) in ((Obj.magic ((v_printExplainLines nConsole) dtb_u_u758)) _u_ueffTok)))

# 1087 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_fixableWarningCodes = (B_dData_dList.C_List__x58__x58_ ((Base_dDiagnostics_dWarning.v_warnCode (Base_dDiagnostics_dWarning.C_WarnErr_UnusedImport (""))), (B_dData_dList.C_List__x58__x58_ ((Base_dDiagnostics_dWarning.v_warnCode (Base_dDiagnostics_dWarning.C_WarnErr_UnusedBinder (""))), (B_dData_dList.C_List__x58__x58_ ((Base_dDiagnostics_dWarning.v_warnCode (Base_dDiagnostics_dWarning.C_WarnErr_WarnRedundantCtorBranch (""))), (B_dData_dList.C_List__x58__x58_ ((Base_dDiagnostics_dWarning.v_warnCode (Base_dDiagnostics_dWarning.C_WarnErr_WarnRedundantLiteralBranch (""))), (B_dData_dList.C_List__x58__x58_ ((Base_dDiagnostics_dWarning.v_warnCode Base_dDiagnostics_dWarning.C_WarnErr_WarnBranchAfterCatchAll), B_dData_dList.C_List_Nil))))))))))

# 1105 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_memCodeOf = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__143, dtb__144) -> (if (mc0 = dtb__143) then true else ((v_memCodeOf mc0) dtb__144))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1097 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_fixableWarning = (fun (d : Base_dDiag.t_Diagnostic) -> (match (d).Base_dDiag.f_Diagnostic_diagSeverity with
  | Base_dDiag.C_Severity_SevWarning -> (let c = (d).Base_dDiag.f_Diagnostic_diagCode in ((v_memCodeOf c) v_fixableWarningCodes))
  | _ -> false
))

# 1109 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_applicableEdits = (fun (s : Base_dDiag.t_Suggestion) -> (match (s).Base_dDiag.f_Suggestion_suggestionApplicability with
  | Base_dDiag.C_Applicability_MachineApplicable -> (s).Base_dDiag.f_Suggestion_suggestionEdits
  | _ -> B_dData_dList.C_List_Nil
))

# 1115 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_fixableEditsOf = (fun (d : Base_dDiag.t_Diagnostic) -> (if (v_fixableWarning d) then ((B_dData_dList.v_concatMap v_applicableEdits) (d).Base_dDiag.f_Diagnostic_diagSuggestions) else B_dData_dList.C_List_Nil))

# 1118 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_collectFixableEdits = (fun (mc0 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__145, dtb__146) -> ((B_dData_dList.v_append (v_fixableEditsOf dtb__145)) (v_collectFixableEdits dtb__146))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1126 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_addEditByFile = (fun (mc0 : string) (mc1 : Base_dDiag.t_DiagEdit) (mc2 : (string, Base_dDiag.t_DiagEdit B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__147, dtb__148) -> (match dtb__147 with
  | { B_dData_dPair.f_Pair_first = dtb__149; B_dData_dPair.f_Pair_second = dtb__150 } -> (if (dtb__149 = mc0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__149; B_dData_dPair.f_Pair_second = (B_dData_dList.C_List__x58__x58_ (mc1, dtb__150)) }, dtb__148)) else (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__149; B_dData_dPair.f_Pair_second = dtb__150 }, (((v_addEditByFile mc0) mc1) dtb__148))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = (B_dData_dList.C_List__x58__x58_ (mc1, B_dData_dList.C_List_Nil)) }, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1122 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_groupEditsByFile = (fun (mc0 : Base_dDiag.t_DiagEdit B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__151, dtb__152) -> (((v_addEditByFile ((dtb__151).Base_dDiag.f_DiagEdit_editSpan).Base_dSource.f_Span_spanFile) dtb__151) (v_groupEditsByFile dtb__152))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1138 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isLineSpace = (fun (c : int) -> (if (c = 32) then true else (c = 9)))

# 1141 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_allLineSpaceChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__153, dtb__154) -> (if (v_isLineSpace dtb__153) then (v_allLineSpaceChars dtb__154) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1145 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_allLineSpace = (fun (s : string) -> (v_allLineSpaceChars (B_dData_dList.dtp_unpack s)))

# 1152 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_lineStartBeforeGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) (mc2 : int) (mc3 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__155, dtb__156) -> (if (mc1 >= mc3) then mc2 else (if (dtb__155 = 10) then ((((v_lineStartBeforeGo dtb__156) (mc1 + 1)) (mc1 + 1)) mc3) else ((((v_lineStartBeforeGo dtb__156) (mc1 + 1)) mc2) mc3)))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 1149 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_lineStartBefore = (fun (text : string) (off : int) -> ((((v_lineStartBeforeGo (B_dData_dList.dtp_unpack text)) 0) 0) off))

# 1166 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_lineEndAfterGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__157, dtb__158) -> (if (if (mc1 >= mc2) then (dtb__157 = 10) else false) then mc1 else (((v_lineEndAfterGo dtb__158) (mc1 + 1)) mc2))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1163 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_lineEndAfter = (fun (text : string) (off : int) -> (((v_lineEndAfterGo (B_dData_dList.dtp_unpack text)) 0) off))

# 1175 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_offsetAtLineColGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) (mc2 : int) (mc3 : int) (mc4 : int) (mc5 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__159, dtb__160) -> (if (if (mc1 = mc3) then (mc2 = mc4) else false) then mc5 else (if (dtb__159 = 10) then ((((((v_offsetAtLineColGo dtb__160) (mc1 + 1)) 1) mc3) mc4) (mc5 + 1)) else ((((((v_offsetAtLineColGo dtb__160) mc1) (mc2 + 1)) mc3) mc4) (mc5 + 1))))
  | B_dData_dList.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))

# 1172 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_offsetAtLineCol = (fun (text : string) (line : int) (col : int) -> ((((((v_offsetAtLineColGo (B_dData_dList.dtp_unpack text)) 1) 1) line) col) 0))

# 1187 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_editStartOffset = (fun (text : string) (sp : Base_dSource.t_Span) -> (if ((sp).Base_dSource.f_Span_spanStartLine > 0) then (((v_offsetAtLineCol text) (sp).Base_dSource.f_Span_spanStartLine) (sp).Base_dSource.f_Span_spanStartCol) else (sp).Base_dSource.f_Span_spanStartOffset))

# 1194 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_editEndOffset = (fun (text : string) (sp : Base_dSource.t_Span) -> (if ((sp).Base_dSource.f_Span_spanEndLine > 0) then (((v_offsetAtLineCol text) (sp).Base_dSource.f_Span_spanEndLine) (sp).Base_dSource.f_Span_spanEndCol) else (sp).Base_dSource.f_Span_spanEndOffset))

# 1199 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_rangeEditOf = (fun (text : string) (e : Base_dDiag.t_DiagEdit) -> (let sp = (e).Base_dDiag.f_DiagEdit_editSpan in (let start = ((v_editStartOffset text) sp) in (let end_ = ((v_editEndOffset text) sp) in (if (if (if (if ((e).Base_dDiag.f_DiagEdit_editNewText = "") then (start >= 0) else false) then (end_ >= start) else false) then (end_ <= (String.length text)) else false) then (let lineStart = ((v_lineStartBefore text) start) in (let lineEnd = ((v_lineEndAfter text) end_) in (let before = (((dtp_substring lineStart) (start - lineStart)) text) in (let after = (((dtp_substring end_) (lineEnd - end_)) text) in (if (if (v_allLineSpace before) then (v_allLineSpace after) else false) then (let stop = (if (if (lineEnd < (String.length text)) then ((((dtp_substring lineEnd) 1) text) = "\n") else false) then (lineEnd + 1) else lineEnd) in { f_RangeEdit_reStart = lineStart; f_RangeEdit_reEnd = stop; f_RangeEdit_reText = "" }) else { f_RangeEdit_reStart = start; f_RangeEdit_reEnd = end_; f_RangeEdit_reText = (e).Base_dDiag.f_DiagEdit_editNewText }))))) else { f_RangeEdit_reStart = start; f_RangeEdit_reEnd = end_; f_RangeEdit_reText = (e).Base_dDiag.f_DiagEdit_editNewText })))))

# 1224 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_insertRangeDesc = (fun (mc0 : t_RangeEdit) (mc1 : t_RangeEdit B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__161, dtb__162) -> (if ((mc0).f_RangeEdit_reStart > (dtb__161).f_RangeEdit_reStart) then (B_dData_dList.C_List__x58__x58_ (mc0, (B_dData_dList.C_List__x58__x58_ (dtb__161, dtb__162)))) else (B_dData_dList.C_List__x58__x58_ (dtb__161, ((v_insertRangeDesc mc0) dtb__162))))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ (mc0, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1220 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_sortRangesDesc = (fun (mc0 : t_RangeEdit B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__163, dtb__164) -> ((v_insertRangeDesc dtb__163) (v_sortRangesDesc dtb__164))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1237 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_applyRangesGo = (fun (mc0 : int) (mc1 : string) (mc2 : t_RangeEdit B_dData_dList.t_List) (mc3 : int) (mc4 : int) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__165, dtb__166) -> (if (if (if (if ((dtb__165).f_RangeEdit_reStart < 0) then true else ((dtb__165).f_RangeEdit_reEnd < (dtb__165).f_RangeEdit_reStart)) then true else ((dtb__165).f_RangeEdit_reEnd > mc3)) then true else ((dtb__165).f_RangeEdit_reEnd > mc0)) then (((((v_applyRangesGo mc0) mc1) dtb__166) mc3) mc4) else (let prefix = (((dtp_substring 0) (dtb__165).f_RangeEdit_reStart) mc1) in (let suffix = (((dtp_substring (dtb__165).f_RangeEdit_reEnd) ((String.length mc1) - (dtb__165).f_RangeEdit_reEnd)) mc1) in (((((v_applyRangesGo mc0) (String.concat "" [prefix; (dtb__165).f_RangeEdit_reText; suffix])) dtb__166) (dtb__165).f_RangeEdit_reStart) (mc4 + 1)))))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = mc4; B_dData_dPair.f_Pair_second = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 1231 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_applyEditsText = (fun (text : string) (edits : Base_dDiag.t_DiagEdit B_dData_dList.t_List) -> (let ranges = (v_sortRangesDesc ((B_dData_dList.v_map (v_rangeEditOf text)) edits)) in (((((v_applyRangesGo (String.length text)) text) ranges) (String.length text)) 0)))

# 1253 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_preparedPath = (fun (p : t_PreparedFix) -> (p).f_PreparedFix_pfPath)

# 1256 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_prepareFileFix = (fun (dtb_u_u845 : string) (dtb_u_u848 : string) (dtb_u_u849 : Base_dDiag.t_DiagEdit B_dData_dList.t_List) -> (if (dtb_u_u848 = "") then (let dtb_u_u851 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u852 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u851)))) else (Obj.repr ((fun (dtb_u_u857 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u860 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u845) dtb_u_u848) dtb_u_u857) in (let dtb_u_u861 = ((v_applyEditsText dtb_u_u860) dtb_u_u849) in (match dtb_u_u861 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u862; B_dData_dPair.f_Pair_second = dtb_u_u863 } -> (if (dtb_u_u862 = 0) then (let dtb_u_u865 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u865) else (match ((Frontend_dParser.v_parseSource dtb_u_u848) dtb_u_u863) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u867) -> (let dtb_u_u869 = (Base_dDiag.C_Check_ErrC (dtb_u_u867)) in dtb_u_u869)
  | Base_dDiag.C_Check_OkC (dtb_u_u871) -> (let dtb_u_u873 = (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ f_PreparedFix_pfPath = dtb_u_u848; f_PreparedFix_pfText = dtb_u_u863; f_PreparedFix_pfCount = dtb_u_u862 }, B_dData_dList.C_List_Nil)))) in dtb_u_u873)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))))

# 1256 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_prepareFileFix_u_udirect = (fun (nFs : string) (path : string) (edits : Base_dDiag.t_DiagEdit B_dData_dList.t_List) _u_ueffTok -> (if (path = "") then (let dtb_u_u851 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u851) else (let dtb_u_u860 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) path) _u_ueffTok) in (let dtb_u_u861 = ((v_applyEditsText dtb_u_u860) edits) in (match dtb_u_u861 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u862; B_dData_dPair.f_Pair_second = dtb_u_u863 } -> (if (dtb_u_u862 = 0) then (let dtb_u_u865 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u865) else (match ((Frontend_dParser.v_parseSource path) dtb_u_u863) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u867) -> (let dtb_u_u869 = (Base_dDiag.C_Check_ErrC (dtb_u_u867)) in dtb_u_u869)
  | Base_dDiag.C_Check_OkC (dtb_u_u871) -> (let dtb_u_u873 = (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ f_PreparedFix_pfPath = path; f_PreparedFix_pfText = dtb_u_u863; f_PreparedFix_pfCount = dtb_u_u862 }, B_dData_dList.C_List_Nil)))) in dtb_u_u873)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))

# 1270 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_prepareGroups = (fun (dtb_u_u875 : string) (dtb_u_u878 : (string, Base_dDiag.t_DiagEdit B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (dtb_u_u879 : t_PreparedFix B_dData_dList.t_List) -> (match dtb_u_u878 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u880, dtb_u_u881) -> (match dtb_u_u880 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u882; B_dData_dPair.f_Pair_second = dtb_u_u883 } -> (Obj.repr ((fun (dtb_u_u888 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u891 = ((((v_prepareFileFix_u_udirect dtb_u_u875) dtb_u_u882) dtb_u_u883) dtb_u_u888) in (match dtb_u_u891 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u892) -> (let dtb_u_u894 = (Base_dDiag.C_Check_ErrC (dtb_u_u892)) in dtb_u_u894)
  | Base_dDiag.C_Check_OkC (dtb_u_u896) -> ((Obj.magic (((v_prepareGroups dtb_u_u875) dtb_u_u881) ((B_dData_dList.v_append dtb_u_u879) dtb_u_u896))) dtb_u_u888)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u898 = (Base_dDiag.C_Check_OkC (dtb_u_u879)) in (Obj.repr ((fun (dtb_u_u899 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u898))))
  | _ -> failwith "DT: impossible branch"
))
# 1270 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_prepareGroups_u_udirect = (fun (nFs : string) (mc0 : (string, Base_dDiag.t_DiagEdit B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : t_PreparedFix B_dData_dList.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u880, dtb_u_u881) -> (match dtb_u_u880 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u882; B_dData_dPair.f_Pair_second = dtb_u_u883 } -> (let dtb_u_u891 = ((((v_prepareFileFix_u_udirect nFs) dtb_u_u882) dtb_u_u883) _u_ueffTok) in (match dtb_u_u891 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u892) -> (let dtb_u_u894 = (Base_dDiag.C_Check_ErrC (dtb_u_u892)) in dtb_u_u894)
  | Base_dDiag.C_Check_OkC (dtb_u_u896) -> ((Obj.magic (((v_prepareGroups nFs) dtb_u_u881) ((B_dData_dList.v_append mc1) dtb_u_u896))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u898 = (Base_dDiag.C_Check_OkC (mc1)) in dtb_u_u898)
  | _ -> failwith "DT: impossible branch"
))

# 1279 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_writePrepared = (fun (dtb_u_u900 : string) (dtb_u_u903 : t_PreparedFix B_dData_dList.t_List) (dtb_u_u904 : int) -> (match dtb_u_u903 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u905, dtb_u_u906) -> (Obj.repr ((fun (dtb_u_u911 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u914 = ((((B_dEffect_dFs.v_fsWriteFileAtomic_u_udirect dtb_u_u900) (dtb_u_u905).f_PreparedFix_pfPath) (dtb_u_u905).f_PreparedFix_pfText) dtb_u_u911) in ((Obj.magic (((v_writePrepared dtb_u_u900) dtb_u_u906) (dtb_u_u904 + (dtb_u_u905).f_PreparedFix_pfCount))) dtb_u_u911)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u916 = (Base_dDiag.C_Check_OkC (dtb_u_u904)) in (Obj.repr ((fun (dtb_u_u917 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u916))))
  | _ -> failwith "DT: impossible branch"
))
# 1279 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_writePrepared_u_udirect = (fun (nFs : string) (mc0 : t_PreparedFix B_dData_dList.t_List) (mc1 : int) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u905, dtb_u_u906) -> (let dtb_u_u914 = ((((B_dEffect_dFs.v_fsWriteFileAtomic_u_udirect nFs) (dtb_u_u905).f_PreparedFix_pfPath) (dtb_u_u905).f_PreparedFix_pfText) _u_ueffTok) in ((Obj.magic (((v_writePrepared nFs) dtb_u_u906) (mc1 + (dtb_u_u905).f_PreparedFix_pfCount))) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u916 = (Base_dDiag.C_Check_OkC (mc1)) in dtb_u_u916)
  | _ -> failwith "DT: impossible branch"
))

# 1288 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_applyFixableWarnings = (fun (dtb_u_u918 : string) (dtb_u_u921 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (match (v_collectFixableEdits dtb_u_u921) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u923 = (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil })) in (Obj.repr ((fun (dtb_u_u924 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u923))))
  | dtb_u_u925 -> (Obj.repr ((fun (dtb_u_u930 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u933 = ((((v_prepareGroups_u_udirect dtb_u_u918) (v_groupEditsByFile dtb_u_u925)) B_dData_dList.C_List_Nil) dtb_u_u930) in (match dtb_u_u933 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u934) -> (let dtb_u_u936 = (Base_dDiag.C_Check_ErrC (dtb_u_u934)) in dtb_u_u936)
  | Base_dDiag.C_Check_OkC (dtb_u_u938) -> (let dtb_u_u946 = ((((v_writePrepared_u_udirect dtb_u_u918) dtb_u_u938) 0) dtb_u_u930) in (let dtb_u_u948 = (match dtb_u_u946 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u950) -> (Base_dDiag.C_Check_ErrC (dtb_u_u950))
  | Base_dDiag.C_Check_OkC (dtb_u_u951) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u951; B_dData_dPair.f_Pair_second = ((B_dData_dList.v_map v_preparedPath) dtb_u_u938) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u948))
  | _ -> failwith "DT: impossible branch"
)))))
))

# 1288 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_applyFixableWarnings_u_udirect = (fun (nFs : string) (ws : Base_dDiag.t_Diagnostic B_dData_dList.t_List) _u_ueffTok -> (match (v_collectFixableEdits ws) with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u923 = (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil })) in dtb_u_u923)
  | dtb_u_u925 -> (let dtb_u_u933 = ((((v_prepareGroups_u_udirect nFs) (v_groupEditsByFile dtb_u_u925)) B_dData_dList.C_List_Nil) _u_ueffTok) in (match dtb_u_u933 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u934) -> (let dtb_u_u936 = (Base_dDiag.C_Check_ErrC (dtb_u_u934)) in dtb_u_u936)
  | Base_dDiag.C_Check_OkC (dtb_u_u938) -> (let dtb_u_u946 = ((((v_writePrepared_u_udirect nFs) dtb_u_u938) 0) _u_ueffTok) in (let dtb_u_u948 = (match dtb_u_u946 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u950) -> (Base_dDiag.C_Check_ErrC (dtb_u_u950))
  | Base_dDiag.C_Check_OkC (dtb_u_u951) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u951; B_dData_dPair.f_Pair_second = ((B_dData_dList.v_map v_preparedPath) dtb_u_u938) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u948))
  | _ -> failwith "DT: impossible branch"
))
))

# 1307 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishPackageWarnings = (fun (dtb_u_u952 : string) (dtb_u_u953 : string) (dtb_u_u957 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u958 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (dtb_u_u959 : t_CliOpts) -> (let dtb_u_u960 = (if (if (if (dtb_u_u959).f_CliOpts_optShowWarnings then true else (dtb_u_u959).f_CliOpts_optDenyWarnings) then true else (dtb_u_u959).f_CliOpts_optFix) then dtb_u_u958 else B_dData_dList.C_List_Nil) in (let dtb_u_u961 = (if (if (dtb_u_u959).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u958) > 0) else false) then 1 else 0) in (Obj.repr ((fun (dtb_u_u966 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u969 = ((((((v_printDiagList_u_udirect dtb_u_u952) dtb_u_u953) dtb_u_u959) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u957); "] "])) dtb_u_u960) dtb_u_u966) in (let dtb_u_u971 = { B_dData_dPair.f_Pair_first = dtb_u_u961; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u969) } in dtb_u_u971))))))))

# 1307 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishPackageWarnings_u_udirect = (fun (nFs : string) (nConsole : string) (pkg : Frontend_dPackages_dPkg.t_Package) (ws : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u960 = (if (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then true else (o).f_CliOpts_optFix) then ws else B_dData_dList.C_List_Nil) in (let dtb_u_u961 = (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length ws) > 0) else false) then 1 else 0) in (let dtb_u_u969 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u960) _u_ueffTok) in (let dtb_u_u971 = { B_dData_dPair.f_Pair_first = dtb_u_u961; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u969) } in dtb_u_u971)))))

# 1318 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkFixPasses = 8

# 1353 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_countFailures = (fun (mc0 : int) (mc1 : int B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__196, dtb__197) -> (if (dtb__196 = 0) then ((v_countFailures mc0) dtb__197) else ((v_countFailures 1) dtb__197))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1021 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkMembersParallel = (fun (dtb_u_u977 : string) (dtb_u_u978 : string) (dtb_u_u979 : string) (dtb_u_u980 : string) (dtb_u_u981 : string) (dtb_u_u982 : string) (dtb_u_u983 : string) (dtb_u_u992 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u993 : int) (dtb_u_u994 : t_CliOpts) -> (match dtb_u_u992 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u996 = { B_dData_dPair.f_Pair_first = dtb_u_u993; B_dData_dPair.f_Pair_second = dtb_u_u994 } in (Obj.repr ((fun (dtb_u_u997 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u996))))
  | _ -> (Obj.repr ((fun (dtb_u_u1002 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1017 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1005 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u1010 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1013 = (((B_dEffect_dProcess.v_processSpawn_u_udirect dtb_u_u981) ((v_checkSpawnArgs dtb_u_u994) (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1005))) dtb_u_u1010) in (let dtb_u_u1015 = { B_dData_dPair.f_Pair_first = dtb_u_u1005; B_dData_dPair.f_Pair_second = dtb_u_u1013 } in dtb_u_u1015))))))) dtb_u_u992) dtb_u_u1002) in (let dtb_u_u1026 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1025 : (Frontend_dPackages_dPkg.t_Package, int) B_dData_dPair.t_Pair) -> ((B_dEffect_dProcess.v_processWait dtb_u_u981) (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u1025))))) dtb_u_u1017) dtb_u_u1002) in (let dtb_u_u1028 = { B_dData_dPair.f_Pair_first = ((v_countFailures dtb_u_u993) dtb_u_u1026); B_dData_dPair.f_Pair_second = dtb_u_u994 } in dtb_u_u1028))))))
))

# 1021 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkMembersParallel_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u996 = { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = mc2 } in dtb_u_u996)
  | _ -> (let dtb_u_u1017 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1005 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u1010 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1013 = (((B_dEffect_dProcess.v_processSpawn_u_udirect nProcess) ((v_checkSpawnArgs mc2) (Frontend_dPackages_dPkg.v_packageDir dtb_u_u1005))) dtb_u_u1010) in (let dtb_u_u1015 = { B_dData_dPair.f_Pair_first = dtb_u_u1005; B_dData_dPair.f_Pair_second = dtb_u_u1013 } in dtb_u_u1015))))))) mc0) _u_ueffTok) in (let dtb_u_u1026 = (((Base_dWalk.v_mapEff_u_udirect (fun (dtb_u_u1025 : (Frontend_dPackages_dPkg.t_Package, int) B_dData_dPair.t_Pair) -> ((B_dEffect_dProcess.v_processWait nProcess) (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u1025))))) dtb_u_u1017) _u_ueffTok) in (let dtb_u_u1028 = { B_dData_dPair.f_Pair_first = ((v_countFailures mc1) dtb_u_u1026); B_dData_dPair.f_Pair_second = mc2 } in dtb_u_u1028)))
))

# 1007 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_runMemberLayers = (fun (dtb_u_u1030 : string) (dtb_u_u1031 : string) (dtb_u_u1032 : string) (dtb_u_u1033 : string) (dtb_u_u1034 : string) (dtb_u_u1035 : string) (dtb_u_u1036 : string) (dtb_u_u1045 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List B_dData_dList.t_List) (dtb_u_u1046 : int) (dtb_u_u1047 : t_CliOpts) -> (match dtb_u_u1045 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1048, dtb_u_u1049) -> (Obj.repr ((fun (dtb_u_u1054 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1057 = (((((((((((v_checkMembersParallel_u_udirect dtb_u_u1030) dtb_u_u1031) dtb_u_u1032) dtb_u_u1033) dtb_u_u1034) dtb_u_u1035) dtb_u_u1036) dtb_u_u1048) dtb_u_u1046) dtb_u_u1047) dtb_u_u1054) in ((Obj.magic ((((((((((v_runMemberLayers dtb_u_u1030) dtb_u_u1031) dtb_u_u1032) dtb_u_u1033) dtb_u_u1034) dtb_u_u1035) dtb_u_u1036) dtb_u_u1049) (B_dData_dPair.v_firstOf dtb_u_u1057)) (B_dData_dPair.v_secondOf dtb_u_u1057))) dtb_u_u1054)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1059 = { B_dData_dPair.f_Pair_first = dtb_u_u1046; B_dData_dPair.f_Pair_second = dtb_u_u1047 } in (Obj.repr ((fun (dtb_u_u1060 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1059))))
  | _ -> failwith "DT: impossible branch"
))
# 1007 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_runMemberLayers_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1048, dtb_u_u1049) -> (let dtb_u_u1057 = (((((((((((v_checkMembersParallel_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u1048) mc1) mc2) _u_ueffTok) in ((Obj.magic ((((((((((v_runMemberLayers nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u1049) (B_dData_dPair.v_firstOf dtb_u_u1057)) (B_dData_dPair.v_secondOf dtb_u_u1057))) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1059 = { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = mc2 } in dtb_u_u1059)
  | _ -> failwith "DT: impossible branch"
))

# 1001 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkMemberLayers = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (members : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (code : int) (o : t_CliOpts) -> (match (((Loader_dClosure.v_topoLayers v_packageNameOf) v_packageDepsOf) members) with
  | Base_dDiag.C_Check_ErrC (dtb__208) -> ((v_memberCycleError nConsole) o)
  | Base_dDiag.C_Check_OkC (dtb__209) -> ((((((((((v_runMemberLayers nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb__209) code) o)
  | _ -> failwith "DT: impossible branch"
))

# 1001 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkMemberLayers_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (members : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (code : int) (o : t_CliOpts) _u_ueffTok -> (match (((Loader_dClosure.v_topoLayers v_packageNameOf) v_packageDepsOf) members) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1079) -> ((Obj.magic ((v_memberCycleError nConsole) o)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1080) -> ((Obj.magic ((((((((((v_runMemberLayers nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u1080) code) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1375 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isModuleFileEntry = (fun (dtb_u_u1081 : string) (dtb_u_u1082 : string) (dtb_u_u1083 : string) (dtb_u_u1088 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1089 : string) -> (if (Loader_dModules.v_isEntryModulePath dtb_u_u1089) then (let dtb_u_u1091 = false in (Obj.repr ((fun (dtb_u_u1092 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1091)))) else ((((Driver_dDt.v_dtFileHasModuleHeader dtb_u_u1081) dtb_u_u1082) dtb_u_u1083) dtb_u_u1089)))

# 1375 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isModuleFileEntry_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (_uctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) _u_ueffTok -> (if (Loader_dModules.v_isEntryModulePath path) then (let dtb_u_u1091 = false in dtb_u_u1091) else ((Obj.magic ((((Driver_dDt.v_dtFileHasModuleHeader nFs) nEnv) nProcess) path)) _u_ueffTok)))

# 1380 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishFileWarnings = (fun (dtb_u_u1093 : string) (dtb_u_u1094 : string) (dtb_u_u1098 : string) (dtb_u_u1099 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (dtb_u_u1100 : t_CliOpts) -> (let dtb_u_u1101 = (if (if (if (dtb_u_u1100).f_CliOpts_optShowWarnings then true else (dtb_u_u1100).f_CliOpts_optDenyWarnings) then true else (dtb_u_u1100).f_CliOpts_optFix) then dtb_u_u1099 else B_dData_dList.C_List_Nil) in (let dtb_u_u1102 = (if (if (dtb_u_u1100).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1099) > 0) else false) then 1 else 0) in (Obj.repr ((fun (dtb_u_u1107 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1110 = ((((((v_printDiagList_u_udirect dtb_u_u1093) dtb_u_u1094) dtb_u_u1100) "") dtb_u_u1101) dtb_u_u1107) in (let dtb_u_u1112 = { B_dData_dPair.f_Pair_first = dtb_u_u1102; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1110) } in dtb_u_u1112))))))))

# 1380 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishFileWarnings_u_udirect = (fun (nFs : string) (nConsole : string) (_upath : string) (ws : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1101 = (if (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then true else (o).f_CliOpts_optFix) then ws else B_dData_dList.C_List_Nil) in (let dtb_u_u1102 = (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length ws) > 0) else false) then 1 else 0) in (let dtb_u_u1110 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1101) _u_ueffTok) in (let dtb_u_u1112 = { B_dData_dPair.f_Pair_first = dtb_u_u1102; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1110) } in dtb_u_u1112)))))

# 1450 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_handleEntryCheckError = (fun (dtb_u_u1114 : string) (dtb_u_u1115 : string) (dtb_u_u1116 : string) (dtb_u_u1117 : string) (dtb_u_u1123 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1124 : string) (dtb_u_u1125 : t_CliOpts) (dtb_u_u1126 : Base_dDiag.t_Diagnostic) -> (if (dtb_u_u1125).f_CliOpts_optContinueOnError then (Obj.repr ((fun (dtb_u_u1131 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1134 = ((((((Driver_dDt.v_dtCheckRecovering_u_udirect dtb_u_u1114) dtb_u_u1116) dtb_u_u1117) dtb_u_u1123) dtb_u_u1124) dtb_u_u1131) in (match dtb_u_u1134 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1135) -> (let dtb_u_u1136 = ((v_takeDiags (dtb_u_u1125).f_CliOpts_optMaxErrors) dtb_u_u1135) in (let dtb_u_u1144 = ((((((v_printDiagList_u_udirect dtb_u_u1114) dtb_u_u1115) dtb_u_u1125) "") dtb_u_u1136) dtb_u_u1131) in (if ((B_dData_dList.v_length dtb_u_u1136) = 0) then ((Obj.magic ((((v_printDiag dtb_u_u1114) dtb_u_u1115) (B_dData_dPair.v_secondOf dtb_u_u1144)) dtb_u_u1126)) dtb_u_u1131) else (let dtb_u_u1146 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1144) } in dtb_u_u1146))))
  | Base_dDiag.C_Check_ErrC (dtb_u_u1148) -> ((Obj.magic ((((v_printDiag dtb_u_u1114) dtb_u_u1115) dtb_u_u1125) dtb_u_u1126)) dtb_u_u1131)
  | _ -> failwith "DT: impossible branch"
))))) else ((((v_printDiag dtb_u_u1114) dtb_u_u1115) dtb_u_u1125) dtb_u_u1126)))

# 1450 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_handleEntryCheckError_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (e : Base_dDiag.t_Diagnostic) _u_ueffTok -> (if (o).f_CliOpts_optContinueOnError then (let dtb_u_u1134 = ((((((Driver_dDt.v_dtCheckRecovering_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1134 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1135) -> (let dtb_u_u1136 = ((v_takeDiags (o).f_CliOpts_optMaxErrors) dtb_u_u1135) in (let dtb_u_u1144 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1136) _u_ueffTok) in (if ((B_dData_dList.v_length dtb_u_u1136) = 0) then ((Obj.magic ((((v_printDiag nFs) nConsole) (B_dData_dPair.v_secondOf dtb_u_u1144)) e)) _u_ueffTok) else (let dtb_u_u1146 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1144) } in dtb_u_u1146))))
  | Base_dDiag.C_Check_ErrC (dtb_u_u1148) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) e)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else ((Obj.magic ((((v_printDiag nFs) nConsole) o) e)) _u_ueffTok)))

# 1544 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_workspaceMultiOut = (fun (workspace : Frontend_dPackages_dPkg.t_Workspace) -> (match (workspace).Frontend_dPackages_dPkg.f_Workspace_workspaceRoot with
  | B_dData_dMaybe.C_Maybe_Just (dtb__218) -> (v_isWorkspaceRoot dtb__218)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
))

# 1552 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isSingleLibraryPackage = (fun (dtb_u_u1151 : string) (dtb_u_u1154 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match dtb_u_u1154 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1155, dtb_u_u1156) -> (match dtb_u_u1156 with
  | B_dData_dList.C_List_Nil -> (Obj.repr ((fun (dtb_u_u1161 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1164 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1151) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1155)) dtb_u_u1161) in (let dtb_u_u1166 = (B_dData_dBool.v_not dtb_u_u1164) in dtb_u_u1166)))))
  | _ -> (let dtb_u_u1169 = false in (Obj.repr ((fun (dtb_u_u1170 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1169))))
)
  | _ -> (let dtb_u_u1172 = false in (Obj.repr ((fun (dtb_u_u1173 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1172))))
))

# 1552 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isSingleLibraryPackage_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1155, dtb_u_u1156) -> (match dtb_u_u1156 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1164 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1155)) _u_ueffTok) in (let dtb_u_u1166 = (B_dData_dBool.v_not dtb_u_u1164) in dtb_u_u1166))
  | _ -> (let dtb_u_u1169 = false in dtb_u_u1169)
)
  | _ -> (let dtb_u_u1172 = false in dtb_u_u1172)
))

# 1559 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_libraryOnlyMessage = (fun (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> "no package to build"
  | B_dData_dList.C_List__x58__x58_ (dtb__223, dtb__224) -> (String.concat "" ["library package "; (Frontend_dPackages_dPkg.v_packageName dtb__223); " has no app/Main.vuna (pack requires an executable package; use build for libraries)"])
  | _ -> failwith "DT: impossible branch"
))

# 1571 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_findPackageByName = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__225, dtb__226) -> (if ((Frontend_dPackages_dPkg.v_packageName dtb__225) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__225)) else ((v_findPackageByName mc0) dtb__226))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1564 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_selectBuildTargets = (fun (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__227) -> (match ((v_findPackageByName dtb__227) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_err ("no such package in workspace: " ^ dtb__227))
  | B_dData_dMaybe.C_Maybe_Just (dtb__228) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb__228, B_dData_dList.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (mc1))
  | _ -> failwith "DT: impossible branch"
))

# 1592 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_wasmBuildScript = (fun (optLevel : int) -> (let assemble = "wasm-tools parse main.wat -o main.wasm\n" in (if (optLevel <= 0) then ("#!/bin/sh\nset -eu\ncd \"$(dirname \"$0\")\"\n" ^ assemble) else (let features = "--enable-gc --enable-bulk-memory --enable-tail-call --enable-reference-types" in (let level = (string_of_int optLevel) in (let optimize = (String.concat "" ["if ! wasm-opt "; features; " -g -O"; level; " main.wasm -o main.wasm.tmp 2>opt.log; then\n  cat opt.log >&2\n  rm -f opt.log main.wasm.tmp\n  exit 1\nfi\nrm -f opt.log\nmv main.wasm.tmp main.wasm\n"]) in (String.concat "" ["#!/bin/sh\nset -eu\ncd \"$(dirname \"$0\")\"\n"; assemble; optimize])))))))

# 1606 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOutDir = (fun (mc0 : bool) (mc1 : string B_dData_dMaybe.t_Maybe) (mc2 : Frontend_dPackages_dPkg.t_Package) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Frontend_dPackages_dPkg.v_packageDir mc2) ^ "/.output")
  | B_dData_dMaybe.C_Maybe_Just (dtb__229) -> (if mc0 then (String.concat "" [dtb__229; "/"; (Frontend_dPackages_dPkg.v_packageName mc2)]) else dtb__229)
  | _ -> failwith "DT: impossible branch"
))

# 1740 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_cleanOutDir = (fun (dtb_u_u1194 : string) (dtb_u_u1197 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1198 : string) -> (match dtb_u_u1197 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1199) -> (let dtb_u_u1201 = 0 in (Obj.repr ((fun (dtb_u_u1202 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1201))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dEffect_dFs.v_fsRemoveTree dtb_u_u1194) dtb_u_u1198)
  | _ -> failwith "DT: impossible branch"
))

# 1740 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_cleanOutDir_u_udirect = (fun (nFs : string) (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : string) _u_ueffTok -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1199) -> (let dtb_u_u1201 = 0 in dtb_u_u1201)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((B_dEffect_dFs.v_fsRemoveTree nFs) mc1)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1746 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildLinked = (fun (dtb_u_u1203 : string) (dtb_u_u1204 : string) (dtb_u_u1205 : string) (dtb_u_u1206 : string) (dtb_u_u1212 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1213 : string) (dtb_u_u1214 : string) (dtb_u_u1215 : string) (dtb_u_u1216 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1221 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1224 = ((((Driver_dCompile.v_ensureDirPath_u_udirect dtb_u_u1203) dtb_u_u1206) (dtb_u_u1214 ^ "/bin")) dtb_u_u1221) in (let dtb_u_u1232 = (((((Driver_dCompile.v_runBuildScript_u_udirect dtb_u_u1206) dtb_u_u1214) ("bin/" ^ dtb_u_u1215)) dtb_u_u1215) dtb_u_u1221) in (match dtb_u_u1232 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1233) -> ((Obj.magic ((((v_printDiag dtb_u_u1203) dtb_u_u1204) dtb_u_u1216) dtb_u_u1233)) dtb_u_u1221)
  | Base_dDiag.C_Check_OkC (dtb_u_u1234) -> (let dtb_u_u1242 = (((((((Driver_dCompile_dMeta.v_writeBuildMeta_u_udirect dtb_u_u1203) dtb_u_u1205) dtb_u_u1214) dtb_u_u1212) dtb_u_u1213) true) dtb_u_u1221) in (let dtb_u_u1250 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1204) (String.concat "" ["built "; dtb_u_u1214; "/bin/"; dtb_u_u1215; "\n"])) dtb_u_u1221) in (let dtb_u_u1252 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = dtb_u_u1216 } in dtb_u_u1252)))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1746 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildLinked_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (outDir : string) (name : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1224 = ((((Driver_dCompile.v_ensureDirPath_u_udirect nFs) nProcess) (outDir ^ "/bin")) _u_ueffTok) in (let dtb_u_u1232 = (((((Driver_dCompile.v_runBuildScript_u_udirect nProcess) outDir) ("bin/" ^ name)) name) _u_ueffTok) in (match dtb_u_u1232 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1233) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1233)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1234) -> (let dtb_u_u1242 = (((((((Driver_dCompile_dMeta.v_writeBuildMeta_u_udirect nFs) nEnv) outDir) ctx) entry) true) _u_ueffTok) in (let dtb_u_u1250 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["built "; outDir; "/bin/"; name; "\n"])) _u_ueffTok) in (let dtb_u_u1252 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = o } in dtb_u_u1252)))
  | _ -> failwith "DT: impossible branch"
))))

# 1763 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripDotSlash = (fun (s : string) -> (if ((B_dData_dString.v_startsWith "./") s) then (((B_dData_dString.v_substring (bi_natFromInt 2)) (bi_natFromInt ((String.length s) - 2))) s) else s))

# 1768 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_ownedByFile = (fun (path : string) (d : Base_dDiag.t_Diagnostic) -> ((v_stripDotSlash (Base_dDiag.v_diagFileOf d)) = (v_stripDotSlash path)))

# 1402 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkModuleFileFixes = (fun (dtb_u_u1257 : string) (dtb_u_u1258 : string) (dtb_u_u1259 : string) (dtb_u_u1260 : string) (dtb_u_u1266 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1267 : string) (dtb_u_u1268 : t_CliOpts) (dtb_u_u1269 : int) -> (Obj.repr ((fun (dtb_u_u1274 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1277 = ((((((Driver_dDt.v_dtCheckModuleFile_u_udirect dtb_u_u1257) dtb_u_u1259) dtb_u_u1260) dtb_u_u1266) dtb_u_u1267) dtb_u_u1274) in (match dtb_u_u1277 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1278) -> ((Obj.magic ((((v_printDiag dtb_u_u1257) dtb_u_u1258) dtb_u_u1268) dtb_u_u1278)) dtb_u_u1274)
  | Base_dDiag.C_Check_OkC (dtb_u_u1279) -> (let dtb_u_u1280 = ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1267)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1279)) in (if (dtb_u_u1269 <= 0) then ((Obj.magic (((((v_finishFileWarnings dtb_u_u1257) dtb_u_u1258) dtb_u_u1267) dtb_u_u1280) dtb_u_u1268)) dtb_u_u1274) else (let dtb_u_u1288 = (((v_applyFixableWarnings_u_udirect dtb_u_u1257) dtb_u_u1280) dtb_u_u1274) in (let dtb_u_u1289 = dtb_u_u1288 in (match dtb_u_u1289 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1290) -> (match dtb_u_u1290 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1291; B_dData_dPair.f_Pair_second = dtb_u_u1292 } -> (if (dtb_u_u1291 = 0) then ((Obj.magic (((((v_finishFileWarnings dtb_u_u1257) dtb_u_u1258) dtb_u_u1267) dtb_u_u1280) dtb_u_u1268)) dtb_u_u1274) else ((Obj.magic ((((((((v_checkModuleFileFixes dtb_u_u1257) dtb_u_u1258) dtb_u_u1259) dtb_u_u1260) dtb_u_u1266) dtb_u_u1267) dtb_u_u1268) (dtb_u_u1269 - 1))) dtb_u_u1274))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1293) -> ((Obj.magic ((((v_printDiag dtb_u_u1257) dtb_u_u1258) dtb_u_u1268) dtb_u_u1293)) dtb_u_u1274)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
# 1402 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkModuleFileFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u1277 = ((((((Driver_dDt.v_dtCheckModuleFile_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1277 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1278) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1278)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1279) -> (let dtb_u_u1280 = ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1279)) in (if (passes <= 0) then ((Obj.magic (((((v_finishFileWarnings nFs) nConsole) path) dtb_u_u1280) o)) _u_ueffTok) else (let dtb_u_u1288 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u1280) _u_ueffTok) in (let dtb_u_u1289 = dtb_u_u1288 in (match dtb_u_u1289 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1290) -> (match dtb_u_u1290 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1291; B_dData_dPair.f_Pair_second = dtb_u_u1292 } -> (if (dtb_u_u1291 = 0) then ((Obj.magic (((((v_finishFileWarnings nFs) nConsole) path) dtb_u_u1280) o)) _u_ueffTok) else ((Obj.magic ((((((((v_checkModuleFileFixes nFs) nConsole) nEnv) nProcess) ctx) path) o) (passes - 1))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1293) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1293)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1391 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkModuleFileEntry = (fun (dtb_u_u1294 : string) (dtb_u_u1295 : string) (dtb_u_u1296 : string) (dtb_u_u1297 : string) (dtb_u_u1303 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1304 : string) (dtb_u_u1305 : t_CliOpts) -> (if (dtb_u_u1305).f_CliOpts_optFix then ((((((((v_checkModuleFileFixes dtb_u_u1294) dtb_u_u1295) dtb_u_u1296) dtb_u_u1297) dtb_u_u1303) dtb_u_u1304) dtb_u_u1305) v_checkFixPasses) else (Obj.repr ((fun (dtb_u_u1310 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1313 = ((((((Driver_dDt.v_dtCheckModuleFile_u_udirect dtb_u_u1294) dtb_u_u1296) dtb_u_u1297) dtb_u_u1303) dtb_u_u1304) dtb_u_u1310) in (match dtb_u_u1313 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1314) -> ((Obj.magic ((((v_printDiag dtb_u_u1294) dtb_u_u1295) dtb_u_u1305) dtb_u_u1314)) dtb_u_u1310)
  | Base_dDiag.C_Check_OkC (dtb_u_u1315) -> ((Obj.magic (((((v_finishFileWarnings dtb_u_u1294) dtb_u_u1295) dtb_u_u1304) ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1304)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1315))) dtb_u_u1305)) dtb_u_u1310)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1391 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkModuleFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optFix then ((Obj.magic ((((((((v_checkModuleFileFixes nFs) nConsole) nEnv) nProcess) ctx) path) o) v_checkFixPasses)) _u_ueffTok) else (let dtb_u_u1313 = ((((((Driver_dDt.v_dtCheckModuleFile_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1313 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1314) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1314)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1315) -> ((Obj.magic (((((v_finishFileWarnings nFs) nConsole) path) ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1315))) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))

# 1432 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkEntryFileFixes = (fun (dtb_u_u1316 : string) (dtb_u_u1317 : string) (dtb_u_u1318 : string) (dtb_u_u1319 : string) (dtb_u_u1325 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1326 : string) (dtb_u_u1327 : t_CliOpts) (dtb_u_u1328 : int) -> (Obj.repr ((fun (dtb_u_u1333 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1336 = ((((((Driver_dDt.v_dtCheck_u_udirect dtb_u_u1316) dtb_u_u1318) dtb_u_u1319) dtb_u_u1325) dtb_u_u1326) dtb_u_u1333) in (match dtb_u_u1336 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1337) -> ((Obj.magic ((((((((v_handleEntryCheckError dtb_u_u1316) dtb_u_u1317) dtb_u_u1318) dtb_u_u1319) dtb_u_u1325) dtb_u_u1326) dtb_u_u1327) dtb_u_u1337)) dtb_u_u1333)
  | Base_dDiag.C_Check_OkC (dtb_u_u1338) -> (let dtb_u_u1339 = ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1326)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1338)) in (if (dtb_u_u1328 <= 0) then ((Obj.magic (((((v_finishFileWarnings dtb_u_u1316) dtb_u_u1317) dtb_u_u1326) dtb_u_u1339) dtb_u_u1327)) dtb_u_u1333) else (let dtb_u_u1347 = (((v_applyFixableWarnings_u_udirect dtb_u_u1316) dtb_u_u1339) dtb_u_u1333) in (let dtb_u_u1348 = dtb_u_u1347 in (match dtb_u_u1348 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1349) -> (match dtb_u_u1349 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1350; B_dData_dPair.f_Pair_second = dtb_u_u1351 } -> (if (dtb_u_u1350 = 0) then ((Obj.magic (((((v_finishFileWarnings dtb_u_u1316) dtb_u_u1317) dtb_u_u1326) dtb_u_u1339) dtb_u_u1327)) dtb_u_u1333) else ((Obj.magic ((((((((v_checkEntryFileFixes dtb_u_u1316) dtb_u_u1317) dtb_u_u1318) dtb_u_u1319) dtb_u_u1325) dtb_u_u1326) dtb_u_u1327) (dtb_u_u1328 - 1))) dtb_u_u1333))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1352) -> ((Obj.magic ((((v_printDiag dtb_u_u1316) dtb_u_u1317) dtb_u_u1327) dtb_u_u1352)) dtb_u_u1333)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
# 1432 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkEntryFileFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u1336 = ((((((Driver_dDt.v_dtCheck_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1336 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1337) -> ((Obj.magic ((((((((v_handleEntryCheckError nFs) nConsole) nEnv) nProcess) ctx) path) o) dtb_u_u1337)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1338) -> (let dtb_u_u1339 = ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1338)) in (if (passes <= 0) then ((Obj.magic (((((v_finishFileWarnings nFs) nConsole) path) dtb_u_u1339) o)) _u_ueffTok) else (let dtb_u_u1347 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u1339) _u_ueffTok) in (let dtb_u_u1348 = dtb_u_u1347 in (match dtb_u_u1348 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1349) -> (match dtb_u_u1349 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u1350; B_dData_dPair.f_Pair_second = dtb_u_u1351 } -> (if (dtb_u_u1350 = 0) then ((Obj.magic (((((v_finishFileWarnings nFs) nConsole) path) dtb_u_u1339) o)) _u_ueffTok) else ((Obj.magic ((((((((v_checkEntryFileFixes nFs) nConsole) nEnv) nProcess) ctx) path) o) (passes - 1))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1352) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1352)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1421 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkEntryFile = (fun (dtb_u_u1353 : string) (dtb_u_u1354 : string) (dtb_u_u1355 : string) (dtb_u_u1356 : string) (dtb_u_u1362 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1363 : string) (dtb_u_u1364 : t_CliOpts) -> (if (dtb_u_u1364).f_CliOpts_optFix then ((((((((v_checkEntryFileFixes dtb_u_u1353) dtb_u_u1354) dtb_u_u1355) dtb_u_u1356) dtb_u_u1362) dtb_u_u1363) dtb_u_u1364) v_checkFixPasses) else (Obj.repr ((fun (dtb_u_u1369 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1372 = ((((((Driver_dDt.v_dtCheck_u_udirect dtb_u_u1353) dtb_u_u1355) dtb_u_u1356) dtb_u_u1362) dtb_u_u1363) dtb_u_u1369) in (match dtb_u_u1372 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1373) -> ((Obj.magic ((((((((v_handleEntryCheckError dtb_u_u1353) dtb_u_u1354) dtb_u_u1355) dtb_u_u1356) dtb_u_u1362) dtb_u_u1363) dtb_u_u1364) dtb_u_u1373)) dtb_u_u1369)
  | Base_dDiag.C_Check_OkC (dtb_u_u1374) -> ((Obj.magic (((((v_finishFileWarnings dtb_u_u1353) dtb_u_u1354) dtb_u_u1363) ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1363)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1374))) dtb_u_u1364)) dtb_u_u1369)
  | _ -> failwith "DT: impossible branch"
)))))))

# 1421 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkEntryFile_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optFix then ((Obj.magic ((((((((v_checkEntryFileFixes nFs) nConsole) nEnv) nProcess) ctx) path) o) v_checkFixPasses)) _u_ueffTok) else (let dtb_u_u1372 = ((((((Driver_dDt.v_dtCheck_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1372 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1373) -> ((Obj.magic ((((((((v_handleEntryCheckError nFs) nConsole) nEnv) nProcess) ctx) path) o) dtb_u_u1373)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1374) -> ((Obj.magic (((((v_finishFileWarnings nFs) nConsole) path) ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1374))) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))

# 1357 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkFileEntry = (fun (dtb_u_u1375 : string) (dtb_u_u1376 : string) (dtb_u_u1377 : string) (dtb_u_u1378 : string) (dtb_u_u1384 : string) (dtb_u_u1385 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1390 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1393 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect dtb_u_u1375) dtb_u_u1377) dtb_u_u1384) dtb_u_u1390) in (match dtb_u_u1393 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1394) -> ((Obj.magic ((((v_printDiag dtb_u_u1375) dtb_u_u1376) dtb_u_u1385) dtb_u_u1394)) dtb_u_u1390)
  | Base_dDiag.C_Check_OkC (dtb_u_u1395) -> (let dtb_u_u1396 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1385).f_CliOpts_optRelease) dtb_u_u1395) in (let dtb_u_u1397 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1396)) dtb_u_u1385) in (let dtb_u_u1405 = ((((((v_isModuleFileEntry_u_udirect dtb_u_u1375) dtb_u_u1377) dtb_u_u1378) dtb_u_u1396) dtb_u_u1384) dtb_u_u1390) in (if dtb_u_u1405 then ((Obj.magic (((((((v_checkModuleFileEntry dtb_u_u1375) dtb_u_u1376) dtb_u_u1377) dtb_u_u1378) dtb_u_u1396) dtb_u_u1384) dtb_u_u1397)) dtb_u_u1390) else ((Obj.magic (((((((v_checkEntryFile dtb_u_u1375) dtb_u_u1376) dtb_u_u1377) dtb_u_u1378) dtb_u_u1396) dtb_u_u1384) dtb_u_u1397)) dtb_u_u1390)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1357 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (path : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1393 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect nFs) nEnv) path) _u_ueffTok) in (match dtb_u_u1393 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1394) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1394)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1395) -> (let dtb_u_u1396 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1395) in (let dtb_u_u1397 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1396)) o) in (let dtb_u_u1405 = ((((((v_isModuleFileEntry_u_udirect nFs) nEnv) nProcess) dtb_u_u1396) path) _u_ueffTok) in (if dtb_u_u1405 then ((Obj.magic (((((((v_checkModuleFileEntry nFs) nConsole) nEnv) nProcess) dtb_u_u1396) path) dtb_u_u1397)) _u_ueffTok) else ((Obj.magic (((((((v_checkEntryFile nFs) nConsole) nEnv) nProcess) dtb_u_u1396) path) dtb_u_u1397)) _u_ueffTok)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1772 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_ownedByPackage = (fun (pkg : Frontend_dPackages_dPkg.t_Package) (d : Base_dDiag.t_Diagnostic) -> (let dir = (v_stripDotSlash (Frontend_dPackages_dPkg.v_packageDir pkg)) in (let file = (v_stripDotSlash (Base_dDiag.v_diagFileOf d)) in (let prefix = (if (if (dir = ".") then true else (dir = "")) then "" else (dir ^ "/")) in (if (if ((B_dData_dString.v_startsWith (prefix ^ "lib/")) file) then true else ((B_dData_dString.v_startsWith (prefix ^ "app/")) file)) then true else ((B_dData_dString.v_startsWith (prefix ^ "test/")) file))))))

# 1783 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishWarningsDir = (fun (dtb_u_u1411 : string) (dtb_u_u1412 : string) (dtb_u_u1413 : string) (dtb_u_u1418 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (dtb_u_u1419 : t_CliOpts) (dtb_u_u1420 : string) (dtb_u_u1421 : int) -> (let dtb_u_u1422 = (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1418) in (let dtb_u_u1423 = (if (if (dtb_u_u1419).f_CliOpts_optShowWarnings then true else (dtb_u_u1419).f_CliOpts_optDenyWarnings) then dtb_u_u1422 else B_dData_dList.C_List_Nil) in (Obj.repr ((fun (dtb_u_u1428 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1431 = ((((((v_printDiagList_u_udirect dtb_u_u1411) dtb_u_u1412) dtb_u_u1419) "") dtb_u_u1423) dtb_u_u1428) in (if (if (dtb_u_u1419).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1422) > 0) else false) then (let dtb_u_u1439 = (((B_dEffect_dFs.v_fsRemoveTree_u_udirect dtb_u_u1411) dtb_u_u1420) dtb_u_u1428) in (let dtb_u_u1441 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1431) } in dtb_u_u1441)) else (let dtb_u_u1444 = { B_dData_dPair.f_Pair_first = dtb_u_u1421; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1431) } in dtb_u_u1444)))))))))

# 1783 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishWarningsDir_u_udirect = (fun (nFs : string) (nConsole : string) (nProcess : string) (warns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (o : t_CliOpts) (dir : string) (code : int) _u_ueffTok -> (let dtb_u_u1422 = (Base_dDiagnostics_dSink.v_dedupeWarnings warns) in (let dtb_u_u1423 = (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then dtb_u_u1422 else B_dData_dList.C_List_Nil) in (let dtb_u_u1431 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1423) _u_ueffTok) in (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1422) > 0) else false) then (let dtb_u_u1439 = (((B_dEffect_dFs.v_fsRemoveTree_u_udirect nFs) dir) _u_ueffTok) in (let dtb_u_u1441 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1431) } in dtb_u_u1441)) else (let dtb_u_u1444 = { B_dData_dPair.f_Pair_first = code; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1431) } in dtb_u_u1444))))))

# 859 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileFileEntry = (fun (dtb_u_u1446 : string) (dtb_u_u1447 : string) (dtb_u_u1448 : string) (dtb_u_u1449 : string) (dtb_u_u1450 : string) (dtb_u_u1457 : bool) (dtb_u_u1458 : string) (dtb_u_u1459 : string) (dtb_u_u1460 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1465 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1468 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect dtb_u_u1446) dtb_u_u1449) dtb_u_u1458) dtb_u_u1465) in (match dtb_u_u1468 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1469) -> ((Obj.magic ((((v_printDiag dtb_u_u1446) dtb_u_u1447) dtb_u_u1460) dtb_u_u1469)) dtb_u_u1465)
  | Base_dDiag.C_Check_OkC (dtb_u_u1470) -> (let dtb_u_u1471 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1460).f_CliOpts_optRelease) dtb_u_u1470) in (let dtb_u_u1472 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1471)) dtb_u_u1460) in (let dtb_u_u1480 = (((((((((((v_compileToTarget_u_udirect dtb_u_u1446) dtb_u_u1447) dtb_u_u1448) dtb_u_u1449) dtb_u_u1450) dtb_u_u1471) dtb_u_u1458) dtb_u_u1457) dtb_u_u1459) (dtb_u_u1460).f_CliOpts_optTarget) dtb_u_u1465) in (match dtb_u_u1480 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1481) -> ((Obj.magic ((((v_printDiag dtb_u_u1446) dtb_u_u1447) dtb_u_u1472) dtb_u_u1481)) dtb_u_u1465)
  | Base_dDiag.C_Check_OkC (dtb_u_u1482) -> ((Obj.magic (((((((v_finishWarningsDir dtb_u_u1446) dtb_u_u1447) dtb_u_u1450) (B_dData_dPair.v_secondOf dtb_u_u1482)) dtb_u_u1472) dtb_u_u1459) 0)) dtb_u_u1465)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))))

# 859 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (entry : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1468 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect nFs) nEnv) entry) _u_ueffTok) in (match dtb_u_u1468 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1469) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1469)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1470) -> (let dtb_u_u1471 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1470) in (let dtb_u_u1472 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1471)) o) in (let dtb_u_u1480 = (((((((((((v_compileToTarget_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1471) entry) printResult) outDir) (o).f_CliOpts_optTarget) _u_ueffTok) in (match dtb_u_u1480 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1481) -> ((Obj.magic ((((v_printDiag nFs) nConsole) dtb_u_u1472) dtb_u_u1481)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1482) -> ((Obj.magic (((((((v_finishWarningsDir nFs) nConsole) nProcess) (B_dData_dPair.v_secondOf dtb_u_u1482)) dtb_u_u1472) outDir) 0)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 875 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compilePkgDir = (fun (dtb_u_u1483 : string) (dtb_u_u1484 : string) (dtb_u_u1485 : string) (dtb_u_u1486 : string) (dtb_u_u1487 : string) (dtb_u_u1494 : bool) (dtb_u_u1495 : string) (dtb_u_u1496 : string) (dtb_u_u1497 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1502 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1505 = (((((v_executablePackage_u_udirect dtb_u_u1483) dtb_u_u1486) "compile") dtb_u_u1495) dtb_u_u1502) in (match dtb_u_u1505 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1506) -> ((Obj.magic ((((v_printDiag dtb_u_u1483) dtb_u_u1484) dtb_u_u1497) dtb_u_u1506)) dtb_u_u1502)
  | Base_dDiag.C_Check_OkC (dtb_u_u1507) -> (let dtb_u_u1508 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1507))) dtb_u_u1497) in (let dtb_u_u1516 = (((((((((((v_compileToTarget_u_udirect dtb_u_u1483) dtb_u_u1484) dtb_u_u1485) dtb_u_u1486) dtb_u_u1487) ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1497).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1507))) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1507)) dtb_u_u1494) dtb_u_u1496) (dtb_u_u1497).f_CliOpts_optTarget) dtb_u_u1502) in (match dtb_u_u1516 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1517) -> ((Obj.magic ((((v_printDiag dtb_u_u1483) dtb_u_u1484) dtb_u_u1508) dtb_u_u1517)) dtb_u_u1502)
  | Base_dDiag.C_Check_OkC (dtb_u_u1518) -> ((Obj.magic (((((((v_finishWarningsDir dtb_u_u1483) dtb_u_u1484) dtb_u_u1487) (B_dData_dPair.v_secondOf dtb_u_u1518)) dtb_u_u1508) dtb_u_u1496) 0)) dtb_u_u1502)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))

# 875 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compilePkgDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (dir : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1505 = (((((v_executablePackage_u_udirect nFs) nEnv) "compile") dir) _u_ueffTok) in (match dtb_u_u1505 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1506) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1506)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1507) -> (let dtb_u_u1508 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1507))) o) in (let dtb_u_u1516 = (((((((((((v_compileToTarget_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1507))) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1507)) printResult) outDir) (o).f_CliOpts_optTarget) _u_ueffTok) in (match dtb_u_u1516 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1517) -> ((Obj.magic ((((v_printDiag nFs) nConsole) dtb_u_u1508) dtb_u_u1517)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1518) -> ((Obj.magic (((((((v_finishWarningsDir nFs) nConsole) nProcess) (B_dData_dPair.v_secondOf dtb_u_u1518)) dtb_u_u1508) outDir) 0)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 834 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileRun = (fun (dtb_u_u1519 : string) (dtb_u_u1520 : string) (dtb_u_u1521 : string) (dtb_u_u1522 : string) (dtb_u_u1523 : string) (dtb_u_u1530 : bool) (dtb_u_u1531 : string) (dtb_u_u1532 : string) (dtb_u_u1533 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1538 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1541 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1519) dtb_u_u1531) dtb_u_u1538) in (if dtb_u_u1541 then (let dtb_u_u1549 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u1519) dtb_u_u1531) dtb_u_u1538) in (if dtb_u_u1549 then ((Obj.magic (((((((((v_compilePkgDir dtb_u_u1519) dtb_u_u1520) dtb_u_u1521) dtb_u_u1522) dtb_u_u1523) dtb_u_u1530) dtb_u_u1531) dtb_u_u1532) dtb_u_u1533)) dtb_u_u1538) else ((Obj.magic (((((((((v_compileFileEntry dtb_u_u1519) dtb_u_u1520) dtb_u_u1521) dtb_u_u1522) dtb_u_u1523) dtb_u_u1530) dtb_u_u1531) dtb_u_u1532) dtb_u_u1533)) dtb_u_u1538))) else ((Obj.magic ((v_withOpts dtb_u_u1533) ((v_dtPathErr dtb_u_u1520) dtb_u_u1531))) dtb_u_u1538)))))))

# 834 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileRun_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (entry : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1541 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1541 then (let dtb_u_u1549 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1549 then ((Obj.magic (((((((((v_compilePkgDir nFs) nConsole) nClock) nEnv) nProcess) printResult) entry) outDir) o)) _u_ueffTok) else ((Obj.magic (((((((((v_compileFileEntry nFs) nConsole) nClock) nEnv) nProcess) printResult) entry) outDir) o)) _u_ueffTok))) else ((Obj.magic ((v_withOpts o) ((v_dtPathErr nConsole) entry))) _u_ueffTok))))

# 827 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileFinish = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : t_CliOpts) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__299) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts mc4) ((v_usageErr nConsole) mc0))
  | B_dData_dMaybe.C_Maybe_Just (dtb__300) -> (((((((((v_compileRun nFs) nConsole) nClock) nEnv) nProcess) mc1) dtb__299) dtb__300) mc4)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts mc4) ((v_usageErr nConsole) mc0))
  | _ -> failwith "DT: impossible branch"
))

# 827 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileFinish_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : t_CliOpts) _u_ueffTok -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1566) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((v_withOpts mc4) ((v_usageErr nConsole) mc0))) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1567) -> ((Obj.magic (((((((((v_compileRun nFs) nConsole) nClock) nEnv) nProcess) mc1) dtb_u_u1566) dtb_u_u1567) mc4)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((v_withOpts mc4) ((v_usageErr nConsole) mc0))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 801 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_compileParse = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (printResult : bool) (entry : string B_dData_dMaybe.t_Maybe) (outDir : string B_dData_dMaybe.t_Maybe) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> (let nd_uscrut17 = args in (match nd_uscrut17 with
  | B_dData_dList.C_List__x58__x58_ (dtb__301, dtb__302) -> (if (dtb__301 = "--no-print") then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) false) entry) outDir) dtb__302) o) else (if (dtb__301 = "--release") then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb__302) (v_markRelease o)) else (if (dtb__301 = "--target") then (match dtb__302 with
  | B_dData_dList.C_List__x58__x58_ (dtb__303, dtb__304) -> (if (v_isKnownTarget dtb__303) then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb__304) ((v_markTarget dtb__303) o)) else ((v_withOpts o) ((v_usageErr nConsole) prog)))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb__301) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__301)) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb__301))) outDir) dtb__302) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__305) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb__301))) dtb__302) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__306) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
) else (if ((B_dData_dString.v_startsWith "-") dtb__301) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__301)) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb__301))) outDir) dtb__302) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__307) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb__301))) dtb__302) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__308) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> ((((((((((v_compileFinish nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) o)
  | _ -> failwith "DT: impossible branch"
)))
# 801 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_compileParse_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (printResult : bool) (entry : string B_dData_dMaybe.t_Maybe) (outDir : string B_dData_dMaybe.t_Maybe) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1585 = args in (match dtb_u_u1585 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1586, dtb_u_u1587) -> (if (dtb_u_u1586 = "--no-print") then ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) false) entry) outDir) dtb_u_u1587) o)) _u_ueffTok) else (if (dtb_u_u1586 = "--release") then ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1587) (v_markRelease o))) _u_ueffTok) else (if (dtb_u_u1586 = "--target") then (match dtb_u_u1587 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1588, dtb_u_u1589) -> (if (v_isKnownTarget dtb_u_u1588) then ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1589) ((v_markTarget dtb_u_u1588) o))) _u_ueffTok) else ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u1586) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u1586))) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1586))) outDir) dtb_u_u1587) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1590) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1586))) dtb_u_u1587) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1591) -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u1586) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u1586))) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1586))) outDir) dtb_u_u1587) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1592) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1586))) dtb_u_u1587) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1593) -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((((((((((v_compileFinish nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 798 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) true) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o))

# 798 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) true) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o)) _u_ueffTok))

# 1623 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildBackendOne = (fun (dtb_u_u1608 : string) (dtb_u_u1609 : string) (dtb_u_u1610 : string) (dtb_u_u1611 : string) (dtb_u_u1617 : t_BackendBuild) -> (let dtb_u_u1618 = (dtb_u_u1617).f_BackendBuild_bbTarget in (let dtb_u_u1619 = (dtb_u_u1617).f_BackendBuild_bbNoCompile in (let dtb_u_u1620 = (dtb_u_u1617).f_BackendBuild_bbMultiOut in (let dtb_u_u1621 = (dtb_u_u1617).f_BackendBuild_bbOutM in (let dtb_u_u1622 = (dtb_u_u1617).f_BackendBuild_bbPkg in (let dtb_u_u1623 = (dtb_u_u1617).f_BackendBuild_bbOpts in (let dtb_u_u1624 = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1622) in (let dtb_u_u1625 = (dtb_u_u1618 = "native") in (let dtb_u_u1626 = (((v_buildOutDir dtb_u_u1620) dtb_u_u1621) dtb_u_u1622) in (let dtb_u_u1627 = (dtb_u_u1626 ^ "/build.sh") in (let dtb_u_u1628 = (if dtb_u_u1625 then dtb_u_u1627 else (dtb_u_u1626 ^ "/main.wat")) in (let dtb_u_u1629 = (if dtb_u_u1625 then (String.concat "" [dtb_u_u1626; "/bin/"; dtb_u_u1624]) else (dtb_u_u1626 ^ "/main.wasm")) in (Obj.repr ((fun (dtb_u_u1634 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1637 = (((((((((Driver_dTarget.v_compileBackend_u_udirect dtb_u_u1608) dtb_u_u1610) dtb_u_u1611) ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1623).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1622))) dtb_u_u1618) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1622)) true) dtb_u_u1626) dtb_u_u1634) in (match dtb_u_u1637 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1638) -> ((Obj.magic ((((v_printDiag dtb_u_u1608) dtb_u_u1609) dtb_u_u1623) dtb_u_u1638)) dtb_u_u1634)
  | Base_dDiag.C_Check_OkC (dtb_u_u1639) -> (let dtb_u_u1640 = (B_dData_dPair.v_firstOf dtb_u_u1639) in (let dtb_u_u1641 = (if dtb_u_u1625 then ((Driver_dTargetBuild.v_nativeBuildScript dtb_u_u1624) dtb_u_u1640) else (v_wasmBuildScript (dtb_u_u1623).f_CliOpts_optWasmOpt)) in (let dtb_u_u1649 = (((((Driver_dCompile_dMeta.v_buildIdForEff_u_udirect dtb_u_u1608) dtb_u_u1610) dtb_u_u1611) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1622)) dtb_u_u1634) in (let dtb_u_u1657 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u1608) (dtb_u_u1626 ^ "/build-id")) (dtb_u_u1649 ^ "\n")) dtb_u_u1634) in (let dtb_u_u1665 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u1608) dtb_u_u1627) dtb_u_u1641) dtb_u_u1634) in (let dtb_u_u1671 = Obj.obj ((if dtb_u_u1619 then (Obj.repr ((fun (dtb_u_u1677 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1680 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1609) (String.concat "" ["wrote "; dtb_u_u1628; "\n"])) dtb_u_u1677) in (let dtb_u_u1682 = 0 in dtb_u_u1682))))) else (Obj.repr ((fun (dtb_u_u1688 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1689 = Obj.obj ((if dtb_u_u1625 then (((Driver_dCompile.v_ensureDirPath dtb_u_u1608) dtb_u_u1611) (dtb_u_u1626 ^ "/bin")) else (let dtb_u_u1692 = 0 in (Obj.repr ((fun (dtb_u_u1693 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1692)))))) in (let dtb_u_u1694 = (dtb_u_u1689 dtb_u_u1688) in (let dtb_u_u1702 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect dtb_u_u1611) dtb_u_u1626) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", B_dData_dList.C_List_Nil))))) dtb_u_u1688) in (if (dtb_u_u1702 = 0) then (let dtb_u_u1710 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1609) (String.concat "" ["wrote "; dtb_u_u1629; "\n"])) dtb_u_u1688) in (let dtb_u_u1712 = 0 in dtb_u_u1712)) else (let dtb_u_u1721 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1609) (if dtb_u_u1625 then (String.concat "" ["native link failed: cc exited "; (string_of_int dtb_u_u1702); "\n"]) else (String.concat "" ["wasm assembly failed: build.sh exited "; (string_of_int dtb_u_u1702); "\n"]))) dtb_u_u1688) in (let dtb_u_u1723 = 1 in dtb_u_u1723))))))))))) in (let dtb_u_u1725 = (dtb_u_u1671 dtb_u_u1634) in (if (dtb_u_u1725 = 0) then ((Obj.magic (((((((v_finishWarningsDir dtb_u_u1608) dtb_u_u1609) dtb_u_u1611) (B_dData_dPair.v_secondOf dtb_u_u1639)) dtb_u_u1623) dtb_u_u1626) 0)) dtb_u_u1634) else (let dtb_u_u1727 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = dtb_u_u1623 } in dtb_u_u1727)))))))))
  | _ -> failwith "DT: impossible branch"
))))))))))))))))))

# 1623 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildBackendOne_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (job : t_BackendBuild) _u_ueffTok -> (let dtb_u_u1618 = (job).f_BackendBuild_bbTarget in (let dtb_u_u1619 = (job).f_BackendBuild_bbNoCompile in (let dtb_u_u1620 = (job).f_BackendBuild_bbMultiOut in (let dtb_u_u1621 = (job).f_BackendBuild_bbOutM in (let dtb_u_u1622 = (job).f_BackendBuild_bbPkg in (let dtb_u_u1623 = (job).f_BackendBuild_bbOpts in (let dtb_u_u1624 = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1622) in (let dtb_u_u1625 = (dtb_u_u1618 = "native") in (let dtb_u_u1626 = (((v_buildOutDir dtb_u_u1620) dtb_u_u1621) dtb_u_u1622) in (let dtb_u_u1627 = (dtb_u_u1626 ^ "/build.sh") in (let dtb_u_u1628 = (if dtb_u_u1625 then dtb_u_u1627 else (dtb_u_u1626 ^ "/main.wat")) in (let dtb_u_u1629 = (if dtb_u_u1625 then (String.concat "" [dtb_u_u1626; "/bin/"; dtb_u_u1624]) else (dtb_u_u1626 ^ "/main.wasm")) in (let dtb_u_u1637 = (((((((((Driver_dTarget.v_compileBackend_u_udirect nFs) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1623).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1622))) dtb_u_u1618) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1622)) true) dtb_u_u1626) _u_ueffTok) in (match dtb_u_u1637 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1638) -> ((Obj.magic ((((v_printDiag nFs) nConsole) dtb_u_u1623) dtb_u_u1638)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1639) -> (let dtb_u_u1640 = (B_dData_dPair.v_firstOf dtb_u_u1639) in (let dtb_u_u1641 = (if dtb_u_u1625 then ((Driver_dTargetBuild.v_nativeBuildScript dtb_u_u1624) dtb_u_u1640) else (v_wasmBuildScript (dtb_u_u1623).f_CliOpts_optWasmOpt)) in (let dtb_u_u1649 = (((((Driver_dCompile_dMeta.v_buildIdForEff_u_udirect nFs) nEnv) nProcess) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1622)) _u_ueffTok) in (let dtb_u_u1657 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (dtb_u_u1626 ^ "/build-id")) (dtb_u_u1649 ^ "\n")) _u_ueffTok) in (let dtb_u_u1665 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) dtb_u_u1627) dtb_u_u1641) _u_ueffTok) in (let dtb_u_u1671 = Obj.obj ((if dtb_u_u1619 then (Obj.repr ((fun (dtb_u_u1677 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1680 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["wrote "; dtb_u_u1628; "\n"])) dtb_u_u1677) in (let dtb_u_u1682 = 0 in dtb_u_u1682))))) else (Obj.repr ((fun (dtb_u_u1688 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1689 = Obj.obj ((if dtb_u_u1625 then (((Driver_dCompile.v_ensureDirPath nFs) nProcess) (dtb_u_u1626 ^ "/bin")) else (let dtb_u_u1692 = 0 in (Obj.repr ((fun (dtb_u_u1693 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1692)))))) in (let dtb_u_u1694 = (dtb_u_u1689 dtb_u_u1688) in (let dtb_u_u1702 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect nProcess) dtb_u_u1626) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", B_dData_dList.C_List_Nil))))) dtb_u_u1688) in (if (dtb_u_u1702 = 0) then (let dtb_u_u1710 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["wrote "; dtb_u_u1629; "\n"])) dtb_u_u1688) in (let dtb_u_u1712 = 0 in dtb_u_u1712)) else (let dtb_u_u1721 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (if dtb_u_u1625 then (String.concat "" ["native link failed: cc exited "; (string_of_int dtb_u_u1702); "\n"]) else (String.concat "" ["wasm assembly failed: build.sh exited "; (string_of_int dtb_u_u1702); "\n"]))) dtb_u_u1688) in (let dtb_u_u1723 = 1 in dtb_u_u1723))))))))))) in (let dtb_u_u1725 = (dtb_u_u1671 _u_ueffTok) in (if (dtb_u_u1725 = 0) then ((Obj.magic (((((((v_finishWarningsDir nFs) nConsole) nProcess) (B_dData_dPair.v_secondOf dtb_u_u1639)) dtb_u_u1623) dtb_u_u1626) 0)) _u_ueffTok) else (let dtb_u_u1727 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = dtb_u_u1623 } in dtb_u_u1727)))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))))))))

# 1676 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOcamlOne = (fun (dtb_u_u1729 : string) (dtb_u_u1730 : string) (dtb_u_u1731 : string) (dtb_u_u1732 : string) (dtb_u_u1733 : string) (dtb_u_u1734 : string) (dtb_u_u1735 : string) (dtb_u_u1744 : bool) (dtb_u_u1745 : bool) (dtb_u_u1746 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1747 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1748 : t_CliOpts) -> (let dtb_u_u1749 = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1747) in (let dtb_u_u1750 = (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1747) in (Obj.repr ((fun (dtb_u_u1755 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1758 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1729) dtb_u_u1750) dtb_u_u1755) in (if dtb_u_u1758 then (let dtb_u_u1759 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1748).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1747)) in (let dtb_u_u1760 = (((v_buildOutDir dtb_u_u1745) dtb_u_u1746) dtb_u_u1747) in (if dtb_u_u1744 then (let dtb_u_u1768 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u1729) dtb_u_u1730) dtb_u_u1731) dtb_u_u1732) dtb_u_u1733) dtb_u_u1759) dtb_u_u1750) true) dtb_u_u1760) dtb_u_u1755) in (match dtb_u_u1768 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1769) -> ((Obj.magic ((((v_printDiag dtb_u_u1729) dtb_u_u1730) dtb_u_u1748) dtb_u_u1769)) dtb_u_u1755)
  | Base_dDiag.C_Check_OkC (dtb_u_u1770) -> ((Obj.magic (((((((v_finishWarningsDir dtb_u_u1729) dtb_u_u1730) dtb_u_u1733) (B_dData_dPair.v_secondOf dtb_u_u1770)) dtb_u_u1748) dtb_u_u1760) 0)) dtb_u_u1755)
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u1771 = (String.concat "" [dtb_u_u1760; "/bin/"; dtb_u_u1749]) in (let dtb_u_u1779 = (((((((Driver_dCompile_dMeta.v_metaUpToDate_u_udirect dtb_u_u1729) dtb_u_u1732) dtb_u_u1760) dtb_u_u1759) dtb_u_u1750) dtb_u_u1771) dtb_u_u1755) in (if dtb_u_u1779 then (let dtb_u_u1787 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1730) (String.concat "" ["up to date: "; dtb_u_u1771; "\n"])) dtb_u_u1755) in (let dtb_u_u1789 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = dtb_u_u1748 } in dtb_u_u1789)) else (let dtb_u_u1798 = ((((v_cleanOutDir_u_udirect dtb_u_u1729) dtb_u_u1746) dtb_u_u1760) dtb_u_u1755) in (let dtb_u_u1806 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u1729) dtb_u_u1730) dtb_u_u1731) dtb_u_u1732) dtb_u_u1733) dtb_u_u1759) dtb_u_u1750) true) dtb_u_u1760) dtb_u_u1755) in (match dtb_u_u1806 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1807) -> ((Obj.magic ((((v_printDiag dtb_u_u1729) dtb_u_u1730) dtb_u_u1748) dtb_u_u1807)) dtb_u_u1755)
  | Base_dDiag.C_Check_OkC (dtb_u_u1808) -> (let dtb_u_u1816 = ((((((((((v_buildLinked_u_udirect dtb_u_u1729) dtb_u_u1730) dtb_u_u1732) dtb_u_u1733) dtb_u_u1759) dtb_u_u1750) dtb_u_u1760) dtb_u_u1749) dtb_u_u1748) dtb_u_u1755) in (if ((B_dData_dPair.v_firstOf dtb_u_u1816) = 0) then ((Obj.magic (((((((v_finishWarningsDir dtb_u_u1729) dtb_u_u1730) dtb_u_u1733) (B_dData_dPair.v_secondOf dtb_u_u1808)) (B_dData_dPair.v_secondOf dtb_u_u1816)) dtb_u_u1760) 0)) dtb_u_u1755) else (let dtb_u_u1818 = dtb_u_u1816 in dtb_u_u1818)))
  | _ -> failwith "DT: impossible branch"
))))))))) else (let dtb_u_u1827 = ((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u1729) dtb_u_u1731) dtb_u_u1732) dtb_u_u1733) (dtb_u_u1748).f_CliOpts_optRelease) false) dtb_u_u1747) dtb_u_u1755) in (match dtb_u_u1827 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1828) -> ((Obj.magic ((((v_printDiag dtb_u_u1729) dtb_u_u1730) dtb_u_u1748) dtb_u_u1828)) dtb_u_u1755)
  | Base_dDiag.C_Check_OkC (dtb_u_u1829) -> (let dtb_u_u1837 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1730) (String.concat "" ["skipped (library): "; dtb_u_u1749; "\n"])) dtb_u_u1755) in (let dtb_u_u1839 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = dtb_u_u1748 } in dtb_u_u1839))
  | _ -> failwith "DT: impossible branch"
))))))))))

# 1676 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOcamlOne_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1749 = (Frontend_dPackages_dPkg.v_packageName pkg) in (let dtb_u_u1750 = (Frontend_dPackages_dPkg.v_packageEntry pkg) in (let dtb_u_u1758 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u1750) _u_ueffTok) in (if dtb_u_u1758 then (let dtb_u_u1759 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext pkg)) in (let dtb_u_u1760 = (((v_buildOutDir multiOut) outM) pkg) in (if noCompile then (let dtb_u_u1768 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1759) dtb_u_u1750) true) dtb_u_u1760) _u_ueffTok) in (match dtb_u_u1768 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1769) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1769)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1770) -> ((Obj.magic (((((((v_finishWarningsDir nFs) nConsole) nProcess) (B_dData_dPair.v_secondOf dtb_u_u1770)) o) dtb_u_u1760) 0)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u1771 = (String.concat "" [dtb_u_u1760; "/bin/"; dtb_u_u1749]) in (let dtb_u_u1779 = (((((((Driver_dCompile_dMeta.v_metaUpToDate_u_udirect nFs) nEnv) dtb_u_u1760) dtb_u_u1759) dtb_u_u1750) dtb_u_u1771) _u_ueffTok) in (if dtb_u_u1779 then (let dtb_u_u1787 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["up to date: "; dtb_u_u1771; "\n"])) _u_ueffTok) in (let dtb_u_u1789 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = o } in dtb_u_u1789)) else (let dtb_u_u1798 = ((((v_cleanOutDir_u_udirect nFs) outM) dtb_u_u1760) _u_ueffTok) in (let dtb_u_u1806 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1759) dtb_u_u1750) true) dtb_u_u1760) _u_ueffTok) in (match dtb_u_u1806 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1807) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1807)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1808) -> (let dtb_u_u1816 = ((((((((((v_buildLinked_u_udirect nFs) nConsole) nEnv) nProcess) dtb_u_u1759) dtb_u_u1750) dtb_u_u1760) dtb_u_u1749) o) _u_ueffTok) in (if ((B_dData_dPair.v_firstOf dtb_u_u1816) = 0) then ((Obj.magic (((((((v_finishWarningsDir nFs) nConsole) nProcess) (B_dData_dPair.v_secondOf dtb_u_u1808)) (B_dData_dPair.v_secondOf dtb_u_u1816)) dtb_u_u1760) 0)) _u_ueffTok) else (let dtb_u_u1818 = dtb_u_u1816 in dtb_u_u1818)))
  | _ -> failwith "DT: impossible branch"
))))))))) else (let dtb_u_u1827 = ((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) false) pkg) _u_ueffTok) in (match dtb_u_u1827 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1828) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1828)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1829) -> (let dtb_u_u1837 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["skipped (library): "; dtb_u_u1749; "\n"])) _u_ueffTok) in (let dtb_u_u1839 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = o } in dtb_u_u1839))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1732 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOneGo = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) -> (if ((o).f_CliOpts_optTarget = "wasm") then (((((v_buildBackendOne nFs) nConsole) nEnv) nProcess) { f_BackendBuild_bbTarget = "wasm"; f_BackendBuild_bbNoCompile = noCompile; f_BackendBuild_bbMultiOut = multiOut; f_BackendBuild_bbOutM = outM; f_BackendBuild_bbPkg = pkg; f_BackendBuild_bbOpts = o }) else (if ((o).f_CliOpts_optTarget = "native") then (((((v_buildBackendOne nFs) nConsole) nEnv) nProcess) { f_BackendBuild_bbTarget = "native"; f_BackendBuild_bbNoCompile = noCompile; f_BackendBuild_bbMultiOut = multiOut; f_BackendBuild_bbOutM = outM; f_BackendBuild_bbPkg = pkg; f_BackendBuild_bbOpts = o }) else ((((((((((((v_buildOcamlOne nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) multiOut) outM) pkg) o))))

# 1732 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOneGo_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (if ((o).f_CliOpts_optTarget = "wasm") then ((Obj.magic (((((v_buildBackendOne nFs) nConsole) nEnv) nProcess) { f_BackendBuild_bbTarget = "wasm"; f_BackendBuild_bbNoCompile = noCompile; f_BackendBuild_bbMultiOut = multiOut; f_BackendBuild_bbOutM = outM; f_BackendBuild_bbPkg = pkg; f_BackendBuild_bbOpts = o })) _u_ueffTok) else (if ((o).f_CliOpts_optTarget = "native") then ((Obj.magic (((((v_buildBackendOne nFs) nConsole) nEnv) nProcess) { f_BackendBuild_bbTarget = "native"; f_BackendBuild_bbNoCompile = noCompile; f_BackendBuild_bbMultiOut = multiOut; f_BackendBuild_bbOutM = outM; f_BackendBuild_bbPkg = pkg; f_BackendBuild_bbOpts = o })) _u_ueffTok) else ((Obj.magic ((((((((((((v_buildOcamlOne nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) multiOut) outM) pkg) o)) _u_ueffTok))))

# 1723 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOne = (fun (dtb_u_u1861 : string) (dtb_u_u1862 : string) (dtb_u_u1863 : string) (dtb_u_u1864 : string) (dtb_u_u1865 : string) (dtb_u_u1866 : string) (dtb_u_u1867 : string) (dtb_u_u1876 : bool) (dtb_u_u1877 : bool) (dtb_u_u1878 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1879 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1880 : t_CliOpts) -> (if (dtb_u_u1880).f_CliOpts_optExplain then (Obj.repr ((fun (dtb_u_u1885 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1886 = Obj.obj ((if (v_isMachineFormat (dtb_u_u1880).f_CliOpts_optDiagFormat) then (let dtb_u_u1889 = 0 in (Obj.repr ((fun (dtb_u_u1890 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1889)))) else ((((((v_printExplainEff dtb_u_u1861) dtb_u_u1862) dtb_u_u1863) dtb_u_u1864) dtb_u_u1865) dtb_u_u1879))) in (let dtb_u_u1891 = (dtb_u_u1886 dtb_u_u1885) in ((Obj.magic ((((((((((((v_buildOneGo dtb_u_u1861) dtb_u_u1862) dtb_u_u1863) dtb_u_u1864) dtb_u_u1865) dtb_u_u1866) dtb_u_u1867) dtb_u_u1876) dtb_u_u1877) dtb_u_u1878) dtb_u_u1879) dtb_u_u1880)) dtb_u_u1885)))))) else ((((((((((((v_buildOneGo dtb_u_u1861) dtb_u_u1862) dtb_u_u1863) dtb_u_u1864) dtb_u_u1865) dtb_u_u1866) dtb_u_u1867) dtb_u_u1876) dtb_u_u1877) dtb_u_u1878) dtb_u_u1879) dtb_u_u1880)))

# 1723 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOne_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optExplain then (let dtb_u_u1886 = Obj.obj ((if (v_isMachineFormat (o).f_CliOpts_optDiagFormat) then (let dtb_u_u1889 = 0 in (Obj.repr ((fun (dtb_u_u1890 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1889)))) else ((((((v_printExplainEff nFs) nConsole) nClock) nEnv) nProcess) pkg))) in (let dtb_u_u1891 = (dtb_u_u1886 _u_ueffTok) in ((Obj.magic ((((((((((((v_buildOneGo nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) multiOut) outM) pkg) o)) _u_ueffTok))) else ((Obj.magic ((((((((((((v_buildOneGo nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) multiOut) outM) pkg) o)) _u_ueffTok)))

# 1577 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_buildTargets = (fun (dtb_u_u1892 : string) (dtb_u_u1893 : string) (dtb_u_u1894 : string) (dtb_u_u1895 : string) (dtb_u_u1896 : string) (dtb_u_u1897 : string) (dtb_u_u1898 : string) (dtb_u_u1907 : bool) (dtb_u_u1908 : bool) (dtb_u_u1909 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1910 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u1911 : int) (dtb_u_u1912 : t_CliOpts) -> (match dtb_u_u1910 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1913, dtb_u_u1914) -> (Obj.repr ((fun (dtb_u_u1919 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1922 = (((((((((((((v_buildOne_u_udirect dtb_u_u1892) dtb_u_u1893) dtb_u_u1894) dtb_u_u1895) dtb_u_u1896) dtb_u_u1897) dtb_u_u1898) dtb_u_u1907) dtb_u_u1908) dtb_u_u1909) dtb_u_u1913) dtb_u_u1912) dtb_u_u1919) in (let dtb_u_u1923 = (if ((B_dData_dPair.v_firstOf dtb_u_u1922) > dtb_u_u1911) then (B_dData_dPair.v_firstOf dtb_u_u1922) else dtb_u_u1911) in ((Obj.magic (((((((((((((v_buildTargets dtb_u_u1892) dtb_u_u1893) dtb_u_u1894) dtb_u_u1895) dtb_u_u1896) dtb_u_u1897) dtb_u_u1898) dtb_u_u1907) dtb_u_u1908) dtb_u_u1909) dtb_u_u1914) dtb_u_u1923) (B_dData_dPair.v_secondOf dtb_u_u1922))) dtb_u_u1919))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1925 = { B_dData_dPair.f_Pair_first = dtb_u_u1911; B_dData_dPair.f_Pair_second = dtb_u_u1912 } in (Obj.repr ((fun (dtb_u_u1926 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1925))))
  | _ -> failwith "DT: impossible branch"
))
# 1577 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_buildTargets_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : bool) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc4 : int) (mc5 : t_CliOpts) _u_ueffTok -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1913, dtb_u_u1914) -> (let dtb_u_u1922 = (((((((((((((v_buildOne_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) mc1) mc2) dtb_u_u1913) mc5) _u_ueffTok) in (let dtb_u_u1923 = (if ((B_dData_dPair.v_firstOf dtb_u_u1922) > mc4) then (B_dData_dPair.v_firstOf dtb_u_u1922) else mc4) in ((Obj.magic (((((((((((((v_buildTargets nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) mc1) mc2) dtb_u_u1914) dtb_u_u1923) (B_dData_dPair.v_secondOf dtb_u_u1922))) _u_ueffTok)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1925 = { B_dData_dPair.f_Pair_first = mc4; B_dData_dPair.f_Pair_second = mc5 } in dtb_u_u1925)
  | _ -> failwith "DT: impossible branch"
))

# 1527 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildRun = (fun (dtb_u_u1927 : string) (dtb_u_u1928 : string) (dtb_u_u1929 : string) (dtb_u_u1930 : string) (dtb_u_u1931 : string) (dtb_u_u1932 : string) (dtb_u_u1933 : string) (dtb_u_u1942 : bool) (dtb_u_u1943 : string) (dtb_u_u1944 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1945 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1946 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1951 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1954 = ((((Frontend_dPackages_dPkg.v_loadWorkspace_u_udirect dtb_u_u1927) dtb_u_u1930) dtb_u_u1943) dtb_u_u1951) in (match dtb_u_u1954 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1955) -> ((Obj.magic ((((v_printDiag dtb_u_u1927) dtb_u_u1928) dtb_u_u1946) dtb_u_u1955)) dtb_u_u1951)
  | Base_dDiag.C_Check_OkC (dtb_u_u1956) -> (let dtb_u_u1964 = (((v_isSingleLibraryPackage_u_udirect dtb_u_u1927) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u1956)) dtb_u_u1951) in (if dtb_u_u1964 then ((Obj.magic ((v_withOpts dtb_u_u1946) ((v_printErr dtb_u_u1928) (v_libraryOnlyMessage (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u1956))))) dtb_u_u1951) else (match ((v_selectBuildTargets dtb_u_u1945) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u1956)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1965) -> ((Obj.magic ((((v_printDiag dtb_u_u1927) dtb_u_u1928) dtb_u_u1946) dtb_u_u1965)) dtb_u_u1951)
  | Base_dDiag.C_Check_OkC (dtb_u_u1966) -> ((Obj.magic (((((((((((((v_buildTargets dtb_u_u1927) dtb_u_u1928) dtb_u_u1929) dtb_u_u1930) dtb_u_u1931) dtb_u_u1932) dtb_u_u1933) dtb_u_u1942) (v_workspaceMultiOut dtb_u_u1956)) dtb_u_u1944) dtb_u_u1966) 0) dtb_u_u1946)) dtb_u_u1951)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))

# 1527 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildRun_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (noCompile : bool) (dir : string) (outM : string B_dData_dMaybe.t_Maybe) (pkgM : string B_dData_dMaybe.t_Maybe) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1954 = ((((Frontend_dPackages_dPkg.v_loadWorkspace_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u1954 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1955) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1955)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1956) -> (let dtb_u_u1964 = (((v_isSingleLibraryPackage_u_udirect nFs) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u1956)) _u_ueffTok) in (if dtb_u_u1964 then ((Obj.magic ((v_withOpts o) ((v_printErr nConsole) (v_libraryOnlyMessage (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u1956))))) _u_ueffTok) else (match ((v_selectBuildTargets pkgM) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u1956)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1965) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1965)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1966) -> ((Obj.magic (((((((((((((v_buildTargets nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) (v_workspaceMultiOut dtb_u_u1956)) outM) dtb_u_u1966) 0) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 1477 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_buildParse = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (prog : string) (noCompile : bool) (out : string B_dData_dMaybe.t_Maybe) (dir : string B_dData_dMaybe.t_Maybe) (pkg : string B_dData_dMaybe.t_Maybe) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> (let nd_uscrut22 = args in (match nd_uscrut22 with
  | B_dData_dList.C_List__x58__x58_ (dtb__369, dtb__370) -> (if (dtb__369 = "--no-compile") then ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) true) out) dir) pkg) dtb__370) o) else (if (dtb__369 = "--explain") then ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb__370) (v_markExplain o)) else (if (dtb__369 = "--release") then ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb__370) (v_markRelease o)) else (if (dtb__369 = "--wasm-opt") then (match dtb__370 with
  | B_dData_dList.C_List__x58__x58_ (dtb__371, dtb__372) -> (if ((B_dData_dString.v_startsWith "-") dtb__371) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__371)) else (match (v_parseWasmOptLevel dtb__371) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__373) -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb__372) ((v_markWasmOpt dtb__373) o))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__369 = "--target") then (match dtb__370 with
  | B_dData_dList.C_List__x58__x58_ (dtb__374, dtb__375) -> (if (v_isKnownTarget dtb__374) then ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb__375) ((v_markTarget dtb__374) o)) else ((v_withOpts o) ((v_usageErr nConsole) prog)))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb__369) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__369)) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb__369))) pkg) dtb__370) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__376) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
) else (if (dtb__369 = "--out") then (match dtb__370 with
  | B_dData_dList.C_List__x58__x58_ (dtb__377, dtb__378) -> (if ((B_dData_dString.v_startsWith "-") dtb__377) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__377)) else (match out with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) (B_dData_dMaybe.C_Maybe_Just (dtb__377))) dir) pkg) dtb__378) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__379) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__369 = "--package") then (match dtb__370 with
  | B_dData_dList.C_List__x58__x58_ (dtb__380, dtb__381) -> (if ((B_dData_dString.v_startsWith "-") dtb__380) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__380)) else (match pkg with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) (B_dData_dMaybe.C_Maybe_Just (dtb__380))) dtb__381) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__382) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "-") dtb__369) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__369)) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb__369))) pkg) dtb__370) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__383) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
)))))))))
  | B_dData_dList.C_List_Nil -> ((((((((((((v_buildRun nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) (v_defaultDir dir)) out) pkg) o)
  | _ -> failwith "DT: impossible branch"
)))
# 1477 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_buildParse_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (prog : string) (noCompile : bool) (out : string B_dData_dMaybe.t_Maybe) (dir : string B_dData_dMaybe.t_Maybe) (pkg : string B_dData_dMaybe.t_Maybe) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1989 = args in (match dtb_u_u1989 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1990, dtb_u_u1991) -> (if (dtb_u_u1990 = "--no-compile") then ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) true) out) dir) pkg) dtb_u_u1991) o)) _u_ueffTok) else (if (dtb_u_u1990 = "--explain") then ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb_u_u1991) (v_markExplain o))) _u_ueffTok) else (if (dtb_u_u1990 = "--release") then ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb_u_u1991) (v_markRelease o))) _u_ueffTok) else (if (dtb_u_u1990 = "--wasm-opt") then (match dtb_u_u1991 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1992, dtb_u_u1993) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u1992) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u1992))) _u_ueffTok) else (match (v_parseWasmOptLevel dtb_u_u1992) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1994) -> ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb_u_u1993) ((v_markWasmOpt dtb_u_u1994) o))) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u1990 = "--target") then (match dtb_u_u1991 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1995, dtb_u_u1996) -> (if (v_isKnownTarget dtb_u_u1995) then ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb_u_u1996) ((v_markTarget dtb_u_u1995) o))) _u_ueffTok) else ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u1990) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u1990))) _u_ueffTok) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1990))) pkg) dtb_u_u1991) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1997) -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
) else (if (dtb_u_u1990 = "--out") then (match dtb_u_u1991 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1998, dtb_u_u1999) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u1998) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u1998))) _u_ueffTok) else (match out with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1998))) dir) pkg) dtb_u_u1999) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2000) -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u1990 = "--package") then (match dtb_u_u1991 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2001, dtb_u_u2002) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u2001) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u2001))) _u_ueffTok) else (match pkg with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2001))) dtb_u_u2002) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2003) -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u1990) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u1990))) _u_ueffTok) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1990))) pkg) dtb_u_u1991) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2004) -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))))
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((((((((((((v_buildRun nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) (v_defaultDir dir)) out) pkg) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1474 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) false) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o))

# 1474 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) false) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o)) _u_ueffTok))

# 1803 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_stripLangGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__384, dtb__385) -> (if (dtb__384 = "--lang") then (match dtb__385 with
  | B_dData_dList.C_List__x58__x58_ (dtb__386, dtb__387) -> (((v_stripLangGo dtb__387) mc1) dtb__386)
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc1); B_dData_dPair.f_Pair_second = mc2 }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--lang=") dtb__384) then (((v_stripLangGo dtb__385) mc1) (((B_dData_dString.v_substring (bi_natFromInt 7)) (bi_natFromInt ((String.length dtb__384) - 7))) dtb__384)) else (((v_stripLangGo dtb__385) (B_dData_dList.C_List__x58__x58_ (dtb__384, mc1))) mc2)))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc1); B_dData_dPair.f_Pair_second = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 1799 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripLang = (fun (args : string B_dData_dList.t_List) -> (((v_stripLangGo args) B_dData_dList.C_List_Nil) "en"))

# 1816 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasLangFlag = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__388, dtb__389) -> (if (if (dtb__388 = "--lang") then true else ((B_dData_dString.v_startsWith "--lang=") dtb__388)) then true else (v_hasLangFlag dtb__389))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1824 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_stripContinueGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : bool) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__390, dtb__391) -> (if (dtb__390 = "--continue-on-error") then (((v_stripContinueGo dtb__391) mc1) true) else (((v_stripContinueGo dtb__391) (B_dData_dList.C_List__x58__x58_ (dtb__390, mc1))) mc2))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc1); B_dData_dPair.f_Pair_second = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 1821 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripContinueOnError = (fun (args : string B_dData_dList.t_List) -> (((v_stripContinueGo args) B_dData_dList.C_List_Nil) false))

# 1868 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printRecovered = (fun (dtb_u_u2040 : string) (dtb_u_u2041 : string) (dtb_u_u2045 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2046 : Base_dDiag.t_Diagnostic) (dtb_u_u2047 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (dtb_u_u2048 : t_CliOpts) -> (let dtb_u_u2049 = ((v_takeDiags (dtb_u_u2048).f_CliOpts_optMaxErrors) dtb_u_u2047) in (Obj.repr ((fun (dtb_u_u2054 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2057 = ((((((v_printDiagList_u_udirect dtb_u_u2040) dtb_u_u2041) dtb_u_u2048) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2045); "] "])) dtb_u_u2049) dtb_u_u2054) in (if ((B_dData_dList.v_length dtb_u_u2049) = 0) then ((Obj.magic (((((v_printDiagWithPrefix dtb_u_u2040) dtb_u_u2041) (B_dData_dPair.v_secondOf dtb_u_u2057)) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2045); "] "])) dtb_u_u2046)) dtb_u_u2054) else (let dtb_u_u2059 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u2057) } in dtb_u_u2059))))))))

# 1868 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printRecovered_u_udirect = (fun (nFs : string) (nConsole : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiag.t_Diagnostic) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2049 = ((v_takeDiags (o).f_CliOpts_optMaxErrors) ds) in (let dtb_u_u2057 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2049) _u_ueffTok) in (if ((B_dData_dList.v_length dtb_u_u2049) = 0) then ((Obj.magic (((((v_printDiagWithPrefix nFs) nConsole) (B_dData_dPair.v_secondOf dtb_u_u2057)) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e)) _u_ueffTok) else (let dtb_u_u2059 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u2057) } in dtb_u_u2059)))))

# 1845 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecoverExe = (fun (dtb_u_u2061 : string) (dtb_u_u2062 : string) (dtb_u_u2063 : string) (dtb_u_u2064 : string) (dtb_u_u2070 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2071 : Base_dDiag.t_Diagnostic) (dtb_u_u2072 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2077 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2080 = ((((((Driver_dDt.v_dtCheckRecovering_u_udirect dtb_u_u2061) dtb_u_u2063) dtb_u_u2064) ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u2072).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u2070))) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u2070)) dtb_u_u2077) in (match dtb_u_u2080 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2081) -> ((Obj.magic ((((((v_printRecovered dtb_u_u2061) dtb_u_u2062) dtb_u_u2070) dtb_u_u2071) dtb_u_u2081) dtb_u_u2072)) dtb_u_u2077)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2082) -> ((Obj.magic (((((v_printDiagWithPrefix dtb_u_u2061) dtb_u_u2062) dtb_u_u2072) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2070); "] "])) dtb_u_u2082)) dtb_u_u2077)
  | _ -> failwith "DT: impossible branch"
))))))

# 1845 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecoverExe_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiag.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2080 = ((((((Driver_dDt.v_dtCheckRecovering_u_udirect nFs) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext pkg))) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (match dtb_u_u2080 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2081) -> ((Obj.magic ((((((v_printRecovered nFs) nConsole) pkg) e) dtb_u_u2081) o)) _u_ueffTok)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2082) -> ((Obj.magic (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2082)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1855 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecoverLib = (fun (dtb_u_u2083 : string) (dtb_u_u2084 : string) (dtb_u_u2085 : string) (dtb_u_u2086 : string) (dtb_u_u2092 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2093 : Base_dDiag.t_Diagnostic) (dtb_u_u2094 : t_CliOpts) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u2092) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2095) -> (Obj.repr ((fun (dtb_u_u2100 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2103 = ((((((Driver_dDt.v_dtCheckLibraryRecovering_u_udirect dtb_u_u2083) dtb_u_u2085) dtb_u_u2086) ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u2094).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u2092))) dtb_u_u2095) dtb_u_u2100) in (match dtb_u_u2103 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2104) -> ((Obj.magic ((((((v_printRecovered dtb_u_u2083) dtb_u_u2084) dtb_u_u2092) dtb_u_u2093) dtb_u_u2104) dtb_u_u2094)) dtb_u_u2100)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2105) -> ((Obj.magic (((((v_printDiagWithPrefix dtb_u_u2083) dtb_u_u2084) dtb_u_u2094) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2092); "] "])) dtb_u_u2105)) dtb_u_u2100)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_printDiagWithPrefix dtb_u_u2083) dtb_u_u2084) dtb_u_u2094) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2092); "] "])) dtb_u_u2093)
  | _ -> failwith "DT: impossible branch"
))

# 1855 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecoverLib_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiag.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2095) -> (let dtb_u_u2103 = ((((((Driver_dDt.v_dtCheckLibraryRecovering_u_udirect nFs) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext pkg))) dtb_u_u2095) _u_ueffTok) in (match dtb_u_u2103 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2104) -> ((Obj.magic ((((((v_printRecovered nFs) nConsole) pkg) e) dtb_u_u2104) o)) _u_ueffTok)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2105) -> ((Obj.magic (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2105)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1838 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecover = (fun (dtb_u_u2106 : string) (dtb_u_u2107 : string) (dtb_u_u2108 : string) (dtb_u_u2109 : string) (dtb_u_u2115 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2116 : Base_dDiag.t_Diagnostic) (dtb_u_u2117 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2122 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2125 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2106) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u2115)) dtb_u_u2122) in (if dtb_u_u2125 then ((Obj.magic (((((((v_packageRecoverExe dtb_u_u2106) dtb_u_u2107) dtb_u_u2108) dtb_u_u2109) dtb_u_u2115) dtb_u_u2116) dtb_u_u2117)) dtb_u_u2122) else ((Obj.magic (((((((v_packageRecoverLib dtb_u_u2106) dtb_u_u2107) dtb_u_u2108) dtb_u_u2109) dtb_u_u2115) dtb_u_u2116) dtb_u_u2117)) dtb_u_u2122)))))))

# 1838 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecover_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiag.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2125 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (if dtb_u_u2125 then ((Obj.magic (((((((v_packageRecoverExe nFs) nConsole) nEnv) nProcess) pkg) e) o)) _u_ueffTok) else ((Obj.magic (((((((v_packageRecoverLib nFs) nConsole) nEnv) nProcess) pkg) e) o)) _u_ueffTok))))

# 1829 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageErr = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiag.t_Diagnostic) (o : t_CliOpts) -> (if (o).f_CliOpts_optContinueOnError then (((((((v_packageRecover nFs) nConsole) nEnv) nProcess) pkg) e) o) else (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e)))

# 1829 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageErr_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiag.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optContinueOnError then ((Obj.magic (((((((v_packageRecover nFs) nConsole) nEnv) nProcess) pkg) e) o)) _u_ueffTok) else ((Obj.magic (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e)) _u_ueffTok)))

# 1321 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkPackageWithFixes = (fun (dtb_u_u2138 : string) (dtb_u_u2139 : string) (dtb_u_u2140 : string) (dtb_u_u2141 : string) (dtb_u_u2142 : string) (dtb_u_u2143 : string) (dtb_u_u2144 : string) (dtb_u_u2153 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2154 : bool) (dtb_u_u2155 : t_CliOpts) (dtb_u_u2156 : int) -> (Obj.repr ((fun (dtb_u_u2161 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2164 = ((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u2138) dtb_u_u2140) dtb_u_u2141) dtb_u_u2142) (dtb_u_u2155).f_CliOpts_optRelease) (if dtb_u_u2154 then true else (dtb_u_u2155).f_CliOpts_optFix)) dtb_u_u2153) dtb_u_u2161) in (match dtb_u_u2164 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2165) -> ((Obj.magic (((((((v_checkPackageErr dtb_u_u2138) dtb_u_u2139) dtb_u_u2141) dtb_u_u2142) dtb_u_u2153) dtb_u_u2165) dtb_u_u2155)) dtb_u_u2161)
  | Base_dDiag.C_Check_OkC (dtb_u_u2166) -> (let dtb_u_u2167 = ((B_dData_dList.v_filter (v_ownedByPackage dtb_u_u2153)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u2166)) in (if (dtb_u_u2156 <= 0) then ((Obj.magic (((((v_finishPackageWarnings dtb_u_u2138) dtb_u_u2139) dtb_u_u2153) dtb_u_u2167) dtb_u_u2155)) dtb_u_u2161) else (let dtb_u_u2175 = (((v_applyFixableWarnings_u_udirect dtb_u_u2138) dtb_u_u2167) dtb_u_u2161) in (let dtb_u_u2176 = dtb_u_u2175 in (match dtb_u_u2176 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2177) -> (match dtb_u_u2177 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2178; B_dData_dPair.f_Pair_second = dtb_u_u2179 } -> (if (dtb_u_u2178 = 0) then ((Obj.magic (((((v_finishPackageWarnings dtb_u_u2138) dtb_u_u2139) dtb_u_u2153) dtb_u_u2167) dtb_u_u2155)) dtb_u_u2161) else ((Obj.magic (((((((((((v_checkPackageWithFixes dtb_u_u2138) dtb_u_u2139) dtb_u_u2140) dtb_u_u2141) dtb_u_u2142) dtb_u_u2143) dtb_u_u2144) dtb_u_u2153) dtb_u_u2154) dtb_u_u2155) (dtb_u_u2156 - 1))) dtb_u_u2161))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2180) -> ((Obj.magic ((((v_printDiag dtb_u_u2138) dtb_u_u2139) dtb_u_u2155) dtb_u_u2180)) dtb_u_u2161)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
# 1321 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkPackageWithFixes_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (pkg : Frontend_dPackages_dPkg.t_Package) (wantWarnings : bool) (o : t_CliOpts) (passes : int) _u_ueffTok -> (let dtb_u_u2164 = ((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) (if wantWarnings then true else (o).f_CliOpts_optFix)) pkg) _u_ueffTok) in (match dtb_u_u2164 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2165) -> ((Obj.magic (((((((v_checkPackageErr nFs) nConsole) nEnv) nProcess) pkg) dtb_u_u2165) o)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u2166) -> (let dtb_u_u2167 = ((B_dData_dList.v_filter (v_ownedByPackage pkg)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u2166)) in (if (passes <= 0) then ((Obj.magic (((((v_finishPackageWarnings nFs) nConsole) pkg) dtb_u_u2167) o)) _u_ueffTok) else (let dtb_u_u2175 = (((v_applyFixableWarnings_u_udirect nFs) dtb_u_u2167) _u_ueffTok) in (let dtb_u_u2176 = dtb_u_u2175 in (match dtb_u_u2176 with
  | Base_dDiag.C_Check_OkC (dtb_u_u2177) -> (match dtb_u_u2177 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u2178; B_dData_dPair.f_Pair_second = dtb_u_u2179 } -> (if (dtb_u_u2178 = 0) then ((Obj.magic (((((v_finishPackageWarnings nFs) nConsole) pkg) dtb_u_u2167) o)) _u_ueffTok) else ((Obj.magic (((((((((((v_checkPackageWithFixes nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) pkg) wantWarnings) o) (passes - 1))) _u_ueffTok))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u2180) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u2180)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1339 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageCode = (fun (dtb_u_u2181 : string) (dtb_u_u2182 : string) (dtb_u_u2183 : string) (dtb_u_u2184 : string) (dtb_u_u2185 : string) (dtb_u_u2186 : string) (dtb_u_u2187 : string) (dtb_u_u2196 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2197 : bool) (dtb_u_u2198 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2203 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2204 = Obj.obj ((if (if (dtb_u_u2198).f_CliOpts_optExplain then (B_dData_dBool.v_not (v_isMachineFormat (dtb_u_u2198).f_CliOpts_optDiagFormat)) else false) then ((((((v_printExplainEff dtb_u_u2181) dtb_u_u2182) dtb_u_u2183) dtb_u_u2184) dtb_u_u2185) dtb_u_u2196) else (let dtb_u_u2207 = 0 in (Obj.repr ((fun (dtb_u_u2208 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2207)))))) in (let dtb_u_u2209 = (dtb_u_u2204 dtb_u_u2203) in (if (dtb_u_u2198).f_CliOpts_optFix then ((Obj.magic (((((((((((v_checkPackageWithFixes dtb_u_u2181) dtb_u_u2182) dtb_u_u2183) dtb_u_u2184) dtb_u_u2185) dtb_u_u2186) dtb_u_u2187) dtb_u_u2196) dtb_u_u2197) dtb_u_u2198) v_checkFixPasses)) dtb_u_u2203) else (let dtb_u_u2217 = ((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u2181) dtb_u_u2183) dtb_u_u2184) dtb_u_u2185) (dtb_u_u2198).f_CliOpts_optRelease) dtb_u_u2197) dtb_u_u2196) dtb_u_u2203) in (match dtb_u_u2217 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2218) -> ((Obj.magic (((((((v_checkPackageErr dtb_u_u2181) dtb_u_u2182) dtb_u_u2184) dtb_u_u2185) dtb_u_u2196) dtb_u_u2218) dtb_u_u2198)) dtb_u_u2203)
  | Base_dDiag.C_Check_OkC (dtb_u_u2219) -> ((Obj.magic (((((v_finishPackageWarnings dtb_u_u2181) dtb_u_u2182) dtb_u_u2196) ((B_dData_dList.v_filter (v_ownedByPackage dtb_u_u2196)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u2219))) dtb_u_u2198)) dtb_u_u2203)
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1339 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageCode_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (pkg : Frontend_dPackages_dPkg.t_Package) (wantWarnings : bool) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2204 = Obj.obj ((if (if (o).f_CliOpts_optExplain then (B_dData_dBool.v_not (v_isMachineFormat (o).f_CliOpts_optDiagFormat)) else false) then ((((((v_printExplainEff nFs) nConsole) nClock) nEnv) nProcess) pkg) else (let dtb_u_u2207 = 0 in (Obj.repr ((fun (dtb_u_u2208 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2207)))))) in (let dtb_u_u2209 = (dtb_u_u2204 _u_ueffTok) in (if (o).f_CliOpts_optFix then ((Obj.magic (((((((((((v_checkPackageWithFixes nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) pkg) wantWarnings) o) v_checkFixPasses)) _u_ueffTok) else (let dtb_u_u2217 = ((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) wantWarnings) pkg) _u_ueffTok) in (match dtb_u_u2217 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2218) -> ((Obj.magic (((((((v_checkPackageErr nFs) nConsole) nEnv) nProcess) pkg) dtb_u_u2218) o)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u2219) -> ((Obj.magic (((((v_finishPackageWarnings nFs) nConsole) pkg) ((B_dData_dList.v_filter (v_ownedByPackage pkg)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u2219))) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))))

# 1057 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageSeq = (fun (dtb_u_u2220 : string) (dtb_u_u2221 : string) (dtb_u_u2222 : string) (dtb_u_u2223 : string) (dtb_u_u2224 : string) (dtb_u_u2225 : string) (dtb_u_u2226 : string) (dtb_u_u2235 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2236 : int) (dtb_u_u2237 : t_CliOpts) -> (let dtb_u_u2238 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2235))) dtb_u_u2237) in (let dtb_u_u2239 = (if (if (dtb_u_u2238).f_CliOpts_optShowWarnings then true else (dtb_u_u2238).f_CliOpts_optDenyWarnings) then true else (dtb_u_u2238).f_CliOpts_optFix) in (Obj.repr ((fun (dtb_u_u2244 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2247 = (((((((((((v_checkPackageCode_u_udirect dtb_u_u2220) dtb_u_u2221) dtb_u_u2222) dtb_u_u2223) dtb_u_u2224) dtb_u_u2225) dtb_u_u2226) dtb_u_u2235) dtb_u_u2239) dtb_u_u2238) dtb_u_u2244) in (let dtb_u_u2249 = { B_dData_dPair.f_Pair_first = (if ((B_dData_dPair.v_firstOf dtb_u_u2247) > dtb_u_u2236) then (B_dData_dPair.v_firstOf dtb_u_u2247) else dtb_u_u2236); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u2247) } in dtb_u_u2249))))))))

# 1057 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageSeq_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (pkg : Frontend_dPackages_dPkg.t_Package) (code : int) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2238 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (pkg))) o) in (let dtb_u_u2239 = (if (if (dtb_u_u2238).f_CliOpts_optShowWarnings then true else (dtb_u_u2238).f_CliOpts_optDenyWarnings) then true else (dtb_u_u2238).f_CliOpts_optFix) in (let dtb_u_u2247 = (((((((((((v_checkPackageCode_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) pkg) dtb_u_u2239) dtb_u_u2238) _u_ueffTok) in (let dtb_u_u2249 = { B_dData_dPair.f_Pair_first = (if ((B_dData_dPair.v_firstOf dtb_u_u2247) > code) then (B_dData_dPair.v_firstOf dtb_u_u2247) else code); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u2247) } in dtb_u_u2249)))))

# 1036 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkPkgsInProcess = (fun (dtb_u_u2251 : string) (dtb_u_u2252 : string) (dtb_u_u2253 : string) (dtb_u_u2254 : string) (dtb_u_u2255 : string) (dtb_u_u2256 : string) (dtb_u_u2257 : string) (dtb_u_u2266 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u2267 : int) (dtb_u_u2268 : t_CliOpts) -> (match dtb_u_u2266 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2269, dtb_u_u2270) -> (Obj.repr ((fun (dtb_u_u2275 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2278 = (((((((((((v_checkPackageSeq_u_udirect dtb_u_u2251) dtb_u_u2252) dtb_u_u2253) dtb_u_u2254) dtb_u_u2255) dtb_u_u2256) dtb_u_u2257) dtb_u_u2269) dtb_u_u2267) dtb_u_u2268) dtb_u_u2275) in ((Obj.magic ((((((((((v_checkPkgsInProcess dtb_u_u2251) dtb_u_u2252) dtb_u_u2253) dtb_u_u2254) dtb_u_u2255) dtb_u_u2256) dtb_u_u2257) dtb_u_u2270) (B_dData_dPair.v_firstOf dtb_u_u2278)) (B_dData_dPair.v_secondOf dtb_u_u2278))) dtb_u_u2275)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2280 = { B_dData_dPair.f_Pair_first = dtb_u_u2267; B_dData_dPair.f_Pair_second = dtb_u_u2268 } in (Obj.repr ((fun (dtb_u_u2281 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2280))))
  | _ -> failwith "DT: impossible branch"
))
# 1036 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkPkgsInProcess_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2269, dtb_u_u2270) -> (let dtb_u_u2278 = (((((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2269) mc1) mc2) _u_ueffTok) in ((Obj.magic ((((((((((v_checkPkgsInProcess nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2270) (B_dData_dPair.v_firstOf dtb_u_u2278)) (B_dData_dPair.v_secondOf dtb_u_u2278))) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2280 = { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = mc2 } in dtb_u_u2280)
  | _ -> failwith "DT: impossible branch"
))

# 1048 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkRootsSeq = (fun (dtb_u_u2282 : string) (dtb_u_u2283 : string) (dtb_u_u2284 : string) (dtb_u_u2285 : string) (dtb_u_u2286 : string) (dtb_u_u2287 : string) (dtb_u_u2288 : string) (dtb_u_u2297 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u2298 : int) (dtb_u_u2299 : t_CliOpts) -> (match dtb_u_u2297 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2300, dtb_u_u2301) -> (Obj.repr ((fun (dtb_u_u2306 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2309 = (((((((((((v_checkPackageSeq_u_udirect dtb_u_u2282) dtb_u_u2283) dtb_u_u2284) dtb_u_u2285) dtb_u_u2286) dtb_u_u2287) dtb_u_u2288) dtb_u_u2300) dtb_u_u2298) dtb_u_u2299) dtb_u_u2306) in (let dtb_u_u2310 = (B_dData_dPair.v_firstOf dtb_u_u2309) in (if (if (dtb_u_u2299).f_CliOpts_optFailFast then (dtb_u_u2310 <> 0) else false) then (let dtb_u_u2312 = { B_dData_dPair.f_Pair_first = dtb_u_u2310; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u2309) } in dtb_u_u2312) else ((Obj.magic ((((((((((v_checkRootsSeq dtb_u_u2282) dtb_u_u2283) dtb_u_u2284) dtb_u_u2285) dtb_u_u2286) dtb_u_u2287) dtb_u_u2288) dtb_u_u2301) dtb_u_u2310) (B_dData_dPair.v_secondOf dtb_u_u2309))) dtb_u_u2306)))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2315 = { B_dData_dPair.f_Pair_first = dtb_u_u2298; B_dData_dPair.f_Pair_second = dtb_u_u2299 } in (Obj.repr ((fun (dtb_u_u2316 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2315))))
  | _ -> failwith "DT: impossible branch"
))
# 1048 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkRootsSeq_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2300, dtb_u_u2301) -> (let dtb_u_u2309 = (((((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2300) mc1) mc2) _u_ueffTok) in (let dtb_u_u2310 = (B_dData_dPair.v_firstOf dtb_u_u2309) in (if (if (mc2).f_CliOpts_optFailFast then (dtb_u_u2310 <> 0) else false) then (let dtb_u_u2312 = { B_dData_dPair.f_Pair_first = dtb_u_u2310; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u2309) } in dtb_u_u2312) else ((Obj.magic ((((((((((v_checkRootsSeq nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2301) dtb_u_u2310) (B_dData_dPair.v_secondOf dtb_u_u2309))) _u_ueffTok))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2315 = { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = mc2 } in dtb_u_u2315)
  | _ -> failwith "DT: impossible branch"
))

# 981 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackagesSpawn = (fun (dtb_u_u2317 : string) (dtb_u_u2318 : string) (dtb_u_u2319 : string) (dtb_u_u2320 : string) (dtb_u_u2321 : string) (dtb_u_u2322 : string) (dtb_u_u2323 : string) (dtb_u_u2332 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u2333 : int) (dtb_u_u2334 : t_CliOpts) -> (match dtb_u_u2332 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2336 = { B_dData_dPair.f_Pair_first = dtb_u_u2333; B_dData_dPair.f_Pair_second = dtb_u_u2334 } in (Obj.repr ((fun (dtb_u_u2337 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2336))))
  | _ -> (let dtb_u_u2338 = ((B_dData_dList.v_filter (fun (dtb_u_u2349 : Frontend_dPackages_dPkg.t_Package) -> (B_dData_dBool.v_not (v_isWorkspaceRoot dtb_u_u2349)))) dtb_u_u2332) in (let dtb_u_u2339 = ((B_dData_dList.v_filter v_isWorkspaceRoot) dtb_u_u2332) in (let dtb_u_u2340 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) dtb_u_u2338) in (Obj.repr ((fun (dtb_u_u2345 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2348 = (((((((((((v_checkRootsSeq_u_udirect dtb_u_u2317) dtb_u_u2318) dtb_u_u2319) dtb_u_u2320) dtb_u_u2321) dtb_u_u2322) dtb_u_u2323) dtb_u_u2339) dtb_u_u2333) dtb_u_u2334) dtb_u_u2345) in ((Obj.magic ((((((((((v_checkMemberLayers dtb_u_u2317) dtb_u_u2318) dtb_u_u2319) dtb_u_u2320) dtb_u_u2321) dtb_u_u2322) dtb_u_u2323) dtb_u_u2338) (B_dData_dPair.v_firstOf dtb_u_u2348)) (B_dData_dPair.v_secondOf dtb_u_u2348))) dtb_u_u2345))))))))
))

# 981 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackagesSpawn_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2336 = { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = mc2 } in dtb_u_u2336)
  | _ -> (let dtb_u_u2338 = ((B_dData_dList.v_filter (fun (dtb_u_u2349 : Frontend_dPackages_dPkg.t_Package) -> (B_dData_dBool.v_not (v_isWorkspaceRoot dtb_u_u2349)))) mc0) in (let dtb_u_u2339 = ((B_dData_dList.v_filter v_isWorkspaceRoot) mc0) in (let dtb_u_u2340 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) dtb_u_u2338) in (let dtb_u_u2348 = (((((((((((v_checkRootsSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2339) mc1) mc2) _u_ueffTok) in ((Obj.magic ((((((((((v_checkMemberLayers nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2338) (B_dData_dPair.v_firstOf dtb_u_u2348)) (B_dData_dPair.v_secondOf dtb_u_u2348))) _u_ueffTok)))))
))

# 961 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackages = (fun (dtb_u_u2350 : string) (dtb_u_u2351 : string) (dtb_u_u2352 : string) (dtb_u_u2353 : string) (dtb_u_u2354 : string) (dtb_u_u2355 : string) (dtb_u_u2356 : string) (dtb_u_u2365 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u2366 : int) (dtb_u_u2367 : t_CliOpts) -> (match dtb_u_u2365 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2368, dtb_u_u2369) -> (match dtb_u_u2369 with
  | B_dData_dList.C_List_Nil -> ((((((((((v_checkPackageSeq dtb_u_u2350) dtb_u_u2351) dtb_u_u2352) dtb_u_u2353) dtb_u_u2354) dtb_u_u2355) dtb_u_u2356) dtb_u_u2368) dtb_u_u2366) dtb_u_u2367)
  | _ -> (let dtb_u_u2370 = (v_markFormatExplicit dtb_u_u2367) in (if (v_isMachineFormat (dtb_u_u2367).f_CliOpts_optDiagFormat) then ((((((((((v_checkPkgsInProcess dtb_u_u2350) dtb_u_u2351) dtb_u_u2352) dtb_u_u2353) dtb_u_u2354) dtb_u_u2355) dtb_u_u2356) dtb_u_u2365) dtb_u_u2366) dtb_u_u2370) else ((((((((((v_checkPackagesSpawn dtb_u_u2350) dtb_u_u2351) dtb_u_u2352) dtb_u_u2353) dtb_u_u2354) dtb_u_u2355) dtb_u_u2356) dtb_u_u2365) dtb_u_u2366) dtb_u_u2367)))
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2372 = { B_dData_dPair.f_Pair_first = dtb_u_u2366; B_dData_dPair.f_Pair_second = dtb_u_u2367 } in (Obj.repr ((fun (dtb_u_u2373 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2372))))
  | _ -> failwith "DT: impossible branch"
))

# 961 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackages_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2368, dtb_u_u2369) -> (match dtb_u_u2369 with
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((((((((((v_checkPackageSeq nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2368) mc1) mc2)) _u_ueffTok)
  | _ -> (let dtb_u_u2370 = (v_markFormatExplicit mc2) in (if (v_isMachineFormat (mc2).f_CliOpts_optDiagFormat) then ((Obj.magic ((((((((((v_checkPkgsInProcess nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) mc1) dtb_u_u2370)) _u_ueffTok) else ((Obj.magic ((((((((((v_checkPackagesSpawn nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) mc1) mc2)) _u_ueffTok)))
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2372 = { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = mc2 } in dtb_u_u2372)
  | _ -> failwith "DT: impossible branch"
))

# 919 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPkgDir = (fun (dtb_u_u2374 : string) (dtb_u_u2375 : string) (dtb_u_u2376 : string) (dtb_u_u2377 : string) (dtb_u_u2378 : string) (dtb_u_u2379 : string) (dtb_u_u2380 : string) (dtb_u_u2389 : string) (dtb_u_u2390 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2395 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2398 = ((((Frontend_dPackages_dPkg.v_workspacePackages_u_udirect dtb_u_u2374) dtb_u_u2377) dtb_u_u2389) dtb_u_u2395) in (match dtb_u_u2398 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2399) -> ((Obj.magic ((((v_printDiag dtb_u_u2374) dtb_u_u2375) dtb_u_u2390) dtb_u_u2399)) dtb_u_u2395)
  | Base_dDiag.C_Check_OkC (dtb_u_u2400) -> ((Obj.magic ((((((((((v_checkPackages dtb_u_u2374) dtb_u_u2375) dtb_u_u2376) dtb_u_u2377) dtb_u_u2378) dtb_u_u2379) dtb_u_u2380) dtb_u_u2400) 0) dtb_u_u2390)) dtb_u_u2395)
  | _ -> failwith "DT: impossible branch"
))))))

# 919 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPkgDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (dir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2398 = ((((Frontend_dPackages_dPkg.v_workspacePackages_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u2398 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2399) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u2399)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u2400) -> ((Obj.magic ((((((((((v_checkPackages nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2400) 0) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 908 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkEmit = (fun (dtb_u_u2401 : string) (dtb_u_u2402 : string) (dtb_u_u2403 : string) (dtb_u_u2404 : string) (dtb_u_u2405 : string) (dtb_u_u2406 : string) (dtb_u_u2407 : string) (dtb_u_u2416 : string) (dtb_u_u2417 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2422 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2425 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2401) dtb_u_u2416) dtb_u_u2422) in (if dtb_u_u2425 then (let dtb_u_u2433 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u2401) dtb_u_u2416) dtb_u_u2422) in (if dtb_u_u2433 then ((Obj.magic (((((((((v_checkPkgDir dtb_u_u2401) dtb_u_u2402) dtb_u_u2403) dtb_u_u2404) dtb_u_u2405) dtb_u_u2406) dtb_u_u2407) dtb_u_u2416) dtb_u_u2417)) dtb_u_u2422) else ((Obj.magic ((((((v_checkFileEntry dtb_u_u2401) dtb_u_u2402) dtb_u_u2404) dtb_u_u2405) dtb_u_u2416) dtb_u_u2417)) dtb_u_u2422))) else ((Obj.magic ((v_withOpts dtb_u_u2417) ((v_dtPathErr dtb_u_u2402) dtb_u_u2416))) dtb_u_u2422)))))))

# 908 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkEmit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (path : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2425 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u2425 then (let dtb_u_u2433 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u2433 then ((Obj.magic (((((((((v_checkPkgDir nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) path) o)) _u_ueffTok) else ((Obj.magic ((((((v_checkFileEntry nFs) nConsole) nEnv) nProcess) path) o)) _u_ueffTok))) else ((Obj.magic ((v_withOpts o) ((v_dtPathErr nConsole) path))) _u_ueffTok))))

# 894 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : t_CliOpts) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__443, dtb__444) -> (if (dtb__443 = "--release") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb__444) (v_markRelease mc2)) else (if (dtb__443 = "--explain") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb__444) (v_markExplain mc2)) else (if (dtb__443 = "--fix") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb__444) (v_markFix mc2)) else (if ((B_dData_dString.v_startsWith "-") dtb__443) then ((v_withOpts mc2) (((v_removedFlag nConsole) mc0) dtb__443)) else (match dtb__444 with
  | B_dData_dList.C_List_Nil -> (((((((((v_checkEmit nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb__443) mc2)
  | _ -> ((v_withOpts mc2) ((v_usageErr nConsole) mc0))
)))))
  | B_dData_dList.C_List_Nil -> ((v_withOpts mc2) ((v_usageErr nConsole) mc0))
  | _ -> failwith "DT: impossible branch"
))
# 894 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : t_CliOpts) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2452, dtb_u_u2453) -> (if (dtb_u_u2452 = "--release") then ((Obj.magic ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb_u_u2453) (v_markRelease mc2))) _u_ueffTok) else (if (dtb_u_u2452 = "--explain") then ((Obj.magic ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb_u_u2453) (v_markExplain mc2))) _u_ueffTok) else (if (dtb_u_u2452 = "--fix") then ((Obj.magic ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb_u_u2453) (v_markFix mc2))) _u_ueffTok) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2452) then ((Obj.magic ((v_withOpts mc2) (((v_removedFlag nConsole) mc0) dtb_u_u2452))) _u_ueffTok) else (match dtb_u_u2453 with
  | B_dData_dList.C_List_Nil -> ((Obj.magic (((((((((v_checkEmit nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2452) mc2)) _u_ueffTok)
  | _ -> ((Obj.magic ((v_withOpts mc2) ((v_usageErr nConsole) mc0))) _u_ueffTok)
)))))
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((v_withOpts mc2) ((v_usageErr nConsole) mc0))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 583 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCliFor1 = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (nTty : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> (match args with
  | B_dData_dList.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | B_dData_dList.C_List__x58__x58_ (dtb__445, dtb__446) -> (if (dtb__445 = "compile") then ((((((((v_compileArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__446) o) else (if (dtb__445 = "check") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb__446) o) else (if (dtb__445 = "build") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb__446) o) else (if (dtb__445 = "pack") then ((((((((((v_buildArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb__446) o) else (if (dtb__445 = "version") then ((v_withOpts o) ((v_printVersion nConsole) 0)) else (if (dtb__445 = "--version") then ((v_withOpts o) ((v_printVersion nConsole) 0)) else (if (dtb__445 = "seed") then ((v_withOpts o) ((((v_removedCommand nConsole) prog) "seed") "use pack --out OUT [DIR] or compile DIR OUT")) else (if (dtb__445 = "help") then ((v_withOpts o) ((v_helpFor nConsole) prog)) else (if ((B_dData_dString.v_startsWith "-") dtb__445) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__445)) else ((v_withOpts o) (((v_unknownCommand nConsole) prog) dtb__445)))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 583 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCliFor1_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (nTty : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (match args with
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2474, dtb_u_u2475) -> (if (dtb_u_u2474 = "compile") then ((Obj.magic ((((((((v_compileArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2475) o)) _u_ueffTok) else (if (dtb_u_u2474 = "check") then ((Obj.magic ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb_u_u2475) o)) _u_ueffTok) else (if (dtb_u_u2474 = "build") then ((Obj.magic ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb_u_u2475) o)) _u_ueffTok) else (if (dtb_u_u2474 = "pack") then ((Obj.magic ((((((((((v_buildArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb_u_u2475) o)) _u_ueffTok) else (if (dtb_u_u2474 = "version") then ((Obj.magic ((v_withOpts o) ((v_printVersion nConsole) 0))) _u_ueffTok) else (if (dtb_u_u2474 = "--version") then ((Obj.magic ((v_withOpts o) ((v_printVersion nConsole) 0))) _u_ueffTok) else (if (dtb_u_u2474 = "seed") then ((Obj.magic ((v_withOpts o) ((((v_removedCommand nConsole) prog) "seed") "use pack --out OUT [DIR] or compile DIR OUT"))) _u_ueffTok) else (if (dtb_u_u2474 = "help") then ((Obj.magic ((v_withOpts o) ((v_helpFor nConsole) prog))) _u_ueffTok) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2474) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u2474))) _u_ueffTok) else ((Obj.magic ((v_withOpts o) (((v_unknownCommand nConsole) prog) dtb_u_u2474))) _u_ueffTok))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 517 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCliFor = (fun (dtb_u_u2476 : string) (dtb_u_u2477 : string) (dtb_u_u2478 : string) (dtb_u_u2479 : string) (dtb_u_u2480 : string) (dtb_u_u2481 : string) (dtb_u_u2482 : string) (dtb_u_u2483 : string) (dtb_u_u2493 : string) (dtb_u_u2494 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2499 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2502 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u2479) "VUNA_RELEASE") dtb_u_u2499) in (let dtb_u_u2510 = ((B_dEffect_dTty.v_ttyIsTty_u_udirect dtb_u_u2483) dtb_u_u2499) in (let dtb_u_u2511 = (v_stripDiagFormat dtb_u_u2494) in (let dtb_u_u2512 = (v_stripLang (B_dData_dPair.v_firstOf dtb_u_u2511)) in (let dtb_u_u2513 = (v_stripMaxErrors (B_dData_dPair.v_firstOf dtb_u_u2512)) in (let dtb_u_u2514 = (v_stripDenyWarnings (B_dData_dPair.v_firstOf dtb_u_u2513)) in (let dtb_u_u2515 = (v_stripContinueOnError dtb_u_u2514) in (let dtb_u_u2516 = (B_dData_dPair.v_secondOf dtb_u_u2512) in (let dtb_u_u2517 = (match (B_dData_dPair.v_secondOf dtb_u_u2511) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2527) -> dtb_u_u2527
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u2516 = "en") then (if dtb_u_u2510 then "human" else "short") else "human")
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u2518 = { f_CliOpts_optDiagFormat = dtb_u_u2517; f_CliOpts_optDiagLang = dtb_u_u2516; f_CliOpts_optLangExplicit = (v_hasLangFlag dtb_u_u2494); f_CliOpts_optDenyWarnings = (v_hasDenyWarnings dtb_u_u2494); f_CliOpts_optShowWarnings = (if (v_hasDenyWarnings dtb_u_u2494) then true else (v_hasShowWarnings dtb_u_u2494)); f_CliOpts_optFormatExplicit = (v_hasFormatFlag dtb_u_u2494); f_CliOpts_optWarningsExplicit = (if (v_hasDenyWarnings dtb_u_u2494) then true else (v_hasShowWarnings dtb_u_u2494)); f_CliOpts_optDenyExplicit = (v_hasDenyWarnings dtb_u_u2494); f_CliOpts_optMaxErrors = (B_dData_dPair.v_secondOf dtb_u_u2513); f_CliOpts_optContinueOnError = (B_dData_dPair.v_secondOf dtb_u_u2515); f_CliOpts_optSarifItems = B_dData_dList.C_List_Nil; f_CliOpts_optRelease = (dtb_u_u2502 = "1"); f_CliOpts_optShowCascade = (v_hasShowCascade dtb_u_u2494); f_CliOpts_optWithSources = (v_hasWithSources dtb_u_u2494); f_CliOpts_optFailFast = (v_hasFailFast dtb_u_u2494); f_CliOpts_optTarget = "ocaml"; f_CliOpts_optWasmOpt = 3; f_CliOpts_optExplain = false; f_CliOpts_optFix = false } in (if (v_anyHelp (B_dData_dPair.v_firstOf dtb_u_u2515)) then ((Obj.magic ((v_helpFor dtb_u_u2477) dtb_u_u2493)) dtb_u_u2499) else (let dtb_u_u2526 = ((((((((((((v_runCompilerCliFor1_u_udirect dtb_u_u2476) dtb_u_u2477) dtb_u_u2478) dtb_u_u2479) dtb_u_u2480) dtb_u_u2481) dtb_u_u2482) dtb_u_u2483) dtb_u_u2493) (v_stripFailFast (v_stripWithSources (v_stripShowCascade (B_dData_dPair.v_firstOf dtb_u_u2515))))) dtb_u_u2518) dtb_u_u2499) in ((Obj.magic (((((v_flushSarif dtb_u_u2476) dtb_u_u2477) dtb_u_u2479) (B_dData_dPair.v_firstOf dtb_u_u2526)) (B_dData_dPair.v_secondOf dtb_u_u2526))) dtb_u_u2499)))))))))))))))))

# 517 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCliFor_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (nTty : string) (prog : string) (args : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2502 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_RELEASE") _u_ueffTok) in (let dtb_u_u2510 = ((B_dEffect_dTty.v_ttyIsTty_u_udirect nTty) _u_ueffTok) in (let dtb_u_u2511 = (v_stripDiagFormat args) in (let dtb_u_u2512 = (v_stripLang (B_dData_dPair.v_firstOf dtb_u_u2511)) in (let dtb_u_u2513 = (v_stripMaxErrors (B_dData_dPair.v_firstOf dtb_u_u2512)) in (let dtb_u_u2514 = (v_stripDenyWarnings (B_dData_dPair.v_firstOf dtb_u_u2513)) in (let dtb_u_u2515 = (v_stripContinueOnError dtb_u_u2514) in (let dtb_u_u2516 = (B_dData_dPair.v_secondOf dtb_u_u2512) in (let dtb_u_u2517 = (match (B_dData_dPair.v_secondOf dtb_u_u2511) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2527) -> dtb_u_u2527
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u2516 = "en") then (if dtb_u_u2510 then "human" else "short") else "human")
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u2518 = { f_CliOpts_optDiagFormat = dtb_u_u2517; f_CliOpts_optDiagLang = dtb_u_u2516; f_CliOpts_optLangExplicit = (v_hasLangFlag args); f_CliOpts_optDenyWarnings = (v_hasDenyWarnings args); f_CliOpts_optShowWarnings = (if (v_hasDenyWarnings args) then true else (v_hasShowWarnings args)); f_CliOpts_optFormatExplicit = (v_hasFormatFlag args); f_CliOpts_optWarningsExplicit = (if (v_hasDenyWarnings args) then true else (v_hasShowWarnings args)); f_CliOpts_optDenyExplicit = (v_hasDenyWarnings args); f_CliOpts_optMaxErrors = (B_dData_dPair.v_secondOf dtb_u_u2513); f_CliOpts_optContinueOnError = (B_dData_dPair.v_secondOf dtb_u_u2515); f_CliOpts_optSarifItems = B_dData_dList.C_List_Nil; f_CliOpts_optRelease = (dtb_u_u2502 = "1"); f_CliOpts_optShowCascade = (v_hasShowCascade args); f_CliOpts_optWithSources = (v_hasWithSources args); f_CliOpts_optFailFast = (v_hasFailFast args); f_CliOpts_optTarget = "ocaml"; f_CliOpts_optWasmOpt = 3; f_CliOpts_optExplain = false; f_CliOpts_optFix = false } in (if (v_anyHelp (B_dData_dPair.v_firstOf dtb_u_u2515)) then ((Obj.magic ((v_helpFor nConsole) prog)) _u_ueffTok) else (let dtb_u_u2526 = ((((((((((((v_runCompilerCliFor1_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) nTty) prog) (v_stripFailFast (v_stripWithSources (v_stripShowCascade (B_dData_dPair.v_firstOf dtb_u_u2515))))) dtb_u_u2518) _u_ueffTok) in ((Obj.magic (((((v_flushSarif nFs) nConsole) nEnv) (B_dData_dPair.v_firstOf dtb_u_u2526)) (B_dData_dPair.v_secondOf dtb_u_u2526))) _u_ueffTok))))))))))))))

# 69 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCli = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (nTty : string) (args : string B_dData_dList.t_List) -> ((((((((((v_runCompilerCliFor nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) nTty) "vuna") args))

# 69 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCli_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (nTty : string) (args : string B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((((((((((v_runCompilerCliFor nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) nTty) "vuna") args)) _u_ueffTok))

# 73 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optDiagFormat = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__454; f_CliOpts_optDiagLang = dtb__455; f_CliOpts_optLangExplicit = dtb__456; f_CliOpts_optDenyWarnings = dtb__457; f_CliOpts_optShowWarnings = dtb__458; f_CliOpts_optFormatExplicit = dtb__459; f_CliOpts_optWarningsExplicit = dtb__460; f_CliOpts_optDenyExplicit = dtb__461; f_CliOpts_optMaxErrors = dtb__462; f_CliOpts_optContinueOnError = dtb__463; f_CliOpts_optSarifItems = dtb__464; f_CliOpts_optRelease = dtb__465; f_CliOpts_optShowCascade = dtb__466; f_CliOpts_optWithSources = dtb__467; f_CliOpts_optFailFast = dtb__468; f_CliOpts_optTarget = dtb__469; f_CliOpts_optWasmOpt = dtb__470; f_CliOpts_optExplain = dtb__471; f_CliOpts_optFix = dtb__472 } -> dtb__454
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optDiagLang = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__473; f_CliOpts_optDiagLang = dtb__474; f_CliOpts_optLangExplicit = dtb__475; f_CliOpts_optDenyWarnings = dtb__476; f_CliOpts_optShowWarnings = dtb__477; f_CliOpts_optFormatExplicit = dtb__478; f_CliOpts_optWarningsExplicit = dtb__479; f_CliOpts_optDenyExplicit = dtb__480; f_CliOpts_optMaxErrors = dtb__481; f_CliOpts_optContinueOnError = dtb__482; f_CliOpts_optSarifItems = dtb__483; f_CliOpts_optRelease = dtb__484; f_CliOpts_optShowCascade = dtb__485; f_CliOpts_optWithSources = dtb__486; f_CliOpts_optFailFast = dtb__487; f_CliOpts_optTarget = dtb__488; f_CliOpts_optWasmOpt = dtb__489; f_CliOpts_optExplain = dtb__490; f_CliOpts_optFix = dtb__491 } -> dtb__474
  | _ -> failwith "DT: impossible branch"
))

# 75 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optLangExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__492; f_CliOpts_optDiagLang = dtb__493; f_CliOpts_optLangExplicit = dtb__494; f_CliOpts_optDenyWarnings = dtb__495; f_CliOpts_optShowWarnings = dtb__496; f_CliOpts_optFormatExplicit = dtb__497; f_CliOpts_optWarningsExplicit = dtb__498; f_CliOpts_optDenyExplicit = dtb__499; f_CliOpts_optMaxErrors = dtb__500; f_CliOpts_optContinueOnError = dtb__501; f_CliOpts_optSarifItems = dtb__502; f_CliOpts_optRelease = dtb__503; f_CliOpts_optShowCascade = dtb__504; f_CliOpts_optWithSources = dtb__505; f_CliOpts_optFailFast = dtb__506; f_CliOpts_optTarget = dtb__507; f_CliOpts_optWasmOpt = dtb__508; f_CliOpts_optExplain = dtb__509; f_CliOpts_optFix = dtb__510 } -> dtb__494
  | _ -> failwith "DT: impossible branch"
))

# 76 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optDenyWarnings = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__511; f_CliOpts_optDiagLang = dtb__512; f_CliOpts_optLangExplicit = dtb__513; f_CliOpts_optDenyWarnings = dtb__514; f_CliOpts_optShowWarnings = dtb__515; f_CliOpts_optFormatExplicit = dtb__516; f_CliOpts_optWarningsExplicit = dtb__517; f_CliOpts_optDenyExplicit = dtb__518; f_CliOpts_optMaxErrors = dtb__519; f_CliOpts_optContinueOnError = dtb__520; f_CliOpts_optSarifItems = dtb__521; f_CliOpts_optRelease = dtb__522; f_CliOpts_optShowCascade = dtb__523; f_CliOpts_optWithSources = dtb__524; f_CliOpts_optFailFast = dtb__525; f_CliOpts_optTarget = dtb__526; f_CliOpts_optWasmOpt = dtb__527; f_CliOpts_optExplain = dtb__528; f_CliOpts_optFix = dtb__529 } -> dtb__514
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optShowWarnings = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__530; f_CliOpts_optDiagLang = dtb__531; f_CliOpts_optLangExplicit = dtb__532; f_CliOpts_optDenyWarnings = dtb__533; f_CliOpts_optShowWarnings = dtb__534; f_CliOpts_optFormatExplicit = dtb__535; f_CliOpts_optWarningsExplicit = dtb__536; f_CliOpts_optDenyExplicit = dtb__537; f_CliOpts_optMaxErrors = dtb__538; f_CliOpts_optContinueOnError = dtb__539; f_CliOpts_optSarifItems = dtb__540; f_CliOpts_optRelease = dtb__541; f_CliOpts_optShowCascade = dtb__542; f_CliOpts_optWithSources = dtb__543; f_CliOpts_optFailFast = dtb__544; f_CliOpts_optTarget = dtb__545; f_CliOpts_optWasmOpt = dtb__546; f_CliOpts_optExplain = dtb__547; f_CliOpts_optFix = dtb__548 } -> dtb__534
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optFormatExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__549; f_CliOpts_optDiagLang = dtb__550; f_CliOpts_optLangExplicit = dtb__551; f_CliOpts_optDenyWarnings = dtb__552; f_CliOpts_optShowWarnings = dtb__553; f_CliOpts_optFormatExplicit = dtb__554; f_CliOpts_optWarningsExplicit = dtb__555; f_CliOpts_optDenyExplicit = dtb__556; f_CliOpts_optMaxErrors = dtb__557; f_CliOpts_optContinueOnError = dtb__558; f_CliOpts_optSarifItems = dtb__559; f_CliOpts_optRelease = dtb__560; f_CliOpts_optShowCascade = dtb__561; f_CliOpts_optWithSources = dtb__562; f_CliOpts_optFailFast = dtb__563; f_CliOpts_optTarget = dtb__564; f_CliOpts_optWasmOpt = dtb__565; f_CliOpts_optExplain = dtb__566; f_CliOpts_optFix = dtb__567 } -> dtb__554
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optWarningsExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__568; f_CliOpts_optDiagLang = dtb__569; f_CliOpts_optLangExplicit = dtb__570; f_CliOpts_optDenyWarnings = dtb__571; f_CliOpts_optShowWarnings = dtb__572; f_CliOpts_optFormatExplicit = dtb__573; f_CliOpts_optWarningsExplicit = dtb__574; f_CliOpts_optDenyExplicit = dtb__575; f_CliOpts_optMaxErrors = dtb__576; f_CliOpts_optContinueOnError = dtb__577; f_CliOpts_optSarifItems = dtb__578; f_CliOpts_optRelease = dtb__579; f_CliOpts_optShowCascade = dtb__580; f_CliOpts_optWithSources = dtb__581; f_CliOpts_optFailFast = dtb__582; f_CliOpts_optTarget = dtb__583; f_CliOpts_optWasmOpt = dtb__584; f_CliOpts_optExplain = dtb__585; f_CliOpts_optFix = dtb__586 } -> dtb__574
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optDenyExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__587; f_CliOpts_optDiagLang = dtb__588; f_CliOpts_optLangExplicit = dtb__589; f_CliOpts_optDenyWarnings = dtb__590; f_CliOpts_optShowWarnings = dtb__591; f_CliOpts_optFormatExplicit = dtb__592; f_CliOpts_optWarningsExplicit = dtb__593; f_CliOpts_optDenyExplicit = dtb__594; f_CliOpts_optMaxErrors = dtb__595; f_CliOpts_optContinueOnError = dtb__596; f_CliOpts_optSarifItems = dtb__597; f_CliOpts_optRelease = dtb__598; f_CliOpts_optShowCascade = dtb__599; f_CliOpts_optWithSources = dtb__600; f_CliOpts_optFailFast = dtb__601; f_CliOpts_optTarget = dtb__602; f_CliOpts_optWasmOpt = dtb__603; f_CliOpts_optExplain = dtb__604; f_CliOpts_optFix = dtb__605 } -> dtb__594
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optMaxErrors = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__606; f_CliOpts_optDiagLang = dtb__607; f_CliOpts_optLangExplicit = dtb__608; f_CliOpts_optDenyWarnings = dtb__609; f_CliOpts_optShowWarnings = dtb__610; f_CliOpts_optFormatExplicit = dtb__611; f_CliOpts_optWarningsExplicit = dtb__612; f_CliOpts_optDenyExplicit = dtb__613; f_CliOpts_optMaxErrors = dtb__614; f_CliOpts_optContinueOnError = dtb__615; f_CliOpts_optSarifItems = dtb__616; f_CliOpts_optRelease = dtb__617; f_CliOpts_optShowCascade = dtb__618; f_CliOpts_optWithSources = dtb__619; f_CliOpts_optFailFast = dtb__620; f_CliOpts_optTarget = dtb__621; f_CliOpts_optWasmOpt = dtb__622; f_CliOpts_optExplain = dtb__623; f_CliOpts_optFix = dtb__624 } -> dtb__614
  | _ -> failwith "DT: impossible branch"
))

# 82 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optContinueOnError = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__625; f_CliOpts_optDiagLang = dtb__626; f_CliOpts_optLangExplicit = dtb__627; f_CliOpts_optDenyWarnings = dtb__628; f_CliOpts_optShowWarnings = dtb__629; f_CliOpts_optFormatExplicit = dtb__630; f_CliOpts_optWarningsExplicit = dtb__631; f_CliOpts_optDenyExplicit = dtb__632; f_CliOpts_optMaxErrors = dtb__633; f_CliOpts_optContinueOnError = dtb__634; f_CliOpts_optSarifItems = dtb__635; f_CliOpts_optRelease = dtb__636; f_CliOpts_optShowCascade = dtb__637; f_CliOpts_optWithSources = dtb__638; f_CliOpts_optFailFast = dtb__639; f_CliOpts_optTarget = dtb__640; f_CliOpts_optWasmOpt = dtb__641; f_CliOpts_optExplain = dtb__642; f_CliOpts_optFix = dtb__643 } -> dtb__634
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optSarifItems = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__644; f_CliOpts_optDiagLang = dtb__645; f_CliOpts_optLangExplicit = dtb__646; f_CliOpts_optDenyWarnings = dtb__647; f_CliOpts_optShowWarnings = dtb__648; f_CliOpts_optFormatExplicit = dtb__649; f_CliOpts_optWarningsExplicit = dtb__650; f_CliOpts_optDenyExplicit = dtb__651; f_CliOpts_optMaxErrors = dtb__652; f_CliOpts_optContinueOnError = dtb__653; f_CliOpts_optSarifItems = dtb__654; f_CliOpts_optRelease = dtb__655; f_CliOpts_optShowCascade = dtb__656; f_CliOpts_optWithSources = dtb__657; f_CliOpts_optFailFast = dtb__658; f_CliOpts_optTarget = dtb__659; f_CliOpts_optWasmOpt = dtb__660; f_CliOpts_optExplain = dtb__661; f_CliOpts_optFix = dtb__662 } -> dtb__654
  | _ -> failwith "DT: impossible branch"
))

# 84 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optRelease = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__663; f_CliOpts_optDiagLang = dtb__664; f_CliOpts_optLangExplicit = dtb__665; f_CliOpts_optDenyWarnings = dtb__666; f_CliOpts_optShowWarnings = dtb__667; f_CliOpts_optFormatExplicit = dtb__668; f_CliOpts_optWarningsExplicit = dtb__669; f_CliOpts_optDenyExplicit = dtb__670; f_CliOpts_optMaxErrors = dtb__671; f_CliOpts_optContinueOnError = dtb__672; f_CliOpts_optSarifItems = dtb__673; f_CliOpts_optRelease = dtb__674; f_CliOpts_optShowCascade = dtb__675; f_CliOpts_optWithSources = dtb__676; f_CliOpts_optFailFast = dtb__677; f_CliOpts_optTarget = dtb__678; f_CliOpts_optWasmOpt = dtb__679; f_CliOpts_optExplain = dtb__680; f_CliOpts_optFix = dtb__681 } -> dtb__674
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optShowCascade = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__682; f_CliOpts_optDiagLang = dtb__683; f_CliOpts_optLangExplicit = dtb__684; f_CliOpts_optDenyWarnings = dtb__685; f_CliOpts_optShowWarnings = dtb__686; f_CliOpts_optFormatExplicit = dtb__687; f_CliOpts_optWarningsExplicit = dtb__688; f_CliOpts_optDenyExplicit = dtb__689; f_CliOpts_optMaxErrors = dtb__690; f_CliOpts_optContinueOnError = dtb__691; f_CliOpts_optSarifItems = dtb__692; f_CliOpts_optRelease = dtb__693; f_CliOpts_optShowCascade = dtb__694; f_CliOpts_optWithSources = dtb__695; f_CliOpts_optFailFast = dtb__696; f_CliOpts_optTarget = dtb__697; f_CliOpts_optWasmOpt = dtb__698; f_CliOpts_optExplain = dtb__699; f_CliOpts_optFix = dtb__700 } -> dtb__694
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optWithSources = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__701; f_CliOpts_optDiagLang = dtb__702; f_CliOpts_optLangExplicit = dtb__703; f_CliOpts_optDenyWarnings = dtb__704; f_CliOpts_optShowWarnings = dtb__705; f_CliOpts_optFormatExplicit = dtb__706; f_CliOpts_optWarningsExplicit = dtb__707; f_CliOpts_optDenyExplicit = dtb__708; f_CliOpts_optMaxErrors = dtb__709; f_CliOpts_optContinueOnError = dtb__710; f_CliOpts_optSarifItems = dtb__711; f_CliOpts_optRelease = dtb__712; f_CliOpts_optShowCascade = dtb__713; f_CliOpts_optWithSources = dtb__714; f_CliOpts_optFailFast = dtb__715; f_CliOpts_optTarget = dtb__716; f_CliOpts_optWasmOpt = dtb__717; f_CliOpts_optExplain = dtb__718; f_CliOpts_optFix = dtb__719 } -> dtb__714
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optFailFast = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__720; f_CliOpts_optDiagLang = dtb__721; f_CliOpts_optLangExplicit = dtb__722; f_CliOpts_optDenyWarnings = dtb__723; f_CliOpts_optShowWarnings = dtb__724; f_CliOpts_optFormatExplicit = dtb__725; f_CliOpts_optWarningsExplicit = dtb__726; f_CliOpts_optDenyExplicit = dtb__727; f_CliOpts_optMaxErrors = dtb__728; f_CliOpts_optContinueOnError = dtb__729; f_CliOpts_optSarifItems = dtb__730; f_CliOpts_optRelease = dtb__731; f_CliOpts_optShowCascade = dtb__732; f_CliOpts_optWithSources = dtb__733; f_CliOpts_optFailFast = dtb__734; f_CliOpts_optTarget = dtb__735; f_CliOpts_optWasmOpt = dtb__736; f_CliOpts_optExplain = dtb__737; f_CliOpts_optFix = dtb__738 } -> dtb__734
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optTarget = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__739; f_CliOpts_optDiagLang = dtb__740; f_CliOpts_optLangExplicit = dtb__741; f_CliOpts_optDenyWarnings = dtb__742; f_CliOpts_optShowWarnings = dtb__743; f_CliOpts_optFormatExplicit = dtb__744; f_CliOpts_optWarningsExplicit = dtb__745; f_CliOpts_optDenyExplicit = dtb__746; f_CliOpts_optMaxErrors = dtb__747; f_CliOpts_optContinueOnError = dtb__748; f_CliOpts_optSarifItems = dtb__749; f_CliOpts_optRelease = dtb__750; f_CliOpts_optShowCascade = dtb__751; f_CliOpts_optWithSources = dtb__752; f_CliOpts_optFailFast = dtb__753; f_CliOpts_optTarget = dtb__754; f_CliOpts_optWasmOpt = dtb__755; f_CliOpts_optExplain = dtb__756; f_CliOpts_optFix = dtb__757 } -> dtb__754
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optWasmOpt = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__758; f_CliOpts_optDiagLang = dtb__759; f_CliOpts_optLangExplicit = dtb__760; f_CliOpts_optDenyWarnings = dtb__761; f_CliOpts_optShowWarnings = dtb__762; f_CliOpts_optFormatExplicit = dtb__763; f_CliOpts_optWarningsExplicit = dtb__764; f_CliOpts_optDenyExplicit = dtb__765; f_CliOpts_optMaxErrors = dtb__766; f_CliOpts_optContinueOnError = dtb__767; f_CliOpts_optSarifItems = dtb__768; f_CliOpts_optRelease = dtb__769; f_CliOpts_optShowCascade = dtb__770; f_CliOpts_optWithSources = dtb__771; f_CliOpts_optFailFast = dtb__772; f_CliOpts_optTarget = dtb__773; f_CliOpts_optWasmOpt = dtb__774; f_CliOpts_optExplain = dtb__775; f_CliOpts_optFix = dtb__776 } -> dtb__774
  | _ -> failwith "DT: impossible branch"
))

# 90 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optExplain = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__777; f_CliOpts_optDiagLang = dtb__778; f_CliOpts_optLangExplicit = dtb__779; f_CliOpts_optDenyWarnings = dtb__780; f_CliOpts_optShowWarnings = dtb__781; f_CliOpts_optFormatExplicit = dtb__782; f_CliOpts_optWarningsExplicit = dtb__783; f_CliOpts_optDenyExplicit = dtb__784; f_CliOpts_optMaxErrors = dtb__785; f_CliOpts_optContinueOnError = dtb__786; f_CliOpts_optSarifItems = dtb__787; f_CliOpts_optRelease = dtb__788; f_CliOpts_optShowCascade = dtb__789; f_CliOpts_optWithSources = dtb__790; f_CliOpts_optFailFast = dtb__791; f_CliOpts_optTarget = dtb__792; f_CliOpts_optWasmOpt = dtb__793; f_CliOpts_optExplain = dtb__794; f_CliOpts_optFix = dtb__795 } -> dtb__794
  | _ -> failwith "DT: impossible branch"
))

# 92 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optFix = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__796; f_CliOpts_optDiagLang = dtb__797; f_CliOpts_optLangExplicit = dtb__798; f_CliOpts_optDenyWarnings = dtb__799; f_CliOpts_optShowWarnings = dtb__800; f_CliOpts_optFormatExplicit = dtb__801; f_CliOpts_optWarningsExplicit = dtb__802; f_CliOpts_optDenyExplicit = dtb__803; f_CliOpts_optMaxErrors = dtb__804; f_CliOpts_optContinueOnError = dtb__805; f_CliOpts_optSarifItems = dtb__806; f_CliOpts_optRelease = dtb__807; f_CliOpts_optShowCascade = dtb__808; f_CliOpts_optWithSources = dtb__809; f_CliOpts_optFailFast = dtb__810; f_CliOpts_optTarget = dtb__811; f_CliOpts_optWasmOpt = dtb__812; f_CliOpts_optExplain = dtb__813; f_CliOpts_optFix = dtb__814 } -> dtb__814
  | _ -> failwith "DT: impossible branch"
))

# 1133 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_reStart = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__815; f_RangeEdit_reEnd = dtb__816; f_RangeEdit_reText = dtb__817 } -> dtb__815
  | _ -> failwith "DT: impossible branch"
))

# 1134 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_reEnd = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__818; f_RangeEdit_reEnd = dtb__819; f_RangeEdit_reText = dtb__820 } -> dtb__819
  | _ -> failwith "DT: impossible branch"
))

# 1135 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_reText = (fun (p : t_RangeEdit) -> (match p with
  | { f_RangeEdit_reStart = dtb__821; f_RangeEdit_reEnd = dtb__822; f_RangeEdit_reText = dtb__823 } -> dtb__823
  | _ -> failwith "DT: impossible branch"
))

# 1248 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_pfPath = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__824; f_PreparedFix_pfText = dtb__825; f_PreparedFix_pfCount = dtb__826 } -> dtb__824
  | _ -> failwith "DT: impossible branch"
))

# 1249 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_pfText = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__827; f_PreparedFix_pfText = dtb__828; f_PreparedFix_pfCount = dtb__829 } -> dtb__828
  | _ -> failwith "DT: impossible branch"
))

# 1250 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_pfCount = (fun (p : t_PreparedFix) -> (match p with
  | { f_PreparedFix_pfPath = dtb__830; f_PreparedFix_pfText = dtb__831; f_PreparedFix_pfCount = dtb__832 } -> dtb__832
  | _ -> failwith "DT: impossible branch"
))

# 1613 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_bbTarget = (fun (p : t_BackendBuild) -> (match p with
  | { f_BackendBuild_bbTarget = dtb__833; f_BackendBuild_bbNoCompile = dtb__834; f_BackendBuild_bbMultiOut = dtb__835; f_BackendBuild_bbOutM = dtb__836; f_BackendBuild_bbPkg = dtb__837; f_BackendBuild_bbOpts = dtb__838 } -> dtb__833
  | _ -> failwith "DT: impossible branch"
))

# 1614 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_bbNoCompile = (fun (p : t_BackendBuild) -> (match p with
  | { f_BackendBuild_bbTarget = dtb__839; f_BackendBuild_bbNoCompile = dtb__840; f_BackendBuild_bbMultiOut = dtb__841; f_BackendBuild_bbOutM = dtb__842; f_BackendBuild_bbPkg = dtb__843; f_BackendBuild_bbOpts = dtb__844 } -> dtb__840
  | _ -> failwith "DT: impossible branch"
))

# 1615 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_bbMultiOut = (fun (p : t_BackendBuild) -> (match p with
  | { f_BackendBuild_bbTarget = dtb__845; f_BackendBuild_bbNoCompile = dtb__846; f_BackendBuild_bbMultiOut = dtb__847; f_BackendBuild_bbOutM = dtb__848; f_BackendBuild_bbPkg = dtb__849; f_BackendBuild_bbOpts = dtb__850 } -> dtb__847
  | _ -> failwith "DT: impossible branch"
))

# 1616 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_bbOutM = (fun (p : t_BackendBuild) -> (match p with
  | { f_BackendBuild_bbTarget = dtb__851; f_BackendBuild_bbNoCompile = dtb__852; f_BackendBuild_bbMultiOut = dtb__853; f_BackendBuild_bbOutM = dtb__854; f_BackendBuild_bbPkg = dtb__855; f_BackendBuild_bbOpts = dtb__856 } -> dtb__854
  | _ -> failwith "DT: impossible branch"
))

# 1617 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_bbPkg = (fun (p : t_BackendBuild) -> (match p with
  | { f_BackendBuild_bbTarget = dtb__857; f_BackendBuild_bbNoCompile = dtb__858; f_BackendBuild_bbMultiOut = dtb__859; f_BackendBuild_bbOutM = dtb__860; f_BackendBuild_bbPkg = dtb__861; f_BackendBuild_bbOpts = dtb__862 } -> dtb__861
  | _ -> failwith "DT: impossible branch"
))

# 1618 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_bbOpts = (fun (p : t_BackendBuild) -> (match p with
  | { f_BackendBuild_bbTarget = dtb__863; f_BackendBuild_bbNoCompile = dtb__864; f_BackendBuild_bbMultiOut = dtb__865; f_BackendBuild_bbOutM = dtb__866; f_BackendBuild_bbPkg = dtb__867; f_BackendBuild_bbOpts = dtb__868 } -> dtb__868
  | _ -> failwith "DT: impossible branch"
))
