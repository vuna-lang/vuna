open Vuna_runtime
type t_CliOpts = { f_CliOpts_optDiagFormat : string; f_CliOpts_optDiagLang : string; f_CliOpts_optLangExplicit : bool; f_CliOpts_optDenyWarnings : bool; f_CliOpts_optShowWarnings : bool; f_CliOpts_optFormatExplicit : bool; f_CliOpts_optWarningsExplicit : bool; f_CliOpts_optDenyExplicit : bool; f_CliOpts_optMaxErrors : int; f_CliOpts_optContinueOnError : bool; f_CliOpts_optSarifItems : Base_dDiag.t_Diagnostic B_dData_dList.t_List; f_CliOpts_optRelease : bool; f_CliOpts_optShowCascade : bool; f_CliOpts_optWithSources : bool; f_CliOpts_optFailFast : bool; f_CliOpts_optTarget : string; f_CliOpts_optWasmOpt : int; f_CliOpts_optExplain : bool }

# 44 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compilerUsageLines = (fun (prog : string) -> (String.concat "" ["  "; prog; " compile [--no-print] [--release] [--target ocaml|wasm|native] (<entry.vuna> | <package-dir>) <out-dir>\n  "; prog; " check [--release] [--continue-on-error] (<file.vuna> | <package-dir>)\n  <file.vuna>            \229\184\166 module \229\164\180\230\151\182\230\140\137\229\186\147\230\168\161\229\157\151\230\163\128\230\159\165\239\188\136\229\140\133\228\184\138\228\184\139\230\150\135\239\188\137\239\188\140\229\144\166\229\136\153\230\140\137\229\133\165\229\143\163\230\150\135\228\187\182\n  "; prog; " build [--release] [--no-compile] [--out DIR] [--package NAME] [--target ocaml|wasm|native] [--wasm-opt N] [DIR]\n  --no-print             \231\188\150\232\175\145\231\148\159\230\136\144\231\154\132\231\168\139\229\186\143\228\184\141\230\137\147\229\141\176 main \231\187\147\230\158\156\239\188\136\233\187\152\232\174\164\230\137\147\229\141\176\239\188\137\n  --release              \229\143\145\229\184\131\230\158\132\229\187\186\239\188\154\230\139\146\231\187\157 assert / todo \231\173\137\232\176\131\232\175\149\228\184\147\231\148\168\230\158\132\233\128\160\n  --wasm-opt N           wasm \228\186\167\231\137\169\231\154\132 binaryen \228\188\152\229\140\150\231\186\167\229\136\171\239\188\1360\226\128\1473\239\188\140\233\187\152\232\174\164 3\239\188\1550 = \228\184\141\228\188\152\229\140\150\239\188\137\n  --continue-on-error    \229\164\154\233\148\153\232\175\175\239\188\154\233\128\144\228\184\170\229\174\154\228\185\137\230\148\182\233\155\134\239\188\136\229\164\177\232\180\165\229\174\154\228\185\137\229\155\158\230\187\154\229\144\142\232\183\179\232\191\135\239\188\155\228\187\133\229\133\165\229\143\163\230\150\135\228\187\182\230\136\150\229\186\147\229\140\133\239\188\137\n  "; prog; " version, --version  \230\152\190\231\164\186\231\137\136\230\156\172\n  "; prog; " help, -h\n"]))

# 57 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compilerUsage = (fun (prog : string) -> ("usage:\n" ^ (v_compilerUsageLines prog)))

# 61 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_mapEff = (fun dtb_u_u6 dtb_u_u7 -> (match dtb_u_u7 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u8, dtb_u_u9) -> (Obj.repr ((fun (dtb_u_u14 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u15 = Obj.obj ((dtb_u_u6 dtb_u_u8)) in (let dtb_u_u17 = (dtb_u_u15 dtb_u_u14) in (let dtb_u_u25 = (((v_mapEff_u_udirect dtb_u_u6) dtb_u_u9) dtb_u_u14) in (let dtb_u_u27 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u17, dtb_u_u25)) in dtb_u_u27)))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u30 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u31 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u30))))
  | _ -> failwith "DT: impossible branch"
))
# 61 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_mapEff_u_udirect = (fun mc0 mc1 _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u8, dtb_u_u9) -> (let dtb_u_u15 = Obj.obj ((mc0 dtb_u_u8)) in (let dtb_u_u17 = (dtb_u_u15 _u_ueffTok) in (let dtb_u_u25 = (((v_mapEff_u_udirect mc0) dtb_u_u9) _u_ueffTok) in (let dtb_u_u27 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u17, dtb_u_u25)) in dtb_u_u27))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u30 = B_dData_dList.C_List_Nil in dtb_u_u30)
  | _ -> failwith "DT: impossible branch"
))

# 94 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_defaultCliOpts = { f_CliOpts_optDiagFormat = "short"; f_CliOpts_optDiagLang = "en"; f_CliOpts_optLangExplicit = false; f_CliOpts_optDenyWarnings = false; f_CliOpts_optShowWarnings = false; f_CliOpts_optFormatExplicit = false; f_CliOpts_optWarningsExplicit = false; f_CliOpts_optDenyExplicit = false; f_CliOpts_optMaxErrors = 20; f_CliOpts_optContinueOnError = false; f_CliOpts_optSarifItems = B_dData_dList.C_List_Nil; f_CliOpts_optRelease = false; f_CliOpts_optShowCascade = false; f_CliOpts_optWithSources = false; f_CliOpts_optFailFast = false; f_CliOpts_optTarget = "ocaml"; f_CliOpts_optWasmOpt = 3; f_CliOpts_optExplain = false }

# 117 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markRelease = (fun (o : t_CliOpts) -> { o with f_CliOpts_optRelease = true })

# 121 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markExplain = (fun (o : t_CliOpts) -> { o with f_CliOpts_optExplain = true })

# 125 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markWasmOpt = (fun (n : int) (o : t_CliOpts) -> { o with f_CliOpts_optWasmOpt = n })

# 129 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markTarget = (fun (t : string) (o : t_CliOpts) -> { f_CliOpts_optDiagFormat = (o).f_CliOpts_optDiagFormat; f_CliOpts_optDiagLang = (o).f_CliOpts_optDiagLang; f_CliOpts_optLangExplicit = (o).f_CliOpts_optLangExplicit; f_CliOpts_optDenyWarnings = (o).f_CliOpts_optDenyWarnings; f_CliOpts_optShowWarnings = (o).f_CliOpts_optShowWarnings; f_CliOpts_optFormatExplicit = (o).f_CliOpts_optFormatExplicit; f_CliOpts_optWarningsExplicit = (o).f_CliOpts_optWarningsExplicit; f_CliOpts_optDenyExplicit = (o).f_CliOpts_optDenyExplicit; f_CliOpts_optMaxErrors = (o).f_CliOpts_optMaxErrors; f_CliOpts_optContinueOnError = (o).f_CliOpts_optContinueOnError; f_CliOpts_optSarifItems = (o).f_CliOpts_optSarifItems; f_CliOpts_optRelease = (o).f_CliOpts_optRelease; f_CliOpts_optShowCascade = (o).f_CliOpts_optShowCascade; f_CliOpts_optWithSources = (o).f_CliOpts_optWithSources; f_CliOpts_optFailFast = (o).f_CliOpts_optFailFast; f_CliOpts_optTarget = t; f_CliOpts_optWasmOpt = (o).f_CliOpts_optWasmOpt; f_CliOpts_optExplain = (o).f_CliOpts_optExplain })

# 153 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_markFormatExplicit = (fun (o : t_CliOpts) -> { f_CliOpts_optDiagFormat = (o).f_CliOpts_optDiagFormat; f_CliOpts_optDiagLang = (o).f_CliOpts_optDiagLang; f_CliOpts_optLangExplicit = (o).f_CliOpts_optLangExplicit; f_CliOpts_optDenyWarnings = (o).f_CliOpts_optDenyWarnings; f_CliOpts_optShowWarnings = (o).f_CliOpts_optShowWarnings; f_CliOpts_optFormatExplicit = true; f_CliOpts_optWarningsExplicit = (o).f_CliOpts_optWarningsExplicit; f_CliOpts_optDenyExplicit = (o).f_CliOpts_optDenyExplicit; f_CliOpts_optMaxErrors = (o).f_CliOpts_optMaxErrors; f_CliOpts_optContinueOnError = (o).f_CliOpts_optContinueOnError; f_CliOpts_optSarifItems = (o).f_CliOpts_optSarifItems; f_CliOpts_optRelease = (o).f_CliOpts_optRelease; f_CliOpts_optShowCascade = (o).f_CliOpts_optShowCascade; f_CliOpts_optWithSources = (o).f_CliOpts_optWithSources; f_CliOpts_optFailFast = (o).f_CliOpts_optFailFast; f_CliOpts_optTarget = (o).f_CliOpts_optTarget; f_CliOpts_optWasmOpt = (o).f_CliOpts_optWasmOpt; f_CliOpts_optExplain = (o).f_CliOpts_optExplain })

# 176 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_withOpts = (fun (dtb_u_u40 : t_CliOpts) (dtb_u_u41 : int B_dEffect_dCore.t_Eff) -> (Obj.repr ((fun (dtb_u_u46 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u47 = Obj.obj (dtb_u_u41) in (let dtb_u_u49 = (dtb_u_u47 dtb_u_u46) in (let dtb_u_u51 = { B_dData_dPair.f_Pair_first = dtb_u_u49; B_dData_dPair.f_Pair_second = dtb_u_u40 } in dtb_u_u51)))))))

# 176 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_withOpts_u_udirect = (fun (o : t_CliOpts) (m : int B_dEffect_dCore.t_Eff) _u_ueffTok -> (let dtb_u_u47 = Obj.obj (m) in (let dtb_u_u49 = (dtb_u_u47 _u_ueffTok) in (let dtb_u_u51 = { B_dData_dPair.f_Pair_first = dtb_u_u49; B_dData_dPair.f_Pair_second = o } in dtb_u_u51))))

# 182 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_diagExitFor = (fun (d : Base_dDiag.t_Diagnostic) -> (if (d).Base_dDiag.f_Diagnostic_diagInternal then 70 else (match (d).Base_dDiag.f_Diagnostic_diagSeverity with
  | Base_dDiag.C_Severity_SevError -> 1
  | _ -> 0
)))

# 218 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_applyManifestOpts = (fun (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dMaybe.t_Maybe) (mc1 : t_CliOpts) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__8) -> (let man = (dtb__8).Frontend_dPackages_dPkg.f_Package_packageManifest in (let fmt0 = (match (man).Frontend_dManifest.f_Manifest_manifestDiagFormat with
  | B_dData_dMaybe.C_Maybe_Just (dtb__13) -> dtb__13
  | B_dData_dMaybe.C_Maybe_Nothing -> (mc1).f_CliOpts_optDiagFormat
  | _ -> failwith "DT: impossible branch"
) in (let lang = (if (mc1).f_CliOpts_optLangExplicit then (mc1).f_CliOpts_optDiagLang else (match (man).Frontend_dManifest.f_Manifest_manifestDiagLang with
  | B_dData_dMaybe.C_Maybe_Just (dtb__12) -> dtb__12
  | B_dData_dMaybe.C_Maybe_Nothing -> (mc1).f_CliOpts_optDiagLang
  | _ -> failwith "DT: impossible branch"
)) in (let fmt = (if (mc1).f_CliOpts_optFormatExplicit then (mc1).f_CliOpts_optDiagFormat else (if (lang = "en") then fmt0 else (if (((B_dTrait_dEq.v__x61__x61_ (B_dData_dMaybe.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua B_dData_dString.v_Eq_u018fc178ff3df1b4_uString)) (man).Frontend_dManifest.f_Manifest_manifestDiagFormat) B_dData_dMaybe.C_Maybe_Nothing) then "human" else fmt0))) in (let showW = (if (mc1).f_CliOpts_optWarningsExplicit then (mc1).f_CliOpts_optShowWarnings else (match (man).Frontend_dManifest.f_Manifest_manifestDiagWarnings with
  | B_dData_dMaybe.C_Maybe_Just (dtb__11) -> dtb__11
  | B_dData_dMaybe.C_Maybe_Nothing -> (mc1).f_CliOpts_optShowWarnings
  | _ -> failwith "DT: impossible branch"
)) in (let deny = (if (mc1).f_CliOpts_optDenyExplicit then (mc1).f_CliOpts_optDenyWarnings else (match (man).Frontend_dManifest.f_Manifest_manifestDiagDenyWarnings with
  | B_dData_dMaybe.C_Maybe_Just (dtb__10) -> dtb__10
  | B_dData_dMaybe.C_Maybe_Nothing -> (mc1).f_CliOpts_optDenyWarnings
  | _ -> failwith "DT: impossible branch"
)) in (let showW2 = (if deny then true else showW) in (let maxE = (match (man).Frontend_dManifest.f_Manifest_manifestDiagMaxErrors with
  | B_dData_dMaybe.C_Maybe_Just (dtb__9) -> dtb__9
  | B_dData_dMaybe.C_Maybe_Nothing -> (mc1).f_CliOpts_optMaxErrors
  | _ -> failwith "DT: impossible branch"
) in { f_CliOpts_optDiagFormat = fmt; f_CliOpts_optDiagLang = lang; f_CliOpts_optLangExplicit = (mc1).f_CliOpts_optLangExplicit; f_CliOpts_optDenyWarnings = deny; f_CliOpts_optShowWarnings = showW2; f_CliOpts_optFormatExplicit = (mc1).f_CliOpts_optFormatExplicit; f_CliOpts_optWarningsExplicit = (mc1).f_CliOpts_optWarningsExplicit; f_CliOpts_optDenyExplicit = (mc1).f_CliOpts_optDenyExplicit; f_CliOpts_optMaxErrors = maxE; f_CliOpts_optContinueOnError = (mc1).f_CliOpts_optContinueOnError; f_CliOpts_optSarifItems = (mc1).f_CliOpts_optSarifItems; f_CliOpts_optRelease = (mc1).f_CliOpts_optRelease; f_CliOpts_optShowCascade = (mc1).f_CliOpts_optShowCascade; f_CliOpts_optWithSources = (mc1).f_CliOpts_optWithSources; f_CliOpts_optFailFast = (mc1).f_CliOpts_optFailFast; f_CliOpts_optTarget = (mc1).f_CliOpts_optTarget; f_CliOpts_optWasmOpt = (mc1).f_CliOpts_optWasmOpt; f_CliOpts_optExplain = (mc1).f_CliOpts_optExplain }))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 215 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_applyDiagConfig = (fun (m : Frontend_dPackages_dPkg.t_Package B_dData_dMaybe.t_Maybe) (o : t_CliOpts) -> ((v_applyManifestOpts m) o))

# 280 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_maxErrorsOf = (fun (o : t_CliOpts) -> (if (o).f_CliOpts_optFailFast then 1 else (o).f_CliOpts_optMaxErrors))

# 288 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_takeDiagsGo = (fun (mc0 : int) (mc1 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__14, dtb__15) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (dtb__14, ((v_takeDiagsGo (mc0 - 1)) dtb__15))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 284 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_takeDiags = (fun (n : int) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (if (n <= 0) then ds else ((v_takeDiagsGo n) ds)))

# 293 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripDenyWarnings = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__16, dtb__17) -> (if (if (if (dtb__16 = "--deny-warnings") then true else (dtb__16 = "--warnings")) then true else (dtb__16 = "-W")) then (v_stripDenyWarnings dtb__17) else (B_dData_dList.C_List__x58__x58_ (dtb__16, (v_stripDenyWarnings dtb__17))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 302 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasDenyWarnings = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__18, dtb__19) -> (if (dtb__18 = "--deny-warnings") then true else (v_hasDenyWarnings dtb__19))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 307 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasShowCascade = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__20, dtb__21) -> (if (dtb__20 = "--show-cascade") then true else (v_hasShowCascade dtb__21))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 311 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripShowCascade = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__22, dtb__23) -> (if (dtb__22 = "--show-cascade") then (v_stripShowCascade dtb__23) else (B_dData_dList.C_List__x58__x58_ (dtb__22, (v_stripShowCascade dtb__23))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 316 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasWithSources = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__24, dtb__25) -> (if (dtb__24 = "--with-sources") then true else (v_hasWithSources dtb__25))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 320 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasFailFast = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__26, dtb__27) -> (if (dtb__26 = "--fail-fast") then true else (v_hasFailFast dtb__27))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 324 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripFailFast = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__28, dtb__29) -> (if (dtb__28 = "--fail-fast") then (v_stripFailFast dtb__29) else (B_dData_dList.C_List__x58__x58_ (dtb__28, (v_stripFailFast dtb__29))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 329 "Vuna/Compiler/Driver/CompilerCli.vuna"
let[@tail_mod_cons] rec v_stripWithSources = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__30, dtb__31) -> (if (dtb__30 = "--with-sources") then (v_stripWithSources dtb__31) else (B_dData_dList.C_List__x58__x58_ (dtb__30, (v_stripWithSources dtb__31))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 348 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_memStr = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__32, dtb__33) -> (if (mc0 = dtb__32) then true else ((v_memStr mc0) dtb__33))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 339 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_labelFiles = (fun (mc0 : Base_dDiag.t_Label B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__34, dtb__35) -> ((v_labelFiles dtb__35) (match (dtb__34).Base_dDiag.f_Label_labelSpan with
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | B_dData_dMaybe.C_Maybe_Just (dtb__36) -> (if (if ((dtb__36).Base_dSource.f_Span_spanFile = "") then true else ((v_memStr (dtb__36).Base_dSource.f_Span_spanFile) mc1)) then mc1 else (B_dData_dList.C_List__x58__x58_ ((dtb__36).Base_dSource.f_Span_spanFile, mc1)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 335 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_collectLabelFiles = (fun (mc0 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__37, dtb__38) -> ((v_collectLabelFiles dtb__38) ((v_labelFiles (dtb__37).Base_dDiag.f_Diagnostic_diagLabels) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 353 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_lastSlashGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__39, dtb__40) -> (((v_lastSlashGo dtb__40) (mc1 + 1)) (if (dtb__39 = 47) then mc1 else mc2))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 357 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_lastSlashIndexOf = (fun (s : string) -> (((v_lastSlashGo (B_dData_dList.dtp_unpack s)) 0) (0 - 1)))

# 360 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_dirOf = (fun (path : string) -> (let n = (v_lastSlashIndexOf path) in (if (n < 0) then "." else (if (n = 0) then "/" else (((B_dData_dString.v_substring 0) (bi_natFromInt n)) path)))))

# 366 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripPathPrefix = (fun (base : string) (file : string) -> (if ((B_dData_dString.v_startsWith (base ^ "/")) file) then (((B_dData_dString.v_substring (bi_natFromInt ((String.length base) + 1))) (bi_natFromInt (((String.length file) - (String.length base)) - 1))) file) else file))

# 379 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_splitSlashGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__41, dtb__42) -> (if (dtb__41 = 47) then (((v_splitSlashGo dtb__42) B_dData_dList.C_List_Nil) (B_dData_dList.C_List__x58__x58_ ((B_dData_dList.dtp_pack (B_dData_dList.v_reverse mc1)), mc2))) else (((v_splitSlashGo dtb__42) (B_dData_dList.C_List__x58__x58_ (dtb__41, mc1))) mc2))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ ((B_dData_dList.dtp_pack (B_dData_dList.v_reverse mc1)), mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 376 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_splitSlash = (fun (s : string) -> (((v_splitSlashGo (B_dData_dList.dtp_unpack s)) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil))

# 387 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_moduleOfRel = (fun (rel : string) -> (let rel1 = (if ((B_dData_dString.v_startsWith "lib/") rel) then (((B_dData_dString.v_substring (bi_natFromInt 4)) (bi_natFromInt ((String.length rel) - 4))) rel) else (if ((B_dData_dString.v_startsWith "app/") rel) then (((B_dData_dString.v_substring (bi_natFromInt 4)) (bi_natFromInt ((String.length rel) - 4))) rel) else rel)) in (let rel2 = (if ((B_dData_dString.v_endsWith ".vuna") rel1) then (((B_dData_dString.v_substring 0) (bi_natFromInt ((String.length rel1) - 5))) rel1) else rel1) in ((B_dData_dString.v_join ".") (v_splitSlash rel2)))))

# 401 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_findPkgRootGo = (fun (dtb_u_u135 : string) (dtb_u_u138 : int) (dtb_u_u139 : string) -> (if (dtb_u_u138 <= 0) then (let dtb_u_u141 = { B_dData_dPair.f_Pair_first = ""; B_dData_dPair.f_Pair_second = "" } in (Obj.repr ((fun (dtb_u_u142 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u141)))) else (let dtb_u_u143 = (if (dtb_u_u139 = "/") then "/vuna.toml" else (dtb_u_u139 ^ "/vuna.toml")) in (Obj.repr ((fun (dtb_u_u148 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u151 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u135) dtb_u_u143) dtb_u_u148) in (if dtb_u_u151 then (let dtb_u_u159 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u135) dtb_u_u143) dtb_u_u148) in (let dtb_u_u160 = (match ((Frontend_dManifest.v_parseManifest dtb_u_u143) dtb_u_u159) with
  | Base_dDiag.C_Check_OkC (dtb_u_u164) -> (match (dtb_u_u164).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u165) -> dtb_u_u165
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u166) -> ""
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u162 = { B_dData_dPair.f_Pair_first = dtb_u_u139; B_dData_dPair.f_Pair_second = dtb_u_u160 } in dtb_u_u162))) else (if (if (dtb_u_u139 = "/") then true else (dtb_u_u139 = ".")) then (let dtb_u_u168 = { B_dData_dPair.f_Pair_first = ""; B_dData_dPair.f_Pair_second = "" } in dtb_u_u168) else ((Obj.magic (((v_findPkgRootGo dtb_u_u135) (dtb_u_u138 - 1)) (v_dirOf dtb_u_u139))) dtb_u_u148))))))))))
# 401 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_findPkgRootGo_u_udirect = (fun (nFs : string) (fuel : int) (dir : string) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u141 = { B_dData_dPair.f_Pair_first = ""; B_dData_dPair.f_Pair_second = "" } in dtb_u_u141) else (let dtb_u_u143 = (if (dir = "/") then "/vuna.toml" else (dir ^ "/vuna.toml")) in (let dtb_u_u151 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u143) _u_ueffTok) in (if dtb_u_u151 then (let dtb_u_u159 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u143) _u_ueffTok) in (let dtb_u_u160 = (match ((Frontend_dManifest.v_parseManifest dtb_u_u143) dtb_u_u159) with
  | Base_dDiag.C_Check_OkC (dtb_u_u164) -> (match (dtb_u_u164).Frontend_dManifest.f_Manifest_manifestName with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u165) -> dtb_u_u165
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb_u_u166) -> ""
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u162 = { B_dData_dPair.f_Pair_first = dir; B_dData_dPair.f_Pair_second = dtb_u_u160 } in dtb_u_u162))) else (if (if (dir = "/") then true else (dir = ".")) then (let dtb_u_u168 = { B_dData_dPair.f_Pair_first = ""; B_dData_dPair.f_Pair_second = "" } in dtb_u_u168) else ((Obj.magic (((v_findPkgRootGo nFs) (fuel - 1)) (v_dirOf dir))) _u_ueffTok)))))))

# 424 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_sourceRefEff = (fun (dtb_u_u170 : string) (dtb_u_u171 : string) (dtb_u_u175 : string) -> (Obj.repr ((fun (dtb_u_u180 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u183 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u171) dtb_u_u175) dtb_u_u180) in (let dtb_u_u191 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u170) dtb_u_u183) dtb_u_u180) in (let dtb_u_u197 = Obj.obj ((if dtb_u_u191 then (Obj.repr ((fun (dtb_u_u203 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u206 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u170) dtb_u_u183) dtb_u_u203) in (let dtb_u_u208 = (string_of_int (Loader_dFingerprint.v_textHashOf dtb_u_u206)) in dtb_u_u208))))) else (let dtb_u_u211 = "" in (Obj.repr ((fun (dtb_u_u212 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u211)))))) in (let dtb_u_u213 = (dtb_u_u197 dtb_u_u180) in (let dtb_u_u221 = ((((v_findPkgRootGo_u_udirect dtb_u_u170) 12) (v_dirOf dtb_u_u183)) dtb_u_u180) in (let dtb_u_u222 = (B_dData_dPair.v_firstOf dtb_u_u221) in (let dtb_u_u223 = (B_dData_dPair.v_secondOf dtb_u_u221) in (let dtb_u_u224 = (if (dtb_u_u222 = "") then dtb_u_u175 else ((v_stripPathPrefix dtb_u_u222) dtb_u_u183)) in (let dtb_u_u226 = { Base_dDiag_dFormat.f_SourceRef_srcFile = dtb_u_u175; Base_dDiag_dFormat.f_SourceRef_srcDigest = dtb_u_u213; Base_dDiag_dFormat.f_SourceRef_srcPackage = dtb_u_u223; Base_dDiag_dFormat.f_SourceRef_srcModule = (v_moduleOfRel dtb_u_u224); Base_dDiag_dFormat.f_SourceRef_srcRelPath = dtb_u_u224 } in dtb_u_u226)))))))))))))

