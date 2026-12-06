open Vuna_runtime
type t_Reserved = C_Reserved_RsListNil | C_Reserved_RsListCons | C_Reserved_RsTuple of (Base_dTupleArity.t_TupleArity) | C_Reserved_RsTupleUnit | C_Reserved_RsAscribe | C_Reserved_RsLocalSig | C_Reserved_RsPerform | C_Reserved_RsHandle | C_Reserved_RsHandleNoRet | C_Reserved_RsRowAt | C_Reserved_RsAppAt | C_Reserved_RsInstArg | C_Reserved_RsOverCtor of (string) * (string B_dData_dList.t_List) | C_Reserved_RsOverValue of (string) * (string B_dData_dList.t_List) | C_Reserved_RsMacro of (string) | C_Reserved_RsMacroRef of (string) | C_Reserved_RsDoBind of (string) | C_Reserved_RsDoIgnore of (string) | C_Reserved_RsFieldSel of (string) * (string)

# 22 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_holeNamed = (fun (name : string) -> (if ((String.length name) >= 2) then ((let b = name in let k = 0 in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = 63) else false))

# 19 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_isHoleName = (fun (name : string) -> (if (name = "_") then true else (v_holeNamed name)))

# 26 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_holeNameOf = (fun (name : string) -> (if (v_holeNamed name) then name else ""))

# 40 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_internalNamePrefix = "@vuna@"

# 44 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_isInternalSyntaxName = (fun (name : string) -> ((B_dData_dString.v_startsWith v_internalNamePrefix) name))

# 99 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsListNilText = "@vuna@list@nil"

# 102 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsListConsText = "@vuna@list@cons"

# 105 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsTuplePrefix = "@vuna@tuple@"

# 109 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsTuplePairLegacyText = "@vuna@tuple@pair"

# 112 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsTupleUnitText = "@vuna@tuple@unit"

# 115 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsAscribeText = "@vuna@ascribe"

# 120 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsLocalSigText = "@vuna@localSig"

# 123 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsPerformText = "@vuna@perform"

# 126 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsHandleText = "@vuna@handle"

# 129 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsHandleNoRetText = "@vuna@handle@noret"

# 132 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsRowAtText = "@vuna@row@at"

# 135 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsAppAtText = "@vuna@app@at"

# 138 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsInstArgText = "@vuna@inst@arg"

# 142 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsOverCtorPrefix = "@vuna@ctor@"

# 145 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsOverValuePrefix = "@vuna@value@"

# 148 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsMacroPrefix = "@vuna@macro@"

# 152 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsMacroRefPrefix = "@vuna@macro@ref@"

# 155 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsDoBindPrefix = "@vuna@do@bind@"

# 158 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsDoIgnorePrefix = "@vuna@do@ignore@"

# 161 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsFieldSelPrefix = "@vuna@select@"

# 246 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_isParserSurface = (fun (mc0 : t_Reserved) -> (match mc0 with
  | C_Reserved_RsFieldSel (dtb__0, dtb__1) -> false
  | C_Reserved_RsDoIgnore (dtb__2) -> false
  | C_Reserved_RsDoBind (dtb__3) -> false
  | C_Reserved_RsMacroRef (dtb__4) -> false
  | C_Reserved_RsMacro (dtb__5) -> false
  | C_Reserved_RsOverValue (dtb__6, dtb__7) -> false
  | C_Reserved_RsOverCtor (dtb__8, dtb__9) -> false
  | C_Reserved_RsInstArg -> false
  | C_Reserved_RsAppAt -> true
  | C_Reserved_RsRowAt -> true
  | C_Reserved_RsHandleNoRet -> true
  | C_Reserved_RsHandle -> true
  | C_Reserved_RsPerform -> true
  | C_Reserved_RsLocalSig -> false
  | C_Reserved_RsAscribe -> true
  | C_Reserved_RsTupleUnit -> true
  | C_Reserved_RsTuple (dtb__10) -> true
  | C_Reserved_RsListCons -> true
  | C_Reserved_RsListNil -> true
  | _ -> failwith "DT: impossible branch"
))

