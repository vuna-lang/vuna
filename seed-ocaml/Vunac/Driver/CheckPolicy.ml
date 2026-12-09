open Vuna_runtime
type t_CheckSeverity = C_CheckSeverity_CheckOff | C_CheckSeverity_CheckWarn | C_CheckSeverity_CheckError
and t_CheckSuppression = { f_CheckSuppression_checkSuppAll : bool; f_CheckSuppression_checkSuppEvents : (int, bool, string Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List; f_CheckSuppression_checkSuppLines : (int, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List }

# 43 "Vunac/Driver/CheckPolicy.vuna"
let v_configErr = (fun (path : string) (msg : string) -> (((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhPackage) Base_dDiagnostic.C_Category_CatPackage) "PKG_Invalid") (String.concat "" [path; ": "; msg])))

# 47 "Vunac/Driver/CheckPolicy.vuna"
let v_severityOf = (fun (mc0 : string) -> (if (mc0 = "off") then (B_dData_dMaybe.C_Maybe_Just (C_CheckSeverity_CheckOff)) else (if (mc0 = "warn") then (B_dData_dMaybe.C_Maybe_Just (C_CheckSeverity_CheckWarn)) else (if (mc0 = "error") then (B_dData_dMaybe.C_Maybe_Just (C_CheckSeverity_CheckError)) else B_dData_dMaybe.C_Maybe_Nothing))))

# 58 "Vunac/Driver/CheckPolicy.vuna"
let rec v_isWarnCodeGo = (fun (mc0 : string) (mc1 : Base_dErrorCatalog_dUsage.t_WarnEntry Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> (if ((dtb__0).Base_dErrorCatalog_dUsage.f_WarnEntry_warnEntryCode = mc0) then true else ((v_isWarnCodeGo mc0) dtb__1))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 54 "Vunac/Driver/CheckPolicy.vuna"
let v_isWarnCode = (fun (code : string) -> ((v_isWarnCodeGo code) Base_dErrorCatalog_dUsage.v_warnAll))

# 32 "Vunac/Driver/CheckPolicy.vuna"
let rec v_parseRulesGo = (fun (mc0 : string) (mc1 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : (string, t_CheckSeverity) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__2, dtb__3) -> (match dtb__2 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__4; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__5 } -> (if (Core.v_not (v_isWarnCode dtb__4)) then (Base_dDiagnostic.C_Check_ErrC (((v_configErr mc0) (String.concat "" ["unknown or non-warning check rule `"; dtb__4; "` (only UN_ warnings can be configured)"])))) else (match (v_severityOf dtb__5) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_ErrC (((v_configErr mc0) (String.concat "" ["invalid severity for `"; dtb__4; "`: expected off | warn | error"]))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__6) -> (((v_parseRulesGo mc0) dtb__3) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__4; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__6 }, mc2)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 28 "Vunac/Driver/CheckPolicy.vuna"
let v_parseCheckRules = (fun (path : string) (rules : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (((v_parseRulesGo path) rules) Core.C_List_Nil))

# 75 "Vunac/Driver/CheckPolicy.vuna"
let rec v_lookupSeverity = (fun (mc0 : string) (mc1 : (string, t_CheckSeverity) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__7, dtb__8) -> (match dtb__7 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__9; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__10 } -> (if (dtb__9 = mc0) then dtb__10 else ((v_lookupSeverity mc0) dtb__8))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> C_CheckSeverity_CheckWarn
  | _ -> failwith "DT: impossible branch"
))

# 63 "Vunac/Driver/CheckPolicy.vuna"
let[@tail_mod_cons] rec v_applyCheckRules = (fun (mc0 : (string, t_CheckSeverity) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__11, dtb__12) -> (if (Core.v_not (v_isWarnCode (dtb__11).Base_dDiagnostic.f_Diagnostic_diagCode)) then (Core.C_List__x58__x58_ (dtb__11, ((v_applyCheckRules mc0) dtb__12))) else (match ((v_lookupSeverity (dtb__11).Base_dDiagnostic.f_Diagnostic_diagCode) mc0) with
  | C_CheckSeverity_CheckOff -> ((v_applyCheckRules mc0) dtb__12)
  | C_CheckSeverity_CheckError -> (Core.C_List__x58__x58_ ({ dtb__11 with Base_dDiagnostic.f_Diagnostic_diagSeverity = Base_dDiagnostic.C_Severity_SevError }, ((v_applyCheckRules mc0) dtb__12)))
  | C_CheckSeverity_CheckWarn -> (Core.C_List__x58__x58_ (dtb__11, ((v_applyCheckRules mc0) dtb__12)))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vunac/Driver/CheckPolicy.vuna"
let v_emptyCheckSuppression = { f_CheckSuppression_checkSuppAll = false; f_CheckSuppression_checkSuppEvents = Core.C_List_Nil; f_CheckSuppression_checkSuppLines = Core.C_List_Nil }

# 139 "Vunac/Driver/CheckPolicy.vuna"
let rec v_firstSpace = (fun (mc0 : int Core.t_List) (mc1 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__13, dtb__14) -> (if (if (dtb__13 = 32) then true else (dtb__13 = 9)) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__14 })) else ((v_firstSpace dtb__14) (Core.C_List__x58__x58_ (dtb__13, mc1))))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 132 "Vunac/Driver/CheckPolicy.vuna"
let v_directiveOf = (fun (body : string) -> (let nd_uscrut1 = ((v_firstSpace (Core.dtp_unpack body)) Core.C_List_Nil) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__15) -> (match dtb__15 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__16; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__17 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.dtp_pack (B_dData_dList.v_reverse dtb__16)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dString.v_trim (Core.dtp_pack dtb__17)) }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dString.v_trim body); B_dData_dTuple.f_Tuple2_t2_u1 = "" }))
  | _ -> failwith "DT: impossible branch"
)))