# 424 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_sourceRefEff_u_udirect = (fun (nFs : string) (nEnv : string) (file : string) _u_ueffTok -> (let dtb_u_u183 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) file) _u_ueffTok) in (let dtb_u_u191 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u183) _u_ueffTok) in (let dtb_u_u197 = Obj.obj ((if dtb_u_u191 then (Obj.repr ((fun (dtb_u_u203 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u206 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u183) dtb_u_u203) in (let dtb_u_u208 = (string_of_int (Loader_dFingerprint.v_textHashOf dtb_u_u206)) in dtb_u_u208))))) else (let dtb_u_u211 = "" in (Obj.repr ((fun (dtb_u_u212 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u211)))))) in (let dtb_u_u213 = (dtb_u_u197 _u_ueffTok) in (let dtb_u_u221 = ((((v_findPkgRootGo_u_udirect nFs) 12) (v_dirOf dtb_u_u183)) _u_ueffTok) in (let dtb_u_u222 = (B_dData_dPair.v_firstOf dtb_u_u221) in (let dtb_u_u223 = (B_dData_dPair.v_secondOf dtb_u_u221) in (let dtb_u_u224 = (if (dtb_u_u222 = "") then file else ((v_stripPathPrefix dtb_u_u222) dtb_u_u183)) in (let dtb_u_u226 = { Base_dDiag_dFormat.f_SourceRef_srcFile = file; Base_dDiag_dFormat.f_SourceRef_srcDigest = dtb_u_u213; Base_dDiag_dFormat.f_SourceRef_srcPackage = dtb_u_u223; Base_dDiag_dFormat.f_SourceRef_srcModule = (v_moduleOfRel dtb_u_u224); Base_dDiag_dFormat.f_SourceRef_srcRelPath = dtb_u_u224 } in dtb_u_u226))))))))))

# 443 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_sourcePairsEff = (fun (dtb_u_u228 : string) (dtb_u_u229 : string) (dtb_u_u233 : string B_dData_dList.t_List) -> (match dtb_u_u233 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u234, dtb_u_u235) -> (Obj.repr ((fun (dtb_u_u240 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u243 = ((((v_sourcePairsEff_u_udirect dtb_u_u228) dtb_u_u229) dtb_u_u235) dtb_u_u240) in (let dtb_u_u251 = ((((v_sourceRefEff_u_udirect dtb_u_u228) dtb_u_u229) dtb_u_u234) dtb_u_u240) in (let dtb_u_u253 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u251, dtb_u_u243)) in dtb_u_u253))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u256 = B_dData_dList.C_List_Nil in (Obj.repr ((fun (dtb_u_u257 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u256))))
  | _ -> failwith "DT: impossible branch"
))
# 443 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_sourcePairsEff_u_udirect = (fun (nFs : string) (nEnv : string) (mc0 : string B_dData_dList.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u234, dtb_u_u235) -> (let dtb_u_u243 = ((((v_sourcePairsEff_u_udirect nFs) nEnv) dtb_u_u235) _u_ueffTok) in (let dtb_u_u251 = ((((v_sourceRefEff_u_udirect nFs) nEnv) dtb_u_u234) _u_ueffTok) in (let dtb_u_u253 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u251, dtb_u_u243)) in dtb_u_u253)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u256 = B_dData_dList.C_List_Nil in dtb_u_u256)
  | _ -> failwith "DT: impossible branch"
))

# 192 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_flushSarif = (fun (dtb_u_u258 : string) (dtb_u_u259 : string) (dtb_u_u260 : string) (dtb_u_u265 : int) (dtb_u_u266 : t_CliOpts) -> (let dtb_u_u267 = ((v_takeDiags (dtb_u_u266).f_CliOpts_optMaxErrors) (dtb_u_u266).f_CliOpts_optSarifItems) in (if ((dtb_u_u266).f_CliOpts_optDiagFormat = "sarif") then (Obj.repr ((fun (dtb_u_u272 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u275 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u259) ((Base_dDiag_dFormat.v_renderSarif dtb_u_u267) ^ "\n")) dtb_u_u272) in (let dtb_u_u277 = dtb_u_u265 in dtb_u_u277))))) else (if ((dtb_u_u266).f_CliOpts_optDiagFormat = "json") then (if (dtb_u_u266).f_CliOpts_optWithSources then (Obj.repr ((fun (dtb_u_u283 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u286 = ((((v_sourcePairsEff_u_udirect dtb_u_u258) dtb_u_u260) (B_dData_dList.v_reverse ((v_collectLabelFiles dtb_u_u267) B_dData_dList.C_List_Nil))) dtb_u_u283) in (let dtb_u_u294 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u259) ((((Base_dDiag_dFormat.v_renderJsonListWithSources (dtb_u_u266).f_CliOpts_optDiagLang) dtb_u_u267) dtb_u_u286) ^ "\n")) dtb_u_u283) in (let dtb_u_u296 = dtb_u_u265 in dtb_u_u296)))))) else (Obj.repr ((fun (dtb_u_u302 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u305 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u259) (((Base_dDiag_dFormat.v_renderJsonList (dtb_u_u266).f_CliOpts_optDiagLang) dtb_u_u267) ^ "\n")) dtb_u_u302) in (let dtb_u_u307 = dtb_u_u265 in dtb_u_u307)))))) else (let dtb_u_u310 = dtb_u_u265 in (Obj.repr ((fun (dtb_u_u311 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u310))))))))

# 192 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_flushSarif_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (code : int) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u267 = ((v_takeDiags (o).f_CliOpts_optMaxErrors) (o).f_CliOpts_optSarifItems) in (if ((o).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u275 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) ((Base_dDiag_dFormat.v_renderSarif dtb_u_u267) ^ "\n")) _u_ueffTok) in (let dtb_u_u277 = code in dtb_u_u277)) else (if ((o).f_CliOpts_optDiagFormat = "json") then (if (o).f_CliOpts_optWithSources then (let dtb_u_u286 = ((((v_sourcePairsEff_u_udirect nFs) nEnv) (B_dData_dList.v_reverse ((v_collectLabelFiles dtb_u_u267) B_dData_dList.C_List_Nil))) _u_ueffTok) in (let dtb_u_u294 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) ((((Base_dDiag_dFormat.v_renderJsonListWithSources (o).f_CliOpts_optDiagLang) dtb_u_u267) dtb_u_u286) ^ "\n")) _u_ueffTok) in (let dtb_u_u296 = code in dtb_u_u296))) else (let dtb_u_u305 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (((Base_dDiag_dFormat.v_renderJsonList (o).f_CliOpts_optDiagLang) dtb_u_u267) ^ "\n")) _u_ueffTok) in (let dtb_u_u307 = code in dtb_u_u307))) else (let dtb_u_u310 = code in dtb_u_u310)))))

# 451 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isCascadeDiag = (fun (d : Base_dDiag.t_Diagnostic) -> (match (d).Base_dDiag.f_Diagnostic_diagOrigin with
  | Base_dDiag.C_Origin_OriginCascade (dtb__74) -> true
  | Base_dDiag.C_Origin_OriginDirect -> false
  | _ -> failwith "DT: impossible branch"
))

# 458 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isTextDiagFormat = (fun (f : string) -> (if (f = "short") then true else (f = "human")))

# 461 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_visibleDiags = (fun (o : t_CliOpts) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (if (if (o).f_CliOpts_optShowCascade then true else (B_dData_dBool.v_not (v_isTextDiagFormat (o).f_CliOpts_optDiagFormat))) then ds else (let kept = ((B_dData_dList.v_filter (fun (d : Base_dDiag.t_Diagnostic) -> (B_dData_dBool.v_not (v_isCascadeDiag d)))) ds) in (if (if ((B_dData_dList.v_length kept) = 0) then ((B_dData_dList.v_length ds) > 0) else false) then ds else kept))))

# 471 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasShowWarnings = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__75, dtb__76) -> (if (if (dtb__75 = "--warnings") then true else (dtb__75 = "-W")) then true else (v_hasShowWarnings dtb__76))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 477 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasFormatFlag = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__77, dtb__78) -> (if (if (if (dtb__77 = "--json") then true else ((B_dData_dString.v_startsWith "--error-format") dtb__77)) then true else ((B_dData_dString.v_startsWith "--message-format") dtb__77)) then true else (v_hasFormatFlag dtb__78))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 490 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_stripDiagFormatGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__79, dtb__80) -> (if (dtb__79 = "--json") then (((v_stripDiagFormatGo dtb__80) mc1) (B_dData_dMaybe.C_Maybe_Just ("json"))) else (if (dtb__79 = "--error-format") then (match dtb__80 with
  | B_dData_dList.C_List__x58__x58_ (dtb__81, dtb__82) -> (((v_stripDiagFormatGo dtb__82) mc1) (B_dData_dMaybe.C_Maybe_Just (dtb__81)))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc1); B_dData_dPair.f_Pair_second = (B_dData_dMaybe.C_Maybe_Just ("short")) }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--error-format=") dtb__79) then (((v_stripDiagFormatGo dtb__80) mc1) (B_dData_dMaybe.C_Maybe_Just ((((B_dData_dString.v_substring (bi_natFromInt 15)) (bi_natFromInt ((String.length dtb__79) - 15))) dtb__79)))) else (if ((B_dData_dString.v_startsWith "--message-format=") dtb__79) then (((v_stripDiagFormatGo dtb__80) mc1) (B_dData_dMaybe.C_Maybe_Just ((((B_dData_dString.v_substring (bi_natFromInt 17)) (bi_natFromInt ((String.length dtb__79) - 17))) dtb__79)))) else (((v_stripDiagFormatGo dtb__80) (B_dData_dList.C_List__x58__x58_ (dtb__79, mc1))) mc2)))))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc1); B_dData_dPair.f_Pair_second = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 486 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripDiagFormat = (fun (args : string B_dData_dList.t_List) -> (((v_stripDiagFormatGo args) B_dData_dList.C_List_Nil) B_dData_dMaybe.C_Maybe_Nothing))

# 543 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_parseIntChars = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) (mc2 : int) (mc3 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__83, dtb__84) -> (if (if (dtb__83 >= 48) then (dtb__83 <= 57) else false) then ((((v_parseIntChars dtb__84) ((mc1 * 10) + (dtb__83 - 48))) (mc2 + 1)) mc3) else (if (mc2 = 0) then mc3 else mc1))
  | B_dData_dList.C_List_Nil -> (if (mc2 = 0) then mc3 else mc1)
  | _ -> failwith "DT: impossible branch"
))

# 539 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_parseIntOr = (fun (s : string) (fallback : int) -> ((((v_parseIntChars (B_dData_dList.dtp_unpack s)) 0) 0) fallback))

# 551 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_parseWasmOptLevel = (fun (s : string) -> (let n = ((v_parseIntOr s) (0 - 1)) in (if (if (n >= 0) then (n <= 3) else false) then (B_dData_dMaybe.C_Maybe_Just (n)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 562 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_stripMaxErrorsGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__85, dtb__86) -> (if (dtb__85 = "--max-errors") then (match dtb__86 with
  | B_dData_dList.C_List__x58__x58_ (dtb__87, dtb__88) -> (((v_stripMaxErrorsGo dtb__88) mc1) ((v_parseIntOr dtb__87) mc2))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc1); B_dData_dPair.f_Pair_second = mc2 }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--max-errors=") dtb__85) then (((v_stripMaxErrorsGo dtb__86) mc1) ((v_parseIntOr (((B_dData_dString.v_substring (bi_natFromInt 13)) (bi_natFromInt ((String.length dtb__85) - 13))) dtb__85)) mc2)) else (((v_stripMaxErrorsGo dtb__86) (B_dData_dList.C_List__x58__x58_ (dtb__85, mc1))) mc2)))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc1); B_dData_dPair.f_Pair_second = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 558 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripMaxErrors = (fun (args : string B_dData_dList.t_List) -> (((v_stripMaxErrorsGo args) B_dData_dList.C_List_Nil) 20))

# 598 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printVersion = (fun (dtb_u_u351 : string) (dtb_u_u354 : int) -> (Obj.repr ((fun (dtb_u_u359 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u362 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u351) (String.concat "" ["vuna-compiler "; Base_dVersion.v_vunaVersion; "\n"])) dtb_u_u359) in (let dtb_u_u364 = 0 in dtb_u_u364))))))

# 598 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printVersion_u_udirect = (fun (nConsole : string) (_u : int) _u_ueffTok -> (let dtb_u_u362 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["vuna-compiler "; Base_dVersion.v_vunaVersion; "\n"])) _u_ueffTok) in (let dtb_u_u364 = 0 in dtb_u_u364)))

# 605 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_anyHelp = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__91, dtb__92) -> (if (if (dtb__91 = "-h") then true else (dtb__91 = "--help")) then true else (v_anyHelp dtb__92))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 610 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_helpFor = (fun (dtb_u_u369 : string) (dtb_u_u372 : string) -> (Obj.repr ((fun (dtb_u_u377 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u380 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u369) (v_compilerUsage dtb_u_u372)) dtb_u_u377) in (let dtb_u_u382 = 0 in dtb_u_u382))))))

# 610 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_helpFor_u_udirect = (fun (nConsole : string) (prog : string) _u_ueffTok -> (let dtb_u_u380 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (v_compilerUsage prog)) _u_ueffTok) in (let dtb_u_u382 = 0 in dtb_u_u382)))

# 617 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_usageErr = (fun (dtb_u_u384 : string) (dtb_u_u387 : string) -> (Obj.repr ((fun (dtb_u_u392 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u395 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u384) (v_compilerUsage dtb_u_u387)) dtb_u_u392) in (let dtb_u_u397 = 2 in dtb_u_u397))))))

# 617 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_usageErr_u_udirect = (fun (nConsole : string) (prog : string) _u_ueffTok -> (let dtb_u_u395 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (v_compilerUsage prog)) _u_ueffTok) in (let dtb_u_u397 = 2 in dtb_u_u397)))

# 624 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_unknownCommand = (fun (dtb_u_u399 : string) (dtb_u_u402 : string) (dtb_u_u403 : string) -> (Obj.repr ((fun (dtb_u_u408 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u411 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u399) (String.concat "" ["error: unknown command "; dtb_u_u403; "\nrun "; dtb_u_u402; " help for the command list\n"])) dtb_u_u408) in (let dtb_u_u413 = 2 in dtb_u_u413))))))

# 624 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_unknownCommand_u_udirect = (fun (nConsole : string) (prog : string) (arg : string) _u_ueffTok -> (let dtb_u_u411 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: unknown command "; arg; "\nrun "; prog; " help for the command list\n"])) _u_ueffTok) in (let dtb_u_u413 = 2 in dtb_u_u413)))

# 630 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_removedCommand = (fun (dtb_u_u415 : string) (dtb_u_u418 : string) (dtb_u_u419 : string) (dtb_u_u420 : string) -> (Obj.repr ((fun (dtb_u_u425 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u428 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u415) (String.concat "" ["error: "; dtb_u_u419; " has been removed; "; dtb_u_u420; "\n"])) dtb_u_u425) in (let dtb_u_u430 = 2 in dtb_u_u430))))))

# 630 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_removedCommand_u_udirect = (fun (nConsole : string) (prog : string) (cmd : string) (hint : string) _u_ueffTok -> (let dtb_u_u428 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: "; cmd; " has been removed; "; hint; "\n"])) _u_ueffTok) in (let dtb_u_u430 = 2 in dtb_u_u430)))

# 638 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_dashFlag = (fun (name : string) -> ("--" ^ name))

# 641 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_removedFlagHint = (fun (flag : string) -> (if (flag = (v_dashFlag "dt")) then (B_dData_dMaybe.C_Maybe_Just ("DT is the only path; drop the flag")) else (if (flag = (v_dashFlag "package")) then (B_dData_dMaybe.C_Maybe_Just ("use build or compile")) else (if (flag = (v_dashFlag "split")) then (B_dData_dMaybe.C_Maybe_Just ("split is the only output model; use build --out OUT [DIR] or compile <pkg-dir> OUT")) else (if (flag = (v_dashFlag "root")) then (B_dData_dMaybe.C_Maybe_Just ("module resolution is decided by the nearest vuna.toml; set VUNA_BASE for standalone files")) else (if (flag = (v_dashFlag "out")) then (B_dData_dMaybe.C_Maybe_Just ("pass OUTDIR positionally to compile; build accepts --out DIR")) else (if (flag = (v_dashFlag "no-typecheck")) then (B_dData_dMaybe.C_Maybe_Just ("checking is always enabled")) else (if (flag = (v_dashFlag "typecheck")) then (B_dData_dMaybe.C_Maybe_Just ("checking is always enabled")) else (if (flag = (v_dashFlag "typed")) then (B_dData_dMaybe.C_Maybe_Just ("DT is the only path")) else B_dData_dMaybe.C_Maybe_Nothing)))))))))

# 660 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_removedFlag = (fun (dtb_u_u434 : string) (dtb_u_u437 : string) (dtb_u_u438 : string) -> (match (v_removedFlagHint dtb_u_u438) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_usageErr dtb_u_u434) dtb_u_u437)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u439) -> (Obj.repr ((fun (dtb_u_u444 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u447 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u434) (String.concat "" ["error: "; dtb_u_u438; " has been removed; "; dtb_u_u439; "\n"])) dtb_u_u444) in (let dtb_u_u449 = 2 in dtb_u_u449)))))
  | _ -> failwith "DT: impossible branch"
))

# 660 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_removedFlag_u_udirect = (fun (nConsole : string) (prog : string) (flag : string) _u_ueffTok -> (match (v_removedFlagHint flag) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((v_usageErr nConsole) prog)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u439) -> (let dtb_u_u447 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["error: "; flag; " has been removed; "; dtb_u_u439; "\n"])) _u_ueffTok) in (let dtb_u_u449 = 2 in dtb_u_u449))
  | _ -> failwith "DT: impossible branch"
))

# 672 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printErrText = (fun (dtb_u_u451 : string) (dtb_u_u454 : string) -> (Obj.repr ((fun (dtb_u_u459 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u462 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u451) dtb_u_u454) dtb_u_u459) in (let dtb_u_u464 = 1 in dtb_u_u464))))))

# 672 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printErrText_u_udirect = (fun (nConsole : string) (e : string) _u_ueffTok -> (let dtb_u_u462 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) e) _u_ueffTok) in (let dtb_u_u464 = 1 in dtb_u_u464)))

# 679 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_severityLabelOf = (fun (d : Base_dDiag.t_Diagnostic) -> (match (d).Base_dDiag.f_Diagnostic_diagSeverity with
  | Base_dDiag.C_Severity_SevError -> "error"
  | Base_dDiag.C_Severity_SevWarning -> "warning"
  | Base_dDiag.C_Severity_SevNote -> "note"
  | Base_dDiag.C_Severity_SevHelp -> "help"
  | _ -> failwith "DT: impossible branch"
))

# 712 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_collectSarifIn = (fun (o : t_CliOpts) (d : Base_dDiag.t_Diagnostic) -> { o with f_CliOpts_optSarifItems = ((B_dData_dList.v_append (o).f_CliOpts_optSarifItems) (B_dData_dList.C_List__x58__x58_ (d, B_dData_dList.C_List_Nil))) })

# 688 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_emitDiag = (fun (dtb_u_u469 : string) (dtb_u_u470 : string) (dtb_u_u474 : t_CliOpts) (dtb_u_u475 : string) (dtb_u_u476 : Base_dDiag.t_Diagnostic) -> (if ((dtb_u_u474).f_CliOpts_optDiagFormat = "json") then (let dtb_u_u478 = { B_dData_dPair.f_Pair_first = (v_diagExitFor dtb_u_u476); B_dData_dPair.f_Pair_second = ((v_collectSarifIn dtb_u_u474) dtb_u_u476) } in (Obj.repr ((fun (dtb_u_u479 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u478)))) else (if ((dtb_u_u474).f_CliOpts_optDiagFormat = "human") then (Obj.repr ((fun (dtb_u_u484 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u487 = ((((Base_dDiag_dFormat.v_renderHuman_u_udirect dtb_u_u469) (dtb_u_u474).f_CliOpts_optDiagLang) dtb_u_u476) dtb_u_u484) in (let dtb_u_u495 = (((v_printErrText_u_udirect dtb_u_u470) (dtb_u_u487 ^ "\n")) dtb_u_u484) in (let dtb_u_u497 = { B_dData_dPair.f_Pair_first = (v_diagExitFor dtb_u_u476); B_dData_dPair.f_Pair_second = dtb_u_u474 } in dtb_u_u497)))))) else (if ((dtb_u_u474).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u500 = { B_dData_dPair.f_Pair_first = (v_diagExitFor dtb_u_u476); B_dData_dPair.f_Pair_second = ((v_collectSarifIn dtb_u_u474) dtb_u_u476) } in (Obj.repr ((fun (dtb_u_u501 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u500)))) else (if ((dtb_u_u474).f_CliOpts_optDiagFormat = "github") then (Obj.repr ((fun (dtb_u_u506 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u509 = (((v_printErrText_u_udirect dtb_u_u470) ((Base_dDiag_dFormat.v_renderGithub dtb_u_u476) ^ "\n")) dtb_u_u506) in (let dtb_u_u511 = { B_dData_dPair.f_Pair_first = (v_diagExitFor dtb_u_u476); B_dData_dPair.f_Pair_second = dtb_u_u474 } in dtb_u_u511))))) else (Obj.repr ((fun (dtb_u_u517 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u520 = (((Base_dDiag_dFormat.v_renderShortSnippetEff_u_udirect dtb_u_u469) dtb_u_u476) dtb_u_u517) in (let dtb_u_u528 = (((v_printErrText_u_udirect dtb_u_u470) (String.concat "" [(v_severityLabelOf dtb_u_u476); ": "; dtb_u_u475; (Base_dDiag_dFormat.v_renderShort dtb_u_u476); dtb_u_u520; (Base_dDiag_dFormat.v_callFieldSuffix (dtb_u_u476).Base_dDiag.f_Diagnostic_diagFields); "\n"])) dtb_u_u517) in (let dtb_u_u530 = { B_dData_dPair.f_Pair_first = (v_diagExitFor dtb_u_u476); B_dData_dPair.f_Pair_second = dtb_u_u474 } in dtb_u_u530)))))))))))

# 688 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_emitDiag_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (d : Base_dDiag.t_Diagnostic) _u_ueffTok -> (if ((o).f_CliOpts_optDiagFormat = "json") then (let dtb_u_u478 = { B_dData_dPair.f_Pair_first = (v_diagExitFor d); B_dData_dPair.f_Pair_second = ((v_collectSarifIn o) d) } in dtb_u_u478) else (if ((o).f_CliOpts_optDiagFormat = "human") then (let dtb_u_u487 = ((((Base_dDiag_dFormat.v_renderHuman_u_udirect nFs) (o).f_CliOpts_optDiagLang) d) _u_ueffTok) in (let dtb_u_u495 = (((v_printErrText_u_udirect nConsole) (dtb_u_u487 ^ "\n")) _u_ueffTok) in (let dtb_u_u497 = { B_dData_dPair.f_Pair_first = (v_diagExitFor d); B_dData_dPair.f_Pair_second = o } in dtb_u_u497))) else (if ((o).f_CliOpts_optDiagFormat = "sarif") then (let dtb_u_u500 = { B_dData_dPair.f_Pair_first = (v_diagExitFor d); B_dData_dPair.f_Pair_second = ((v_collectSarifIn o) d) } in dtb_u_u500) else (if ((o).f_CliOpts_optDiagFormat = "github") then (let dtb_u_u509 = (((v_printErrText_u_udirect nConsole) ((Base_dDiag_dFormat.v_renderGithub d) ^ "\n")) _u_ueffTok) in (let dtb_u_u511 = { B_dData_dPair.f_Pair_first = (v_diagExitFor d); B_dData_dPair.f_Pair_second = o } in dtb_u_u511)) else (let dtb_u_u520 = (((Base_dDiag_dFormat.v_renderShortSnippetEff_u_udirect nFs) d) _u_ueffTok) in (let dtb_u_u528 = (((v_printErrText_u_udirect nConsole) (String.concat "" [(v_severityLabelOf d); ": "; extra; (Base_dDiag_dFormat.v_renderShort d); dtb_u_u520; (Base_dDiag_dFormat.v_callFieldSuffix (d).Base_dDiag.f_Diagnostic_diagFields); "\n"])) _u_ueffTok) in (let dtb_u_u530 = { B_dData_dPair.f_Pair_first = (v_diagExitFor d); B_dData_dPair.f_Pair_second = o } in dtb_u_u530))))))))

# 719 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_emitDiagSeq = (fun (dtb_u_u532 : string) (dtb_u_u533 : string) (dtb_u_u537 : t_CliOpts) (dtb_u_u538 : string) (dtb_u_u539 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (match dtb_u_u539 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u540, dtb_u_u541) -> (Obj.repr ((fun (dtb_u_u546 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u549 = ((((((v_emitDiag_u_udirect dtb_u_u532) dtb_u_u533) dtb_u_u537) dtb_u_u538) dtb_u_u540) dtb_u_u546) in ((Obj.magic (((((v_emitDiagSeq dtb_u_u532) dtb_u_u533) (B_dData_dPair.v_secondOf dtb_u_u549)) dtb_u_u538) dtb_u_u541)) dtb_u_u546)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u551 = dtb_u_u537 in (Obj.repr ((fun (dtb_u_u552 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u551))))
  | _ -> failwith "DT: impossible branch"
))
# 719 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_emitDiagSeq_u_udirect = (fun (nFs : string) (nConsole : string) (mc0 : t_CliOpts) (mc1 : string) (mc2 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) _u_ueffTok -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u540, dtb_u_u541) -> (let dtb_u_u549 = ((((((v_emitDiag_u_udirect nFs) nConsole) mc0) mc1) dtb_u_u540) _u_ueffTok) in ((Obj.magic (((((v_emitDiagSeq nFs) nConsole) (B_dData_dPair.v_secondOf dtb_u_u549)) mc1) dtb_u_u541)) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u551 = mc0 in dtb_u_u551)
  | _ -> failwith "DT: impossible branch"
))

# 716 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_emitDiagRevSeq = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (((((v_emitDiagSeq nFs) nConsole) o) extra) (B_dData_dList.v_reverse ds)))

# 716 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_emitDiagRevSeq_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic (((((v_emitDiagSeq nFs) nConsole) o) extra) (B_dData_dList.v_reverse ds))) _u_ueffTok))