# 268 "Vuna/Compiler/Frontend/Reserved.vuna"
let[@tail_mod_cons] rec v_dropEmpty = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__11, dtb__12) -> (if (dtb__11 = "") then (v_dropEmpty dtb__12) else (B_dData_dList.C_List__x58__x58_ (dtb__11, (v_dropEmpty dtb__12))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 273 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_isMacroSyntaxName = (fun (name : string) -> ((B_dData_dString.v_startsWith v_rsMacroPrefix) name))

# 277 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_isMacroRefName = (fun (name : string) -> ((B_dData_dString.v_startsWith v_rsMacroRefPrefix) name))

# 286 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_isFieldSelText = (fun (name : string) -> ((B_dData_dString.v_startsWith v_rsFieldSelPrefix) name))

# 356 "Vuna/Compiler/Frontend/Reserved.vuna"
let rec v_dropNChars = (fun (n : int) (xs : int B_dData_dList.t_List) -> (if (n <= 0) then xs else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__13, dtb__14) -> ((v_dropNChars (n - 1)) dtb__14)
  | _ -> failwith "DT: impossible branch"
)))

# 351 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_dropNamePrefix = (fun (p : string) (name : string) -> (if ((B_dData_dString.v_startsWith p) name) then (B_dData_dList.dtp_pack ((v_dropNChars (String.length p)) (B_dData_dList.dtp_unpack name))) else name))

# 228 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_fieldSelParts = (fun (name : string) -> (let nd_uscrut1 = ((Base_dLoc.v_splitOnChar 64) ((v_dropNamePrefix v_rsFieldSelPrefix) name)) in (match nd_uscrut1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__15, dtb__16) -> (match dtb__16 with
  | B_dData_dList.C_List__x58__x58_ (dtb__17, dtb__18) -> (match dtb__18 with
  | B_dData_dList.C_List_Nil -> (if (if (dtb__15 = "") then true else (dtb__17 = "")) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ((C_Reserved_RsFieldSel (dtb__15, dtb__17)))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 236 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_overParts = (fun (prefix : string) (name : string) -> (match ((Base_dLoc.v_splitOnChar 64) ((v_dropNamePrefix prefix) name)) with
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dList.C_List__x58__x58_ (dtb__19, dtb__20) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__19; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dropEmpty dtb__20) }))
  | _ -> failwith "DT: impossible branch"
))

# 187 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_classify = (fun (name : string) -> (if (name = v_rsListNilText) then (B_dData_dMaybe.C_Maybe_Just (C_Reserved_RsListNil)) else (if (name = v_rsListConsText) then (B_dData_dMaybe.C_Maybe_Just (C_Reserved_RsListCons)) else (if (name = v_rsTupleUnitText) then (B_dData_dMaybe.C_Maybe_Just (C_Reserved_RsTupleUnit)) else (if (name = v_rsTuplePairLegacyText) then (B_dData_dMaybe.C_Maybe_Just ((C_Reserved_RsTuple (Base_dTupleArity.C_TupleArity_Arity2)))) else (if ((B_dData_dString.v_startsWith v_rsTuplePrefix) name) then (match (Base_dTupleArity.v_tupleArityOfInt ((B_dData_dString.v_parseIntOr (0 - 1)) ((v_dropNamePrefix v_rsTuplePrefix) name))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__21) -> (B_dData_dMaybe.C_Maybe_Just ((C_Reserved_RsTuple (dtb__21))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else (if (name = v_rsAscribeText) then (B_dData_dMaybe.C_Maybe_Just (C_Reserved_RsAscribe)) else (if (name = v_rsLocalSigText) then (B_dData_dMaybe.C_Maybe_Just (C_Reserved_RsLocalSig)) else (if (name = v_rsPerformText) then (B_dData_dMaybe.C_Maybe_Just (C_Reserved_RsPerform)) else (if (name = v_rsHandleText) then (B_dData_dMaybe.C_Maybe_Just (C_Reserved_RsHandle)) else (if (name = v_rsHandleNoRetText) then (B_dData_dMaybe.C_Maybe_Just (C_Reserved_RsHandleNoRet)) else (if (name = v_rsRowAtText) then (B_dData_dMaybe.C_Maybe_Just (C_Reserved_RsRowAt)) else (if (name = v_rsAppAtText) then (B_dData_dMaybe.C_Maybe_Just (C_Reserved_RsAppAt)) else (if (name = v_rsInstArgText) then (B_dData_dMaybe.C_Maybe_Just (C_Reserved_RsInstArg)) else (if ((B_dData_dString.v_startsWith v_rsOverCtorPrefix) name) then (let nd_uscrut1 = ((v_overParts v_rsOverCtorPrefix) name) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__22) -> (match dtb__22 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__23; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__24 } -> (B_dData_dMaybe.C_Maybe_Just ((C_Reserved_RsOverCtor (dtb__23, dtb__24))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else (if ((B_dData_dString.v_startsWith v_rsOverValuePrefix) name) then (let nd_uscrut1 = ((v_overParts v_rsOverValuePrefix) name) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__25) -> (match dtb__25 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__26; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__27 } -> (B_dData_dMaybe.C_Maybe_Just ((C_Reserved_RsOverValue (dtb__26, dtb__27))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else (if ((B_dData_dString.v_startsWith v_rsMacroRefPrefix) name) then (B_dData_dMaybe.C_Maybe_Just ((C_Reserved_RsMacroRef (((v_dropNamePrefix v_rsMacroRefPrefix) name))))) else (if ((B_dData_dString.v_startsWith v_rsMacroPrefix) name) then (B_dData_dMaybe.C_Maybe_Just ((C_Reserved_RsMacro (((v_dropNamePrefix v_rsMacroPrefix) name))))) else (if ((B_dData_dString.v_startsWith v_rsDoBindPrefix) name) then (B_dData_dMaybe.C_Maybe_Just ((C_Reserved_RsDoBind (((v_dropNamePrefix v_rsDoBindPrefix) name))))) else (if ((B_dData_dString.v_startsWith v_rsDoIgnorePrefix) name) then (B_dData_dMaybe.C_Maybe_Just ((C_Reserved_RsDoIgnore (((v_dropNamePrefix v_rsDoIgnorePrefix) name))))) else (if ((B_dData_dString.v_startsWith v_rsFieldSelPrefix) name) then (v_fieldSelParts name) else B_dData_dMaybe.C_Maybe_Nothing)))))))))))))))))))))

