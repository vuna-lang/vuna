open Vuna_runtime
type t_ParseMode = C_ParseMode_PmStrict | C_ParseMode_PmTool
and t_EventMode = C_EventMode_EvNone | C_EventMode_EvLayout | C_EventMode_EvFull
and t_PState = { f_PState_fileOf : string; f_PState_sourceOf : string; f_PState_toksOf : Frontend_dLexer.t_PTok B_dData_dList.t_List; f_PState_lastPos : Base_dSource.t_Pos; f_PState_toksLeft : int; f_PState_pmodeOf : t_ParseMode; f_PState_tokIndex : int; f_PState_pendEvents : Frontend_dCst.t_NodeEvent B_dData_dList.t_List; f_PState_nextNodeId : int; f_PState_openNodeId : int; f_PState_subStream : bool; f_PState_backtickShapes : (int, bool) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_PState_sectionShapes : (int, Frontend_dCst.t_SectionShape) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_PState_interpMultis : (int, bool) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_PState_templateHoles : (int, Frontend_dCst.t_CstNode B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_PState_eventMode : t_EventMode }

# 80 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_mkState = (fun (file : string) (source : string) (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) (mode : t_ParseMode) (events : t_EventMode) -> { f_PState_fileOf = file; f_PState_sourceOf = source; f_PState_toksOf = toks; f_PState_lastPos = { Base_dSource.f_Pos_posLine = 1; Base_dSource.f_Pos_posCol = 0; Base_dSource.f_Pos_posOffset = 0; Base_dSource.f_Pos_posEndOffset = 0 }; f_PState_toksLeft = (B_dData_dList.v_length toks); f_PState_pmodeOf = mode; f_PState_tokIndex = 0; f_PState_pendEvents = B_dData_dList.C_List_Nil; f_PState_nextNodeId = 1; f_PState_openNodeId = 0; f_PState_subStream = false; f_PState_backtickShapes = B_dData_dList.C_List_Nil; f_PState_sectionShapes = B_dData_dList.C_List_Nil; f_PState_interpMultis = B_dData_dList.C_List_Nil; f_PState_templateHoles = B_dData_dList.C_List_Nil; f_PState_eventMode = events })

# 87 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_mkStateAt = (fun (file : string) (source : string) (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) (last : Base_dSource.t_Pos) (count : int) (mode : t_ParseMode) (events : t_EventMode) -> { f_PState_fileOf = file; f_PState_sourceOf = source; f_PState_toksOf = toks; f_PState_lastPos = last; f_PState_toksLeft = count; f_PState_pmodeOf = mode; f_PState_tokIndex = 0; f_PState_pendEvents = B_dData_dList.C_List_Nil; f_PState_nextNodeId = (0 - (2 + (Base_dSource.v_posOffset last))); f_PState_openNodeId = 0; f_PState_subStream = true; f_PState_backtickShapes = B_dData_dList.C_List_Nil; f_PState_sectionShapes = B_dData_dList.C_List_Nil; f_PState_interpMultis = B_dData_dList.C_List_Nil; f_PState_templateHoles = B_dData_dList.C_List_Nil; f_PState_eventMode = events })

# 93 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_eventsOf = (fun (st : t_PState) -> (B_dData_dList.v_reverse (st).f_PState_pendEvents))

# 123 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_openNodeState = (fun (st : t_PState) (kind : Frontend_dCst.t_CstKind) (nid : int) (next : int) -> (match (st).f_PState_eventMode with
  | C_EventMode_EvNone -> { st with f_PState_nextNodeId = next; f_PState_openNodeId = nid }
  | _ -> { st with f_PState_pendEvents = (B_dData_dList.C_List__x58__x58_ ((Frontend_dCst.C_NodeEvent_EvOpen (kind, (st).f_PState_tokIndex, nid)), (st).f_PState_pendEvents)); f_PState_nextNodeId = next; f_PState_openNodeId = nid }
))

# 144 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_addBacktickShape = (fun (nid : int) (st : t_PState) -> { st with f_PState_backtickShapes = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = nid; B_dData_dTuple.f_Tuple2_t2_u1 = true }, (st).f_PState_backtickShapes)) })

# 148 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_addSectionShape = (fun (off : int) (shape : Frontend_dCst.t_SectionShape) (st : t_PState) -> { st with f_PState_sectionShapes = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = off; B_dData_dTuple.f_Tuple2_t2_u1 = shape }, (st).f_PState_sectionShapes)) })

# 152 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_addInterpMulti = (fun (off : int) (multi : bool) (st : t_PState) -> { st with f_PState_interpMultis = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = off; B_dData_dTuple.f_Tuple2_t2_u1 = multi }, (st).f_PState_interpMultis)) })

# 156 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_addTemplateHoles = (fun (nid : int) (trees : Frontend_dCst.t_CstNode B_dData_dList.t_List) (st : t_PState) -> { st with f_PState_templateHoles = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = nid; B_dData_dTuple.f_Tuple2_t2_u1 = trees }, (st).f_PState_templateHoles)) })

# 168 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let[@tail_mod_cons] rec v_rekeyInfixGo = (fun (mc0 : int) (mc1 : int) (mc2 : (int, bool) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__0) = mc0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__0) }, dtb__1)) else (B_dData_dList.C_List__x58__x58_ (dtb__0, (((v_rekeyInfixGo mc0) mc1) dtb__1))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 161 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_rekeyInfix = (fun (from : int) (to_ : int) (st : t_PState) -> (if (if (from < 0) then true else (from = to_)) then st else { st with f_PState_backtickShapes = (((v_rekeyInfixGo from) to_) (st).f_PState_backtickShapes) }))

# 174 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_closedAt = (fun (st : t_PState) -> { st with f_PState_pendEvents = (B_dData_dList.C_List__x58__x58_ ((Frontend_dCst.C_NodeEvent_EvClose ((st).f_PState_tokIndex)), (st).f_PState_pendEvents)) })

# 136 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_closeWithSem = (fun (mc0 : int) (mc1 : Frontend_dCst.t_CstSem B_dData_dMaybe.t_Maybe) (mc2 : t_PState) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2) -> (let st1 = { mc2 with f_PState_pendEvents = (B_dData_dList.C_List__x58__x58_ ((Frontend_dCst.C_NodeEvent_EvSem (mc0, dtb__2)), (mc2).f_PState_pendEvents)) } in (v_closedAt st1))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_closedAt mc2)
  | _ -> failwith "DT: impossible branch"
))