# 726 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiagWithPrefix = (fun (dtb_u_u561 : string) (dtb_u_u562 : string) (dtb_u_u566 : t_CliOpts) (dtb_u_u567 : string) (dtb_u_u568 : Base_dDiag.t_Diagnostic) -> (match (dtb_u_u568).Base_dDiag.f_Diagnostic_diagChildren with
  | B_dData_dList.C_List_Nil -> (((((v_emitDiag dtb_u_u561) dtb_u_u562) dtb_u_u566) dtb_u_u567) dtb_u_u568)
  | _ -> (let dtb_u_u569 = ((v_takeDiags (v_maxErrorsOf dtb_u_u566)) (B_dData_dList.C_List__x58__x58_ (dtb_u_u568, ((v_visibleDiags dtb_u_u566) (dtb_u_u568).Base_dDiag.f_Diagnostic_diagChildren)))) in (Obj.repr ((fun (dtb_u_u574 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u577 = ((((((v_emitDiagRevSeq_u_udirect dtb_u_u561) dtb_u_u562) dtb_u_u566) dtb_u_u567) dtb_u_u569) dtb_u_u574) in (let dtb_u_u579 = { B_dData_dPair.f_Pair_first = (v_diagExitFor dtb_u_u568); B_dData_dPair.f_Pair_second = dtb_u_u577 } in dtb_u_u579))))))
))

# 726 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiagWithPrefix_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (d : Base_dDiag.t_Diagnostic) _u_ueffTok -> (match (d).Base_dDiag.f_Diagnostic_diagChildren with
  | B_dData_dList.C_List_Nil -> ((Obj.magic (((((v_emitDiag nFs) nConsole) o) extra) d)) _u_ueffTok)
  | _ -> (let dtb_u_u569 = ((v_takeDiags (v_maxErrorsOf o)) (B_dData_dList.C_List__x58__x58_ (d, ((v_visibleDiags o) (d).Base_dDiag.f_Diagnostic_diagChildren)))) in (let dtb_u_u577 = ((((((v_emitDiagRevSeq_u_udirect nFs) nConsole) o) extra) dtb_u_u569) _u_ueffTok) in (let dtb_u_u579 = { B_dData_dPair.f_Pair_first = (v_diagExitFor d); B_dData_dPair.f_Pair_second = dtb_u_u577 } in dtb_u_u579)))
))

# 738 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiag = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (d : Base_dDiag.t_Diagnostic) -> (((((v_printDiagWithPrefix nFs) nConsole) o) "") d))

# 738 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiag_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (d : Base_dDiag.t_Diagnostic) _u_ueffTok -> ((Obj.magic (((((v_printDiagWithPrefix nFs) nConsole) o) "") d)) _u_ueffTok))

# 742 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printErr = (fun (nConsole : string) (e : string) -> ((v_printErrText nConsole) (String.concat "" ["error: "; e; "\n"])))

# 742 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printErr_u_udirect = (fun (nConsole : string) (e : string) _u_ueffTok -> ((Obj.magic ((v_printErrText nConsole) (String.concat "" ["error: "; e; "\n"]))) _u_ueffTok))

# 746 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiagList = (fun (dtb_u_u592 : string) (dtb_u_u593 : string) (dtb_u_u597 : t_CliOpts) (dtb_u_u598 : string) (dtb_u_u599 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (let dtb_u_u600 = ((v_takeDiags (v_maxErrorsOf dtb_u_u597)) ((v_visibleDiags dtb_u_u597) dtb_u_u599)) in (Obj.repr ((fun (dtb_u_u605 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u608 = ((((((v_emitDiagRevSeq_u_udirect dtb_u_u592) dtb_u_u593) dtb_u_u597) dtb_u_u598) dtb_u_u600) dtb_u_u605) in (let dtb_u_u610 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = dtb_u_u608 } in dtb_u_u610)))))))

# 746 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printDiagList_u_udirect = (fun (nFs : string) (nConsole : string) (o : t_CliOpts) (extra : string) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u600 = ((v_takeDiags (v_maxErrorsOf o)) ((v_visibleDiags o) ds)) in (let dtb_u_u608 = ((((((v_emitDiagRevSeq_u_udirect nFs) nConsole) o) extra) dtb_u_u600) _u_ueffTok) in (let dtb_u_u610 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = dtb_u_u608 } in dtb_u_u610))))

# 754 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_defaultDir = (fun (mc0 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> "."
  | B_dData_dMaybe.C_Maybe_Just (dtb__124) -> dtb__124
  | _ -> failwith "DT: impossible branch"
))

# 761 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_dtPathErr = (fun (nConsole : string) (path : string) -> ((v_printErr nConsole) ("no such file or package directory: " ^ path)))

# 761 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_dtPathErr_u_udirect = (fun (nConsole : string) (path : string) _u_ueffTok -> ((Obj.magic ((v_printErr nConsole) ("no such file or package directory: " ^ path))) _u_ueffTok))

# 776 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_executablePackageAt = (fun (dtb_u_u618 : string) (dtb_u_u619 : string) (dtb_u_u623 : string) (dtb_u_u624 : string) -> (Obj.repr ((fun (dtb_u_u629 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u632 = ((((Frontend_dPackages_dPkg.v_loadPackage_u_udirect dtb_u_u618) dtb_u_u619) dtb_u_u624) dtb_u_u629) in (match dtb_u_u632 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u633) -> (let dtb_u_u635 = (Base_dDiag.C_Check_ErrC (dtb_u_u633)) in dtb_u_u635)
  | Base_dDiag.C_Check_OkC (dtb_u_u637) -> (let dtb_u_u645 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u618) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u637)) dtb_u_u629) in (if dtb_u_u645 then (let dtb_u_u647 = (Base_dDiag.C_Check_OkC (dtb_u_u637)) in dtb_u_u647) else (let dtb_u_u650 = (Base_dDiag.v_err (String.concat "" [dtb_u_u623; ": library package "; (Frontend_dPackages_dPkg.v_packageName dtb_u_u637); " has no app/Main.vuna (an executable package is required)"])) in dtb_u_u650)))
  | _ -> failwith "DT: impossible branch"
))))))

# 776 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_executablePackageAt_u_udirect = (fun (nFs : string) (nEnv : string) (label : string) (dir : string) _u_ueffTok -> (let dtb_u_u632 = ((((Frontend_dPackages_dPkg.v_loadPackage_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u632 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u633) -> (let dtb_u_u635 = (Base_dDiag.C_Check_ErrC (dtb_u_u633)) in dtb_u_u635)
  | Base_dDiag.C_Check_OkC (dtb_u_u637) -> (let dtb_u_u645 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u637)) _u_ueffTok) in (if dtb_u_u645 then (let dtb_u_u647 = (Base_dDiag.C_Check_OkC (dtb_u_u637)) in dtb_u_u647) else (let dtb_u_u650 = (Base_dDiag.v_err (String.concat "" [label; ": library package "; (Frontend_dPackages_dPkg.v_packageName dtb_u_u637); " has no app/Main.vuna (an executable package is required)"])) in dtb_u_u650)))
  | _ -> failwith "DT: impossible branch"
)))

# 765 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_executablePackage = (fun (dtb_u_u652 : string) (dtb_u_u653 : string) (dtb_u_u657 : string) (dtb_u_u658 : string) -> (Obj.repr ((fun (dtb_u_u663 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u666 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u652) dtb_u_u658) dtb_u_u663) in (if dtb_u_u666 then (let dtb_u_u674 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u652) dtb_u_u658) dtb_u_u663) in (if dtb_u_u674 then ((Obj.magic ((((v_executablePackageAt dtb_u_u652) dtb_u_u653) dtb_u_u657) dtb_u_u658)) dtb_u_u663) else (let dtb_u_u676 = (Base_dDiag.v_err (String.concat "" [dtb_u_u657; ": expected a package directory, not a file: "; dtb_u_u658])) in dtb_u_u676))) else (let dtb_u_u679 = (Base_dDiag.v_err ("no such file or package directory: " ^ dtb_u_u658)) in dtb_u_u679)))))))

# 765 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_executablePackage_u_udirect = (fun (nFs : string) (nEnv : string) (label : string) (dir : string) _u_ueffTok -> (let dtb_u_u666 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dir) _u_ueffTok) in (if dtb_u_u666 then (let dtb_u_u674 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) dir) _u_ueffTok) in (if dtb_u_u674 then ((Obj.magic ((((v_executablePackageAt nFs) nEnv) label) dir)) _u_ueffTok) else (let dtb_u_u676 = (Base_dDiag.v_err (String.concat "" [label; ": expected a package directory, not a file: "; dir])) in dtb_u_u676))) else (let dtb_u_u679 = (Base_dDiag.v_err ("no such file or package directory: " ^ dir)) in dtb_u_u679))))

# 818 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isKnownTarget = (fun (t : string) -> (if (if (t = "ocaml") then true else (t = "wasm")) then true else (t = "native")))

# 840 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileToTarget = (fun (dtb_u_u682 : string) (dtb_u_u683 : string) (dtb_u_u684 : string) (dtb_u_u685 : string) (dtb_u_u686 : string) (dtb_u_u693 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u694 : string) (dtb_u_u695 : bool) (dtb_u_u696 : string) (dtb_u_u697 : string) -> (if (dtb_u_u697 = "ocaml") then (Obj.repr ((fun (dtb_u_u702 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u705 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u682) dtb_u_u683) dtb_u_u684) dtb_u_u685) dtb_u_u686) dtb_u_u693) dtb_u_u694) dtb_u_u695) dtb_u_u696) dtb_u_u702) in (let dtb_u_u707 = (match dtb_u_u705 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u709) -> (Base_dDiag.C_Check_ErrC (dtb_u_u709))
  | Base_dDiag.C_Check_OkC (dtb_u_u710) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u710) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u707))))) else ((((((((Driver_dTarget.v_compileBackend dtb_u_u682) dtb_u_u685) dtb_u_u686) dtb_u_u693) dtb_u_u697) dtb_u_u694) dtb_u_u695) dtb_u_u696)))

# 840 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileToTarget_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (printResult : bool) (outDir : string) (target : string) _u_ueffTok -> (if (target = "ocaml") then (let dtb_u_u705 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) entry) printResult) outDir) _u_ueffTok) in (let dtb_u_u707 = (match dtb_u_u705 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u709) -> (Base_dDiag.C_Check_ErrC (dtb_u_u709))
  | Base_dDiag.C_Check_OkC (dtb_u_u710) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u710) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u707)) else ((Obj.magic ((((((((Driver_dTarget.v_compileBackend nFs) nEnv) nProcess) ctx) target) entry) printResult) outDir)) _u_ueffTok)))

# 927 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkSpawnArgs = (fun (o : t_CliOpts) (dir : string) -> (let head0 = (if (o).f_CliOpts_optRelease then (B_dData_dList.C_List__x58__x58_ ("check", (B_dData_dList.C_List__x58__x58_ ("--release", B_dData_dList.C_List_Nil)))) else (B_dData_dList.C_List__x58__x58_ ("check", B_dData_dList.C_List_Nil))) in (let base = (if ((o).f_CliOpts_optDiagFormat = "short") then ((B_dData_dList.v_append head0) (B_dData_dList.C_List__x58__x58_ (dir, B_dData_dList.C_List_Nil))) else ((B_dData_dList.v_append head0) (B_dData_dList.C_List__x58__x58_ ("--error-format", (B_dData_dList.C_List__x58__x58_ ((o).f_CliOpts_optDiagFormat, (B_dData_dList.C_List__x58__x58_ (dir, B_dData_dList.C_List_Nil)))))))) in (let base2 = (if (o).f_CliOpts_optShowWarnings then ((B_dData_dList.v_append base) (B_dData_dList.C_List__x58__x58_ ("--warnings", B_dData_dList.C_List_Nil))) else base) in (let base3 = (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_append base2) (B_dData_dList.C_List__x58__x58_ ("--deny-warnings", B_dData_dList.C_List_Nil))) else base2) in (let langArgs = (if (o).f_CliOpts_optLangExplicit then (B_dData_dList.C_List__x58__x58_ ("--lang", (B_dData_dList.C_List__x58__x58_ ((o).f_CliOpts_optDiagLang, B_dData_dList.C_List_Nil)))) else B_dData_dList.C_List_Nil) in (let cascadeArgs = (if (o).f_CliOpts_optShowCascade then (B_dData_dList.C_List__x58__x58_ ("--show-cascade", B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil) in (let sourceArgs = (if (o).f_CliOpts_optWithSources then (B_dData_dList.C_List__x58__x58_ ("--with-sources", B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil) in (let failFastArgs = (if (o).f_CliOpts_optFailFast then (B_dData_dList.C_List__x58__x58_ ("--fail-fast", B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil) in (let explainArgs = (if (o).f_CliOpts_optExplain then (B_dData_dList.C_List__x58__x58_ ("--explain", B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil) in (let maxArgs = (if ((o).f_CliOpts_optMaxErrors > 0) then (B_dData_dList.C_List__x58__x58_ ("--max-errors", (B_dData_dList.C_List__x58__x58_ ((string_of_int (o).f_CliOpts_optMaxErrors), B_dData_dList.C_List_Nil)))) else B_dData_dList.C_List_Nil) in ((B_dData_dList.v_append base3) ((B_dData_dList.v_append langArgs) ((B_dData_dList.v_append maxArgs) ((B_dData_dList.v_append cascadeArgs) ((B_dData_dList.v_append sourceArgs) ((B_dData_dList.v_append failFastArgs) explainArgs)))))))))))))))))

# 950 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isMachineFormat = (fun (f : string) -> (if (f = "json") then true else (f = "sarif")))

# 986 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_memberCycleError = (fun (dtb_u_u724 : string) (dtb_u_u727 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u732 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u735 = (((B_dEffect_dConsole.v_consoleEprint_u_udirect dtb_u_u724) "error: workspace member dependency cycle: no runnable level\n") dtb_u_u732) in (let dtb_u_u737 = { B_dData_dPair.f_Pair_first = 2; B_dData_dPair.f_Pair_second = dtb_u_u727 } in dtb_u_u737))))))

# 986 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_memberCycleError_u_udirect = (fun (nConsole : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u735 = (((B_dEffect_dConsole.v_consoleEprint_u_udirect nConsole) "error: workspace member dependency cycle: no runnable level\n") _u_ueffTok) in (let dtb_u_u737 = { B_dData_dPair.f_Pair_first = 2; B_dData_dPair.f_Pair_second = o } in dtb_u_u737)))

# 1006 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageNameOf = (fun (p : Frontend_dPackages_dPkg.t_Package) -> (Frontend_dPackages_dPkg.v_packageName p))

# 1009 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageDepsOf = (fun (p : Frontend_dPackages_dPkg.t_Package) -> ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) (p).Frontend_dPackages_dPkg.f_Package_packageDependencies))

# 1037 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isWorkspaceRoot = (fun (pkg : Frontend_dPackages_dPkg.t_Package) -> ((pkg).Frontend_dPackages_dPkg.f_Package_packageManifest).Frontend_dManifest.f_Manifest_manifestIsWorkspace)

# 1060 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_printExplainLines = (fun (dtb_u_u742 : string) (dtb_u_u745 : string B_dData_dList.t_List) -> (match dtb_u_u745 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u746, dtb_u_u747) -> (Obj.repr ((fun (dtb_u_u752 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u755 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u742) (dtb_u_u746 ^ "\n")) dtb_u_u752) in ((Obj.magic ((v_printExplainLines dtb_u_u742) dtb_u_u747)) dtb_u_u752)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u757 = 0 in (Obj.repr ((fun (dtb_u_u758 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u757))))
  | _ -> failwith "DT: impossible branch"
))
# 1060 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_printExplainLines_u_udirect = (fun (nConsole : string) (mc0 : string B_dData_dList.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u746, dtb_u_u747) -> (let dtb_u_u755 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (dtb_u_u746 ^ "\n")) _u_ueffTok) in ((Obj.magic ((v_printExplainLines nConsole) dtb_u_u747)) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u757 = 0 in dtb_u_u757)
  | _ -> failwith "DT: impossible branch"
))

# 1067 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printExplainEff = (fun (dtb_u_u759 : string) (dtb_u_u760 : string) (dtb_u_u761 : string) (dtb_u_u762 : string) (dtb_u_u763 : string) (dtb_u_u770 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u775 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u778 = ((((((Driver_dCompile.v_explainPackageEff_u_udirect dtb_u_u759) dtb_u_u761) dtb_u_u762) dtb_u_u763) dtb_u_u770) dtb_u_u775) in ((Obj.magic ((v_printExplainLines dtb_u_u760) dtb_u_u778)) dtb_u_u775))))))

# 1067 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printExplainEff_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) _u_ueffTok -> (let dtb_u_u778 = ((((((Driver_dCompile.v_explainPackageEff_u_udirect nFs) nClock) nEnv) nProcess) pkg) _u_ueffTok) in ((Obj.magic ((v_printExplainLines nConsole) dtb_u_u778)) _u_ueffTok)))

# 1090 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_countFailures = (fun (mc0 : int) (mc1 : int B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__147, dtb__148) -> (if (dtb__147 = 0) then ((v_countFailures mc0) dtb__148) else ((v_countFailures 1) dtb__148))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1013 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkMembersParallel = (fun (dtb_u_u783 : string) (dtb_u_u784 : string) (dtb_u_u785 : string) (dtb_u_u786 : string) (dtb_u_u787 : string) (dtb_u_u788 : string) (dtb_u_u789 : string) (dtb_u_u798 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u799 : int) (dtb_u_u800 : t_CliOpts) -> (match dtb_u_u798 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u802 = { B_dData_dPair.f_Pair_first = dtb_u_u799; B_dData_dPair.f_Pair_second = dtb_u_u800 } in (Obj.repr ((fun (dtb_u_u803 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u802))))
  | _ -> (Obj.repr ((fun (dtb_u_u808 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u823 = (((v_mapEff_u_udirect (fun (dtb_u_u811 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u816 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u819 = (((B_dEffect_dProcess.v_processSpawn_u_udirect dtb_u_u787) ((v_checkSpawnArgs dtb_u_u800) (Frontend_dPackages_dPkg.v_packageDir dtb_u_u811))) dtb_u_u816) in (let dtb_u_u821 = { B_dData_dPair.f_Pair_first = dtb_u_u811; B_dData_dPair.f_Pair_second = dtb_u_u819 } in dtb_u_u821))))))) dtb_u_u798) dtb_u_u808) in (let dtb_u_u832 = (((v_mapEff_u_udirect (fun (dtb_u_u831 : (Frontend_dPackages_dPkg.t_Package, int) B_dData_dPair.t_Pair) -> ((B_dEffect_dProcess.v_processWait dtb_u_u787) (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u831))))) dtb_u_u823) dtb_u_u808) in (let dtb_u_u834 = { B_dData_dPair.f_Pair_first = ((v_countFailures dtb_u_u799) dtb_u_u832); B_dData_dPair.f_Pair_second = dtb_u_u800 } in dtb_u_u834))))))
))

# 1013 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkMembersParallel_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u802 = { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = mc2 } in dtb_u_u802)
  | _ -> (let dtb_u_u823 = (((v_mapEff_u_udirect (fun (dtb_u_u811 : Frontend_dPackages_dPkg.t_Package) -> (Obj.repr ((fun (dtb_u_u816 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u819 = (((B_dEffect_dProcess.v_processSpawn_u_udirect nProcess) ((v_checkSpawnArgs mc2) (Frontend_dPackages_dPkg.v_packageDir dtb_u_u811))) dtb_u_u816) in (let dtb_u_u821 = { B_dData_dPair.f_Pair_first = dtb_u_u811; B_dData_dPair.f_Pair_second = dtb_u_u819 } in dtb_u_u821))))))) mc0) _u_ueffTok) in (let dtb_u_u832 = (((v_mapEff_u_udirect (fun (dtb_u_u831 : (Frontend_dPackages_dPkg.t_Package, int) B_dData_dPair.t_Pair) -> ((B_dEffect_dProcess.v_processWait nProcess) (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u831))))) dtb_u_u823) _u_ueffTok) in (let dtb_u_u834 = { B_dData_dPair.f_Pair_first = ((v_countFailures mc1) dtb_u_u832); B_dData_dPair.f_Pair_second = mc2 } in dtb_u_u834)))
))

# 999 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_runMemberLayers = (fun (dtb_u_u836 : string) (dtb_u_u837 : string) (dtb_u_u838 : string) (dtb_u_u839 : string) (dtb_u_u840 : string) (dtb_u_u841 : string) (dtb_u_u842 : string) (dtb_u_u851 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List B_dData_dList.t_List) (dtb_u_u852 : int) (dtb_u_u853 : t_CliOpts) -> (match dtb_u_u851 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u854, dtb_u_u855) -> (Obj.repr ((fun (dtb_u_u860 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u863 = (((((((((((v_checkMembersParallel_u_udirect dtb_u_u836) dtb_u_u837) dtb_u_u838) dtb_u_u839) dtb_u_u840) dtb_u_u841) dtb_u_u842) dtb_u_u854) dtb_u_u852) dtb_u_u853) dtb_u_u860) in ((Obj.magic ((((((((((v_runMemberLayers dtb_u_u836) dtb_u_u837) dtb_u_u838) dtb_u_u839) dtb_u_u840) dtb_u_u841) dtb_u_u842) dtb_u_u855) (B_dData_dPair.v_firstOf dtb_u_u863)) (B_dData_dPair.v_secondOf dtb_u_u863))) dtb_u_u860)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u865 = { B_dData_dPair.f_Pair_first = dtb_u_u852; B_dData_dPair.f_Pair_second = dtb_u_u853 } in (Obj.repr ((fun (dtb_u_u866 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u865))))
  | _ -> failwith "DT: impossible branch"
))
# 999 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_runMemberLayers_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u854, dtb_u_u855) -> (let dtb_u_u863 = (((((((((((v_checkMembersParallel_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u854) mc1) mc2) _u_ueffTok) in ((Obj.magic ((((((((((v_runMemberLayers nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u855) (B_dData_dPair.v_firstOf dtb_u_u863)) (B_dData_dPair.v_secondOf dtb_u_u863))) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u865 = { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = mc2 } in dtb_u_u865)
  | _ -> failwith "DT: impossible branch"
))

# 993 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkMemberLayers = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (members : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (code : int) (o : t_CliOpts) -> (match (((Loader_dClosure.v_topoLayers v_packageNameOf) v_packageDepsOf) members) with
  | Base_dDiag.C_Check_ErrC (dtb__159) -> ((v_memberCycleError nConsole) o)
  | Base_dDiag.C_Check_OkC (dtb__160) -> ((((((((((v_runMemberLayers nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb__160) code) o)
  | _ -> failwith "DT: impossible branch"
))

# 993 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkMemberLayers_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (members : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (code : int) (o : t_CliOpts) _u_ueffTok -> (match (((Loader_dClosure.v_topoLayers v_packageNameOf) v_packageDepsOf) members) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u885) -> ((Obj.magic ((v_memberCycleError nConsole) o)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u886) -> ((Obj.magic ((((((((((v_runMemberLayers nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u886) code) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1247 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_workspaceMultiOut = (fun (workspace : Frontend_dPackages_dPkg.t_Workspace) -> (match (workspace).Frontend_dPackages_dPkg.f_Workspace_workspaceRoot with
  | B_dData_dMaybe.C_Maybe_Just (dtb__161) -> (v_isWorkspaceRoot dtb__161)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
))

# 1255 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isSingleLibraryPackage = (fun (dtb_u_u889 : string) (dtb_u_u892 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match dtb_u_u892 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u893, dtb_u_u894) -> (match dtb_u_u894 with
  | B_dData_dList.C_List_Nil -> (Obj.repr ((fun (dtb_u_u899 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u902 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u889) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u893)) dtb_u_u899) in (let dtb_u_u904 = (B_dData_dBool.v_not dtb_u_u902) in dtb_u_u904)))))
  | _ -> (let dtb_u_u907 = false in (Obj.repr ((fun (dtb_u_u908 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u907))))
)
  | _ -> (let dtb_u_u910 = false in (Obj.repr ((fun (dtb_u_u911 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u910))))
))

# 1255 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isSingleLibraryPackage_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u893, dtb_u_u894) -> (match dtb_u_u894 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u902 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u893)) _u_ueffTok) in (let dtb_u_u904 = (B_dData_dBool.v_not dtb_u_u902) in dtb_u_u904))
  | _ -> (let dtb_u_u907 = false in dtb_u_u907)
)
  | _ -> (let dtb_u_u910 = false in dtb_u_u910)
))

# 1262 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_libraryOnlyMessage = (fun (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> "no package to build"
  | B_dData_dList.C_List__x58__x58_ (dtb__166, dtb__167) -> (String.concat "" ["library package "; (Frontend_dPackages_dPkg.v_packageName dtb__166); " has no app/Main.vuna (an executable package is required; use check for libraries)"])
  | _ -> failwith "DT: impossible branch"
))

# 1274 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_findPackageByName = (fun (mc0 : string) (mc1 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__168, dtb__169) -> (if ((Frontend_dPackages_dPkg.v_packageName dtb__168) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__168)) else ((v_findPackageByName mc0) dtb__169))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1267 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_selectBuildTargets = (fun (mc0 : string B_dData_dMaybe.t_Maybe) (mc1 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__170) -> (match ((v_findPackageByName dtb__170) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_err ("no such package in workspace: " ^ dtb__170))
  | B_dData_dMaybe.C_Maybe_Just (dtb__171) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb__171, B_dData_dList.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (mc1))
  | _ -> failwith "DT: impossible branch"
))