# 281 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_macroRefTarget = (fun (name : string) -> (if ((B_dData_dString.v_startsWith v_rsMacroRefPrefix) name) then ((v_dropNamePrefix v_rsMacroRefPrefix) name) else ""))

# 290 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_macroNameOf = (fun (name : string) -> (let nd_uscrut1 = (v_classify name) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__28) -> (match dtb__28 with
  | C_Reserved_RsMacro (dtb__29) -> (B_dData_dMaybe.C_Maybe_Just (dtb__29))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 301 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_isOverCtorName = (fun (name : string) -> (let nd_uscrut1 = (v_classify name) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__30) -> (match dtb__30 with
  | C_Reserved_RsOverCtor (dtb__31, dtb__32) -> true
  | _ -> false
)
  | _ -> false
)))

# 308 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_overCtorShort = (fun (name : string) -> (let nd_uscrut1 = (v_classify name) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__33) -> (match dtb__33 with
  | C_Reserved_RsOverCtor (dtb__34, dtb__35) -> dtb__34
  | _ -> ""
)
  | _ -> ""
)))

# 315 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_overCtorTargets = (fun (name : string) -> (let nd_uscrut1 = (v_classify name) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__36) -> (match dtb__36 with
  | C_Reserved_RsOverCtor (dtb__37, dtb__38) -> dtb__38
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)))

# 322 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_isOverValueName = (fun (name : string) -> (let nd_uscrut1 = (v_classify name) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__39) -> (match dtb__39 with
  | C_Reserved_RsOverValue (dtb__40, dtb__41) -> true
  | _ -> false
)
  | _ -> false
)))

# 329 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_overValueShort = (fun (name : string) -> (let nd_uscrut1 = (v_classify name) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__42) -> (match dtb__42 with
  | C_Reserved_RsOverValue (dtb__43, dtb__44) -> dtb__43
  | _ -> ""
)
  | _ -> ""
)))

# 336 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_overValueTargets = (fun (name : string) -> (let nd_uscrut1 = (v_classify name) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__45) -> (match dtb__45 with
  | C_Reserved_RsOverValue (dtb__46, dtb__47) -> dtb__47
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)))

# 343 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_doSyntaxCanonical = (fun (name : string) -> (let nd_uscrut1 = (v_classify name) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__48) -> (match dtb__48 with
  | C_Reserved_RsDoIgnore (dtb__49) -> (B_dData_dMaybe.C_Maybe_Just (dtb__49))
  | C_Reserved_RsDoBind (dtb__50) -> (B_dData_dMaybe.C_Maybe_Just (dtb__50))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 366 "Vuna/Compiler/Frontend/Reserved.vuna"
