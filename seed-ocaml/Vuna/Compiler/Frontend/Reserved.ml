open Vuna_runtime
type t_Reserved = C_Reserved_RsListNil | C_Reserved_RsListCons | C_Reserved_RsTuple of (Base_dTuple.t_TupleArity) | C_Reserved_RsTupleUnit | C_Reserved_RsAscribe | C_Reserved_RsPerform | C_Reserved_RsHandle | C_Reserved_RsHandleNoRet | C_Reserved_RsRowAt | C_Reserved_RsAppAt | C_Reserved_RsInstArg | C_Reserved_RsOverCtor of (string) * (string B_dData_dList.t_List) | C_Reserved_RsOverValue of (string) * (string B_dData_dList.t_List) | C_Reserved_RsMacro of (string) | C_Reserved_RsDoBind of (string) | C_Reserved_RsDoIgnore of (string) | C_Reserved_RsFieldSel of (string) * (string)

# 21 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_holeNamed = (fun (name : string) -> (let nd_uscrut1 = (B_dData_dList.dtp_unpack name) in (match nd_uscrut1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (if (dtb__0 = 63) then (match dtb__1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2, dtb__3) -> true
  | _ -> false
) else false)
  | _ -> false
)))

# 18 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_isHoleName = (fun (name : string) -> (if (name = "_") then true else (v_holeNamed name)))

# 28 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_holeNameOf = (fun (name : string) -> (if (v_holeNamed name) then name else ""))

# 40 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_internalNamePrefix = "@vuna@"

# 44 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_isInternalSyntaxName = (fun (name : string) -> ((B_dData_dString.v_startsWith v_internalNamePrefix) name))

# 94 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsListNilText = "@vuna@list@nil"

# 97 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsListConsText = "@vuna@list@cons"

# 100 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsTuplePrefix = "@vuna@tuple@"

# 104 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsTuplePairLegacyText = "@vuna@tuple@pair"

# 107 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsTupleUnitText = "@vuna@tuple@unit"

# 110 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsAscribeText = "@vuna@ascribe"

# 113 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsPerformText = "@vuna@perform"

# 116 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsHandleText = "@vuna@handle"

# 119 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsHandleNoRetText = "@vuna@handle@noret"

# 122 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsRowAtText = "@vuna@row@at"

# 125 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsAppAtText = "@vuna@app@at"

# 128 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsInstArgText = "@vuna@inst@arg"

# 132 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsOverCtorPrefix = "@vuna@ctor@"

# 135 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsOverValuePrefix = "@vuna@value@"

# 138 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsMacroPrefix = "@vuna@macro@"

# 141 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsDoBindPrefix = "@vuna@do@bind@"

# 144 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsDoIgnorePrefix = "@vuna@do@ignore@"

# 147 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_rsFieldSelPrefix = "@vuna@select@"

# 228 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_isParserSurface = (fun (mc0 : t_Reserved) -> (match mc0 with
  | C_Reserved_RsFieldSel (dtb__4, dtb__5) -> false
  | C_Reserved_RsDoIgnore (dtb__6) -> false
  | C_Reserved_RsDoBind (dtb__7) -> false
  | C_Reserved_RsMacro (dtb__8) -> false
  | C_Reserved_RsOverValue (dtb__9, dtb__10) -> false
  | C_Reserved_RsOverCtor (dtb__11, dtb__12) -> false
  | C_Reserved_RsInstArg -> false
  | C_Reserved_RsAppAt -> true
  | C_Reserved_RsRowAt -> true
  | C_Reserved_RsHandleNoRet -> true
  | C_Reserved_RsHandle -> true
  | C_Reserved_RsPerform -> true
  | C_Reserved_RsAscribe -> true
  | C_Reserved_RsTupleUnit -> true
  | C_Reserved_RsTuple (dtb__13) -> true
  | C_Reserved_RsListCons -> true
  | C_Reserved_RsListNil -> true
  | _ -> failwith "DT: impossible branch"
))