# 1291 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildNativeOne = (fun (dtb_u_u923 : string) (dtb_u_u924 : string) (dtb_u_u925 : string) (dtb_u_u926 : string) (dtb_u_u932 : bool) (dtb_u_u933 : bool) (dtb_u_u934 : string B_dData_dMaybe.t_Maybe) (dtb_u_u935 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u936 : t_CliOpts) -> (let dtb_u_u937 = (Frontend_dPackages_dPkg.v_packageName dtb_u_u935) in (let dtb_u_u938 = (match dtb_u_u934 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1010) -> (if dtb_u_u933 then (String.concat "" [dtb_u_u1010; "/"; dtb_u_u937]) else dtb_u_u1010)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u935) ^ "/.output")
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u939 = (dtb_u_u938 ^ "/build.sh") in (let dtb_u_u940 = (dtb_u_u938 ^ "/bin") in (let dtb_u_u941 = (String.concat "" [dtb_u_u940; "/"; dtb_u_u937]) in (Obj.repr ((fun (dtb_u_u946 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u949 = (((((((((Driver_dTarget.v_compileBackend_u_udirect dtb_u_u923) dtb_u_u925) dtb_u_u926) ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u936).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u935))) "native") (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u935)) true) dtb_u_u938) dtb_u_u946) in (match dtb_u_u949 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u950) -> ((Obj.magic ((((v_printDiag dtb_u_u923) dtb_u_u924) dtb_u_u936) dtb_u_u950)) dtb_u_u946)
  | Base_dDiag.C_Check_OkC (dtb_u_u951) -> (let dtb_u_u952 = (B_dData_dPair.v_firstOf dtb_u_u951) in (let dtb_u_u960 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u923) dtb_u_u939) ((Driver_dTargetBuild.v_nativeBuildScript dtb_u_u937) dtb_u_u952)) dtb_u_u946) in (if dtb_u_u932 then (let dtb_u_u968 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u924) (String.concat "" ["wrote "; dtb_u_u939; "\n"])) dtb_u_u946) in (let dtb_u_u970 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = dtb_u_u936 } in dtb_u_u970)) else (let dtb_u_u979 = ((((Driver_dCompile.v_ensureDirPath_u_udirect dtb_u_u923) dtb_u_u926) dtb_u_u940) dtb_u_u946) in (let dtb_u_u987 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect dtb_u_u926) dtb_u_u938) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", B_dData_dList.C_List_Nil))))) dtb_u_u946) in (if (dtb_u_u987 = 0) then (let dtb_u_u995 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u924) (String.concat "" ["wrote "; dtb_u_u941; "\n"])) dtb_u_u946) in (let dtb_u_u997 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = dtb_u_u936 } in dtb_u_u997)) else (let dtb_u_u1006 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u924) (String.concat "" ["native link failed: cc exited "; (string_of_int dtb_u_u987); "\n"])) dtb_u_u946) in (let dtb_u_u1008 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = dtb_u_u936 } in dtb_u_u1008))))))))
  | _ -> failwith "DT: impossible branch"
)))))))))))

# 1291 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildNativeOne_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u937 = (Frontend_dPackages_dPkg.v_packageName pkg) in (let dtb_u_u938 = (match outM with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1010) -> (if multiOut then (String.concat "" [dtb_u_u1010; "/"; dtb_u_u937]) else dtb_u_u1010)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/.output")
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u939 = (dtb_u_u938 ^ "/build.sh") in (let dtb_u_u940 = (dtb_u_u938 ^ "/bin") in (let dtb_u_u941 = (String.concat "" [dtb_u_u940; "/"; dtb_u_u937]) in (let dtb_u_u949 = (((((((((Driver_dTarget.v_compileBackend_u_udirect nFs) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext pkg))) "native") (Frontend_dPackages_dPkg.v_packageEntry pkg)) true) dtb_u_u938) _u_ueffTok) in (match dtb_u_u949 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u950) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u950)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u951) -> (let dtb_u_u952 = (B_dData_dPair.v_firstOf dtb_u_u951) in (let dtb_u_u960 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) dtb_u_u939) ((Driver_dTargetBuild.v_nativeBuildScript dtb_u_u937) dtb_u_u952)) _u_ueffTok) in (if noCompile then (let dtb_u_u968 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["wrote "; dtb_u_u939; "\n"])) _u_ueffTok) in (let dtb_u_u970 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = o } in dtb_u_u970)) else (let dtb_u_u979 = ((((Driver_dCompile.v_ensureDirPath_u_udirect nFs) nProcess) dtb_u_u940) _u_ueffTok) in (let dtb_u_u987 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect nProcess) dtb_u_u938) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", B_dData_dList.C_List_Nil))))) _u_ueffTok) in (if (dtb_u_u987 = 0) then (let dtb_u_u995 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["wrote "; dtb_u_u941; "\n"])) _u_ueffTok) in (let dtb_u_u997 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = o } in dtb_u_u997)) else (let dtb_u_u1006 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["native link failed: cc exited "; (string_of_int dtb_u_u987); "\n"])) _u_ueffTok) in (let dtb_u_u1008 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = o } in dtb_u_u1008))))))))
  | _ -> failwith "DT: impossible branch"
))))))))

# 1383 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_wasmBuildScript = (fun (optLevel : int) -> (let assemble = "wasm-tools parse main.wat -o main.wasm\n" in (if (optLevel <= 0) then ("#!/bin/sh\nset -eu\ncd \"$(dirname \"$0\")\"\n" ^ assemble) else (let features = "--enable-gc --enable-bulk-memory --enable-tail-call --enable-reference-types" in (let level = (string_of_int optLevel) in (let optimize = (String.concat "" ["if ! wasm-opt "; features; " -g -O"; level; " main.wasm -o main.wasm.tmp 2>opt.log; then\n  cat opt.log >&2\n  rm -f opt.log main.wasm.tmp\n  exit 1\nfi\nrm -f opt.log\nmv main.wasm.tmp main.wasm\n"]) in (String.concat "" ["#!/bin/sh\nset -eu\ncd \"$(dirname \"$0\")\"\n"; assemble; optimize])))))))

# 1479 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileCodegen = (fun (dtb_u_u1016 : string) (dtb_u_u1017 : string) (dtb_u_u1018 : string) (dtb_u_u1019 : string) (dtb_u_u1020 : string) (dtb_u_u1027 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1028 : string) (dtb_u_u1029 : string) (dtb_u_u1030 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1035 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1038 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u1016) dtb_u_u1017) dtb_u_u1018) dtb_u_u1019) dtb_u_u1020) dtb_u_u1027) dtb_u_u1028) true) dtb_u_u1029) dtb_u_u1035) in (match dtb_u_u1038 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1039) -> ((Obj.magic ((((v_printDiag dtb_u_u1016) dtb_u_u1017) dtb_u_u1030) dtb_u_u1039)) dtb_u_u1035)
  | Base_dDiag.C_Check_OkC (dtb_u_u1040) -> (let dtb_u_u1042 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = dtb_u_u1030 } in dtb_u_u1042)
  | _ -> failwith "DT: impossible branch"
))))))

# 1479 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileCodegen_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1038 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) entry) true) outDir) _u_ueffTok) in (match dtb_u_u1038 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1039) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1039)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1040) -> (let dtb_u_u1042 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = o } in dtb_u_u1042)
  | _ -> failwith "DT: impossible branch"
)))

# 1489 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildLinked = (fun (dtb_u_u1044 : string) (dtb_u_u1045 : string) (dtb_u_u1046 : string) (dtb_u_u1047 : string) (dtb_u_u1053 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1054 : string) (dtb_u_u1055 : string) (dtb_u_u1056 : string) (dtb_u_u1057 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1062 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1065 = ((((Driver_dCompile.v_ensureDirPath_u_udirect dtb_u_u1044) dtb_u_u1047) (dtb_u_u1055 ^ "/bin")) dtb_u_u1062) in (let dtb_u_u1073 = (((((Driver_dCompile.v_runBuildScript_u_udirect dtb_u_u1047) dtb_u_u1055) ("bin/" ^ dtb_u_u1056)) dtb_u_u1056) dtb_u_u1062) in (match dtb_u_u1073 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1074) -> ((Obj.magic ((((v_printDiag dtb_u_u1044) dtb_u_u1045) dtb_u_u1057) dtb_u_u1074)) dtb_u_u1062)
  | Base_dDiag.C_Check_OkC (dtb_u_u1075) -> (let dtb_u_u1083 = (((((((Driver_dCompile.v_writeBuildMeta_u_udirect dtb_u_u1044) dtb_u_u1046) dtb_u_u1055) dtb_u_u1053) dtb_u_u1054) true) dtb_u_u1062) in (let dtb_u_u1091 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1045) (String.concat "" ["built "; dtb_u_u1055; "/bin/"; dtb_u_u1056; "\n"])) dtb_u_u1062) in (let dtb_u_u1093 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = dtb_u_u1057 } in dtb_u_u1093)))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1489 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildLinked_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (outDir : string) (name : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1065 = ((((Driver_dCompile.v_ensureDirPath_u_udirect nFs) nProcess) (outDir ^ "/bin")) _u_ueffTok) in (let dtb_u_u1073 = (((((Driver_dCompile.v_runBuildScript_u_udirect nProcess) outDir) ("bin/" ^ name)) name) _u_ueffTok) in (match dtb_u_u1073 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1074) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1074)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1075) -> (let dtb_u_u1083 = (((((((Driver_dCompile.v_writeBuildMeta_u_udirect nFs) nEnv) outDir) ctx) entry) true) _u_ueffTok) in (let dtb_u_u1091 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["built "; outDir; "/bin/"; name; "\n"])) _u_ueffTok) in (let dtb_u_u1093 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = o } in dtb_u_u1093)))
  | _ -> failwith "DT: impossible branch"
))))

# 1440 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildDefault = (fun (dtb_u_u1095 : string) (dtb_u_u1096 : string) (dtb_u_u1097 : string) (dtb_u_u1098 : string) (dtb_u_u1099 : string) (dtb_u_u1106 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1107 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1108 : string) (dtb_u_u1109 : string) (dtb_u_u1110 : t_CliOpts) -> (let dtb_u_u1111 = ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u1106) ^ "/.output") in (let dtb_u_u1112 = (String.concat "" [dtb_u_u1111; "/bin/"; dtb_u_u1109]) in (Obj.repr ((fun (dtb_u_u1117 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1120 = (((((((Driver_dCompile.v_metaUpToDate_u_udirect dtb_u_u1095) dtb_u_u1098) dtb_u_u1111) dtb_u_u1107) dtb_u_u1108) dtb_u_u1112) dtb_u_u1117) in (if dtb_u_u1120 then (let dtb_u_u1128 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1096) (String.concat "" ["up to date: "; dtb_u_u1112; "\n"])) dtb_u_u1117) in (let dtb_u_u1130 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = dtb_u_u1110 } in dtb_u_u1130)) else (let dtb_u_u1139 = (((B_dEffect_dFs.v_fsRemoveTree_u_udirect dtb_u_u1095) dtb_u_u1111) dtb_u_u1117) in (let dtb_u_u1147 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u1095) dtb_u_u1096) dtb_u_u1097) dtb_u_u1098) dtb_u_u1099) dtb_u_u1107) dtb_u_u1108) true) dtb_u_u1111) dtb_u_u1117) in (match dtb_u_u1147 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1148) -> ((Obj.magic ((((v_printDiag dtb_u_u1095) dtb_u_u1096) dtb_u_u1110) dtb_u_u1148)) dtb_u_u1117)
  | Base_dDiag.C_Check_OkC (dtb_u_u1149) -> ((Obj.magic (((((((((v_buildLinked dtb_u_u1095) dtb_u_u1096) dtb_u_u1098) dtb_u_u1099) dtb_u_u1107) dtb_u_u1108) dtb_u_u1111) dtb_u_u1109) dtb_u_u1110)) dtb_u_u1117)
  | _ -> failwith "DT: impossible branch"
)))))))))))

# 1440 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildDefault_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (name : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1111 = ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/.output") in (let dtb_u_u1112 = (String.concat "" [dtb_u_u1111; "/bin/"; name]) in (let dtb_u_u1120 = (((((((Driver_dCompile.v_metaUpToDate_u_udirect nFs) nEnv) dtb_u_u1111) ctx) entry) dtb_u_u1112) _u_ueffTok) in (if dtb_u_u1120 then (let dtb_u_u1128 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["up to date: "; dtb_u_u1112; "\n"])) _u_ueffTok) in (let dtb_u_u1130 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = o } in dtb_u_u1130)) else (let dtb_u_u1139 = (((B_dEffect_dFs.v_fsRemoveTree_u_udirect nFs) dtb_u_u1111) _u_ueffTok) in (let dtb_u_u1147 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) entry) true) dtb_u_u1111) _u_ueffTok) in (match dtb_u_u1147 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1148) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1148)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1149) -> ((Obj.magic (((((((((v_buildLinked nFs) nConsole) nEnv) nProcess) ctx) entry) dtb_u_u1111) name) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))))))

# 1460 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildExplicit = (fun (dtb_u_u1150 : string) (dtb_u_u1151 : string) (dtb_u_u1152 : string) (dtb_u_u1153 : string) (dtb_u_u1154 : string) (dtb_u_u1161 : string) (dtb_u_u1162 : bool) (dtb_u_u1163 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1164 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1165 : string) (dtb_u_u1166 : t_CliOpts) -> (let dtb_u_u1167 = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1163) in (let dtb_u_u1168 = (if dtb_u_u1162 then (String.concat "" [dtb_u_u1161; "/"; dtb_u_u1167]) else dtb_u_u1161) in (let dtb_u_u1169 = (String.concat "" [dtb_u_u1168; "/bin/"; dtb_u_u1167]) in (Obj.repr ((fun (dtb_u_u1174 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1177 = (((((((Driver_dCompile.v_metaUpToDate_u_udirect dtb_u_u1150) dtb_u_u1153) dtb_u_u1168) dtb_u_u1164) dtb_u_u1165) dtb_u_u1169) dtb_u_u1174) in (if dtb_u_u1177 then (let dtb_u_u1185 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1151) (String.concat "" ["up to date: "; dtb_u_u1169; "\n"])) dtb_u_u1174) in (let dtb_u_u1187 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = dtb_u_u1166 } in dtb_u_u1187)) else (let dtb_u_u1196 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect dtb_u_u1150) dtb_u_u1151) dtb_u_u1152) dtb_u_u1153) dtb_u_u1154) dtb_u_u1164) dtb_u_u1165) true) dtb_u_u1168) dtb_u_u1174) in (match dtb_u_u1196 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1197) -> ((Obj.magic ((((v_printDiag dtb_u_u1150) dtb_u_u1151) dtb_u_u1166) dtb_u_u1197)) dtb_u_u1174)
  | Base_dDiag.C_Check_OkC (dtb_u_u1198) -> ((Obj.magic (((((((((v_buildLinked dtb_u_u1150) dtb_u_u1151) dtb_u_u1153) dtb_u_u1154) dtb_u_u1164) dtb_u_u1165) dtb_u_u1168) dtb_u_u1167) dtb_u_u1166)) dtb_u_u1174)
  | _ -> failwith "DT: impossible branch"
)))))))))))

# 1460 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildExplicit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (out : string) (multiOut : bool) (pkg : Frontend_dPackages_dPkg.t_Package) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1167 = (Frontend_dPackages_dPkg.v_packageName pkg) in (let dtb_u_u1168 = (if multiOut then (String.concat "" [out; "/"; dtb_u_u1167]) else out) in (let dtb_u_u1169 = (String.concat "" [dtb_u_u1168; "/bin/"; dtb_u_u1167]) in (let dtb_u_u1177 = (((((((Driver_dCompile.v_metaUpToDate_u_udirect nFs) nEnv) dtb_u_u1168) ctx) entry) dtb_u_u1169) _u_ueffTok) in (if dtb_u_u1177 then (let dtb_u_u1185 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["up to date: "; dtb_u_u1169; "\n"])) _u_ueffTok) in (let dtb_u_u1187 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = o } in dtb_u_u1187)) else (let dtb_u_u1196 = ((((((((((Driver_dCompile.v_compileToDir_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ctx) entry) true) dtb_u_u1168) _u_ueffTok) in (match dtb_u_u1196 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1197) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1197)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1198) -> ((Obj.magic (((((((((v_buildLinked nFs) nConsole) nEnv) nProcess) ctx) entry) dtb_u_u1168) dtb_u_u1167) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))))))

# 1506 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripDotSlash = (fun (s : string) -> (if ((B_dData_dString.v_startsWith "./") s) then (((B_dData_dString.v_substring (bi_natFromInt 2)) (bi_natFromInt ((String.length s) - 2))) s) else s))

# 1116 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isPackageEntryPath = (fun (dtb_u_u1200 : string) (dtb_u_u1203 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1204 : string) -> (match (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1203) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1206 = false in (Obj.repr ((fun (dtb_u_u1207 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1206))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1208) -> (Obj.repr ((fun (dtb_u_u1213 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1216 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect dtb_u_u1200) dtb_u_u1204) dtb_u_u1213) in (let dtb_u_u1218 = ((v_stripDotSlash dtb_u_u1216) = (v_stripDotSlash (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1208))) in dtb_u_u1218)))))
  | _ -> failwith "DT: impossible branch"
))

# 1116 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isPackageEntryPath_u_udirect = (fun (nEnv : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1206 = false in dtb_u_u1206)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1208) -> (let dtb_u_u1216 = (((Frontend_dPackages_dPkg.v_absolutePath_u_udirect nEnv) path) _u_ueffTok) in (let dtb_u_u1218 = ((v_stripDotSlash dtb_u_u1216) = (v_stripDotSlash (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1208))) in dtb_u_u1218))
  | _ -> failwith "DT: impossible branch"
))

# 1110 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isModuleFileEntry = (fun (dtb_u_u1220 : string) (dtb_u_u1221 : string) (dtb_u_u1222 : string) (dtb_u_u1227 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1228 : string) -> (Obj.repr ((fun (dtb_u_u1233 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1236 = ((((v_isPackageEntryPath_u_udirect dtb_u_u1221) dtb_u_u1227) dtb_u_u1228) dtb_u_u1233) in (if dtb_u_u1236 then (let dtb_u_u1238 = false in dtb_u_u1238) else ((Obj.magic ((((Driver_dDt.v_dtFileHasModuleHeader dtb_u_u1220) dtb_u_u1221) dtb_u_u1222) dtb_u_u1228)) dtb_u_u1233)))))))

# 1110 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_isModuleFileEntry_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) _u_ueffTok -> (let dtb_u_u1236 = ((((v_isPackageEntryPath_u_udirect nEnv) ctx) path) _u_ueffTok) in (if dtb_u_u1236 then (let dtb_u_u1238 = false in dtb_u_u1238) else ((Obj.magic ((((Driver_dDt.v_dtFileHasModuleHeader nFs) nEnv) nProcess) path)) _u_ueffTok))))

# 1511 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_ownedByFile = (fun (path : string) (d : Base_dDiag.t_Diagnostic) -> ((v_stripDotSlash (Base_dDiag.v_diagFileOf d)) = (v_stripDotSlash path)))

# 1127 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkModuleFileEntry = (fun (dtb_u_u1242 : string) (dtb_u_u1243 : string) (dtb_u_u1244 : string) (dtb_u_u1245 : string) (dtb_u_u1251 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1252 : string) (dtb_u_u1253 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1258 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1261 = ((((((Driver_dDt.v_dtCheckModuleFile_u_udirect dtb_u_u1242) dtb_u_u1244) dtb_u_u1245) dtb_u_u1251) dtb_u_u1252) dtb_u_u1258) in (match dtb_u_u1261 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1262) -> ((Obj.magic ((((v_printDiag dtb_u_u1242) dtb_u_u1243) dtb_u_u1253) dtb_u_u1262)) dtb_u_u1258)
  | Base_dDiag.C_Check_OkC (dtb_u_u1263) -> (let dtb_u_u1264 = ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1252)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1263)) in (let dtb_u_u1265 = (if (if (dtb_u_u1253).f_CliOpts_optShowWarnings then true else (dtb_u_u1253).f_CliOpts_optDenyWarnings) then dtb_u_u1264 else B_dData_dList.C_List_Nil) in (let dtb_u_u1273 = ((((((v_printDiagList_u_udirect dtb_u_u1242) dtb_u_u1243) dtb_u_u1253) "") dtb_u_u1265) dtb_u_u1258) in (let dtb_u_u1275 = { B_dData_dPair.f_Pair_first = (if (if (dtb_u_u1253).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1264) > 0) else false) then 1 else 0); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1273) } in dtb_u_u1275))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1127 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkModuleFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1261 = ((((((Driver_dDt.v_dtCheckModuleFile_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1261 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1262) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1262)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1263) -> (let dtb_u_u1264 = ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1263)) in (let dtb_u_u1265 = (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then dtb_u_u1264 else B_dData_dList.C_List_Nil) in (let dtb_u_u1273 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1265) _u_ueffTok) in (let dtb_u_u1275 = { B_dData_dPair.f_Pair_first = (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1264) > 0) else false) then 1 else 0); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1273) } in dtb_u_u1275))))
  | _ -> failwith "DT: impossible branch"
)))

# 1142 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkEntryFile = (fun (dtb_u_u1277 : string) (dtb_u_u1278 : string) (dtb_u_u1279 : string) (dtb_u_u1280 : string) (dtb_u_u1286 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1287 : string) (dtb_u_u1288 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1293 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1296 = ((((((Driver_dDt.v_dtCheck_u_udirect dtb_u_u1277) dtb_u_u1279) dtb_u_u1280) dtb_u_u1286) dtb_u_u1287) dtb_u_u1293) in (match dtb_u_u1296 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1297) -> (if (dtb_u_u1288).f_CliOpts_optContinueOnError then (let dtb_u_u1305 = ((((((Driver_dDt.v_dtCheckRecovering_u_udirect dtb_u_u1277) dtb_u_u1279) dtb_u_u1280) dtb_u_u1286) dtb_u_u1287) dtb_u_u1293) in (match dtb_u_u1305 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1306) -> (let dtb_u_u1307 = ((v_takeDiags (dtb_u_u1288).f_CliOpts_optMaxErrors) dtb_u_u1306) in (let dtb_u_u1315 = ((((((v_printDiagList_u_udirect dtb_u_u1277) dtb_u_u1278) dtb_u_u1288) "") dtb_u_u1307) dtb_u_u1293) in (if ((B_dData_dList.v_length dtb_u_u1307) = 0) then ((Obj.magic ((((v_printDiag dtb_u_u1277) dtb_u_u1278) (B_dData_dPair.v_secondOf dtb_u_u1315)) dtb_u_u1297)) dtb_u_u1293) else (let dtb_u_u1317 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1315) } in dtb_u_u1317))))
  | Base_dDiag.C_Check_ErrC (dtb_u_u1319) -> ((Obj.magic ((((v_printDiag dtb_u_u1277) dtb_u_u1278) dtb_u_u1288) dtb_u_u1297)) dtb_u_u1293)
  | _ -> failwith "DT: impossible branch"
)) else ((Obj.magic ((((v_printDiag dtb_u_u1277) dtb_u_u1278) dtb_u_u1288) dtb_u_u1297)) dtb_u_u1293))
  | Base_dDiag.C_Check_OkC (dtb_u_u1320) -> (let dtb_u_u1321 = ((B_dData_dList.v_filter (v_ownedByFile dtb_u_u1287)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1320)) in (let dtb_u_u1322 = (if (if (dtb_u_u1288).f_CliOpts_optShowWarnings then true else (dtb_u_u1288).f_CliOpts_optDenyWarnings) then dtb_u_u1321 else B_dData_dList.C_List_Nil) in (let dtb_u_u1330 = ((((((v_printDiagList_u_udirect dtb_u_u1277) dtb_u_u1278) dtb_u_u1288) "") dtb_u_u1322) dtb_u_u1293) in (let dtb_u_u1332 = { B_dData_dPair.f_Pair_first = (if (if (dtb_u_u1288).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1321) > 0) else false) then 1 else 0); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1330) } in dtb_u_u1332))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1142 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkEntryFile_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (path : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1296 = ((((((Driver_dDt.v_dtCheck_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1296 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1297) -> (if (o).f_CliOpts_optContinueOnError then (let dtb_u_u1305 = ((((((Driver_dDt.v_dtCheckRecovering_u_udirect nFs) nEnv) nProcess) ctx) path) _u_ueffTok) in (match dtb_u_u1305 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1306) -> (let dtb_u_u1307 = ((v_takeDiags (o).f_CliOpts_optMaxErrors) dtb_u_u1306) in (let dtb_u_u1315 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1307) _u_ueffTok) in (if ((B_dData_dList.v_length dtb_u_u1307) = 0) then ((Obj.magic ((((v_printDiag nFs) nConsole) (B_dData_dPair.v_secondOf dtb_u_u1315)) dtb_u_u1297)) _u_ueffTok) else (let dtb_u_u1317 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1315) } in dtb_u_u1317))))
  | Base_dDiag.C_Check_ErrC (dtb_u_u1319) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1297)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)) else ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1297)) _u_ueffTok))
  | Base_dDiag.C_Check_OkC (dtb_u_u1320) -> (let dtb_u_u1321 = ((B_dData_dList.v_filter (v_ownedByFile path)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1320)) in (let dtb_u_u1322 = (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then dtb_u_u1321 else B_dData_dList.C_List_Nil) in (let dtb_u_u1330 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1322) _u_ueffTok) in (let dtb_u_u1332 = { B_dData_dPair.f_Pair_first = (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1321) > 0) else false) then 1 else 0); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1330) } in dtb_u_u1332))))
  | _ -> failwith "DT: impossible branch"
)))