# 108 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_withExtent = (fun (kind : Frontend_dCst.t_CstKind) toSem (st : t_PState) k -> (let nid = (st).f_PState_nextNodeId in (let next = (if (st).f_PState_subStream then (nid - 1) else (nid + 1)) in (let opened = ((((v_openNodeState st) kind) nid) next) in ((Base_dCommon.v_step (k opened)) (fun v (st1 : t_PState) -> (match (st).f_PState_eventMode with
  | C_EventMode_EvFull -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = v; B_dData_dTuple.f_Tuple2_t2_u1 = (((v_closeWithSem nid) (toSem v)) st1) }))
  | C_EventMode_EvLayout -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = v; B_dData_dTuple.f_Tuple2_t2_u1 = (v_closedAt st1) }))
  | C_EventMode_EvNone -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = v; B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))
  | _ -> failwith "DT: impossible branch"
)))))))

# 179 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_withLastPos = (fun (p : Base_dSource.t_Pos) (st : t_PState) -> { st with f_PState_lastPos = p })

# 184 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_lastEndCol = (fun (p : Base_dSource.t_Pos) -> ((Base_dSource.v_posCol p) + ((Base_dSource.v_posEndOffset p) - (Base_dSource.v_posOffset p))))

# 233 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_peekTok = (fun (st : t_PState) -> (match (st).f_PState_toksOf with
  | B_dData_dList.C_List__x58__x58_ (dtb__3, dtb__4) -> dtb__3
  | B_dData_dList.C_List_Nil -> { Frontend_dLexer.f_PTok_ptokTok = Frontend_dLexer.C_Tok_TEof; Frontend_dLexer.f_PTok_ptokPos = { Base_dSource.f_Pos_posLine = 1; Base_dSource.f_Pos_posCol = 1; Base_dSource.f_Pos_posOffset = 0; Base_dSource.f_Pos_posEndOffset = 0 } }
  | _ -> failwith "DT: impossible branch"
))

# 239 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_peekPos = (fun (st : t_PState) -> ((v_peekTok st)).Frontend_dLexer.f_PTok_ptokPos)

# 254 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_advance = (fun (st : t_PState) -> (match (st).f_PState_toksOf with
  | B_dData_dList.C_List__x58__x58_ (dtb__5, dtb__6) -> (let nd_uscrut4 = dtb__5 in (match nd_uscrut4 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__7; Frontend_dLexer.f_PTok_ptokPos = dtb__8 } -> (match dtb__7 with
  | Frontend_dLexer.C_Tok_TEof -> st
  | _ -> { st with f_PState_toksOf = dtb__6; f_PState_lastPos = (dtb__5).Frontend_dLexer.f_PTok_ptokPos; f_PState_toksLeft = (if ((st).f_PState_toksLeft > 0) then ((st).f_PState_toksLeft - 1) else 0); f_PState_tokIndex = ((st).f_PState_tokIndex + 1) }
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> st
  | _ -> failwith "DT: impossible branch"
))

# 269 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_isEof = (fun (st : t_PState) -> (let nd_uscrut1 = (v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__9; Frontend_dLexer.f_PTok_ptokPos = dtb__10 } -> (match dtb__9 with
  | Frontend_dLexer.C_Tok_TEof -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 301 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_parserFuelPerToken = 16

# 307 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_parserFuelAuditedChain = 6

# 311 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_parserFuelScale = 8

# 315 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_parserFuelSlack = 1024

# 322 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_stateFuelFor = (fun (tokensLeft : int) -> (((Frontend_dBudget.v_linearFuel (v_parserFuelPerToken * v_parserFuelScale)) tokensLeft) v_parserFuelSlack))

# 318 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_stateFuel = (fun (st : t_PState) -> (v_stateFuelFor (st).f_PState_toksLeft))

# 328 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_fuelCoversTokens = (fun (fuel : int) (tokensLeft : int) -> (fuel >= ((v_parserFuelPerToken * tokensLeft) + 1)))

# 331 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_stateFuelCovers = (fun (st : t_PState) -> ((v_fuelCoversTokens (v_stateFuel st)) (st).f_PState_toksLeft))

# 334 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_sameLineState = (fun (st : t_PState) -> (match (v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__11; Base_dSource.f_Pos_posCol = dtb__12; Base_dSource.f_Pos_posOffset = dtb__13; Base_dSource.f_Pos_posEndOffset = dtb__14 } -> { st with f_PState_lastPos = { Base_dSource.f_Pos_posLine = dtb__11; Base_dSource.f_Pos_posCol = 0; Base_dSource.f_Pos_posOffset = 0; Base_dSource.f_Pos_posEndOffset = 0 } }
  | _ -> failwith "DT: impossible branch"
))

# 339 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_atSym = (fun (st : t_PState) (s : string) -> (let nd_uscrut2 = (v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__15; Frontend_dLexer.f_PTok_ptokPos = dtb__16 } -> (match dtb__15 with
  | Frontend_dLexer.C_Tok_TSym (dtb__17) -> (dtb__17 = s)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 346 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let rec v_nthTok = (fun (mc0 : Frontend_dLexer.t_PTok B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__18, dtb__19) -> (if (mc1 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__18)) else ((v_nthTok dtb__19) (mc1 - 1)))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 350 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_peekTokAt = (fun (st : t_PState) (n : int) -> ((v_nthTok (st).f_PState_toksOf) n))

# 368 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_tokTail = (fun (mc0 : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__20, dtb__21) -> dtb__21
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 380 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let rec v_dottedNameRest = (fun (mc0 : string) (mc1 : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__22, dtb__23) -> (match dtb__22 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__24; Frontend_dLexer.f_PTok_ptokPos = dtb__25 } -> (match dtb__24 with
  | Frontend_dLexer.C_Tok_TSym (dtb__26) -> (if (dtb__26 = ".") then (match dtb__23 with
  | B_dData_dList.C_List__x58__x58_ (dtb__27, dtb__28) -> (match dtb__27 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__29; Frontend_dLexer.f_PTok_ptokPos = dtb__30 } -> (match dtb__29 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__31) -> ((v_dottedNameRest (String.concat "" [mc0; "."; dtb__31])) dtb__28)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
) else { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 })
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
))