let rec v_joinWithAt = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__51, dtb__52) -> (match dtb__52 with
  | B_dData_dList.C_List_Nil -> dtb__51
  | _ -> (String.concat "" [dtb__51; "@"; (v_joinWithAt dtb__52)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 165 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_reservedText = (fun (mc0 : t_Reserved) -> (match mc0 with
  | C_Reserved_RsFieldSel (dtb__53, dtb__54) -> (String.concat "" [v_rsFieldSelPrefix; dtb__53; "@"; dtb__54])
  | C_Reserved_RsDoIgnore (dtb__55) -> (v_rsDoIgnorePrefix ^ dtb__55)
  | C_Reserved_RsDoBind (dtb__56) -> (v_rsDoBindPrefix ^ dtb__56)
  | C_Reserved_RsMacroRef (dtb__57) -> (v_rsMacroRefPrefix ^ dtb__57)
  | C_Reserved_RsMacro (dtb__58) -> (v_rsMacroPrefix ^ dtb__58)
  | C_Reserved_RsOverValue (dtb__59, dtb__60) -> (String.concat "" [v_rsOverValuePrefix; dtb__59; "@"; (v_joinWithAt dtb__60)])
  | C_Reserved_RsOverCtor (dtb__61, dtb__62) -> (String.concat "" [v_rsOverCtorPrefix; dtb__61; "@"; (v_joinWithAt dtb__62)])
  | C_Reserved_RsInstArg -> v_rsInstArgText
  | C_Reserved_RsAppAt -> v_rsAppAtText
  | C_Reserved_RsRowAt -> v_rsRowAtText
  | C_Reserved_RsHandleNoRet -> v_rsHandleNoRetText
  | C_Reserved_RsHandle -> v_rsHandleText
  | C_Reserved_RsPerform -> v_rsPerformText
  | C_Reserved_RsLocalSig -> v_rsLocalSigText
  | C_Reserved_RsAscribe -> v_rsAscribeText
  | C_Reserved_RsTupleUnit -> v_rsTupleUnitText
  | C_Reserved_RsTuple (dtb__63) -> (v_rsTuplePrefix ^ (string_of_int (Base_dTupleArity.v_tupleArityInt dtb__63)))
  | C_Reserved_RsListCons -> v_rsListConsText
  | C_Reserved_RsListNil -> v_rsListNilText
  | _ -> failwith "DT: impossible branch"
))

# 375 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_doPatternBinderName = "@vuna@do@pat"

# 384 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_handleOpBinderName = "@vuna@handle@o"

# 388 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_handleOpIndexBinderName = "@vuna@handle@ix"

# 392 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_handleSigBinderName = "@vuna@handle@sig"

# 396 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_handleRetBinderName = "@vuna@handle@ret"

# 400 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_recordProjBinderName = (fun (i : int) -> ("@vuna@record@proj" ^ (string_of_int i)))

# 404 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_recordArgBinderName = (fun (i : int) -> ("@vuna@record@arg" ^ (string_of_int i)))

# 408 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_recordHiddenFieldBinderName = (fun (i : int) -> ("@vuna@record@hf" ^ (string_of_int i)))

# 420 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_synthNamePrefix = "#"

# 424 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_isSynthName = (fun (name : string) -> ((B_dData_dString.v_startsWith v_synthNamePrefix) name))

# 428 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_sectionBinderName = "#section"

# 434 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_macroBinderName = (fun (moduleName : string) (macroName : string) (key : string) -> (String.concat "" [v_synthNamePrefix; "macro"; (((B_dData_dString.v_substring 0) 16) (Base_dHash.v_digestHex (Base_dHash.v_digestOfString (String.concat "" [moduleName; "|"; macroName; "|"; key]))))]))

# 439 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_dictBinderName = (fun (k : int) -> ("#dict" ^ (string_of_int k)))

# 443 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_etaBinderName = (fun (i : int) -> ("#eta" ^ (string_of_int i)))

# 447 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_teleProbeBinderName = "#tele"

# 451 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_ovProbeName = (fun (i : int) -> ("#ov" ^ (string_of_int i)))