# 1094 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkFileEntry = (fun (dtb_u_u1334 : string) (dtb_u_u1335 : string) (dtb_u_u1336 : string) (dtb_u_u1337 : string) (dtb_u_u1343 : string) (dtb_u_u1344 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1349 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1352 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect dtb_u_u1334) dtb_u_u1336) dtb_u_u1343) dtb_u_u1349) in (match dtb_u_u1352 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1353) -> ((Obj.magic ((((v_printDiag dtb_u_u1334) dtb_u_u1335) dtb_u_u1344) dtb_u_u1353)) dtb_u_u1349)
  | Base_dDiag.C_Check_OkC (dtb_u_u1354) -> (let dtb_u_u1355 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1344).f_CliOpts_optRelease) dtb_u_u1354) in (let dtb_u_u1356 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1355)) dtb_u_u1344) in (let dtb_u_u1364 = ((((((v_isModuleFileEntry_u_udirect dtb_u_u1334) dtb_u_u1336) dtb_u_u1337) dtb_u_u1355) dtb_u_u1343) dtb_u_u1349) in (if dtb_u_u1364 then ((Obj.magic (((((((v_checkModuleFileEntry dtb_u_u1334) dtb_u_u1335) dtb_u_u1336) dtb_u_u1337) dtb_u_u1355) dtb_u_u1343) dtb_u_u1356)) dtb_u_u1349) else ((Obj.magic (((((((v_checkEntryFile dtb_u_u1334) dtb_u_u1335) dtb_u_u1336) dtb_u_u1337) dtb_u_u1355) dtb_u_u1343) dtb_u_u1356)) dtb_u_u1349)))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1094 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (path : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1352 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect nFs) nEnv) path) _u_ueffTok) in (match dtb_u_u1352 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1353) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1353)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1354) -> (let dtb_u_u1355 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1354) in (let dtb_u_u1356 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1355)) o) in (let dtb_u_u1364 = ((((((v_isModuleFileEntry_u_udirect nFs) nEnv) nProcess) dtb_u_u1355) path) _u_ueffTok) in (if dtb_u_u1364 then ((Obj.magic (((((((v_checkModuleFileEntry nFs) nConsole) nEnv) nProcess) dtb_u_u1355) path) dtb_u_u1356)) _u_ueffTok) else ((Obj.magic (((((((v_checkEntryFile nFs) nConsole) nEnv) nProcess) dtb_u_u1355) path) dtb_u_u1356)) _u_ueffTok)))))
  | _ -> failwith "DT: impossible branch"
)))

# 1515 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_ownedByPackage = (fun (pkg : Frontend_dPackages_dPkg.t_Package) (d : Base_dDiag.t_Diagnostic) -> (let dir = (v_stripDotSlash (Frontend_dPackages_dPkg.v_packageDir pkg)) in (let file = (v_stripDotSlash (Base_dDiag.v_diagFileOf d)) in (let prefix = (if (if (dir = ".") then true else (dir = "")) then "" else (dir ^ "/")) in (if (if ((B_dData_dString.v_startsWith (prefix ^ "lib/")) file) then true else ((B_dData_dString.v_startsWith (prefix ^ "app/")) file)) then true else ((B_dData_dString.v_startsWith (prefix ^ "test/")) file))))))

# 1526 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishWarnings = (fun (dtb_u_u1370 : string) (dtb_u_u1371 : string) (dtb_u_u1375 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (dtb_u_u1376 : int) (dtb_u_u1377 : t_CliOpts) -> (let dtb_u_u1378 = (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1375) in (let dtb_u_u1379 = (if (if (dtb_u_u1377).f_CliOpts_optShowWarnings then true else (dtb_u_u1377).f_CliOpts_optDenyWarnings) then dtb_u_u1378 else B_dData_dList.C_List_Nil) in (Obj.repr ((fun (dtb_u_u1384 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1387 = ((((((v_printDiagList_u_udirect dtb_u_u1370) dtb_u_u1371) dtb_u_u1377) "") dtb_u_u1379) dtb_u_u1384) in (let dtb_u_u1389 = { B_dData_dPair.f_Pair_first = (if (if (dtb_u_u1377).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1378) > 0) else false) then 1 else dtb_u_u1376); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1387) } in dtb_u_u1389))))))))

# 1526 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishWarnings_u_udirect = (fun (nFs : string) (nConsole : string) (warns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (code : int) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1378 = (Base_dDiagnostics_dSink.v_dedupeWarnings warns) in (let dtb_u_u1379 = (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then dtb_u_u1378 else B_dData_dList.C_List_Nil) in (let dtb_u_u1387 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1379) _u_ueffTok) in (let dtb_u_u1389 = { B_dData_dPair.f_Pair_first = (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1378) > 0) else false) then 1 else code); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1387) } in dtb_u_u1389)))))

# 1537 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishWarningsDir = (fun (dtb_u_u1391 : string) (dtb_u_u1392 : string) (dtb_u_u1393 : string) (dtb_u_u1398 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (dtb_u_u1399 : t_CliOpts) (dtb_u_u1400 : string) (dtb_u_u1401 : int) -> (let dtb_u_u1402 = (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u1398) in (let dtb_u_u1403 = (if (if (dtb_u_u1399).f_CliOpts_optShowWarnings then true else (dtb_u_u1399).f_CliOpts_optDenyWarnings) then dtb_u_u1402 else B_dData_dList.C_List_Nil) in (Obj.repr ((fun (dtb_u_u1408 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1411 = ((((((v_printDiagList_u_udirect dtb_u_u1391) dtb_u_u1392) dtb_u_u1399) "") dtb_u_u1403) dtb_u_u1408) in (if (if (dtb_u_u1399).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1402) > 0) else false) then (let dtb_u_u1419 = (((B_dEffect_dFs.v_fsRemoveTree_u_udirect dtb_u_u1391) dtb_u_u1400) dtb_u_u1408) in (let dtb_u_u1421 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1411) } in dtb_u_u1421)) else (let dtb_u_u1424 = { B_dData_dPair.f_Pair_first = dtb_u_u1401; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1411) } in dtb_u_u1424)))))))))

# 1537 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_finishWarningsDir_u_udirect = (fun (nFs : string) (nConsole : string) (nProcess : string) (warns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (o : t_CliOpts) (dir : string) (code : int) _u_ueffTok -> (let dtb_u_u1402 = (Base_dDiagnostics_dSink.v_dedupeWarnings warns) in (let dtb_u_u1403 = (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then dtb_u_u1402 else B_dData_dList.C_List_Nil) in (let dtb_u_u1411 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) "") dtb_u_u1403) _u_ueffTok) in (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u1402) > 0) else false) then (let dtb_u_u1419 = (((B_dEffect_dFs.v_fsRemoveTree_u_udirect nFs) dir) _u_ueffTok) in (let dtb_u_u1421 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1411) } in dtb_u_u1421)) else (let dtb_u_u1424 = { B_dData_dPair.f_Pair_first = code; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1411) } in dtb_u_u1424))))))

# 853 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileFileEntry = (fun (dtb_u_u1426 : string) (dtb_u_u1427 : string) (dtb_u_u1428 : string) (dtb_u_u1429 : string) (dtb_u_u1430 : string) (dtb_u_u1437 : bool) (dtb_u_u1438 : string) (dtb_u_u1439 : string) (dtb_u_u1440 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1445 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1448 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect dtb_u_u1426) dtb_u_u1429) dtb_u_u1438) dtb_u_u1445) in (match dtb_u_u1448 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1449) -> ((Obj.magic ((((v_printDiag dtb_u_u1426) dtb_u_u1427) dtb_u_u1440) dtb_u_u1449)) dtb_u_u1445)
  | Base_dDiag.C_Check_OkC (dtb_u_u1450) -> (let dtb_u_u1451 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1440).f_CliOpts_optRelease) dtb_u_u1450) in (let dtb_u_u1452 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1451)) dtb_u_u1440) in (let dtb_u_u1460 = (((((((((((v_compileToTarget_u_udirect dtb_u_u1426) dtb_u_u1427) dtb_u_u1428) dtb_u_u1429) dtb_u_u1430) dtb_u_u1451) dtb_u_u1438) dtb_u_u1437) dtb_u_u1439) (dtb_u_u1440).f_CliOpts_optTarget) dtb_u_u1445) in (match dtb_u_u1460 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1461) -> ((Obj.magic ((((v_printDiag dtb_u_u1426) dtb_u_u1427) dtb_u_u1452) dtb_u_u1461)) dtb_u_u1445)
  | Base_dDiag.C_Check_OkC (dtb_u_u1462) -> ((Obj.magic (((((((v_finishWarningsDir dtb_u_u1426) dtb_u_u1427) dtb_u_u1430) (B_dData_dPair.v_secondOf dtb_u_u1462)) dtb_u_u1452) dtb_u_u1439) 0)) dtb_u_u1445)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))))))

# 853 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileFileEntry_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (entry : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1448 = ((((Frontend_dPackages_dPkg.v_contextForFile_u_udirect nFs) nEnv) entry) _u_ueffTok) in (match dtb_u_u1448 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1449) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1449)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1450) -> (let dtb_u_u1451 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) dtb_u_u1450) in (let dtb_u_u1452 = ((v_applyDiagConfig (Frontend_dPackages_dPkg.v_contextPackageOf dtb_u_u1451)) o) in (let dtb_u_u1460 = (((((((((((v_compileToTarget_u_udirect nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1451) entry) printResult) outDir) (o).f_CliOpts_optTarget) _u_ueffTok) in (match dtb_u_u1460 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1461) -> ((Obj.magic ((((v_printDiag nFs) nConsole) dtb_u_u1452) dtb_u_u1461)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1462) -> ((Obj.magic (((((((v_finishWarningsDir nFs) nConsole) nProcess) (B_dData_dPair.v_secondOf dtb_u_u1462)) dtb_u_u1452) outDir) 0)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 869 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compilePkgDir = (fun (dtb_u_u1463 : string) (dtb_u_u1464 : string) (dtb_u_u1465 : string) (dtb_u_u1466 : string) (dtb_u_u1467 : string) (dtb_u_u1474 : bool) (dtb_u_u1475 : string) (dtb_u_u1476 : string) (dtb_u_u1477 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1482 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1485 = (((((v_executablePackage_u_udirect dtb_u_u1463) dtb_u_u1466) "compile") dtb_u_u1475) dtb_u_u1482) in (match dtb_u_u1485 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1486) -> ((Obj.magic ((((v_printDiag dtb_u_u1463) dtb_u_u1464) dtb_u_u1477) dtb_u_u1486)) dtb_u_u1482)
  | Base_dDiag.C_Check_OkC (dtb_u_u1487) -> (let dtb_u_u1488 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1487))) dtb_u_u1477) in (let dtb_u_u1496 = (((((((((((v_compileToTarget_u_udirect dtb_u_u1463) dtb_u_u1464) dtb_u_u1465) dtb_u_u1466) dtb_u_u1467) ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1477).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1487))) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1487)) dtb_u_u1474) dtb_u_u1476) (dtb_u_u1477).f_CliOpts_optTarget) dtb_u_u1482) in (match dtb_u_u1496 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1497) -> ((Obj.magic ((((v_printDiag dtb_u_u1463) dtb_u_u1464) dtb_u_u1488) dtb_u_u1497)) dtb_u_u1482)
  | Base_dDiag.C_Check_OkC (dtb_u_u1498) -> ((Obj.magic (((((((v_finishWarningsDir dtb_u_u1463) dtb_u_u1464) dtb_u_u1467) (B_dData_dPair.v_secondOf dtb_u_u1498)) dtb_u_u1488) dtb_u_u1476) 0)) dtb_u_u1482)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))

# 869 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compilePkgDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (dir : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1485 = (((((v_executablePackage_u_udirect nFs) nEnv) "compile") dir) _u_ueffTok) in (match dtb_u_u1485 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1486) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1486)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1487) -> (let dtb_u_u1488 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1487))) o) in (let dtb_u_u1496 = (((((((((((v_compileToTarget_u_udirect nFs) nConsole) nClock) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1487))) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1487)) printResult) outDir) (o).f_CliOpts_optTarget) _u_ueffTok) in (match dtb_u_u1496 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1497) -> ((Obj.magic ((((v_printDiag nFs) nConsole) dtb_u_u1488) dtb_u_u1497)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1498) -> ((Obj.magic (((((((v_finishWarningsDir nFs) nConsole) nProcess) (B_dData_dPair.v_secondOf dtb_u_u1498)) dtb_u_u1488) outDir) 0)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 828 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileRun = (fun (dtb_u_u1499 : string) (dtb_u_u1500 : string) (dtb_u_u1501 : string) (dtb_u_u1502 : string) (dtb_u_u1503 : string) (dtb_u_u1510 : bool) (dtb_u_u1511 : string) (dtb_u_u1512 : string) (dtb_u_u1513 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1518 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1521 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1499) dtb_u_u1511) dtb_u_u1518) in (if dtb_u_u1521 then (let dtb_u_u1529 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u1499) dtb_u_u1511) dtb_u_u1518) in (if dtb_u_u1529 then ((Obj.magic (((((((((v_compilePkgDir dtb_u_u1499) dtb_u_u1500) dtb_u_u1501) dtb_u_u1502) dtb_u_u1503) dtb_u_u1510) dtb_u_u1511) dtb_u_u1512) dtb_u_u1513)) dtb_u_u1518) else ((Obj.magic (((((((((v_compileFileEntry dtb_u_u1499) dtb_u_u1500) dtb_u_u1501) dtb_u_u1502) dtb_u_u1503) dtb_u_u1510) dtb_u_u1511) dtb_u_u1512) dtb_u_u1513)) dtb_u_u1518))) else ((Obj.magic ((v_withOpts dtb_u_u1513) ((v_dtPathErr dtb_u_u1500) dtb_u_u1511))) dtb_u_u1518)))))))

# 828 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileRun_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (printResult : bool) (entry : string) (outDir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1521 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1521 then (let dtb_u_u1529 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1529 then ((Obj.magic (((((((((v_compilePkgDir nFs) nConsole) nClock) nEnv) nProcess) printResult) entry) outDir) o)) _u_ueffTok) else ((Obj.magic (((((((((v_compileFileEntry nFs) nConsole) nClock) nEnv) nProcess) printResult) entry) outDir) o)) _u_ueffTok))) else ((Obj.magic ((v_withOpts o) ((v_dtPathErr nConsole) entry))) _u_ueffTok))))

# 821 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileFinish = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : t_CliOpts) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__276) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts mc4) ((v_usageErr nConsole) mc0))
  | B_dData_dMaybe.C_Maybe_Just (dtb__277) -> (((((((((v_compileRun nFs) nConsole) nClock) nEnv) nProcess) mc1) dtb__276) dtb__277) mc4)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts mc4) ((v_usageErr nConsole) mc0))
  | _ -> failwith "DT: impossible branch"
))

# 821 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileFinish_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (mc0 : string) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dMaybe.t_Maybe) (mc4 : t_CliOpts) _u_ueffTok -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1546) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((v_withOpts mc4) ((v_usageErr nConsole) mc0))) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1547) -> ((Obj.magic (((((((((v_compileRun nFs) nConsole) nClock) nEnv) nProcess) mc1) dtb_u_u1546) dtb_u_u1547) mc4)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((v_withOpts mc4) ((v_usageErr nConsole) mc0))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 795 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_compileParse = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (printResult : bool) (entry : string B_dData_dMaybe.t_Maybe) (outDir : string B_dData_dMaybe.t_Maybe) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> (let nd_uscrut17 = args in (match nd_uscrut17 with
  | B_dData_dList.C_List__x58__x58_ (dtb__278, dtb__279) -> (if (dtb__278 = "--no-print") then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) false) entry) outDir) dtb__279) o) else (if (dtb__278 = "--release") then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb__279) (v_markRelease o)) else (if (dtb__278 = "--target") then (match dtb__279 with
  | B_dData_dList.C_List__x58__x58_ (dtb__280, dtb__281) -> (if (v_isKnownTarget dtb__280) then (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb__281) ((v_markTarget dtb__280) o)) else ((v_withOpts o) ((v_usageErr nConsole) prog)))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb__278) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__278)) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb__278))) outDir) dtb__279) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__282) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb__278))) dtb__279) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__283) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
) else (if ((B_dData_dString.v_startsWith "-") dtb__278) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__278)) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb__278))) outDir) dtb__279) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__284) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb__278))) dtb__279) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__285) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> ((((((((((v_compileFinish nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) o)
  | _ -> failwith "DT: impossible branch"
)))
# 795 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_compileParse_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (printResult : bool) (entry : string B_dData_dMaybe.t_Maybe) (outDir : string B_dData_dMaybe.t_Maybe) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1565 = args in (match dtb_u_u1565 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1566, dtb_u_u1567) -> (if (dtb_u_u1566 = "--no-print") then ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) false) entry) outDir) dtb_u_u1567) o)) _u_ueffTok) else (if (dtb_u_u1566 = "--release") then ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1567) (v_markRelease o))) _u_ueffTok) else (if (dtb_u_u1566 = "--target") then (match dtb_u_u1567 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1568, dtb_u_u1569) -> (if (v_isKnownTarget dtb_u_u1568) then ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) dtb_u_u1569) ((v_markTarget dtb_u_u1568) o))) _u_ueffTok) else ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u1566) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u1566))) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1566))) outDir) dtb_u_u1567) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1570) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1566))) dtb_u_u1567) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1571) -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u1566) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u1566))) _u_ueffTok) else (match entry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1566))) outDir) dtb_u_u1567) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1572) -> (match outDir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1566))) dtb_u_u1567) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1573) -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((((((((((v_compileFinish nFs) nConsole) nClock) nEnv) nProcess) prog) printResult) entry) outDir) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 792 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) true) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o))

# 792 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_compileArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> ((Obj.magic (((((((((((v_compileParse nFs) nConsole) nClock) nEnv) nProcess) prog) true) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o)) _u_ueffTok))

# 1337 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildWasmOne = (fun (dtb_u_u1588 : string) (dtb_u_u1589 : string) (dtb_u_u1590 : string) (dtb_u_u1591 : string) (dtb_u_u1597 : bool) (dtb_u_u1598 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1599 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1600 : t_CliOpts) -> (let dtb_u_u1601 = (match dtb_u_u1598 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1675) -> dtb_u_u1675
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u1599) ^ "/.output")
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u1602 = (dtb_u_u1601 ^ "/main.wat") in (let dtb_u_u1603 = (dtb_u_u1601 ^ "/main.wasm") in (let dtb_u_u1604 = (v_wasmBuildScript (dtb_u_u1600).f_CliOpts_optWasmOpt) in (Obj.repr ((fun (dtb_u_u1609 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1612 = (((((((((Driver_dTarget.v_compileBackend_u_udirect dtb_u_u1588) dtb_u_u1590) dtb_u_u1591) ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1600).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1599))) "wasm") (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1599)) true) dtb_u_u1601) dtb_u_u1609) in (match dtb_u_u1612 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1613) -> ((Obj.magic ((((v_printDiag dtb_u_u1588) dtb_u_u1589) dtb_u_u1600) dtb_u_u1613)) dtb_u_u1609)
  | Base_dDiag.C_Check_OkC (dtb_u_u1614) -> (let dtb_u_u1622 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect dtb_u_u1588) (dtb_u_u1601 ^ "/build.sh")) dtb_u_u1604) dtb_u_u1609) in (let dtb_u_u1628 = Obj.obj ((if dtb_u_u1597 then (Obj.repr ((fun (dtb_u_u1634 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1637 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1589) (String.concat "" ["wrote "; dtb_u_u1602; "\n"])) dtb_u_u1634) in (let dtb_u_u1639 = 0 in dtb_u_u1639))))) else (Obj.repr ((fun (dtb_u_u1645 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1648 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect dtb_u_u1591) dtb_u_u1601) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", B_dData_dList.C_List_Nil))))) dtb_u_u1645) in (if (dtb_u_u1648 = 0) then (let dtb_u_u1656 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1589) (String.concat "" ["wrote "; dtb_u_u1603; "\n"])) dtb_u_u1645) in (let dtb_u_u1658 = 0 in dtb_u_u1658)) else (let dtb_u_u1667 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1589) (String.concat "" ["wasm assembly failed: build.sh exited "; (string_of_int dtb_u_u1648); "\n"])) dtb_u_u1645) in (let dtb_u_u1669 = 1 in dtb_u_u1669))))))))) in (let dtb_u_u1671 = (dtb_u_u1628 dtb_u_u1609) in (if (dtb_u_u1671 = 0) then ((Obj.magic (((((((v_finishWarningsDir dtb_u_u1588) dtb_u_u1589) dtb_u_u1591) (B_dData_dPair.v_secondOf dtb_u_u1614)) dtb_u_u1600) dtb_u_u1601) 0)) dtb_u_u1609) else (let dtb_u_u1673 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = dtb_u_u1600 } in dtb_u_u1673)))))
  | _ -> failwith "DT: impossible branch"
))))))))))

# 1337 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildWasmOne_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (noCompile : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1601 = (match outM with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1675) -> dtb_u_u1675
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/.output")
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u1602 = (dtb_u_u1601 ^ "/main.wat") in (let dtb_u_u1603 = (dtb_u_u1601 ^ "/main.wasm") in (let dtb_u_u1604 = (v_wasmBuildScript (o).f_CliOpts_optWasmOpt) in (let dtb_u_u1612 = (((((((((Driver_dTarget.v_compileBackend_u_udirect nFs) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext pkg))) "wasm") (Frontend_dPackages_dPkg.v_packageEntry pkg)) true) dtb_u_u1601) _u_ueffTok) in (match dtb_u_u1612 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1613) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1613)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1614) -> (let dtb_u_u1622 = ((((B_dEffect_dFs.v_fsWriteFile_u_udirect nFs) (dtb_u_u1601 ^ "/build.sh")) dtb_u_u1604) _u_ueffTok) in (let dtb_u_u1628 = Obj.obj ((if noCompile then (Obj.repr ((fun (dtb_u_u1634 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1637 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["wrote "; dtb_u_u1602; "\n"])) dtb_u_u1634) in (let dtb_u_u1639 = 0 in dtb_u_u1639))))) else (Obj.repr ((fun (dtb_u_u1645 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1648 = ((((B_dEffect_dProcess.v_processRunIn_u_udirect nProcess) dtb_u_u1601) (B_dData_dList.C_List__x58__x58_ ("sh", (B_dData_dList.C_List__x58__x58_ ("build.sh", B_dData_dList.C_List_Nil))))) dtb_u_u1645) in (if (dtb_u_u1648 = 0) then (let dtb_u_u1656 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["wrote "; dtb_u_u1603; "\n"])) dtb_u_u1645) in (let dtb_u_u1658 = 0 in dtb_u_u1658)) else (let dtb_u_u1667 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["wasm assembly failed: build.sh exited "; (string_of_int dtb_u_u1648); "\n"])) dtb_u_u1645) in (let dtb_u_u1669 = 1 in dtb_u_u1669))))))))) in (let dtb_u_u1671 = (dtb_u_u1628 _u_ueffTok) in (if (dtb_u_u1671 = 0) then ((Obj.magic (((((((v_finishWarningsDir nFs) nConsole) nProcess) (B_dData_dPair.v_secondOf dtb_u_u1614)) o) dtb_u_u1601) 0)) _u_ueffTok) else (let dtb_u_u1673 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = o } in dtb_u_u1673)))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1405 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOneGo = (fun (dtb_u_u1676 : string) (dtb_u_u1677 : string) (dtb_u_u1678 : string) (dtb_u_u1679 : string) (dtb_u_u1680 : string) (dtb_u_u1681 : string) (dtb_u_u1682 : string) (dtb_u_u1691 : bool) (dtb_u_u1692 : bool) (dtb_u_u1693 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1694 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1695 : t_CliOpts) -> (if ((dtb_u_u1695).f_CliOpts_optTarget = "wasm") then ((((((((v_buildWasmOne dtb_u_u1676) dtb_u_u1677) dtb_u_u1679) dtb_u_u1680) dtb_u_u1691) dtb_u_u1693) dtb_u_u1694) dtb_u_u1695) else (if ((dtb_u_u1695).f_CliOpts_optTarget = "native") then (((((((((v_buildNativeOne dtb_u_u1676) dtb_u_u1677) dtb_u_u1679) dtb_u_u1680) dtb_u_u1691) dtb_u_u1692) dtb_u_u1693) dtb_u_u1694) dtb_u_u1695) else (let dtb_u_u1696 = (Frontend_dPackages_dPkg.v_packageName dtb_u_u1694) in (let dtb_u_u1697 = (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1694) in (Obj.repr ((fun (dtb_u_u1702 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1705 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1676) dtb_u_u1697) dtb_u_u1702) in (if dtb_u_u1705 then (let dtb_u_u1706 = ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1695).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1694)) in (if dtb_u_u1691 then (match dtb_u_u1693 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1707) -> ((Obj.magic (((((((((v_compileCodegen dtb_u_u1676) dtb_u_u1677) dtb_u_u1678) dtb_u_u1679) dtb_u_u1680) dtb_u_u1706) dtb_u_u1697) (if dtb_u_u1692 then (String.concat "" [dtb_u_u1707; "/"; dtb_u_u1696]) else dtb_u_u1707)) dtb_u_u1695)) dtb_u_u1702)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((((((v_compileCodegen dtb_u_u1676) dtb_u_u1677) dtb_u_u1678) dtb_u_u1679) dtb_u_u1680) dtb_u_u1706) dtb_u_u1697) ((Frontend_dPackages_dPkg.v_packageDir dtb_u_u1694) ^ "/.output")) dtb_u_u1695)) dtb_u_u1702)
  | _ -> failwith "DT: impossible branch"
) else (match dtb_u_u1693 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1708) -> ((Obj.magic (((((((((((v_buildExplicit dtb_u_u1676) dtb_u_u1677) dtb_u_u1678) dtb_u_u1679) dtb_u_u1680) dtb_u_u1708) dtb_u_u1692) dtb_u_u1694) dtb_u_u1706) dtb_u_u1697) dtb_u_u1695)) dtb_u_u1702)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((((((((v_buildDefault dtb_u_u1676) dtb_u_u1677) dtb_u_u1678) dtb_u_u1679) dtb_u_u1680) dtb_u_u1694) dtb_u_u1706) dtb_u_u1697) dtb_u_u1696) dtb_u_u1695)) dtb_u_u1702)
  | _ -> failwith "DT: impossible branch"
))) else (let dtb_u_u1716 = ((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u1676) dtb_u_u1678) dtb_u_u1679) dtb_u_u1680) (dtb_u_u1695).f_CliOpts_optRelease) false) dtb_u_u1694) dtb_u_u1702) in (match dtb_u_u1716 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1717) -> ((Obj.magic ((((v_printDiag dtb_u_u1676) dtb_u_u1677) dtb_u_u1695) dtb_u_u1717)) dtb_u_u1702)
  | Base_dDiag.C_Check_OkC (dtb_u_u1718) -> (let dtb_u_u1726 = (((B_dEffect_dConsole.v_consolePrint_u_udirect dtb_u_u1677) (String.concat "" ["skipped (library): "; dtb_u_u1696; "\n"])) dtb_u_u1702) in (let dtb_u_u1728 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = dtb_u_u1695 } in dtb_u_u1728))
  | _ -> failwith "DT: impossible branch"
))))))))))))