# 374 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_splitDottedName = (fun (mc0 : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__32, dtb__33) -> (match dtb__32 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__34; Frontend_dLexer.f_PTok_ptokPos = dtb__35 } -> (match dtb__34 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__36) -> (B_dData_dMaybe.C_Maybe_Just (((v_dottedNameRest dtb__36) dtb__33)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 386 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_skipDottedName = (fun (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (let nd_uscrut1 = (v_splitDottedName toks) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> toks
  | B_dData_dMaybe.C_Maybe_Just (dtb__37) -> (match dtb__37 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__38; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__39 } -> dtb__39
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 398 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let rec v_binderNamesGo = (fun (fuel : int) (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut3 = toks in (match nd_uscrut3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__40, dtb__41) -> (match dtb__40 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__42; Frontend_dLexer.f_PTok_ptokPos = dtb__43 } -> (match dtb__42 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__44) -> ((((v_binderNameSegs (fuel - 1)) dtb__41) acc) dtb__44)
  | Frontend_dLexer.C_Tok_TSym (dtb__45) -> (if (dtb__45 = ":") then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.v_reverse acc))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))))
# 409 "Vuna/Compiler/Frontend/Parser/Support.vuna"
and v_binderNameSegs = (fun (fuel : int) (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) (acc : string B_dData_dList.t_List) (name : string) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut4 = toks in (match nd_uscrut4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__46, dtb__47) -> (match dtb__46 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__48; Frontend_dLexer.f_PTok_ptokPos = dtb__49 } -> (match dtb__48 with
  | Frontend_dLexer.C_Tok_TSym (dtb__50) -> (if (dtb__50 = ".") then (match dtb__47 with
  | B_dData_dList.C_List__x58__x58_ (dtb__51, dtb__52) -> (match dtb__51 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__53; Frontend_dLexer.f_PTok_ptokPos = dtb__54 } -> (match dtb__53 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__55) -> ((((v_binderNameSegs (fuel - 1)) dtb__52) acc) (String.concat "" [name; "."; dtb__55]))
  | _ -> (((v_binderNamesGo (fuel - 1)) toks) (B_dData_dList.C_List__x58__x58_ (name, acc)))
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (((v_binderNamesGo (fuel - 1)) toks) (B_dData_dList.C_List__x58__x58_ (name, acc)))
) else (((v_binderNamesGo (fuel - 1)) toks) (B_dData_dList.C_List__x58__x58_ (name, acc))))
  | _ -> (((v_binderNamesGo (fuel - 1)) toks) (B_dData_dList.C_List__x58__x58_ (name, acc)))
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (((v_binderNamesGo (fuel - 1)) toks) (B_dData_dList.C_List__x58__x58_ (name, acc)))
))))

# 394 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_binderNamesFrom = (fun (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (((v_binderNamesGo ((2 * (B_dData_dList.v_length toks)) + 1)) toks) B_dData_dList.C_List_Nil))

# 418 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_quantifiedHead = (fun (st : t_PState) (q : Frontend_dAst.t_Qty) -> (let nd_uscrut2 = ((v_peekTokAt st) 1) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__56) -> (match dtb__56 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__57; Frontend_dLexer.f_PTok_ptokPos = dtb__58 } -> (match dtb__57 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__59) -> (match (v_binderNamesFrom (v_tokTail (v_tokTail (st).f_PState_toksOf))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__60) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just (q)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__60 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 356 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_binderHead = (fun (st : t_PState) -> (let nd_uscrut1 = (v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__61; Frontend_dLexer.f_PTok_ptokPos = dtb__62 } -> (match dtb__61 with
  | Frontend_dLexer.C_Tok_TInt (dtb__63) -> (if (dtb__63 = 0) then ((v_quantifiedHead st) Frontend_dAst.C_Qty_Q0) else (if (dtb__63 = 1) then ((v_quantifiedHead st) Frontend_dAst.C_Qty_Q1) else B_dData_dMaybe.C_Maybe_Nothing))
  | Frontend_dLexer.C_Tok_TIdent (dtb__64) -> (match (v_binderNamesFrom (st).f_PState_toksOf) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__65) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__65 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)))

# 428 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_dottedNameFollowedBy = (fun (st : t_PState) (s : string) -> (let nd_uscrut2 = (v_skipDottedName (st).f_PState_toksOf) in (match nd_uscrut2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__66, dtb__67) -> (match dtb__66 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__68; Frontend_dLexer.f_PTok_ptokPos = dtb__69 } -> (match dtb__68 with
  | Frontend_dLexer.C_Tok_TSym (dtb__70) -> (dtb__70 = s)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)))

# 447 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_arrowAt = (fun (mc0 : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__71, dtb__72) -> (match dtb__71 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__73; Frontend_dLexer.f_PTok_ptokPos = dtb__74 } -> (match dtb__73 with
  | Frontend_dLexer.C_Tok_TSym (dtb__75) -> (if (dtb__75 = "->") then true else false)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
))

# 440 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let rec v_piArrowAheadGo = (fun (mc0 : int) (mc1 : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__76, dtb__77) -> (match dtb__76 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__78; Frontend_dLexer.f_PTok_ptokPos = dtb__79 } -> (match dtb__78 with
  | Frontend_dLexer.C_Tok_TSym (dtb__80) -> (if (dtb__80 = "(") then ((v_piArrowAheadGo (mc0 + 1)) dtb__77) else (if (dtb__80 = ")") then (if (mc0 = 1) then (v_arrowAt dtb__77) else ((v_piArrowAheadGo (mc0 - 1)) dtb__77)) else ((v_piArrowAheadGo mc0) dtb__77)))
  | _ -> ((v_piArrowAheadGo mc0) dtb__77)
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 437 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_piArrowAhead = (fun (st : t_PState) -> ((v_piArrowAheadGo 1) (st).f_PState_toksOf))

# 451 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_atKw = (fun (st : t_PState) (k : string) -> (let nd_uscrut2 = (v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__81; Frontend_dLexer.f_PTok_ptokPos = dtb__82 } -> (match dtb__81 with
  | Frontend_dLexer.C_Tok_TKw (dtb__83) -> (dtb__83 = k)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 499 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_closeDepth = (fun (d : int) -> (if (d > 0) then (d - 1) else 0))