# 248 "Vuna/Compiler/Frontend/Reserved.vuna"
let[@tail_mod_cons] rec v_dropEmpty = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__14, dtb__15) -> (if (dtb__14 = "") then (v_dropEmpty dtb__15) else (B_dData_dList.C_List__x58__x58_ (dtb__14, (v_dropEmpty dtb__15))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 253 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_isMacroSyntaxName = (fun (name : string) -> ((B_dData_dString.v_startsWith v_rsMacroPrefix) name))

# 257 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_isFieldSelText = (fun (name : string) -> ((B_dData_dString.v_startsWith v_rsFieldSelPrefix) name))

# 327 "Vuna/Compiler/Frontend/Reserved.vuna"
let rec v_dropNChars = (fun (n : int) (xs : int B_dData_dList.t_List) -> (if (n <= 0) then xs else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__16, dtb__17) -> ((v_dropNChars (n - 1)) dtb__17)
  | _ -> failwith "DT: impossible branch"
)))

# 322 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_dropNamePrefix = (fun (p : string) (name : string) -> (if ((B_dData_dString.v_startsWith p) name) then (B_dData_dList.dtp_pack ((v_dropNChars (String.length p)) (B_dData_dList.dtp_unpack name))) else name))

# 210 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_fieldSelParts = (fun (name : string) -> (let nd_uscrut1 = ((Base_dSource.v_splitOnChar 64) ((v_dropNamePrefix v_rsFieldSelPrefix) name)) in (match nd_uscrut1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__18, dtb__19) -> (match dtb__19 with
  | B_dData_dList.C_List__x58__x58_ (dtb__20, dtb__21) -> (match dtb__21 with
  | B_dData_dList.C_List_Nil -> (if (if (dtb__18 = "") then true else (dtb__20 = "")) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ((C_Reserved_RsFieldSel (dtb__18, dtb__20)))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 218 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_overParts = (fun (prefix : string) (name : string) -> (match ((Base_dSource.v_splitOnChar 64) ((v_dropNamePrefix prefix) name)) with
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dList.C_List__x58__x58_ (dtb__22, dtb__23) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__22; B_dData_dTuple.f_Tuple2_t2_u1 = (v_dropEmpty dtb__23) }))
  | _ -> failwith "DT: impossible branch"
))