# 1405 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOneGo_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (if ((o).f_CliOpts_optTarget = "wasm") then ((Obj.magic ((((((((v_buildWasmOne nFs) nConsole) nEnv) nProcess) noCompile) outM) pkg) o)) _u_ueffTok) else (if ((o).f_CliOpts_optTarget = "native") then ((Obj.magic (((((((((v_buildNativeOne nFs) nConsole) nEnv) nProcess) noCompile) multiOut) outM) pkg) o)) _u_ueffTok) else (let dtb_u_u1696 = (Frontend_dPackages_dPkg.v_packageName pkg) in (let dtb_u_u1697 = (Frontend_dPackages_dPkg.v_packageEntry pkg) in (let dtb_u_u1705 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u1697) _u_ueffTok) in (if dtb_u_u1705 then (let dtb_u_u1706 = ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext pkg)) in (if noCompile then (match outM with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1707) -> ((Obj.magic (((((((((v_compileCodegen nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1706) dtb_u_u1697) (if multiOut then (String.concat "" [dtb_u_u1707; "/"; dtb_u_u1696]) else dtb_u_u1707)) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((((((v_compileCodegen nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1706) dtb_u_u1697) ((Frontend_dPackages_dPkg.v_packageDir pkg) ^ "/.output")) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (match outM with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1708) -> ((Obj.magic (((((((((((v_buildExplicit nFs) nConsole) nClock) nEnv) nProcess) dtb_u_u1708) multiOut) pkg) dtb_u_u1706) dtb_u_u1697) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((((((((v_buildDefault nFs) nConsole) nClock) nEnv) nProcess) pkg) dtb_u_u1706) dtb_u_u1697) dtb_u_u1696) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))) else (let dtb_u_u1716 = ((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) false) pkg) _u_ueffTok) in (match dtb_u_u1716 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1717) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1717)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1718) -> (let dtb_u_u1726 = (((B_dEffect_dConsole.v_consolePrint_u_udirect nConsole) (String.concat "" ["skipped (library): "; dtb_u_u1696; "\n"])) _u_ueffTok) in (let dtb_u_u1728 = { B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = o } in dtb_u_u1728))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1396 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOne = (fun (dtb_u_u1730 : string) (dtb_u_u1731 : string) (dtb_u_u1732 : string) (dtb_u_u1733 : string) (dtb_u_u1734 : string) (dtb_u_u1735 : string) (dtb_u_u1736 : string) (dtb_u_u1745 : bool) (dtb_u_u1746 : bool) (dtb_u_u1747 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1748 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1749 : t_CliOpts) -> (if (dtb_u_u1749).f_CliOpts_optExplain then (Obj.repr ((fun (dtb_u_u1754 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1755 = Obj.obj ((if (v_isMachineFormat (dtb_u_u1749).f_CliOpts_optDiagFormat) then (let dtb_u_u1758 = 0 in (Obj.repr ((fun (dtb_u_u1759 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1758)))) else ((((((v_printExplainEff dtb_u_u1730) dtb_u_u1731) dtb_u_u1732) dtb_u_u1733) dtb_u_u1734) dtb_u_u1748))) in (let dtb_u_u1760 = (dtb_u_u1755 dtb_u_u1754) in ((Obj.magic ((((((((((((v_buildOneGo dtb_u_u1730) dtb_u_u1731) dtb_u_u1732) dtb_u_u1733) dtb_u_u1734) dtb_u_u1735) dtb_u_u1736) dtb_u_u1745) dtb_u_u1746) dtb_u_u1747) dtb_u_u1748) dtb_u_u1749)) dtb_u_u1754)))))) else ((((((((((((v_buildOneGo dtb_u_u1730) dtb_u_u1731) dtb_u_u1732) dtb_u_u1733) dtb_u_u1734) dtb_u_u1735) dtb_u_u1736) dtb_u_u1745) dtb_u_u1746) dtb_u_u1747) dtb_u_u1748) dtb_u_u1749)))

# 1396 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildOne_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (noCompile : bool) (multiOut : bool) (outM : string B_dData_dMaybe.t_Maybe) (pkg : Frontend_dPackages_dPkg.t_Package) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optExplain then (let dtb_u_u1755 = Obj.obj ((if (v_isMachineFormat (o).f_CliOpts_optDiagFormat) then (let dtb_u_u1758 = 0 in (Obj.repr ((fun (dtb_u_u1759 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1758)))) else ((((((v_printExplainEff nFs) nConsole) nClock) nEnv) nProcess) pkg))) in (let dtb_u_u1760 = (dtb_u_u1755 _u_ueffTok) in ((Obj.magic ((((((((((((v_buildOneGo nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) multiOut) outM) pkg) o)) _u_ueffTok))) else ((Obj.magic ((((((((((((v_buildOneGo nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) multiOut) outM) pkg) o)) _u_ueffTok)))

# 1280 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_buildTargets = (fun (dtb_u_u1761 : string) (dtb_u_u1762 : string) (dtb_u_u1763 : string) (dtb_u_u1764 : string) (dtb_u_u1765 : string) (dtb_u_u1766 : string) (dtb_u_u1767 : string) (dtb_u_u1776 : bool) (dtb_u_u1777 : bool) (dtb_u_u1778 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1779 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u1780 : int) (dtb_u_u1781 : t_CliOpts) -> (match dtb_u_u1779 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1782, dtb_u_u1783) -> (Obj.repr ((fun (dtb_u_u1788 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1791 = (((((((((((((v_buildOne_u_udirect dtb_u_u1761) dtb_u_u1762) dtb_u_u1763) dtb_u_u1764) dtb_u_u1765) dtb_u_u1766) dtb_u_u1767) dtb_u_u1776) dtb_u_u1777) dtb_u_u1778) dtb_u_u1782) dtb_u_u1781) dtb_u_u1788) in (let dtb_u_u1792 = (if ((B_dData_dPair.v_firstOf dtb_u_u1791) > dtb_u_u1780) then (B_dData_dPair.v_firstOf dtb_u_u1791) else dtb_u_u1780) in ((Obj.magic (((((((((((((v_buildTargets dtb_u_u1761) dtb_u_u1762) dtb_u_u1763) dtb_u_u1764) dtb_u_u1765) dtb_u_u1766) dtb_u_u1767) dtb_u_u1776) dtb_u_u1777) dtb_u_u1778) dtb_u_u1783) dtb_u_u1792) (B_dData_dPair.v_secondOf dtb_u_u1791))) dtb_u_u1788))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1794 = { B_dData_dPair.f_Pair_first = dtb_u_u1780; B_dData_dPair.f_Pair_second = dtb_u_u1781 } in (Obj.repr ((fun (dtb_u_u1795 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1794))))
  | _ -> failwith "DT: impossible branch"
))
# 1280 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_buildTargets_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : bool) (mc1 : bool) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc4 : int) (mc5 : t_CliOpts) _u_ueffTok -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1782, dtb_u_u1783) -> (let dtb_u_u1791 = (((((((((((((v_buildOne_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) mc1) mc2) dtb_u_u1782) mc5) _u_ueffTok) in (let dtb_u_u1792 = (if ((B_dData_dPair.v_firstOf dtb_u_u1791) > mc4) then (B_dData_dPair.v_firstOf dtb_u_u1791) else mc4) in ((Obj.magic (((((((((((((v_buildTargets nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) mc1) mc2) dtb_u_u1783) dtb_u_u1792) (B_dData_dPair.v_secondOf dtb_u_u1791))) _u_ueffTok)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1794 = { B_dData_dPair.f_Pair_first = mc4; B_dData_dPair.f_Pair_second = mc5 } in dtb_u_u1794)
  | _ -> failwith "DT: impossible branch"
))

# 1230 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildRun = (fun (dtb_u_u1796 : string) (dtb_u_u1797 : string) (dtb_u_u1798 : string) (dtb_u_u1799 : string) (dtb_u_u1800 : string) (dtb_u_u1801 : string) (dtb_u_u1802 : string) (dtb_u_u1811 : bool) (dtb_u_u1812 : string) (dtb_u_u1813 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1814 : string B_dData_dMaybe.t_Maybe) (dtb_u_u1815 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1820 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1823 = ((((Frontend_dPackages_dPkg.v_loadWorkspace_u_udirect dtb_u_u1796) dtb_u_u1799) dtb_u_u1812) dtb_u_u1820) in (match dtb_u_u1823 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1824) -> ((Obj.magic ((((v_printDiag dtb_u_u1796) dtb_u_u1797) dtb_u_u1815) dtb_u_u1824)) dtb_u_u1820)
  | Base_dDiag.C_Check_OkC (dtb_u_u1825) -> (let dtb_u_u1833 = (((v_isSingleLibraryPackage_u_udirect dtb_u_u1796) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u1825)) dtb_u_u1820) in (if dtb_u_u1833 then ((Obj.magic ((v_withOpts dtb_u_u1815) ((v_printErr dtb_u_u1797) (v_libraryOnlyMessage (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u1825))))) dtb_u_u1820) else (match ((v_selectBuildTargets dtb_u_u1814) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u1825)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1834) -> ((Obj.magic ((((v_printDiag dtb_u_u1796) dtb_u_u1797) dtb_u_u1815) dtb_u_u1834)) dtb_u_u1820)
  | Base_dDiag.C_Check_OkC (dtb_u_u1835) -> ((Obj.magic (((((((((((((v_buildTargets dtb_u_u1796) dtb_u_u1797) dtb_u_u1798) dtb_u_u1799) dtb_u_u1800) dtb_u_u1801) dtb_u_u1802) dtb_u_u1811) (v_workspaceMultiOut dtb_u_u1825)) dtb_u_u1813) dtb_u_u1835) 0) dtb_u_u1815)) dtb_u_u1820)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))

# 1230 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildRun_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (noCompile : bool) (dir : string) (outM : string B_dData_dMaybe.t_Maybe) (pkgM : string B_dData_dMaybe.t_Maybe) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1823 = ((((Frontend_dPackages_dPkg.v_loadWorkspace_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u1823 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1824) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1824)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1825) -> (let dtb_u_u1833 = (((v_isSingleLibraryPackage_u_udirect nFs) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u1825)) _u_ueffTok) in (if dtb_u_u1833 then ((Obj.magic ((v_withOpts o) ((v_printErr nConsole) (v_libraryOnlyMessage (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u1825))))) _u_ueffTok) else (match ((v_selectBuildTargets pkgM) (Frontend_dPackages_dPkg.v_workspaceAllPackages dtb_u_u1825)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1834) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u1834)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u1835) -> ((Obj.magic (((((((((((((v_buildTargets nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) (v_workspaceMultiOut dtb_u_u1825)) outM) dtb_u_u1835) 0) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 1180 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_buildParse = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (prog : string) (noCompile : bool) (out : string B_dData_dMaybe.t_Maybe) (dir : string B_dData_dMaybe.t_Maybe) (pkg : string B_dData_dMaybe.t_Maybe) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> (let nd_uscrut22 = args in (match nd_uscrut22 with
  | B_dData_dList.C_List__x58__x58_ (dtb__327, dtb__328) -> (if (dtb__327 = "--no-compile") then ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) true) out) dir) pkg) dtb__328) o) else (if (dtb__327 = "--explain") then ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb__328) (v_markExplain o)) else (if (dtb__327 = "--release") then ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb__328) (v_markRelease o)) else (if (dtb__327 = "--wasm-opt") then (match dtb__328 with
  | B_dData_dList.C_List__x58__x58_ (dtb__329, dtb__330) -> (if ((B_dData_dString.v_startsWith "-") dtb__329) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__329)) else (match (v_parseWasmOptLevel dtb__329) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__331) -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb__330) ((v_markWasmOpt dtb__331) o))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__327 = "--target") then (match dtb__328 with
  | B_dData_dList.C_List__x58__x58_ (dtb__332, dtb__333) -> (if (v_isKnownTarget dtb__332) then ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb__333) ((v_markTarget dtb__332) o)) else ((v_withOpts o) ((v_usageErr nConsole) prog)))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb__327) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__327)) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb__327))) pkg) dtb__328) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__334) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
) else (if (dtb__327 = "--out") then (match dtb__328 with
  | B_dData_dList.C_List__x58__x58_ (dtb__335, dtb__336) -> (if ((B_dData_dString.v_startsWith "-") dtb__335) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__335)) else (match out with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) (B_dData_dMaybe.C_Maybe_Just (dtb__335))) dir) pkg) dtb__336) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__337) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__327 = "--package") then (match dtb__328 with
  | B_dData_dList.C_List__x58__x58_ (dtb__338, dtb__339) -> (if ((B_dData_dString.v_startsWith "-") dtb__338) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__338)) else (match pkg with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) (B_dData_dMaybe.C_Maybe_Just (dtb__338))) dtb__339) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__340) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "-") dtb__327) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__327)) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb__327))) pkg) dtb__328) o)
  | B_dData_dMaybe.C_Maybe_Just (dtb__341) -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | _ -> failwith "DT: impossible branch"
)))))))))
  | B_dData_dList.C_List_Nil -> ((((((((((((v_buildRun nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) (v_defaultDir dir)) out) pkg) o)
  | _ -> failwith "DT: impossible branch"
)))
# 1180 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_buildParse_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (prog : string) (noCompile : bool) (out : string B_dData_dMaybe.t_Maybe) (dir : string B_dData_dMaybe.t_Maybe) (pkg : string B_dData_dMaybe.t_Maybe) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1858 = args in (match dtb_u_u1858 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1859, dtb_u_u1860) -> (if (dtb_u_u1859 = "--no-compile") then ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) true) out) dir) pkg) dtb_u_u1860) o)) _u_ueffTok) else (if (dtb_u_u1859 = "--explain") then ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb_u_u1860) (v_markExplain o))) _u_ueffTok) else (if (dtb_u_u1859 = "--release") then ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb_u_u1860) (v_markRelease o))) _u_ueffTok) else (if (dtb_u_u1859 = "--wasm-opt") then (match dtb_u_u1860 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1861, dtb_u_u1862) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u1861) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u1861))) _u_ueffTok) else (match (v_parseWasmOptLevel dtb_u_u1861) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1863) -> ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb_u_u1862) ((v_markWasmOpt dtb_u_u1863) o))) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u1859 = "--target") then (match dtb_u_u1860 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1864, dtb_u_u1865) -> (if (v_isKnownTarget dtb_u_u1864) then ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) pkg) dtb_u_u1865) ((v_markTarget dtb_u_u1864) o))) _u_ueffTok) else ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok))
  | _ -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u1859) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u1859))) _u_ueffTok) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1859))) pkg) dtb_u_u1860) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1866) -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
) else (if (dtb_u_u1859 = "--out") then (match dtb_u_u1860 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1867, dtb_u_u1868) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u1867) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u1867))) _u_ueffTok) else (match out with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1867))) dir) pkg) dtb_u_u1868) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1869) -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if (dtb_u_u1859 = "--package") then (match dtb_u_u1860 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1870, dtb_u_u1871) -> (if ((B_dData_dString.v_startsWith "-") dtb_u_u1870) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u1870))) _u_ueffTok) else (match pkg with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) dir) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1870))) dtb_u_u1871) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1872) -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u1859) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u1859))) _u_ueffTok) else (match dir with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) noCompile) out) (B_dData_dMaybe.C_Maybe_Just (dtb_u_u1859))) pkg) dtb_u_u1860) o)) _u_ueffTok)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1873) -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))))
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((((((((((((v_buildRun nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) noCompile) (v_defaultDir dir)) out) pkg) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1177 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) false) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o))

# 1177 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_buildArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> ((Obj.magic ((((((((((((((v_buildParse nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) false) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) B_dData_dMaybe.C_Maybe_Nothing) args) o)) _u_ueffTok))

# 1557 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_stripLangGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__342, dtb__343) -> (if (dtb__342 = "--lang") then (match dtb__343 with
  | B_dData_dList.C_List__x58__x58_ (dtb__344, dtb__345) -> (((v_stripLangGo dtb__345) mc1) dtb__344)
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc1); B_dData_dPair.f_Pair_second = mc2 }
  | _ -> failwith "DT: impossible branch"
) else (if ((B_dData_dString.v_startsWith "--lang=") dtb__342) then (((v_stripLangGo dtb__343) mc1) (((B_dData_dString.v_substring (bi_natFromInt 7)) (bi_natFromInt ((String.length dtb__342) - 7))) dtb__342)) else (((v_stripLangGo dtb__343) (B_dData_dList.C_List__x58__x58_ (dtb__342, mc1))) mc2)))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc1); B_dData_dPair.f_Pair_second = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 1553 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripLang = (fun (args : string B_dData_dList.t_List) -> (((v_stripLangGo args) B_dData_dList.C_List_Nil) "en"))

# 1570 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_hasLangFlag = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__346, dtb__347) -> (if (if (dtb__346 = "--lang") then true else ((B_dData_dString.v_startsWith "--lang=") dtb__346)) then true else (v_hasLangFlag dtb__347))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1578 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_stripContinueGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : bool) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__348, dtb__349) -> (if (dtb__348 = "--continue-on-error") then (((v_stripContinueGo dtb__349) mc1) true) else (((v_stripContinueGo dtb__349) (B_dData_dList.C_List__x58__x58_ (dtb__348, mc1))) mc2))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc1); B_dData_dPair.f_Pair_second = mc2 }
  | _ -> failwith "DT: impossible branch"
))

# 1575 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_stripContinueOnError = (fun (args : string B_dData_dList.t_List) -> (((v_stripContinueGo args) B_dData_dList.C_List_Nil) false))

# 1622 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printRecovered = (fun (dtb_u_u1909 : string) (dtb_u_u1910 : string) (dtb_u_u1914 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1915 : Base_dDiag.t_Diagnostic) (dtb_u_u1916 : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (dtb_u_u1917 : t_CliOpts) -> (let dtb_u_u1918 = ((v_takeDiags (dtb_u_u1917).f_CliOpts_optMaxErrors) dtb_u_u1916) in (Obj.repr ((fun (dtb_u_u1923 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1926 = ((((((v_printDiagList_u_udirect dtb_u_u1909) dtb_u_u1910) dtb_u_u1917) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u1914); "] "])) dtb_u_u1918) dtb_u_u1923) in (if ((B_dData_dList.v_length dtb_u_u1918) = 0) then ((Obj.magic (((((v_printDiagWithPrefix dtb_u_u1909) dtb_u_u1910) (B_dData_dPair.v_secondOf dtb_u_u1926)) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u1914); "] "])) dtb_u_u1915)) dtb_u_u1923) else (let dtb_u_u1928 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1926) } in dtb_u_u1928))))))))

# 1622 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_printRecovered_u_udirect = (fun (nFs : string) (nConsole : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiag.t_Diagnostic) (ds : Base_dDiag.t_Diagnostic B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1918 = ((v_takeDiags (o).f_CliOpts_optMaxErrors) ds) in (let dtb_u_u1926 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u1918) _u_ueffTok) in (if ((B_dData_dList.v_length dtb_u_u1918) = 0) then ((Obj.magic (((((v_printDiagWithPrefix nFs) nConsole) (B_dData_dPair.v_secondOf dtb_u_u1926)) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e)) _u_ueffTok) else (let dtb_u_u1928 = { B_dData_dPair.f_Pair_first = 1; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u1926) } in dtb_u_u1928)))))

# 1599 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecoverExe = (fun (dtb_u_u1930 : string) (dtb_u_u1931 : string) (dtb_u_u1932 : string) (dtb_u_u1933 : string) (dtb_u_u1939 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1940 : Base_dDiag.t_Diagnostic) (dtb_u_u1941 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1946 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1949 = ((((((Driver_dDt.v_dtCheckRecovering_u_udirect dtb_u_u1930) dtb_u_u1932) dtb_u_u1933) ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1941).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1939))) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1939)) dtb_u_u1946) in (match dtb_u_u1949 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1950) -> ((Obj.magic ((((((v_printRecovered dtb_u_u1930) dtb_u_u1931) dtb_u_u1939) dtb_u_u1940) dtb_u_u1950) dtb_u_u1941)) dtb_u_u1946)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1951) -> ((Obj.magic (((((v_printDiagWithPrefix dtb_u_u1930) dtb_u_u1931) dtb_u_u1941) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u1939); "] "])) dtb_u_u1951)) dtb_u_u1946)
  | _ -> failwith "DT: impossible branch"
))))))

# 1599 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecoverExe_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiag.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1949 = ((((((Driver_dDt.v_dtCheckRecovering_u_udirect nFs) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext pkg))) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (match dtb_u_u1949 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1950) -> ((Obj.magic ((((((v_printRecovered nFs) nConsole) pkg) e) dtb_u_u1950) o)) _u_ueffTok)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1951) -> ((Obj.magic (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u1951)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1609 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecoverLib = (fun (dtb_u_u1952 : string) (dtb_u_u1953 : string) (dtb_u_u1954 : string) (dtb_u_u1955 : string) (dtb_u_u1961 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1962 : Base_dDiag.t_Diagnostic) (dtb_u_u1963 : t_CliOpts) -> (match (Frontend_dPackages_dPkg.v_packageExports dtb_u_u1961) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1964) -> (Obj.repr ((fun (dtb_u_u1969 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1972 = ((((((Driver_dDt.v_dtCheckLibraryRecovering_u_udirect dtb_u_u1952) dtb_u_u1954) dtb_u_u1955) ((Frontend_dPackages_dPkg.v_contextWithRelease (dtb_u_u1963).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext dtb_u_u1961))) dtb_u_u1964) dtb_u_u1969) in (match dtb_u_u1972 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1973) -> ((Obj.magic ((((((v_printRecovered dtb_u_u1952) dtb_u_u1953) dtb_u_u1961) dtb_u_u1962) dtb_u_u1973) dtb_u_u1963)) dtb_u_u1969)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1974) -> ((Obj.magic (((((v_printDiagWithPrefix dtb_u_u1952) dtb_u_u1953) dtb_u_u1963) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u1961); "] "])) dtb_u_u1974)) dtb_u_u1969)
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_printDiagWithPrefix dtb_u_u1952) dtb_u_u1953) dtb_u_u1963) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u1961); "] "])) dtb_u_u1962)
  | _ -> failwith "DT: impossible branch"
))

# 1609 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecoverLib_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiag.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (match (Frontend_dPackages_dPkg.v_packageExports pkg) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1964) -> (let dtb_u_u1972 = ((((((Driver_dDt.v_dtCheckLibraryRecovering_u_udirect nFs) nEnv) nProcess) ((Frontend_dPackages_dPkg.v_contextWithRelease (o).f_CliOpts_optRelease) (Frontend_dPackages_dPkg.v_packageContext pkg))) dtb_u_u1964) _u_ueffTok) in (match dtb_u_u1972 with
  | Base_dDiag.C_Check_OkC (dtb_u_u1973) -> ((Obj.magic ((((((v_printRecovered nFs) nConsole) pkg) e) dtb_u_u1973) o)) _u_ueffTok)
  | Base_dDiag.C_Check_ErrC (dtb_u_u1974) -> ((Obj.magic (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u1974)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 1592 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecover = (fun (dtb_u_u1975 : string) (dtb_u_u1976 : string) (dtb_u_u1977 : string) (dtb_u_u1978 : string) (dtb_u_u1984 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u1985 : Base_dDiag.t_Diagnostic) (dtb_u_u1986 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u1991 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1994 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1975) (Frontend_dPackages_dPkg.v_packageEntry dtb_u_u1984)) dtb_u_u1991) in (if dtb_u_u1994 then ((Obj.magic (((((((v_packageRecoverExe dtb_u_u1975) dtb_u_u1976) dtb_u_u1977) dtb_u_u1978) dtb_u_u1984) dtb_u_u1985) dtb_u_u1986)) dtb_u_u1991) else ((Obj.magic (((((((v_packageRecoverLib dtb_u_u1975) dtb_u_u1976) dtb_u_u1977) dtb_u_u1978) dtb_u_u1984) dtb_u_u1985) dtb_u_u1986)) dtb_u_u1991)))))))

# 1592 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_packageRecover_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiag.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u1994 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (Frontend_dPackages_dPkg.v_packageEntry pkg)) _u_ueffTok) in (if dtb_u_u1994 then ((Obj.magic (((((((v_packageRecoverExe nFs) nConsole) nEnv) nProcess) pkg) e) o)) _u_ueffTok) else ((Obj.magic (((((((v_packageRecoverLib nFs) nConsole) nEnv) nProcess) pkg) e) o)) _u_ueffTok))))

# 1583 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageErr = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiag.t_Diagnostic) (o : t_CliOpts) -> (if (o).f_CliOpts_optContinueOnError then (((((((v_packageRecover nFs) nConsole) nEnv) nProcess) pkg) e) o) else (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e)))