# 490 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_tokBracketStep = (fun (mc0 : Frontend_dLexer.t_Tok) (mc1 : int) -> (match mc0 with
  | Frontend_dLexer.C_Tok_TSym (dtb__84) -> (if (dtb__84 = "(") then (B_dData_dMaybe.C_Maybe_Just ((mc1 + 1))) else (if (dtb__84 = "[") then (B_dData_dMaybe.C_Maybe_Just ((mc1 + 1))) else (if (dtb__84 = "{") then (B_dData_dMaybe.C_Maybe_Just ((mc1 + 1))) else (if (dtb__84 = ")") then (B_dData_dMaybe.C_Maybe_Just ((v_closeDepth mc1))) else (if (dtb__84 = "]") then (B_dData_dMaybe.C_Maybe_Just ((v_closeDepth mc1))) else (if (dtb__84 = "}") then (B_dData_dMaybe.C_Maybe_Just ((v_closeDepth mc1))) else B_dData_dMaybe.C_Maybe_Nothing))))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 472 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let rec v_stmtScanGo = (fun (mc0 : (Frontend_dLexer.t_PTok) -> bool B_dData_dMaybe.t_Maybe) (mc1 : int) (mc2 : int) (mc3 : int) (mc4 : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__85, dtb__86) -> (match dtb__85 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__87; Frontend_dLexer.f_PTok_ptokPos = dtb__88 } -> (if (if (if (mc2 = 0) then ((Base_dSource.v_posLine dtb__88) > mc3) else false) then ((Base_dSource.v_posCol dtb__88) <= mc1) else false) then false else (match ((v_tokBracketStep dtb__87) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__89) -> (((((v_stmtScanGo mc0) mc1) dtb__89) (Base_dSource.v_posLine dtb__88)) dtb__86)
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (mc2 > 0) then (((((v_stmtScanGo mc0) mc1) mc2) (Base_dSource.v_posLine dtb__88)) dtb__86) else (match (mc0 { Frontend_dLexer.f_PTok_ptokTok = dtb__87; Frontend_dLexer.f_PTok_ptokPos = dtb__88 }) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__90) -> dtb__90
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_stmtScanGo mc0) mc1) mc2) (Base_dSource.v_posLine dtb__88)) dtb__86)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 469 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_scanDoStmtLevel = (fun (st : t_PState) (stmtCol : int) (decide : (Frontend_dLexer.t_PTok) -> bool B_dData_dMaybe.t_Maybe) -> (((((v_stmtScanGo decide) stmtCol) 0) (Base_dSource.v_posLine (v_peekPos st))) (st).f_PState_toksOf))

# 540 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_upperFirst = (fun (s : string) -> (match (B_dData_dList.dtp_unpack s) with
  | B_dData_dList.C_List__x58__x58_ (dtb__91, dtb__92) -> (if (dtb__91 >= 65) then (dtb__91 <= 90) else false)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 548 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_underscoreCtorName = (fun (s : string) -> (match (B_dData_dList.dtp_unpack s) with
  | B_dData_dList.C_List__x58__x58_ (dtb__93, dtb__94) -> (if (dtb__93 = 95) then (match dtb__94 with
  | B_dData_dList.C_List__x58__x58_ (dtb__95, dtb__96) -> (if (dtb__95 >= 65) then (dtb__95 <= 90) else false)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
) else false)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 560 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_ctorPatternStart = (fun (name : string) -> (if (v_upperFirst name) then true else (v_underscoreCtorName name)))

# 566 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_recordUpdateAhead = (fun (st : t_PState) -> (let nd_uscrut1 = ((v_peekTokAt st) 1) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__97) -> (match dtb__97 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__98; Frontend_dLexer.f_PTok_ptokPos = dtb__99 } -> (match dtb__98 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__100) -> (let nd_uscrut7 = (v_skipDottedName (v_tokTail (st).f_PState_toksOf)) in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__101, dtb__102) -> (match dtb__101 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__103; Frontend_dLexer.f_PTok_ptokPos = dtb__104 } -> (match dtb__103 with
  | Frontend_dLexer.C_Tok_TSym (dtb__105) -> (if (dtb__105 = "|") then true else false)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
))
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)))

# 610 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_startsPatternAtom = (fun (st : t_PState) -> (let nd_uscrut1 = (v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__106; Frontend_dLexer.f_PTok_ptokPos = dtb__107 } -> (match dtb__106 with
  | Frontend_dLexer.C_Tok_TSym (dtb__108) -> (if (dtb__108 = "(") then true else (if (dtb__108 = "[") then true else false))
  | Frontend_dLexer.C_Tok_TTmpl (dtb__109, dtb__110, dtb__111) -> true
  | Frontend_dLexer.C_Tok_TStr (dtb__112) -> true
  | Frontend_dLexer.C_Tok_TInt (dtb__113) -> true
  | Frontend_dLexer.C_Tok_TIdent (dtb__114) -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 623 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_isSyntaxSym = (fun (op : string) -> (if (op = "=") then true else (if (op = ":") then true else (if (op = ",") then true else (if (op = ";") then true else (if (op = "|") then true else (if (op = "=>") then true else (if (op = "<-") then true else (if (op = "\\") then true else (if (op = ".") then true else (if (op = "..") then true else (if (op = "@") then true else (if (op = "(") then true else (if (op = ")") then true else (if (op = "[") then true else (if (op = "]") then true else (if (op = "{") then true else (if (op = "}") then true else false))))))))))))))))))

# 650 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_isReservedValueName = (fun (name : string) -> (if (if (v_isSyntaxSym name) then true else (name = "->")) then true else (name = "`")))

# 655 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_closeParenNext = (fun (st : t_PState) -> (let nd_uscrut1 = ((v_peekTokAt st) 1) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__115) -> (match dtb__115 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__116; Frontend_dLexer.f_PTok_ptokPos = dtb__117 } -> (match dtb__116 with
  | Frontend_dLexer.C_Tok_TSym (dtb__118) -> (if (dtb__118 = ")") then true else false)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)))

# 678 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_minusLiteralAt = (fun (p : Base_dSource.t_Pos) (st : t_PState) -> (let nd_uscrut2 = ((v_peekTokAt st) 2) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__119) -> (match dtb__119 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__120; Frontend_dLexer.f_PTok_ptokPos = dtb__121 } -> (match dtb__120 with
  | Frontend_dLexer.C_Tok_TFloat (dtb__122) -> (if ((Base_dSource.v_posLine dtb__121) = (Base_dSource.v_posLine p)) then ((Base_dSource.v_posCol dtb__121) = ((Base_dSource.v_posCol p) + 1)) else false)
  | Frontend_dLexer.C_Tok_TInt (dtb__123) -> (if ((Base_dSource.v_posLine dtb__121) = (Base_dSource.v_posLine p)) then ((Base_dSource.v_posCol dtb__121) = ((Base_dSource.v_posCol p) + 1)) else false)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)))