# 154 "Vunac/Driver/CheckPolicy.vuna"
let rec v_validateTargets = (fun (mc0 : string Core.t_List) (mc1 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__18, dtb__19) -> (if (if (dtb__18 = "all") then true else (v_isWarnCode dtb__18)) then ((Base_dCheck.v_bind ((v_validateTargets dtb__19) mc1)) (fun (tail : string Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ (dtb__18, tail)))))) else (Base_dDiagnostic.C_Check_ErrC (((v_configErr "vuna-check") (String.concat "" ["unknown check rule `"; dtb__18; "` on line "; (string_of_int mc1)])))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 145 "Vunac/Driver/CheckPolicy.vuna"
let v_parseTarget = (fun (arg : string) (line : int) -> (let names = ((B_dData_dList.v_filter (fun (w : string) -> (w <> ""))) ((B_dData_dList.v_concatMap (B_dData_dString.v_split " ")) ((B_dData_dString.v_split ",") arg))) in (match names with
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_ErrC (((v_configErr "vuna-check") ("missing rule target on line " ^ (string_of_int line)))))
  | _ -> ((v_validateTargets names) line)
)))

# 97 "Vunac/Driver/CheckPolicy.vuna"
let rec v_parseComments = (fun (mc0 : Frontend_dLexer.t_Comment Core.t_List) (mc1 : t_CheckSuppression) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__20, dtb__21) -> (let line = (Base_dLoc.v_spanStartLine (dtb__20).Frontend_dLexer.f_Comment_commentSpan) in (let text = (B_dData_dString.v_trim (dtb__20).Frontend_dLexer.f_Comment_commentText) in (if (Core.v_not ((B_dData_dString.v_startsWith "vuna-check:") text)) then ((v_parseComments dtb__21) mc1) else (let body = (B_dData_dString.v_trim (((B_dData_dString.v_substring 11) (bi_natSub (B_dData_dString.v_byteLength text) 11)) text)) in (let nd_uscrut8 = (v_directiveOf body) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__22) -> (match dtb__22 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__23; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__24 } -> (if (dtb__23 = "ignore-file") then ((v_parseComments dtb__21) { mc1 with f_CheckSuppression_checkSuppAll = true }) else (if (dtb__23 = "disable-next-line") then (match ((v_parseTarget dtb__24) line) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__25) -> (Base_dDiagnostic.C_Check_ErrC (dtb__25))
  | Base_dDiagnostic.C_Check_OkC (dtb__26) -> ((v_parseComments dtb__21) { mc1 with f_CheckSuppression_checkSuppLines = ((B_dData_dList.v_append (mc1).f_CheckSuppression_checkSuppLines) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (line + 1); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__26 }, Core.C_List_Nil))) })
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__23 = "disable-line") then (match ((v_parseTarget dtb__24) line) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__27) -> (Base_dDiagnostic.C_Check_ErrC (dtb__27))
  | Base_dDiagnostic.C_Check_OkC (dtb__28) -> ((v_parseComments dtb__21) { mc1 with f_CheckSuppression_checkSuppLines = ((B_dData_dList.v_append (mc1).f_CheckSuppression_checkSuppLines) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = line; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__28 }, Core.C_List_Nil))) })
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__23 = "disable") then (match ((v_parseTarget dtb__24) line) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__29) -> (Base_dDiagnostic.C_Check_ErrC (dtb__29))
  | Base_dDiagnostic.C_Check_OkC (dtb__30) -> ((v_parseComments dtb__21) { mc1 with f_CheckSuppression_checkSuppEvents = ((B_dData_dList.v_append (mc1).f_CheckSuppression_checkSuppEvents) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple3_t3_u0 = line; B_dData_dTuple.f_Tuple3_t3_u1 = true; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__30 }, Core.C_List_Nil))) })
  | _ -> failwith "DT: impossible branch"
) else (if (dtb__23 = "enable") then (match ((v_parseTarget dtb__24) line) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__31) -> (Base_dDiagnostic.C_Check_ErrC (dtb__31))
  | Base_dDiagnostic.C_Check_OkC (dtb__32) -> ((v_parseComments dtb__21) { mc1 with f_CheckSuppression_checkSuppEvents = ((B_dData_dList.v_append (mc1).f_CheckSuppression_checkSuppEvents) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple3_t3_u0 = line; B_dData_dTuple.f_Tuple3_t3_u1 = false; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__32 }, Core.C_List_Nil))) })
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiagnostic.C_Check_ErrC (((v_configErr "vuna-check") (String.concat "" ["unknown directive `"; dtb__23; "`"])))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_ErrC (((v_configErr "vuna-check") "empty directive")))
  | _ -> failwith "DT: impossible branch"
))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc1))
  | _ -> failwith "DT: impossible branch"
))