# 1583 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageErr_u_udirect = (fun (nFs : string) (nConsole : string) (nEnv : string) (nProcess : string) (pkg : Frontend_dPackages_dPkg.t_Package) (e : Base_dDiag.t_Diagnostic) (o : t_CliOpts) _u_ueffTok -> (if (o).f_CliOpts_optContinueOnError then ((Obj.magic (((((((v_packageRecover nFs) nConsole) nEnv) nProcess) pkg) e) o)) _u_ueffTok) else ((Obj.magic (((((v_printDiagWithPrefix nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) e)) _u_ueffTok)))

# 1073 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageCode = (fun (dtb_u_u2007 : string) (dtb_u_u2008 : string) (dtb_u_u2009 : string) (dtb_u_u2010 : string) (dtb_u_u2011 : string) (dtb_u_u2012 : string) (dtb_u_u2013 : string) (dtb_u_u2022 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2023 : bool) (dtb_u_u2024 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2029 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2030 = Obj.obj ((if (if (dtb_u_u2024).f_CliOpts_optExplain then (B_dData_dBool.v_not (v_isMachineFormat (dtb_u_u2024).f_CliOpts_optDiagFormat)) else false) then ((((((v_printExplainEff dtb_u_u2007) dtb_u_u2008) dtb_u_u2009) dtb_u_u2010) dtb_u_u2011) dtb_u_u2022) else (let dtb_u_u2033 = 0 in (Obj.repr ((fun (dtb_u_u2034 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2033)))))) in (let dtb_u_u2035 = (dtb_u_u2030 dtb_u_u2029) in (let dtb_u_u2043 = ((((((((Driver_dCompile.v_checkPackage_u_udirect dtb_u_u2007) dtb_u_u2009) dtb_u_u2010) dtb_u_u2011) (dtb_u_u2024).f_CliOpts_optRelease) dtb_u_u2023) dtb_u_u2022) dtb_u_u2029) in (match dtb_u_u2043 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2044) -> ((Obj.magic (((((((v_checkPackageErr dtb_u_u2007) dtb_u_u2008) dtb_u_u2010) dtb_u_u2011) dtb_u_u2022) dtb_u_u2044) dtb_u_u2024)) dtb_u_u2029)
  | Base_dDiag.C_Check_OkC (dtb_u_u2045) -> (let dtb_u_u2046 = ((B_dData_dList.v_filter (v_ownedByPackage dtb_u_u2022)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u2045)) in (let dtb_u_u2047 = (if (if (dtb_u_u2024).f_CliOpts_optShowWarnings then true else (dtb_u_u2024).f_CliOpts_optDenyWarnings) then dtb_u_u2046 else B_dData_dList.C_List_Nil) in (let dtb_u_u2048 = (if (if (dtb_u_u2024).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u2046) > 0) else false) then 1 else 0) in (let dtb_u_u2056 = ((((((v_printDiagList_u_udirect dtb_u_u2007) dtb_u_u2008) dtb_u_u2024) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName dtb_u_u2022); "] "])) dtb_u_u2047) dtb_u_u2029) in (let dtb_u_u2058 = { B_dData_dPair.f_Pair_first = dtb_u_u2048; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u2056) } in dtb_u_u2058)))))
  | _ -> failwith "DT: impossible branch"
))))))))

# 1073 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageCode_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (pkg : Frontend_dPackages_dPkg.t_Package) (wantWarnings : bool) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2030 = Obj.obj ((if (if (o).f_CliOpts_optExplain then (B_dData_dBool.v_not (v_isMachineFormat (o).f_CliOpts_optDiagFormat)) else false) then ((((((v_printExplainEff nFs) nConsole) nClock) nEnv) nProcess) pkg) else (let dtb_u_u2033 = 0 in (Obj.repr ((fun (dtb_u_u2034 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2033)))))) in (let dtb_u_u2035 = (dtb_u_u2030 _u_ueffTok) in (let dtb_u_u2043 = ((((((((Driver_dCompile.v_checkPackage_u_udirect nFs) nClock) nEnv) nProcess) (o).f_CliOpts_optRelease) wantWarnings) pkg) _u_ueffTok) in (match dtb_u_u2043 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2044) -> ((Obj.magic (((((((v_checkPackageErr nFs) nConsole) nEnv) nProcess) pkg) dtb_u_u2044) o)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u2045) -> (let dtb_u_u2046 = ((B_dData_dList.v_filter (v_ownedByPackage pkg)) (Base_dDiagnostics_dSink.v_dedupeWarnings dtb_u_u2045)) in (let dtb_u_u2047 = (if (if (o).f_CliOpts_optShowWarnings then true else (o).f_CliOpts_optDenyWarnings) then dtb_u_u2046 else B_dData_dList.C_List_Nil) in (let dtb_u_u2048 = (if (if (o).f_CliOpts_optDenyWarnings then ((B_dData_dList.v_length dtb_u_u2046) > 0) else false) then 1 else 0) in (let dtb_u_u2056 = ((((((v_printDiagList_u_udirect nFs) nConsole) o) (String.concat "" ["["; (Frontend_dPackages_dPkg.v_packageName pkg); "] "])) dtb_u_u2047) _u_ueffTok) in (let dtb_u_u2058 = { B_dData_dPair.f_Pair_first = dtb_u_u2048; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u2056) } in dtb_u_u2058)))))
  | _ -> failwith "DT: impossible branch"
)))))

# 1049 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageSeq = (fun (dtb_u_u2060 : string) (dtb_u_u2061 : string) (dtb_u_u2062 : string) (dtb_u_u2063 : string) (dtb_u_u2064 : string) (dtb_u_u2065 : string) (dtb_u_u2066 : string) (dtb_u_u2075 : Frontend_dPackages_dPkg.t_Package) (dtb_u_u2076 : int) (dtb_u_u2077 : t_CliOpts) -> (let dtb_u_u2078 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (dtb_u_u2075))) dtb_u_u2077) in (let dtb_u_u2079 = (if (dtb_u_u2078).f_CliOpts_optShowWarnings then true else (dtb_u_u2078).f_CliOpts_optDenyWarnings) in (Obj.repr ((fun (dtb_u_u2084 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2087 = (((((((((((v_checkPackageCode_u_udirect dtb_u_u2060) dtb_u_u2061) dtb_u_u2062) dtb_u_u2063) dtb_u_u2064) dtb_u_u2065) dtb_u_u2066) dtb_u_u2075) dtb_u_u2079) dtb_u_u2078) dtb_u_u2084) in (let dtb_u_u2089 = { B_dData_dPair.f_Pair_first = (if ((B_dData_dPair.v_firstOf dtb_u_u2087) > dtb_u_u2076) then (B_dData_dPair.v_firstOf dtb_u_u2087) else dtb_u_u2076); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u2087) } in dtb_u_u2089))))))))

# 1049 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackageSeq_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (pkg : Frontend_dPackages_dPkg.t_Package) (code : int) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2078 = ((v_applyDiagConfig (B_dData_dMaybe.C_Maybe_Just (pkg))) o) in (let dtb_u_u2079 = (if (dtb_u_u2078).f_CliOpts_optShowWarnings then true else (dtb_u_u2078).f_CliOpts_optDenyWarnings) in (let dtb_u_u2087 = (((((((((((v_checkPackageCode_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) pkg) dtb_u_u2079) dtb_u_u2078) _u_ueffTok) in (let dtb_u_u2089 = { B_dData_dPair.f_Pair_first = (if ((B_dData_dPair.v_firstOf dtb_u_u2087) > code) then (B_dData_dPair.v_firstOf dtb_u_u2087) else code); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u2087) } in dtb_u_u2089)))))

# 1028 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkPkgsInProcess = (fun (dtb_u_u2091 : string) (dtb_u_u2092 : string) (dtb_u_u2093 : string) (dtb_u_u2094 : string) (dtb_u_u2095 : string) (dtb_u_u2096 : string) (dtb_u_u2097 : string) (dtb_u_u2106 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u2107 : int) (dtb_u_u2108 : t_CliOpts) -> (match dtb_u_u2106 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2109, dtb_u_u2110) -> (Obj.repr ((fun (dtb_u_u2115 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2118 = (((((((((((v_checkPackageSeq_u_udirect dtb_u_u2091) dtb_u_u2092) dtb_u_u2093) dtb_u_u2094) dtb_u_u2095) dtb_u_u2096) dtb_u_u2097) dtb_u_u2109) dtb_u_u2107) dtb_u_u2108) dtb_u_u2115) in ((Obj.magic ((((((((((v_checkPkgsInProcess dtb_u_u2091) dtb_u_u2092) dtb_u_u2093) dtb_u_u2094) dtb_u_u2095) dtb_u_u2096) dtb_u_u2097) dtb_u_u2110) (B_dData_dPair.v_firstOf dtb_u_u2118)) (B_dData_dPair.v_secondOf dtb_u_u2118))) dtb_u_u2115)))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2120 = { B_dData_dPair.f_Pair_first = dtb_u_u2107; B_dData_dPair.f_Pair_second = dtb_u_u2108 } in (Obj.repr ((fun (dtb_u_u2121 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2120))))
  | _ -> failwith "DT: impossible branch"
))
# 1028 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkPkgsInProcess_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2109, dtb_u_u2110) -> (let dtb_u_u2118 = (((((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2109) mc1) mc2) _u_ueffTok) in ((Obj.magic ((((((((((v_checkPkgsInProcess nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2110) (B_dData_dPair.v_firstOf dtb_u_u2118)) (B_dData_dPair.v_secondOf dtb_u_u2118))) _u_ueffTok))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2120 = { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = mc2 } in dtb_u_u2120)
  | _ -> failwith "DT: impossible branch"
))

# 1040 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkRootsSeq = (fun (dtb_u_u2122 : string) (dtb_u_u2123 : string) (dtb_u_u2124 : string) (dtb_u_u2125 : string) (dtb_u_u2126 : string) (dtb_u_u2127 : string) (dtb_u_u2128 : string) (dtb_u_u2137 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u2138 : int) (dtb_u_u2139 : t_CliOpts) -> (match dtb_u_u2137 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2140, dtb_u_u2141) -> (Obj.repr ((fun (dtb_u_u2146 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2149 = (((((((((((v_checkPackageSeq_u_udirect dtb_u_u2122) dtb_u_u2123) dtb_u_u2124) dtb_u_u2125) dtb_u_u2126) dtb_u_u2127) dtb_u_u2128) dtb_u_u2140) dtb_u_u2138) dtb_u_u2139) dtb_u_u2146) in (let dtb_u_u2150 = (B_dData_dPair.v_firstOf dtb_u_u2149) in (if (if (dtb_u_u2139).f_CliOpts_optFailFast then (dtb_u_u2150 <> 0) else false) then (let dtb_u_u2152 = { B_dData_dPair.f_Pair_first = dtb_u_u2150; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u2149) } in dtb_u_u2152) else ((Obj.magic ((((((((((v_checkRootsSeq dtb_u_u2122) dtb_u_u2123) dtb_u_u2124) dtb_u_u2125) dtb_u_u2126) dtb_u_u2127) dtb_u_u2128) dtb_u_u2141) dtb_u_u2150) (B_dData_dPair.v_secondOf dtb_u_u2149))) dtb_u_u2146)))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2155 = { B_dData_dPair.f_Pair_first = dtb_u_u2138; B_dData_dPair.f_Pair_second = dtb_u_u2139 } in (Obj.repr ((fun (dtb_u_u2156 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2155))))
  | _ -> failwith "DT: impossible branch"
))
# 1040 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkRootsSeq_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2140, dtb_u_u2141) -> (let dtb_u_u2149 = (((((((((((v_checkPackageSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2140) mc1) mc2) _u_ueffTok) in (let dtb_u_u2150 = (B_dData_dPair.v_firstOf dtb_u_u2149) in (if (if (mc2).f_CliOpts_optFailFast then (dtb_u_u2150 <> 0) else false) then (let dtb_u_u2152 = { B_dData_dPair.f_Pair_first = dtb_u_u2150; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb_u_u2149) } in dtb_u_u2152) else ((Obj.magic ((((((((((v_checkRootsSeq nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2141) dtb_u_u2150) (B_dData_dPair.v_secondOf dtb_u_u2149))) _u_ueffTok))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2155 = { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = mc2 } in dtb_u_u2155)
  | _ -> failwith "DT: impossible branch"
))

# 973 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackagesSpawn = (fun (dtb_u_u2157 : string) (dtb_u_u2158 : string) (dtb_u_u2159 : string) (dtb_u_u2160 : string) (dtb_u_u2161 : string) (dtb_u_u2162 : string) (dtb_u_u2163 : string) (dtb_u_u2172 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u2173 : int) (dtb_u_u2174 : t_CliOpts) -> (match dtb_u_u2172 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2176 = { B_dData_dPair.f_Pair_first = dtb_u_u2173; B_dData_dPair.f_Pair_second = dtb_u_u2174 } in (Obj.repr ((fun (dtb_u_u2177 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2176))))
  | _ -> (let dtb_u_u2178 = ((B_dData_dList.v_filter (fun (dtb_u_u2189 : Frontend_dPackages_dPkg.t_Package) -> (B_dData_dBool.v_not (v_isWorkspaceRoot dtb_u_u2189)))) dtb_u_u2172) in (let dtb_u_u2179 = ((B_dData_dList.v_filter v_isWorkspaceRoot) dtb_u_u2172) in (let dtb_u_u2180 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) dtb_u_u2178) in (Obj.repr ((fun (dtb_u_u2185 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2188 = (((((((((((v_checkRootsSeq_u_udirect dtb_u_u2157) dtb_u_u2158) dtb_u_u2159) dtb_u_u2160) dtb_u_u2161) dtb_u_u2162) dtb_u_u2163) dtb_u_u2179) dtb_u_u2173) dtb_u_u2174) dtb_u_u2185) in ((Obj.magic ((((((((((v_checkMemberLayers dtb_u_u2157) dtb_u_u2158) dtb_u_u2159) dtb_u_u2160) dtb_u_u2161) dtb_u_u2162) dtb_u_u2163) dtb_u_u2178) (B_dData_dPair.v_firstOf dtb_u_u2188)) (B_dData_dPair.v_secondOf dtb_u_u2188))) dtb_u_u2185))))))))
))