# 685 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let rec v_countArrows = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__124, dtb__125, dtb__126) -> (match dtb__124 with
  | Frontend_dAst.C_Expr_EVar (dtb__127, dtb__128) -> (if (dtb__127 = "->") then (match dtb__125 with
  | B_dData_dList.C_List__x58__x58_ (dtb__129, dtb__130) -> (match dtb__130 with
  | B_dData_dList.C_List__x58__x58_ (dtb__131, dtb__132) -> (match dtb__132 with
  | B_dData_dList.C_List_Nil -> (1 + (v_countArrows dtb__131))
  | _ -> 0
)
  | _ -> 0
)
  | _ -> 0
) else 0)
  | _ -> 0
)
  | _ -> 0
))

# 719 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_closesAtDepthOne = (fun (tok : Frontend_dLexer.t_Tok) -> (match ((v_tokBracketStep tok) 1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__133) -> (dtb__133 = 0)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 708 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_followsExpression = (fun (mc0 : Frontend_dLexer.t_PTok) -> (match mc0 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__134; Frontend_dLexer.f_PTok_ptokPos = dtb__135 } -> (match dtb__134 with
  | Frontend_dLexer.C_Tok_TKw (dtb__136) -> (if (dtb__136 = "then") then true else (if (dtb__136 = "else") then true else (if (dtb__136 = "in") then true else (if (dtb__136 = "of") then true else (if (dtb__136 = "where") then true else (v_closesAtDepthOne dtb__134))))))
  | Frontend_dLexer.C_Tok_TSym (dtb__137) -> (if (dtb__137 = ",") then true else (if (dtb__137 = ";") then true else (v_closesAtDepthOne dtb__134)))
  | _ -> (v_closesAtDepthOne dtb__134)
)
  | _ -> failwith "DT: impossible branch"
))

# 699 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_badCaseIndent = (fun (st : t_PState) (altCol : int) -> (if (v_isEof st) then false else (match (v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__138; Base_dSource.f_Pos_posCol = dtb__139; Base_dSource.f_Pos_posOffset = dtb__140; Base_dSource.f_Pos_posEndOffset = dtb__141 } -> (if (dtb__139 > altCol) then (B_dData_dBool.v_not (v_followsExpression (v_peekTok st))) else false)
  | _ -> failwith "DT: impossible branch"
)))

# 39 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_fileOf = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__142; f_PState_sourceOf = dtb__143; f_PState_toksOf = dtb__144; f_PState_lastPos = dtb__145; f_PState_toksLeft = dtb__146; f_PState_pmodeOf = dtb__147; f_PState_tokIndex = dtb__148; f_PState_pendEvents = dtb__149; f_PState_nextNodeId = dtb__150; f_PState_openNodeId = dtb__151; f_PState_subStream = dtb__152; f_PState_backtickShapes = dtb__153; f_PState_sectionShapes = dtb__154; f_PState_interpMultis = dtb__155; f_PState_templateHoles = dtb__156; f_PState_eventMode = dtb__157 } -> dtb__142
  | _ -> failwith "DT: impossible branch"
))

# 219 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_tokenSpan = (fun (st : t_PState) -> (let p = (v_peekPos st) in (let len = ((Base_dSource.v_posEndOffset p) - (Base_dSource.v_posOffset p)) in { Base_dSource.f_Span_spanFile = (v_fileOf st); Base_dSource.f_Span_spanStartLine = (Base_dSource.v_posLine p); Base_dSource.f_Span_spanStartCol = (Base_dSource.v_posCol p); Base_dSource.f_Span_spanEndLine = (Base_dSource.v_posLine p); Base_dSource.f_Span_spanEndCol = ((Base_dSource.v_posCol p) + len); Base_dSource.f_Span_spanStartOffset = (Base_dSource.v_posOffset p); Base_dSource.f_Span_spanEndOffset = (Base_dSource.v_posEndOffset p) })))

# 596 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_holeAtomAt = (fun (st : t_PState) -> (let nd_uscrut1 = (v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__158; Frontend_dLexer.f_PTok_ptokPos = dtb__159 } -> (match dtb__158 with
  | Frontend_dLexer.C_Tok_TSym (dtb__160) -> (if (dtb__160 = "?") then (let nd_uscrut5 = ((v_peekTokAt st) 1) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__161) -> (match dtb__161 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__162; Frontend_dLexer.f_PTok_ptokPos = dtb__163 } -> (match dtb__162 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__164) -> (if (if ((Base_dSource.v_posLine dtb__163) = (Base_dSource.v_posLine dtb__159)) then ((Base_dSource.v_posCol dtb__163) = ((Base_dSource.v_posCol dtb__159) + 1)) else false) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ("?" ^ dtb__164); B_dData_dTuple.f_Tuple2_t2_u1 = { Base_dSource.f_Span_spanFile = (v_fileOf st); Base_dSource.f_Span_spanStartLine = (Base_dSource.v_posLine dtb__159); Base_dSource.f_Span_spanStartCol = (Base_dSource.v_posCol dtb__159); Base_dSource.f_Span_spanEndLine = (Base_dSource.v_posLine dtb__163); Base_dSource.f_Span_spanEndCol = ((Base_dSource.v_posCol dtb__163) + (String.length dtb__164)); Base_dSource.f_Span_spanStartOffset = (Base_dSource.v_posOffset dtb__159); Base_dSource.f_Span_spanEndOffset = ((Base_dSource.v_posOffset dtb__163) + (String.length dtb__164)) } })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)))