# 171 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_classify = (fun (name : string) -> (if (name = v_rsListNilText) then (B_dData_dMaybe.C_Maybe_Just (C_Reserved_RsListNil)) else (if (name = v_rsListConsText) then (B_dData_dMaybe.C_Maybe_Just (C_Reserved_RsListCons)) else (if (name = v_rsTupleUnitText) then (B_dData_dMaybe.C_Maybe_Just (C_Reserved_RsTupleUnit)) else (if (name = v_rsTuplePairLegacyText) then (B_dData_dMaybe.C_Maybe_Just ((C_Reserved_RsTuple (Base_dTuple.C_TupleArity_Arity2)))) else (if ((B_dData_dString.v_startsWith v_rsTuplePrefix) name) then (match (Base_dTuple.v_tupleArityOfInt ((B_dData_dString.v_parseIntOr (0 - 1)) ((v_dropNamePrefix v_rsTuplePrefix) name))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__24) -> (B_dData_dMaybe.C_Maybe_Just ((C_Reserved_RsTuple (dtb__24))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else (if (name = v_rsAscribeText) then (B_dData_dMaybe.C_Maybe_Just (C_Reserved_RsAscribe)) else (if (name = v_rsPerformText) then (B_dData_dMaybe.C_Maybe_Just (C_Reserved_RsPerform)) else (if (name = v_rsHandleText) then (B_dData_dMaybe.C_Maybe_Just (C_Reserved_RsHandle)) else (if (name = v_rsHandleNoRetText) then (B_dData_dMaybe.C_Maybe_Just (C_Reserved_RsHandleNoRet)) else (if (name = v_rsRowAtText) then (B_dData_dMaybe.C_Maybe_Just (C_Reserved_RsRowAt)) else (if (name = v_rsAppAtText) then (B_dData_dMaybe.C_Maybe_Just (C_Reserved_RsAppAt)) else (if (name = v_rsInstArgText) then (B_dData_dMaybe.C_Maybe_Just (C_Reserved_RsInstArg)) else (if ((B_dData_dString.v_startsWith v_rsOverCtorPrefix) name) then (let nd_uscrut1 = ((v_overParts v_rsOverCtorPrefix) name) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__25) -> (match dtb__25 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__26; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__27 } -> (B_dData_dMaybe.C_Maybe_Just ((C_Reserved_RsOverCtor (dtb__26, dtb__27))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else (if ((B_dData_dString.v_startsWith v_rsOverValuePrefix) name) then (let nd_uscrut1 = ((v_overParts v_rsOverValuePrefix) name) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__28) -> (match dtb__28 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__29; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__30 } -> (B_dData_dMaybe.C_Maybe_Just ((C_Reserved_RsOverValue (dtb__29, dtb__30))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else (if ((B_dData_dString.v_startsWith v_rsMacroPrefix) name) then (B_dData_dMaybe.C_Maybe_Just ((C_Reserved_RsMacro (((v_dropNamePrefix v_rsMacroPrefix) name))))) else (if ((B_dData_dString.v_startsWith v_rsDoBindPrefix) name) then (B_dData_dMaybe.C_Maybe_Just ((C_Reserved_RsDoBind (((v_dropNamePrefix v_rsDoBindPrefix) name))))) else (if ((B_dData_dString.v_startsWith v_rsDoIgnorePrefix) name) then (B_dData_dMaybe.C_Maybe_Just ((C_Reserved_RsDoIgnore (((v_dropNamePrefix v_rsDoIgnorePrefix) name))))) else (if ((B_dData_dString.v_startsWith v_rsFieldSelPrefix) name) then (v_fieldSelParts name) else B_dData_dMaybe.C_Maybe_Nothing)))))))))))))))))))

# 261 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_macroNameOf = (fun (name : string) -> (let nd_uscrut1 = (v_classify name) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__31) -> (match dtb__31 with
  | C_Reserved_RsMacro (dtb__32) -> (B_dData_dMaybe.C_Maybe_Just (dtb__32))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 272 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_isOverCtorName = (fun (name : string) -> (let nd_uscrut1 = (v_classify name) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__33) -> (match dtb__33 with
  | C_Reserved_RsOverCtor (dtb__34, dtb__35) -> true
  | _ -> false
)
  | _ -> false
)))

# 279 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_overCtorShort = (fun (name : string) -> (let nd_uscrut1 = (v_classify name) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__36) -> (match dtb__36 with
  | C_Reserved_RsOverCtor (dtb__37, dtb__38) -> dtb__37
  | _ -> ""
)
  | _ -> ""
)))

# 286 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_overCtorTargets = (fun (name : string) -> (let nd_uscrut1 = (v_classify name) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__39) -> (match dtb__39 with
  | C_Reserved_RsOverCtor (dtb__40, dtb__41) -> dtb__41
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)))

# 293 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_isOverValueName = (fun (name : string) -> (let nd_uscrut1 = (v_classify name) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__42) -> (match dtb__42 with
  | C_Reserved_RsOverValue (dtb__43, dtb__44) -> true
  | _ -> false
)
  | _ -> false
)))

# 300 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_overValueShort = (fun (name : string) -> (let nd_uscrut1 = (v_classify name) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__45) -> (match dtb__45 with
  | C_Reserved_RsOverValue (dtb__46, dtb__47) -> dtb__46
  | _ -> ""
)
  | _ -> ""
)))

# 307 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_overValueTargets = (fun (name : string) -> (let nd_uscrut1 = (v_classify name) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__48) -> (match dtb__48 with
  | C_Reserved_RsOverValue (dtb__49, dtb__50) -> dtb__50
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)))