# 973 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackagesSpawn_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2176 = { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = mc2 } in dtb_u_u2176)
  | _ -> (let dtb_u_u2178 = ((B_dData_dList.v_filter (fun (dtb_u_u2189 : Frontend_dPackages_dPkg.t_Package) -> (B_dData_dBool.v_not (v_isWorkspaceRoot dtb_u_u2189)))) mc0) in (let dtb_u_u2179 = ((B_dData_dList.v_filter v_isWorkspaceRoot) mc0) in (let dtb_u_u2180 = ((B_dData_dList.v_map Frontend_dPackages_dPkg.v_packageName) dtb_u_u2178) in (let dtb_u_u2188 = (((((((((((v_checkRootsSeq_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2179) mc1) mc2) _u_ueffTok) in ((Obj.magic ((((((((((v_checkMemberLayers nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2178) (B_dData_dPair.v_firstOf dtb_u_u2188)) (B_dData_dPair.v_secondOf dtb_u_u2188))) _u_ueffTok)))))
))

# 953 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackages = (fun (dtb_u_u2190 : string) (dtb_u_u2191 : string) (dtb_u_u2192 : string) (dtb_u_u2193 : string) (dtb_u_u2194 : string) (dtb_u_u2195 : string) (dtb_u_u2196 : string) (dtb_u_u2205 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (dtb_u_u2206 : int) (dtb_u_u2207 : t_CliOpts) -> (match dtb_u_u2205 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2208, dtb_u_u2209) -> (match dtb_u_u2209 with
  | B_dData_dList.C_List_Nil -> ((((((((((v_checkPackageSeq dtb_u_u2190) dtb_u_u2191) dtb_u_u2192) dtb_u_u2193) dtb_u_u2194) dtb_u_u2195) dtb_u_u2196) dtb_u_u2208) dtb_u_u2206) dtb_u_u2207)
  | _ -> (let dtb_u_u2210 = (v_markFormatExplicit dtb_u_u2207) in (if (v_isMachineFormat (dtb_u_u2207).f_CliOpts_optDiagFormat) then ((((((((((v_checkPkgsInProcess dtb_u_u2190) dtb_u_u2191) dtb_u_u2192) dtb_u_u2193) dtb_u_u2194) dtb_u_u2195) dtb_u_u2196) dtb_u_u2205) dtb_u_u2206) dtb_u_u2210) else ((((((((((v_checkPackagesSpawn dtb_u_u2190) dtb_u_u2191) dtb_u_u2192) dtb_u_u2193) dtb_u_u2194) dtb_u_u2195) dtb_u_u2196) dtb_u_u2205) dtb_u_u2206) dtb_u_u2207)))
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2212 = { B_dData_dPair.f_Pair_first = dtb_u_u2206; B_dData_dPair.f_Pair_second = dtb_u_u2207 } in (Obj.repr ((fun (dtb_u_u2213 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u2212))))
  | _ -> failwith "DT: impossible branch"
))

# 953 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPackages_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) (mc1 : int) (mc2 : t_CliOpts) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2208, dtb_u_u2209) -> (match dtb_u_u2209 with
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((((((((((v_checkPackageSeq nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2208) mc1) mc2)) _u_ueffTok)
  | _ -> (let dtb_u_u2210 = (v_markFormatExplicit mc2) in (if (v_isMachineFormat (mc2).f_CliOpts_optDiagFormat) then ((Obj.magic ((((((((((v_checkPkgsInProcess nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) mc1) dtb_u_u2210)) _u_ueffTok) else ((Obj.magic ((((((((((v_checkPackagesSpawn nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) mc1) mc2)) _u_ueffTok)))
)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u2212 = { B_dData_dPair.f_Pair_first = mc1; B_dData_dPair.f_Pair_second = mc2 } in dtb_u_u2212)
  | _ -> failwith "DT: impossible branch"
))

# 912 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPkgDir = (fun (dtb_u_u2214 : string) (dtb_u_u2215 : string) (dtb_u_u2216 : string) (dtb_u_u2217 : string) (dtb_u_u2218 : string) (dtb_u_u2219 : string) (dtb_u_u2220 : string) (dtb_u_u2229 : string) (dtb_u_u2230 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2235 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2238 = ((((Frontend_dPackages_dPkg.v_workspacePackages_u_udirect dtb_u_u2214) dtb_u_u2217) dtb_u_u2229) dtb_u_u2235) in (match dtb_u_u2238 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2239) -> ((Obj.magic ((((v_printDiag dtb_u_u2214) dtb_u_u2215) dtb_u_u2230) dtb_u_u2239)) dtb_u_u2235)
  | Base_dDiag.C_Check_OkC (dtb_u_u2240) -> ((Obj.magic ((((((((((v_checkPackages dtb_u_u2214) dtb_u_u2215) dtb_u_u2216) dtb_u_u2217) dtb_u_u2218) dtb_u_u2219) dtb_u_u2220) dtb_u_u2240) 0) dtb_u_u2230)) dtb_u_u2235)
  | _ -> failwith "DT: impossible branch"
))))))

# 912 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkPkgDir_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (dir : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2238 = ((((Frontend_dPackages_dPkg.v_workspacePackages_u_udirect nFs) nEnv) dir) _u_ueffTok) in (match dtb_u_u2238 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u2239) -> ((Obj.magic ((((v_printDiag nFs) nConsole) o) dtb_u_u2239)) _u_ueffTok)
  | Base_dDiag.C_Check_OkC (dtb_u_u2240) -> ((Obj.magic ((((((((((v_checkPackages nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2240) 0) o)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 901 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkEmit = (fun (dtb_u_u2241 : string) (dtb_u_u2242 : string) (dtb_u_u2243 : string) (dtb_u_u2244 : string) (dtb_u_u2245 : string) (dtb_u_u2246 : string) (dtb_u_u2247 : string) (dtb_u_u2256 : string) (dtb_u_u2257 : t_CliOpts) -> (Obj.repr ((fun (dtb_u_u2262 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2265 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u2241) dtb_u_u2256) dtb_u_u2262) in (if dtb_u_u2265 then (let dtb_u_u2273 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect dtb_u_u2241) dtb_u_u2256) dtb_u_u2262) in (if dtb_u_u2273 then ((Obj.magic (((((((((v_checkPkgDir dtb_u_u2241) dtb_u_u2242) dtb_u_u2243) dtb_u_u2244) dtb_u_u2245) dtb_u_u2246) dtb_u_u2247) dtb_u_u2256) dtb_u_u2257)) dtb_u_u2262) else ((Obj.magic ((((((v_checkFileEntry dtb_u_u2241) dtb_u_u2242) dtb_u_u2244) dtb_u_u2245) dtb_u_u2256) dtb_u_u2257)) dtb_u_u2262))) else ((Obj.magic ((v_withOpts dtb_u_u2257) ((v_dtPathErr dtb_u_u2242) dtb_u_u2256))) dtb_u_u2262)))))))

# 901 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_checkEmit_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (path : string) (o : t_CliOpts) _u_ueffTok -> (let dtb_u_u2265 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u2265 then (let dtb_u_u2273 = (((B_dEffect_dFs.v_fsIsDirectory_u_udirect nFs) path) _u_ueffTok) in (if dtb_u_u2273 then ((Obj.magic (((((((((v_checkPkgDir nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) path) o)) _u_ueffTok) else ((Obj.magic ((((((v_checkFileEntry nFs) nConsole) nEnv) nProcess) path) o)) _u_ueffTok))) else ((Obj.magic ((v_withOpts o) ((v_dtPathErr nConsole) path))) _u_ueffTok))))

# 888 "Vuna/Compiler/Driver/CompilerCli.vuna"
let rec v_checkArgs = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : t_CliOpts) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__393, dtb__394) -> (if (dtb__393 = "--release") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb__394) (v_markRelease mc2)) else (if (dtb__393 = "--explain") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb__394) (v_markExplain mc2)) else (if ((B_dData_dString.v_startsWith "-") dtb__393) then ((v_withOpts mc2) (((v_removedFlag nConsole) mc0) dtb__393)) else (match dtb__394 with
  | B_dData_dList.C_List_Nil -> (((((((((v_checkEmit nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb__393) mc2)
  | _ -> ((v_withOpts mc2) ((v_usageErr nConsole) mc0))
))))
  | B_dData_dList.C_List_Nil -> ((v_withOpts mc2) ((v_usageErr nConsole) mc0))
  | _ -> failwith "DT: impossible branch"
))
# 888 "Vuna/Compiler/Driver/CompilerCli.vuna"
and v_checkArgs_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : t_CliOpts) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2292, dtb_u_u2293) -> (if (dtb_u_u2292 = "--release") then ((Obj.magic ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb_u_u2293) (v_markRelease mc2))) _u_ueffTok) else (if (dtb_u_u2292 = "--explain") then ((Obj.magic ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) mc0) dtb_u_u2293) (v_markExplain mc2))) _u_ueffTok) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2292) then ((Obj.magic ((v_withOpts mc2) (((v_removedFlag nConsole) mc0) dtb_u_u2292))) _u_ueffTok) else (match dtb_u_u2293 with
  | B_dData_dList.C_List_Nil -> ((Obj.magic (((((((((v_checkEmit nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) dtb_u_u2292) mc2)) _u_ueffTok)
  | _ -> ((Obj.magic ((v_withOpts mc2) ((v_usageErr nConsole) mc0))) _u_ueffTok)
))))
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((v_withOpts mc2) ((v_usageErr nConsole) mc0))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 578 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCliFor1 = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (nTty : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) -> (match args with
  | B_dData_dList.C_List_Nil -> ((v_withOpts o) ((v_usageErr nConsole) prog))
  | B_dData_dList.C_List__x58__x58_ (dtb__395, dtb__396) -> (if (dtb__395 = "compile") then ((((((((v_compileArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb__396) o) else (if (dtb__395 = "check") then ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb__396) o) else (if (dtb__395 = "build") then ((((((((((v_buildArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb__396) o) else (if (dtb__395 = "version") then ((v_withOpts o) ((v_printVersion nConsole) 0)) else (if (dtb__395 = "--version") then ((v_withOpts o) ((v_printVersion nConsole) 0)) else (if (dtb__395 = "seed") then ((v_withOpts o) ((((v_removedCommand nConsole) prog) "seed") "use build --out OUT [DIR] or compile DIR OUT")) else (if (dtb__395 = "help") then ((v_withOpts o) ((v_helpFor nConsole) prog)) else (if ((B_dData_dString.v_startsWith "-") dtb__395) then ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb__395)) else ((v_withOpts o) (((v_unknownCommand nConsole) prog) dtb__395))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 578 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCliFor1_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (nTty : string) (prog : string) (args : string B_dData_dList.t_List) (o : t_CliOpts) _u_ueffTok -> (match args with
  | B_dData_dList.C_List_Nil -> ((Obj.magic ((v_withOpts o) ((v_usageErr nConsole) prog))) _u_ueffTok)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u2314, dtb_u_u2315) -> (if (dtb_u_u2314 = "compile") then ((Obj.magic ((((((((v_compileArgs nFs) nConsole) nClock) nEnv) nProcess) prog) dtb_u_u2315) o)) _u_ueffTok) else (if (dtb_u_u2314 = "check") then ((Obj.magic ((((((((((v_checkArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb_u_u2315) o)) _u_ueffTok) else (if (dtb_u_u2314 = "build") then ((Obj.magic ((((((((((v_buildArgs nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) prog) dtb_u_u2315) o)) _u_ueffTok) else (if (dtb_u_u2314 = "version") then ((Obj.magic ((v_withOpts o) ((v_printVersion nConsole) 0))) _u_ueffTok) else (if (dtb_u_u2314 = "--version") then ((Obj.magic ((v_withOpts o) ((v_printVersion nConsole) 0))) _u_ueffTok) else (if (dtb_u_u2314 = "seed") then ((Obj.magic ((v_withOpts o) ((((v_removedCommand nConsole) prog) "seed") "use build --out OUT [DIR] or compile DIR OUT"))) _u_ueffTok) else (if (dtb_u_u2314 = "help") then ((Obj.magic ((v_withOpts o) ((v_helpFor nConsole) prog))) _u_ueffTok) else (if ((B_dData_dString.v_startsWith "-") dtb_u_u2314) then ((Obj.magic ((v_withOpts o) (((v_removedFlag nConsole) prog) dtb_u_u2314))) _u_ueffTok) else ((Obj.magic ((v_withOpts o) (((v_unknownCommand nConsole) prog) dtb_u_u2314))) _u_ueffTok)))))))))
  | _ -> failwith "DT: impossible branch"
))

# 512 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCliFor = (fun (dtb_u_u2316 : string) (dtb_u_u2317 : string) (dtb_u_u2318 : string) (dtb_u_u2319 : string) (dtb_u_u2320 : string) (dtb_u_u2321 : string) (dtb_u_u2322 : string) (dtb_u_u2323 : string) (dtb_u_u2333 : string) (dtb_u_u2334 : string B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u2339 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u2342 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect dtb_u_u2319) "VUNA_RELEASE") dtb_u_u2339) in (let dtb_u_u2350 = ((B_dEffect_dTty.v_ttyIsTty_u_udirect dtb_u_u2323) dtb_u_u2339) in (let dtb_u_u2351 = (v_stripDiagFormat dtb_u_u2334) in (let dtb_u_u2352 = (v_stripLang (B_dData_dPair.v_firstOf dtb_u_u2351)) in (let dtb_u_u2353 = (v_stripMaxErrors (B_dData_dPair.v_firstOf dtb_u_u2352)) in (let dtb_u_u2354 = (v_stripDenyWarnings (B_dData_dPair.v_firstOf dtb_u_u2353)) in (let dtb_u_u2355 = (v_stripContinueOnError dtb_u_u2354) in (let dtb_u_u2356 = (B_dData_dPair.v_secondOf dtb_u_u2352) in (let dtb_u_u2357 = (match (B_dData_dPair.v_secondOf dtb_u_u2351) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2367) -> dtb_u_u2367
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u2356 = "en") then (if dtb_u_u2350 then "human" else "short") else "human")
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u2358 = { f_CliOpts_optDiagFormat = dtb_u_u2357; f_CliOpts_optDiagLang = dtb_u_u2356; f_CliOpts_optLangExplicit = (v_hasLangFlag dtb_u_u2334); f_CliOpts_optDenyWarnings = (v_hasDenyWarnings dtb_u_u2334); f_CliOpts_optShowWarnings = (if (v_hasDenyWarnings dtb_u_u2334) then true else (v_hasShowWarnings dtb_u_u2334)); f_CliOpts_optFormatExplicit = (v_hasFormatFlag dtb_u_u2334); f_CliOpts_optWarningsExplicit = (if (v_hasDenyWarnings dtb_u_u2334) then true else (v_hasShowWarnings dtb_u_u2334)); f_CliOpts_optDenyExplicit = (v_hasDenyWarnings dtb_u_u2334); f_CliOpts_optMaxErrors = (B_dData_dPair.v_secondOf dtb_u_u2353); f_CliOpts_optContinueOnError = (B_dData_dPair.v_secondOf dtb_u_u2355); f_CliOpts_optSarifItems = B_dData_dList.C_List_Nil; f_CliOpts_optRelease = (dtb_u_u2342 = "1"); f_CliOpts_optShowCascade = (v_hasShowCascade dtb_u_u2334); f_CliOpts_optWithSources = (v_hasWithSources dtb_u_u2334); f_CliOpts_optFailFast = (v_hasFailFast dtb_u_u2334); f_CliOpts_optTarget = "ocaml"; f_CliOpts_optWasmOpt = 3; f_CliOpts_optExplain = false } in (if (v_anyHelp (B_dData_dPair.v_firstOf dtb_u_u2355)) then ((Obj.magic ((v_helpFor dtb_u_u2317) dtb_u_u2333)) dtb_u_u2339) else (let dtb_u_u2366 = ((((((((((((v_runCompilerCliFor1_u_udirect dtb_u_u2316) dtb_u_u2317) dtb_u_u2318) dtb_u_u2319) dtb_u_u2320) dtb_u_u2321) dtb_u_u2322) dtb_u_u2323) dtb_u_u2333) (v_stripFailFast (v_stripWithSources (v_stripShowCascade (B_dData_dPair.v_firstOf dtb_u_u2355))))) dtb_u_u2358) dtb_u_u2339) in ((Obj.magic (((((v_flushSarif dtb_u_u2316) dtb_u_u2317) dtb_u_u2319) (B_dData_dPair.v_firstOf dtb_u_u2366)) (B_dData_dPair.v_secondOf dtb_u_u2366))) dtb_u_u2339)))))))))))))))))

# 512 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCliFor_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (nTty : string) (prog : string) (args : string B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u2342 = (((B_dEffect_dEnv.v_envGetEnv_u_udirect nEnv) "VUNA_RELEASE") _u_ueffTok) in (let dtb_u_u2350 = ((B_dEffect_dTty.v_ttyIsTty_u_udirect nTty) _u_ueffTok) in (let dtb_u_u2351 = (v_stripDiagFormat args) in (let dtb_u_u2352 = (v_stripLang (B_dData_dPair.v_firstOf dtb_u_u2351)) in (let dtb_u_u2353 = (v_stripMaxErrors (B_dData_dPair.v_firstOf dtb_u_u2352)) in (let dtb_u_u2354 = (v_stripDenyWarnings (B_dData_dPair.v_firstOf dtb_u_u2353)) in (let dtb_u_u2355 = (v_stripContinueOnError dtb_u_u2354) in (let dtb_u_u2356 = (B_dData_dPair.v_secondOf dtb_u_u2352) in (let dtb_u_u2357 = (match (B_dData_dPair.v_secondOf dtb_u_u2351) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u2367) -> dtb_u_u2367
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (dtb_u_u2356 = "en") then (if dtb_u_u2350 then "human" else "short") else "human")
  | _ -> failwith "DT: impossible branch"
) in (let dtb_u_u2358 = { f_CliOpts_optDiagFormat = dtb_u_u2357; f_CliOpts_optDiagLang = dtb_u_u2356; f_CliOpts_optLangExplicit = (v_hasLangFlag args); f_CliOpts_optDenyWarnings = (v_hasDenyWarnings args); f_CliOpts_optShowWarnings = (if (v_hasDenyWarnings args) then true else (v_hasShowWarnings args)); f_CliOpts_optFormatExplicit = (v_hasFormatFlag args); f_CliOpts_optWarningsExplicit = (if (v_hasDenyWarnings args) then true else (v_hasShowWarnings args)); f_CliOpts_optDenyExplicit = (v_hasDenyWarnings args); f_CliOpts_optMaxErrors = (B_dData_dPair.v_secondOf dtb_u_u2353); f_CliOpts_optContinueOnError = (B_dData_dPair.v_secondOf dtb_u_u2355); f_CliOpts_optSarifItems = B_dData_dList.C_List_Nil; f_CliOpts_optRelease = (dtb_u_u2342 = "1"); f_CliOpts_optShowCascade = (v_hasShowCascade args); f_CliOpts_optWithSources = (v_hasWithSources args); f_CliOpts_optFailFast = (v_hasFailFast args); f_CliOpts_optTarget = "ocaml"; f_CliOpts_optWasmOpt = 3; f_CliOpts_optExplain = false } in (if (v_anyHelp (B_dData_dPair.v_firstOf dtb_u_u2355)) then ((Obj.magic ((v_helpFor nConsole) prog)) _u_ueffTok) else (let dtb_u_u2366 = ((((((((((((v_runCompilerCliFor1_u_udirect nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) nTty) prog) (v_stripFailFast (v_stripWithSources (v_stripShowCascade (B_dData_dPair.v_firstOf dtb_u_u2355))))) dtb_u_u2358) _u_ueffTok) in ((Obj.magic (((((v_flushSarif nFs) nConsole) nEnv) (B_dData_dPair.v_firstOf dtb_u_u2366)) (B_dData_dPair.v_secondOf dtb_u_u2366))) _u_ueffTok))))))))))))))

# 70 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCli = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (nTty : string) (args : string B_dData_dList.t_List) -> ((((((((((v_runCompilerCliFor nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) nTty) "vuna") args))

# 70 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_runCompilerCli_u_udirect = (fun (nFs : string) (nConsole : string) (nClock : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (nTty : string) (args : string B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((((((((((v_runCompilerCliFor nFs) nConsole) nClock) nEnv) nProcess) nExit) nArgs) nTty) "vuna") args)) _u_ueffTok))

# 74 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optDiagFormat = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__404; f_CliOpts_optDiagLang = dtb__405; f_CliOpts_optLangExplicit = dtb__406; f_CliOpts_optDenyWarnings = dtb__407; f_CliOpts_optShowWarnings = dtb__408; f_CliOpts_optFormatExplicit = dtb__409; f_CliOpts_optWarningsExplicit = dtb__410; f_CliOpts_optDenyExplicit = dtb__411; f_CliOpts_optMaxErrors = dtb__412; f_CliOpts_optContinueOnError = dtb__413; f_CliOpts_optSarifItems = dtb__414; f_CliOpts_optRelease = dtb__415; f_CliOpts_optShowCascade = dtb__416; f_CliOpts_optWithSources = dtb__417; f_CliOpts_optFailFast = dtb__418; f_CliOpts_optTarget = dtb__419; f_CliOpts_optWasmOpt = dtb__420; f_CliOpts_optExplain = dtb__421 } -> dtb__404
  | _ -> failwith "DT: impossible branch"
))

# 75 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optDiagLang = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__422; f_CliOpts_optDiagLang = dtb__423; f_CliOpts_optLangExplicit = dtb__424; f_CliOpts_optDenyWarnings = dtb__425; f_CliOpts_optShowWarnings = dtb__426; f_CliOpts_optFormatExplicit = dtb__427; f_CliOpts_optWarningsExplicit = dtb__428; f_CliOpts_optDenyExplicit = dtb__429; f_CliOpts_optMaxErrors = dtb__430; f_CliOpts_optContinueOnError = dtb__431; f_CliOpts_optSarifItems = dtb__432; f_CliOpts_optRelease = dtb__433; f_CliOpts_optShowCascade = dtb__434; f_CliOpts_optWithSources = dtb__435; f_CliOpts_optFailFast = dtb__436; f_CliOpts_optTarget = dtb__437; f_CliOpts_optWasmOpt = dtb__438; f_CliOpts_optExplain = dtb__439 } -> dtb__423
  | _ -> failwith "DT: impossible branch"
))

# 76 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optLangExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__440; f_CliOpts_optDiagLang = dtb__441; f_CliOpts_optLangExplicit = dtb__442; f_CliOpts_optDenyWarnings = dtb__443; f_CliOpts_optShowWarnings = dtb__444; f_CliOpts_optFormatExplicit = dtb__445; f_CliOpts_optWarningsExplicit = dtb__446; f_CliOpts_optDenyExplicit = dtb__447; f_CliOpts_optMaxErrors = dtb__448; f_CliOpts_optContinueOnError = dtb__449; f_CliOpts_optSarifItems = dtb__450; f_CliOpts_optRelease = dtb__451; f_CliOpts_optShowCascade = dtb__452; f_CliOpts_optWithSources = dtb__453; f_CliOpts_optFailFast = dtb__454; f_CliOpts_optTarget = dtb__455; f_CliOpts_optWasmOpt = dtb__456; f_CliOpts_optExplain = dtb__457 } -> dtb__442
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optDenyWarnings = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__458; f_CliOpts_optDiagLang = dtb__459; f_CliOpts_optLangExplicit = dtb__460; f_CliOpts_optDenyWarnings = dtb__461; f_CliOpts_optShowWarnings = dtb__462; f_CliOpts_optFormatExplicit = dtb__463; f_CliOpts_optWarningsExplicit = dtb__464; f_CliOpts_optDenyExplicit = dtb__465; f_CliOpts_optMaxErrors = dtb__466; f_CliOpts_optContinueOnError = dtb__467; f_CliOpts_optSarifItems = dtb__468; f_CliOpts_optRelease = dtb__469; f_CliOpts_optShowCascade = dtb__470; f_CliOpts_optWithSources = dtb__471; f_CliOpts_optFailFast = dtb__472; f_CliOpts_optTarget = dtb__473; f_CliOpts_optWasmOpt = dtb__474; f_CliOpts_optExplain = dtb__475 } -> dtb__461
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optShowWarnings = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__476; f_CliOpts_optDiagLang = dtb__477; f_CliOpts_optLangExplicit = dtb__478; f_CliOpts_optDenyWarnings = dtb__479; f_CliOpts_optShowWarnings = dtb__480; f_CliOpts_optFormatExplicit = dtb__481; f_CliOpts_optWarningsExplicit = dtb__482; f_CliOpts_optDenyExplicit = dtb__483; f_CliOpts_optMaxErrors = dtb__484; f_CliOpts_optContinueOnError = dtb__485; f_CliOpts_optSarifItems = dtb__486; f_CliOpts_optRelease = dtb__487; f_CliOpts_optShowCascade = dtb__488; f_CliOpts_optWithSources = dtb__489; f_CliOpts_optFailFast = dtb__490; f_CliOpts_optTarget = dtb__491; f_CliOpts_optWasmOpt = dtb__492; f_CliOpts_optExplain = dtb__493 } -> dtb__480
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optFormatExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__494; f_CliOpts_optDiagLang = dtb__495; f_CliOpts_optLangExplicit = dtb__496; f_CliOpts_optDenyWarnings = dtb__497; f_CliOpts_optShowWarnings = dtb__498; f_CliOpts_optFormatExplicit = dtb__499; f_CliOpts_optWarningsExplicit = dtb__500; f_CliOpts_optDenyExplicit = dtb__501; f_CliOpts_optMaxErrors = dtb__502; f_CliOpts_optContinueOnError = dtb__503; f_CliOpts_optSarifItems = dtb__504; f_CliOpts_optRelease = dtb__505; f_CliOpts_optShowCascade = dtb__506; f_CliOpts_optWithSources = dtb__507; f_CliOpts_optFailFast = dtb__508; f_CliOpts_optTarget = dtb__509; f_CliOpts_optWasmOpt = dtb__510; f_CliOpts_optExplain = dtb__511 } -> dtb__499
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optWarningsExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__512; f_CliOpts_optDiagLang = dtb__513; f_CliOpts_optLangExplicit = dtb__514; f_CliOpts_optDenyWarnings = dtb__515; f_CliOpts_optShowWarnings = dtb__516; f_CliOpts_optFormatExplicit = dtb__517; f_CliOpts_optWarningsExplicit = dtb__518; f_CliOpts_optDenyExplicit = dtb__519; f_CliOpts_optMaxErrors = dtb__520; f_CliOpts_optContinueOnError = dtb__521; f_CliOpts_optSarifItems = dtb__522; f_CliOpts_optRelease = dtb__523; f_CliOpts_optShowCascade = dtb__524; f_CliOpts_optWithSources = dtb__525; f_CliOpts_optFailFast = dtb__526; f_CliOpts_optTarget = dtb__527; f_CliOpts_optWasmOpt = dtb__528; f_CliOpts_optExplain = dtb__529 } -> dtb__518
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optDenyExplicit = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__530; f_CliOpts_optDiagLang = dtb__531; f_CliOpts_optLangExplicit = dtb__532; f_CliOpts_optDenyWarnings = dtb__533; f_CliOpts_optShowWarnings = dtb__534; f_CliOpts_optFormatExplicit = dtb__535; f_CliOpts_optWarningsExplicit = dtb__536; f_CliOpts_optDenyExplicit = dtb__537; f_CliOpts_optMaxErrors = dtb__538; f_CliOpts_optContinueOnError = dtb__539; f_CliOpts_optSarifItems = dtb__540; f_CliOpts_optRelease = dtb__541; f_CliOpts_optShowCascade = dtb__542; f_CliOpts_optWithSources = dtb__543; f_CliOpts_optFailFast = dtb__544; f_CliOpts_optTarget = dtb__545; f_CliOpts_optWasmOpt = dtb__546; f_CliOpts_optExplain = dtb__547 } -> dtb__537
  | _ -> failwith "DT: impossible branch"
))

# 82 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optMaxErrors = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__548; f_CliOpts_optDiagLang = dtb__549; f_CliOpts_optLangExplicit = dtb__550; f_CliOpts_optDenyWarnings = dtb__551; f_CliOpts_optShowWarnings = dtb__552; f_CliOpts_optFormatExplicit = dtb__553; f_CliOpts_optWarningsExplicit = dtb__554; f_CliOpts_optDenyExplicit = dtb__555; f_CliOpts_optMaxErrors = dtb__556; f_CliOpts_optContinueOnError = dtb__557; f_CliOpts_optSarifItems = dtb__558; f_CliOpts_optRelease = dtb__559; f_CliOpts_optShowCascade = dtb__560; f_CliOpts_optWithSources = dtb__561; f_CliOpts_optFailFast = dtb__562; f_CliOpts_optTarget = dtb__563; f_CliOpts_optWasmOpt = dtb__564; f_CliOpts_optExplain = dtb__565 } -> dtb__556
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optContinueOnError = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__566; f_CliOpts_optDiagLang = dtb__567; f_CliOpts_optLangExplicit = dtb__568; f_CliOpts_optDenyWarnings = dtb__569; f_CliOpts_optShowWarnings = dtb__570; f_CliOpts_optFormatExplicit = dtb__571; f_CliOpts_optWarningsExplicit = dtb__572; f_CliOpts_optDenyExplicit = dtb__573; f_CliOpts_optMaxErrors = dtb__574; f_CliOpts_optContinueOnError = dtb__575; f_CliOpts_optSarifItems = dtb__576; f_CliOpts_optRelease = dtb__577; f_CliOpts_optShowCascade = dtb__578; f_CliOpts_optWithSources = dtb__579; f_CliOpts_optFailFast = dtb__580; f_CliOpts_optTarget = dtb__581; f_CliOpts_optWasmOpt = dtb__582; f_CliOpts_optExplain = dtb__583 } -> dtb__575
  | _ -> failwith "DT: impossible branch"
))

# 84 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optSarifItems = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__584; f_CliOpts_optDiagLang = dtb__585; f_CliOpts_optLangExplicit = dtb__586; f_CliOpts_optDenyWarnings = dtb__587; f_CliOpts_optShowWarnings = dtb__588; f_CliOpts_optFormatExplicit = dtb__589; f_CliOpts_optWarningsExplicit = dtb__590; f_CliOpts_optDenyExplicit = dtb__591; f_CliOpts_optMaxErrors = dtb__592; f_CliOpts_optContinueOnError = dtb__593; f_CliOpts_optSarifItems = dtb__594; f_CliOpts_optRelease = dtb__595; f_CliOpts_optShowCascade = dtb__596; f_CliOpts_optWithSources = dtb__597; f_CliOpts_optFailFast = dtb__598; f_CliOpts_optTarget = dtb__599; f_CliOpts_optWasmOpt = dtb__600; f_CliOpts_optExplain = dtb__601 } -> dtb__594
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optRelease = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__602; f_CliOpts_optDiagLang = dtb__603; f_CliOpts_optLangExplicit = dtb__604; f_CliOpts_optDenyWarnings = dtb__605; f_CliOpts_optShowWarnings = dtb__606; f_CliOpts_optFormatExplicit = dtb__607; f_CliOpts_optWarningsExplicit = dtb__608; f_CliOpts_optDenyExplicit = dtb__609; f_CliOpts_optMaxErrors = dtb__610; f_CliOpts_optContinueOnError = dtb__611; f_CliOpts_optSarifItems = dtb__612; f_CliOpts_optRelease = dtb__613; f_CliOpts_optShowCascade = dtb__614; f_CliOpts_optWithSources = dtb__615; f_CliOpts_optFailFast = dtb__616; f_CliOpts_optTarget = dtb__617; f_CliOpts_optWasmOpt = dtb__618; f_CliOpts_optExplain = dtb__619 } -> dtb__613
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optShowCascade = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__620; f_CliOpts_optDiagLang = dtb__621; f_CliOpts_optLangExplicit = dtb__622; f_CliOpts_optDenyWarnings = dtb__623; f_CliOpts_optShowWarnings = dtb__624; f_CliOpts_optFormatExplicit = dtb__625; f_CliOpts_optWarningsExplicit = dtb__626; f_CliOpts_optDenyExplicit = dtb__627; f_CliOpts_optMaxErrors = dtb__628; f_CliOpts_optContinueOnError = dtb__629; f_CliOpts_optSarifItems = dtb__630; f_CliOpts_optRelease = dtb__631; f_CliOpts_optShowCascade = dtb__632; f_CliOpts_optWithSources = dtb__633; f_CliOpts_optFailFast = dtb__634; f_CliOpts_optTarget = dtb__635; f_CliOpts_optWasmOpt = dtb__636; f_CliOpts_optExplain = dtb__637 } -> dtb__632
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optWithSources = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__638; f_CliOpts_optDiagLang = dtb__639; f_CliOpts_optLangExplicit = dtb__640; f_CliOpts_optDenyWarnings = dtb__641; f_CliOpts_optShowWarnings = dtb__642; f_CliOpts_optFormatExplicit = dtb__643; f_CliOpts_optWarningsExplicit = dtb__644; f_CliOpts_optDenyExplicit = dtb__645; f_CliOpts_optMaxErrors = dtb__646; f_CliOpts_optContinueOnError = dtb__647; f_CliOpts_optSarifItems = dtb__648; f_CliOpts_optRelease = dtb__649; f_CliOpts_optShowCascade = dtb__650; f_CliOpts_optWithSources = dtb__651; f_CliOpts_optFailFast = dtb__652; f_CliOpts_optTarget = dtb__653; f_CliOpts_optWasmOpt = dtb__654; f_CliOpts_optExplain = dtb__655 } -> dtb__651
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optFailFast = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__656; f_CliOpts_optDiagLang = dtb__657; f_CliOpts_optLangExplicit = dtb__658; f_CliOpts_optDenyWarnings = dtb__659; f_CliOpts_optShowWarnings = dtb__660; f_CliOpts_optFormatExplicit = dtb__661; f_CliOpts_optWarningsExplicit = dtb__662; f_CliOpts_optDenyExplicit = dtb__663; f_CliOpts_optMaxErrors = dtb__664; f_CliOpts_optContinueOnError = dtb__665; f_CliOpts_optSarifItems = dtb__666; f_CliOpts_optRelease = dtb__667; f_CliOpts_optShowCascade = dtb__668; f_CliOpts_optWithSources = dtb__669; f_CliOpts_optFailFast = dtb__670; f_CliOpts_optTarget = dtb__671; f_CliOpts_optWasmOpt = dtb__672; f_CliOpts_optExplain = dtb__673 } -> dtb__670
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optTarget = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__674; f_CliOpts_optDiagLang = dtb__675; f_CliOpts_optLangExplicit = dtb__676; f_CliOpts_optDenyWarnings = dtb__677; f_CliOpts_optShowWarnings = dtb__678; f_CliOpts_optFormatExplicit = dtb__679; f_CliOpts_optWarningsExplicit = dtb__680; f_CliOpts_optDenyExplicit = dtb__681; f_CliOpts_optMaxErrors = dtb__682; f_CliOpts_optContinueOnError = dtb__683; f_CliOpts_optSarifItems = dtb__684; f_CliOpts_optRelease = dtb__685; f_CliOpts_optShowCascade = dtb__686; f_CliOpts_optWithSources = dtb__687; f_CliOpts_optFailFast = dtb__688; f_CliOpts_optTarget = dtb__689; f_CliOpts_optWasmOpt = dtb__690; f_CliOpts_optExplain = dtb__691 } -> dtb__689
  | _ -> failwith "DT: impossible branch"
))

# 90 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optWasmOpt = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__692; f_CliOpts_optDiagLang = dtb__693; f_CliOpts_optLangExplicit = dtb__694; f_CliOpts_optDenyWarnings = dtb__695; f_CliOpts_optShowWarnings = dtb__696; f_CliOpts_optFormatExplicit = dtb__697; f_CliOpts_optWarningsExplicit = dtb__698; f_CliOpts_optDenyExplicit = dtb__699; f_CliOpts_optMaxErrors = dtb__700; f_CliOpts_optContinueOnError = dtb__701; f_CliOpts_optSarifItems = dtb__702; f_CliOpts_optRelease = dtb__703; f_CliOpts_optShowCascade = dtb__704; f_CliOpts_optWithSources = dtb__705; f_CliOpts_optFailFast = dtb__706; f_CliOpts_optTarget = dtb__707; f_CliOpts_optWasmOpt = dtb__708; f_CliOpts_optExplain = dtb__709 } -> dtb__708
  | _ -> failwith "DT: impossible branch"
))

# 91 "Vuna/Compiler/Driver/CompilerCli.vuna"
let v_optExplain = (fun (p : t_CliOpts) -> (match p with
  | { f_CliOpts_optDiagFormat = dtb__710; f_CliOpts_optDiagLang = dtb__711; f_CliOpts_optLangExplicit = dtb__712; f_CliOpts_optDenyWarnings = dtb__713; f_CliOpts_optShowWarnings = dtb__714; f_CliOpts_optFormatExplicit = dtb__715; f_CliOpts_optWarningsExplicit = dtb__716; f_CliOpts_optDenyExplicit = dtb__717; f_CliOpts_optMaxErrors = dtb__718; f_CliOpts_optContinueOnError = dtb__719; f_CliOpts_optSarifItems = dtb__720; f_CliOpts_optRelease = dtb__721; f_CliOpts_optShowCascade = dtb__722; f_CliOpts_optWithSources = dtb__723; f_CliOpts_optFailFast = dtb__724; f_CliOpts_optTarget = dtb__725; f_CliOpts_optWasmOpt = dtb__726; f_CliOpts_optExplain = dtb__727 } -> dtb__727
  | _ -> failwith "DT: impossible branch"
))