# 575 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_startsAtom = (fun (st : t_PState) -> (let nd_uscrut1 = (v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__165; Frontend_dLexer.f_PTok_ptokPos = dtb__166 } -> (match dtb__165 with
  | Frontend_dLexer.C_Tok_TSym (dtb__167) -> (if (dtb__167 = "(") then true else (if (dtb__167 = "[") then true else (if (dtb__167 = "{") then (v_recordUpdateAhead st) else (if (dtb__167 = "?") then (match (v_holeAtomAt st) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__168) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
) else false))))
  | Frontend_dLexer.C_Tok_TKw (dtb__169) -> (if (dtb__169 = "Type") then true else false)
  | Frontend_dLexer.C_Tok_TTmpl (dtb__170, dtb__171, dtb__172) -> true
  | Frontend_dLexer.C_Tok_TStr (dtb__173) -> true
  | Frontend_dLexer.C_Tok_TFloat (dtb__174) -> true
  | Frontend_dLexer.C_Tok_TInt (dtb__175) -> true
  | Frontend_dLexer.C_Tok_TIdent (dtb__176) -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 664 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_sectionOpAt = (fun (st : t_PState) -> (let nd_uscrut1 = ((v_peekTokAt st) 1) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__177) -> (match dtb__177 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__178; Frontend_dLexer.f_PTok_ptokPos = dtb__179 } -> (match dtb__178 with
  | Frontend_dLexer.C_Tok_TSym (dtb__180) -> (if (v_isReservedValueName dtb__180) then B_dData_dMaybe.C_Maybe_Nothing else (if (dtb__180 = "?") then (match (v_holeAtomAt (v_advance st)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__181) -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (dtb__180))
  | _ -> failwith "DT: impossible branch"
) else (if (if (dtb__180 = "-") then ((v_minusLiteralAt dtb__179) st) else false) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb__180)))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 41 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_sourceOf = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__182; f_PState_sourceOf = dtb__183; f_PState_toksOf = dtb__184; f_PState_lastPos = dtb__185; f_PState_toksLeft = dtb__186; f_PState_pmodeOf = dtb__187; f_PState_tokIndex = dtb__188; f_PState_pendEvents = dtb__189; f_PState_nextNodeId = dtb__190; f_PState_openNodeId = dtb__191; f_PState_subStream = dtb__192; f_PState_backtickShapes = dtb__193; f_PState_sectionShapes = dtb__194; f_PState_interpMultis = dtb__195; f_PState_templateHoles = dtb__196; f_PState_eventMode = dtb__197 } -> dtb__183
  | _ -> failwith "DT: impossible branch"
))

# 42 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_toksOf = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__198; f_PState_sourceOf = dtb__199; f_PState_toksOf = dtb__200; f_PState_lastPos = dtb__201; f_PState_toksLeft = dtb__202; f_PState_pmodeOf = dtb__203; f_PState_tokIndex = dtb__204; f_PState_pendEvents = dtb__205; f_PState_nextNodeId = dtb__206; f_PState_openNodeId = dtb__207; f_PState_subStream = dtb__208; f_PState_backtickShapes = dtb__209; f_PState_sectionShapes = dtb__210; f_PState_interpMultis = dtb__211; f_PState_templateHoles = dtb__212; f_PState_eventMode = dtb__213 } -> dtb__200
  | _ -> failwith "DT: impossible branch"
))

# 43 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_lastPos = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__214; f_PState_sourceOf = dtb__215; f_PState_toksOf = dtb__216; f_PState_lastPos = dtb__217; f_PState_toksLeft = dtb__218; f_PState_pmodeOf = dtb__219; f_PState_tokIndex = dtb__220; f_PState_pendEvents = dtb__221; f_PState_nextNodeId = dtb__222; f_PState_openNodeId = dtb__223; f_PState_subStream = dtb__224; f_PState_backtickShapes = dtb__225; f_PState_sectionShapes = dtb__226; f_PState_interpMultis = dtb__227; f_PState_templateHoles = dtb__228; f_PState_eventMode = dtb__229 } -> dtb__217
  | _ -> failwith "DT: impossible branch"
))

# 190 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_spanOf = (fun (st : t_PState) (st2 : t_PState) -> (let p1 = (v_lastPos st2) in { Base_dSource.f_Span_spanFile = (v_fileOf st); Base_dSource.f_Span_spanStartLine = (Base_dSource.v_posLine (v_peekPos st)); Base_dSource.f_Span_spanStartCol = (Base_dSource.v_posCol (v_peekPos st)); Base_dSource.f_Span_spanEndLine = (Base_dSource.v_posLine p1); Base_dSource.f_Span_spanEndCol = (v_lastEndCol p1); Base_dSource.f_Span_spanStartOffset = (Base_dSource.v_posOffset (v_peekPos st)); Base_dSource.f_Span_spanEndOffset = (Base_dSource.v_posEndOffset p1) }))

# 204 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_spanFromStart = (fun (file : string) (start : Base_dSource.t_Pos) (st : t_PState) -> (let p1 = (v_lastPos st) in { Base_dSource.f_Span_spanFile = file; Base_dSource.f_Span_spanStartLine = (Base_dSource.v_posLine start); Base_dSource.f_Span_spanStartCol = (Base_dSource.v_posCol start); Base_dSource.f_Span_spanEndLine = (Base_dSource.v_posLine p1); Base_dSource.f_Span_spanEndCol = (v_lastEndCol p1); Base_dSource.f_Span_spanStartOffset = (Base_dSource.v_posOffset start); Base_dSource.f_Span_spanEndOffset = (Base_dSource.v_posEndOffset p1) }))

# 244 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_tokSpan = (fun (st : t_PState) -> (let nd_uscrut1 = (v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__230; Frontend_dLexer.f_PTok_ptokPos = dtb__231 } -> (match dtb__230 with
  | Frontend_dLexer.C_Tok_TEof -> (let p = (v_lastPos st) in { Base_dSource.f_Span_spanFile = (v_fileOf st); Base_dSource.f_Span_spanStartLine = (Base_dSource.v_posLine p); Base_dSource.f_Span_spanStartCol = (Base_dSource.v_posCol p); Base_dSource.f_Span_spanEndLine = (Base_dSource.v_posLine p); Base_dSource.f_Span_spanEndCol = (Base_dSource.v_posCol p); Base_dSource.f_Span_spanStartOffset = (Base_dSource.v_posOffset p); Base_dSource.f_Span_spanEndOffset = (Base_dSource.v_posOffset p) })
  | _ -> { Base_dSource.f_Span_spanFile = (v_fileOf st); Base_dSource.f_Span_spanStartLine = (Base_dSource.v_posLine dtb__231); Base_dSource.f_Span_spanStartCol = (Base_dSource.v_posCol dtb__231); Base_dSource.f_Span_spanEndLine = (Base_dSource.v_posLine dtb__231); Base_dSource.f_Span_spanEndCol = (Base_dSource.v_posCol dtb__231); Base_dSource.f_Span_spanStartOffset = (Base_dSource.v_posOffset dtb__231); Base_dSource.f_Span_spanEndOffset = (Base_dSource.v_posOffset dtb__231) }
)
  | _ -> failwith "DT: impossible branch"
)))