# 314 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_doSyntaxCanonical = (fun (name : string) -> (let nd_uscrut1 = (v_classify name) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__51) -> (match dtb__51 with
  | C_Reserved_RsDoIgnore (dtb__52) -> (B_dData_dMaybe.C_Maybe_Just (dtb__52))
  | C_Reserved_RsDoBind (dtb__53) -> (B_dData_dMaybe.C_Maybe_Just (dtb__53))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 337 "Vuna/Compiler/Frontend/Reserved.vuna"
let rec v_joinWithAt = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__54, dtb__55) -> (match dtb__55 with
  | B_dData_dList.C_List_Nil -> dtb__54
  | _ -> (String.concat "" [dtb__54; "@"; (v_joinWithAt dtb__55)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 151 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_reservedText = (fun (mc0 : t_Reserved) -> (match mc0 with
  | C_Reserved_RsFieldSel (dtb__56, dtb__57) -> (String.concat "" [v_rsFieldSelPrefix; dtb__56; "@"; dtb__57])
  | C_Reserved_RsDoIgnore (dtb__58) -> (v_rsDoIgnorePrefix ^ dtb__58)
  | C_Reserved_RsDoBind (dtb__59) -> (v_rsDoBindPrefix ^ dtb__59)
  | C_Reserved_RsMacro (dtb__60) -> (v_rsMacroPrefix ^ dtb__60)
  | C_Reserved_RsOverValue (dtb__61, dtb__62) -> (String.concat "" [v_rsOverValuePrefix; dtb__61; "@"; (v_joinWithAt dtb__62)])
  | C_Reserved_RsOverCtor (dtb__63, dtb__64) -> (String.concat "" [v_rsOverCtorPrefix; dtb__63; "@"; (v_joinWithAt dtb__64)])
  | C_Reserved_RsInstArg -> v_rsInstArgText
  | C_Reserved_RsAppAt -> v_rsAppAtText
  | C_Reserved_RsRowAt -> v_rsRowAtText
  | C_Reserved_RsHandleNoRet -> v_rsHandleNoRetText
  | C_Reserved_RsHandle -> v_rsHandleText
  | C_Reserved_RsPerform -> v_rsPerformText
  | C_Reserved_RsAscribe -> v_rsAscribeText
  | C_Reserved_RsTupleUnit -> v_rsTupleUnitText
  | C_Reserved_RsTuple (dtb__65) -> (v_rsTuplePrefix ^ (string_of_int (Base_dTuple.v_tupleArityInt dtb__65)))
  | C_Reserved_RsListCons -> v_rsListConsText
  | C_Reserved_RsListNil -> v_rsListNilText
  | _ -> failwith "DT: impossible branch"
))

# 346 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_doPatternBinderName = "@vuna@do@pat"

# 355 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_handleOpBinderName = "@vuna@handle@o"

# 359 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_handleOpIndexBinderName = "@vuna@handle@ix"

# 363 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_handleSigBinderName = "@vuna@handle@sig"

# 367 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_handleRetBinderName = "@vuna@handle@ret"

# 371 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_recordProjBinderName = (fun (i : int) -> ("@vuna@record@proj" ^ (string_of_int i)))

# 375 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_recordArgBinderName = (fun (i : int) -> ("@vuna@record@arg" ^ (string_of_int i)))

# 379 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_recordHiddenFieldBinderName = (fun (i : int) -> ("@vuna@record@hf" ^ (string_of_int i)))

# 391 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_synthNamePrefix = "#"

# 395 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_isSynthName = (fun (name : string) -> ((B_dData_dString.v_startsWith v_synthNamePrefix) name))

# 399 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_sectionBinderName = "#section"

# 403 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_dictBinderName = (fun (k : int) -> ("#dict" ^ (string_of_int k)))

# 407 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_etaBinderName = (fun (i : int) -> ("#eta" ^ (string_of_int i)))

# 411 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_teleProbeBinderName = "#tele"

# 415 "Vuna/Compiler/Frontend/Reserved.vuna"
let v_ovProbeName = (fun (i : int) -> ("#ov" ^ (string_of_int i)))