# 93 "Vunac/Driver/CheckPolicy.vuna"
let v_parseCheckSuppression = (fun (comments : Frontend_dLexer.t_Comment Core.t_List) -> ((v_parseComments comments) v_emptyCheckSuppression))

# 188 "Vunac/Driver/CheckPolicy.vuna"
let v_targetHas = (fun (target : string Core.t_List) (code : string) -> (if ((B_dData_dList.v_memName "all") target) then true else ((B_dData_dList.v_memName code) target)))

# 169 "Vunac/Driver/CheckPolicy.vuna"
let rec v_anyLine = (fun (mc0 : int) (mc1 : string) (mc2 : (int, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__33, dtb__34) -> (match dtb__33 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__35; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__36 } -> (if (if (dtb__35 = mc0) then ((v_targetHas dtb__36) mc1) else false) then true else (((v_anyLine mc0) mc1) dtb__34))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 179 "Vunac/Driver/CheckPolicy.vuna"
let rec v_eventSuppressedGo = (fun (mc0 : (int, bool, string Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (mc1 : int) (mc2 : string) (mc3 : bool) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__37, dtb__38) -> (match dtb__37 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__39; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__40; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__41 } -> (if (dtb__39 <= mc1) then ((((v_eventSuppressedGo dtb__38) mc1) mc2) (if ((v_targetHas dtb__41) mc2) then dtb__40 else mc3)) else mc3)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> mc3
  | _ -> failwith "DT: impossible branch"
))

# 175 "Vunac/Driver/CheckPolicy.vuna"
let v_eventSuppressed = (fun (events : (int, bool, string Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (line : int) (code : string) -> ((((v_eventSuppressedGo events) line) code) false))

# 163 "Vunac/Driver/CheckPolicy.vuna"
let v_checkSuppressed = (fun (supp : t_CheckSuppression) (line : int) (code : string) -> (if (if (supp).f_CheckSuppression_checkSuppAll then true else (((v_anyLine line) code) (supp).f_CheckSuppression_checkSuppLines)) then true else (((v_eventSuppressed (supp).f_CheckSuppression_checkSuppEvents) line) code)))

# 81 "Vunac/Driver/CheckPolicy.vuna"
let v_checkSuppAll = (fun (p : t_CheckSuppression) -> (match p with
  | { f_CheckSuppression_checkSuppAll = dtb__42; f_CheckSuppression_checkSuppEvents = dtb__43; f_CheckSuppression_checkSuppLines = dtb__44 } -> dtb__42
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vunac/Driver/CheckPolicy.vuna"
let v_checkSuppEvents = (fun (p : t_CheckSuppression) -> (match p with
  | { f_CheckSuppression_checkSuppAll = dtb__45; f_CheckSuppression_checkSuppEvents = dtb__46; f_CheckSuppression_checkSuppLines = dtb__47 } -> dtb__46
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vunac/Driver/CheckPolicy.vuna"
let v_checkSuppLines = (fun (p : t_CheckSuppression) -> (match p with
  | { f_CheckSuppression_checkSuppAll = dtb__48; f_CheckSuppression_checkSuppEvents = dtb__49; f_CheckSuppression_checkSuppLines = dtb__50 } -> dtb__50
  | _ -> failwith "DT: impossible branch"
))