# 457 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_canContinue = (fun (st : t_PState) (blockCol : int) -> (match (v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__232; Base_dSource.f_Pos_posCol = dtb__233; Base_dSource.f_Pos_posOffset = dtb__234; Base_dSource.f_Pos_posEndOffset = dtb__235 } -> (match (v_lastPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__236; Base_dSource.f_Pos_posCol = dtb__237; Base_dSource.f_Pos_posOffset = dtb__238; Base_dSource.f_Pos_posEndOffset = dtb__239 } -> (if (dtb__232 = dtb__236) then true else (dtb__233 > blockCol))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 504 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_expectSym = (fun (st : t_PState) (s : string) -> (let nd_uscrut2 = (v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__240; Frontend_dLexer.f_PTok_ptokPos = dtb__241 } -> (match dtb__240 with
  | Frontend_dLexer.C_Tok_TSym (dtb__242) -> (if (dtb__242 = s) then (Base_dDiag.C_Check_OkC ((v_advance st))) else (((Base_dDiagnostics_dFrontend.v_psErr1At (v_tokSpan st)) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken (s))) s))
  | _ -> (((Base_dDiagnostics_dFrontend.v_psErr1At (v_tokSpan st)) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken (s))) s)
)
  | _ -> failwith "DT: impossible branch"
)))

# 511 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_expectKw = (fun (st : t_PState) (k : string) -> (let nd_uscrut2 = (v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__243; Frontend_dLexer.f_PTok_ptokPos = dtb__244 } -> (match dtb__243 with
  | Frontend_dLexer.C_Tok_TKw (dtb__245) -> (if (dtb__245 = k) then (Base_dDiag.C_Check_OkC ((v_advance st))) else (((Base_dDiagnostics_dFrontend.v_psErr1At (v_tokSpan st)) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken (k))) k))
  | _ -> (((Base_dDiagnostics_dFrontend.v_psErr1At (v_tokSpan st)) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken (k))) k)
)
  | _ -> failwith "DT: impossible branch"
)))

# 517 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_expectIdent = (fun (st : t_PState) -> (let nd_uscrut1 = (v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__246; Frontend_dLexer.f_PTok_ptokPos = dtb__247 } -> (match dtb__246 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__248) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__248; B_dData_dTuple.f_Tuple2_t2_u1 = (v_advance st) }))
  | _ -> ((Base_dDiagnostics_dFrontend.v_psErr0At (v_tokSpan st)) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedIdentifier)
)
  | _ -> failwith "DT: impossible branch"
)))

# 525 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_expectValueName = (fun (st : t_PState) -> (let nd_uscrut1 = (v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__249; Frontend_dLexer.f_PTok_ptokPos = dtb__250 } -> (match dtb__249 with
  | Frontend_dLexer.C_Tok_TSym (dtb__251) -> (if (v_isReservedValueName dtb__251) then (((Base_dDiagnostics_dFrontend.v_psErr1At (v_tokSpan st)) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value name"))) "value name") else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__251; B_dData_dTuple.f_Tuple2_t2_u1 = (v_advance st) })))
  | Frontend_dLexer.C_Tok_TIdent (dtb__252) -> (if (v_isReservedValueName dtb__252) then (((Base_dDiagnostics_dFrontend.v_psErr1At (v_tokSpan st)) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value name"))) "value name") else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__252; B_dData_dTuple.f_Tuple2_t2_u1 = (v_advance st) })))
  | _ -> ((Base_dDiagnostics_dFrontend.v_psErr0At (v_tokSpan st)) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedIdentifier)
)
  | _ -> failwith "DT: impossible branch"
)))

# 44 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_toksLeft = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__253; f_PState_sourceOf = dtb__254; f_PState_toksOf = dtb__255; f_PState_lastPos = dtb__256; f_PState_toksLeft = dtb__257; f_PState_pmodeOf = dtb__258; f_PState_tokIndex = dtb__259; f_PState_pendEvents = dtb__260; f_PState_nextNodeId = dtb__261; f_PState_openNodeId = dtb__262; f_PState_subStream = dtb__263; f_PState_backtickShapes = dtb__264; f_PState_sectionShapes = dtb__265; f_PState_interpMultis = dtb__266; f_PState_templateHoles = dtb__267; f_PState_eventMode = dtb__268 } -> dtb__257
  | _ -> failwith "DT: impossible branch"
))

# 45 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_pmodeOf = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__269; f_PState_sourceOf = dtb__270; f_PState_toksOf = dtb__271; f_PState_lastPos = dtb__272; f_PState_toksLeft = dtb__273; f_PState_pmodeOf = dtb__274; f_PState_tokIndex = dtb__275; f_PState_pendEvents = dtb__276; f_PState_nextNodeId = dtb__277; f_PState_openNodeId = dtb__278; f_PState_subStream = dtb__279; f_PState_backtickShapes = dtb__280; f_PState_sectionShapes = dtb__281; f_PState_interpMultis = dtb__282; f_PState_templateHoles = dtb__283; f_PState_eventMode = dtb__284 } -> dtb__274
  | _ -> failwith "DT: impossible branch"
))

# 46 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_tokIndex = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__285; f_PState_sourceOf = dtb__286; f_PState_toksOf = dtb__287; f_PState_lastPos = dtb__288; f_PState_toksLeft = dtb__289; f_PState_pmodeOf = dtb__290; f_PState_tokIndex = dtb__291; f_PState_pendEvents = dtb__292; f_PState_nextNodeId = dtb__293; f_PState_openNodeId = dtb__294; f_PState_subStream = dtb__295; f_PState_backtickShapes = dtb__296; f_PState_sectionShapes = dtb__297; f_PState_interpMultis = dtb__298; f_PState_templateHoles = dtb__299; f_PState_eventMode = dtb__300 } -> dtb__291
  | _ -> failwith "DT: impossible branch"
))

# 47 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_pendEvents = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__301; f_PState_sourceOf = dtb__302; f_PState_toksOf = dtb__303; f_PState_lastPos = dtb__304; f_PState_toksLeft = dtb__305; f_PState_pmodeOf = dtb__306; f_PState_tokIndex = dtb__307; f_PState_pendEvents = dtb__308; f_PState_nextNodeId = dtb__309; f_PState_openNodeId = dtb__310; f_PState_subStream = dtb__311; f_PState_backtickShapes = dtb__312; f_PState_sectionShapes = dtb__313; f_PState_interpMultis = dtb__314; f_PState_templateHoles = dtb__315; f_PState_eventMode = dtb__316 } -> dtb__308
  | _ -> failwith "DT: impossible branch"
))

# 50 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_nextNodeId = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__317; f_PState_sourceOf = dtb__318; f_PState_toksOf = dtb__319; f_PState_lastPos = dtb__320; f_PState_toksLeft = dtb__321; f_PState_pmodeOf = dtb__322; f_PState_tokIndex = dtb__323; f_PState_pendEvents = dtb__324; f_PState_nextNodeId = dtb__325; f_PState_openNodeId = dtb__326; f_PState_subStream = dtb__327; f_PState_backtickShapes = dtb__328; f_PState_sectionShapes = dtb__329; f_PState_interpMultis = dtb__330; f_PState_templateHoles = dtb__331; f_PState_eventMode = dtb__332 } -> dtb__325
  | _ -> failwith "DT: impossible branch"
))

# 53 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_openNodeId = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__333; f_PState_sourceOf = dtb__334; f_PState_toksOf = dtb__335; f_PState_lastPos = dtb__336; f_PState_toksLeft = dtb__337; f_PState_pmodeOf = dtb__338; f_PState_tokIndex = dtb__339; f_PState_pendEvents = dtb__340; f_PState_nextNodeId = dtb__341; f_PState_openNodeId = dtb__342; f_PState_subStream = dtb__343; f_PState_backtickShapes = dtb__344; f_PState_sectionShapes = dtb__345; f_PState_interpMultis = dtb__346; f_PState_templateHoles = dtb__347; f_PState_eventMode = dtb__348 } -> dtb__342
  | _ -> failwith "DT: impossible branch"
))

# 58 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_subStream = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__349; f_PState_sourceOf = dtb__350; f_PState_toksOf = dtb__351; f_PState_lastPos = dtb__352; f_PState_toksLeft = dtb__353; f_PState_pmodeOf = dtb__354; f_PState_tokIndex = dtb__355; f_PState_pendEvents = dtb__356; f_PState_nextNodeId = dtb__357; f_PState_openNodeId = dtb__358; f_PState_subStream = dtb__359; f_PState_backtickShapes = dtb__360; f_PState_sectionShapes = dtb__361; f_PState_interpMultis = dtb__362; f_PState_templateHoles = dtb__363; f_PState_eventMode = dtb__364 } -> dtb__359
  | _ -> failwith "DT: impossible branch"
))

# 61 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_backtickShapes = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__365; f_PState_sourceOf = dtb__366; f_PState_toksOf = dtb__367; f_PState_lastPos = dtb__368; f_PState_toksLeft = dtb__369; f_PState_pmodeOf = dtb__370; f_PState_tokIndex = dtb__371; f_PState_pendEvents = dtb__372; f_PState_nextNodeId = dtb__373; f_PState_openNodeId = dtb__374; f_PState_subStream = dtb__375; f_PState_backtickShapes = dtb__376; f_PState_sectionShapes = dtb__377; f_PState_interpMultis = dtb__378; f_PState_templateHoles = dtb__379; f_PState_eventMode = dtb__380 } -> dtb__376
  | _ -> failwith "DT: impossible branch"
))

# 63 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_sectionShapes = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__381; f_PState_sourceOf = dtb__382; f_PState_toksOf = dtb__383; f_PState_lastPos = dtb__384; f_PState_toksLeft = dtb__385; f_PState_pmodeOf = dtb__386; f_PState_tokIndex = dtb__387; f_PState_pendEvents = dtb__388; f_PState_nextNodeId = dtb__389; f_PState_openNodeId = dtb__390; f_PState_subStream = dtb__391; f_PState_backtickShapes = dtb__392; f_PState_sectionShapes = dtb__393; f_PState_interpMultis = dtb__394; f_PState_templateHoles = dtb__395; f_PState_eventMode = dtb__396 } -> dtb__393
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_interpMultis = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__397; f_PState_sourceOf = dtb__398; f_PState_toksOf = dtb__399; f_PState_lastPos = dtb__400; f_PState_toksLeft = dtb__401; f_PState_pmodeOf = dtb__402; f_PState_tokIndex = dtb__403; f_PState_pendEvents = dtb__404; f_PState_nextNodeId = dtb__405; f_PState_openNodeId = dtb__406; f_PState_subStream = dtb__407; f_PState_backtickShapes = dtb__408; f_PState_sectionShapes = dtb__409; f_PState_interpMultis = dtb__410; f_PState_templateHoles = dtb__411; f_PState_eventMode = dtb__412 } -> dtb__410
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_templateHoles = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__413; f_PState_sourceOf = dtb__414; f_PState_toksOf = dtb__415; f_PState_lastPos = dtb__416; f_PState_toksLeft = dtb__417; f_PState_pmodeOf = dtb__418; f_PState_tokIndex = dtb__419; f_PState_pendEvents = dtb__420; f_PState_nextNodeId = dtb__421; f_PState_openNodeId = dtb__422; f_PState_subStream = dtb__423; f_PState_backtickShapes = dtb__424; f_PState_sectionShapes = dtb__425; f_PState_interpMultis = dtb__426; f_PState_templateHoles = dtb__427; f_PState_eventMode = dtb__428 } -> dtb__427
  | _ -> failwith "DT: impossible branch"
))

# 72 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_eventMode = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__429; f_PState_sourceOf = dtb__430; f_PState_toksOf = dtb__431; f_PState_lastPos = dtb__432; f_PState_toksLeft = dtb__433; f_PState_pmodeOf = dtb__434; f_PState_tokIndex = dtb__435; f_PState_pendEvents = dtb__436; f_PState_nextNodeId = dtb__437; f_PState_openNodeId = dtb__438; f_PState_subStream = dtb__439; f_PState_backtickShapes = dtb__440; f_PState_sectionShapes = dtb__441; f_PState_interpMultis = dtb__442; f_PState_templateHoles = dtb__443; f_PState_eventMode = dtb__444 } -> dtb__444
  | _ -> failwith "DT: impossible branch"
))
