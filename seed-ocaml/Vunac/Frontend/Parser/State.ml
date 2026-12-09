open Vuna_runtime
type t_ParseMode = C_ParseMode_PmStrict | C_ParseMode_PmTool
and t_EventMode = C_EventMode_EvNone | C_EventMode_EvLayout | C_EventMode_EvFull
and t_Layout = C_Layout_LayoutBlock of (int) | C_Layout_LayoutOff
and t_PState = { f_PState_fileOf : string; f_PState_sourceOf : string; f_PState_toksOf : Frontend_dLexer.t_PTok Core.t_List; f_PState_lastPos : Base_dLoc.t_Pos; f_PState_toksLeft : int; f_PState_pmodeOf : t_ParseMode; f_PState_tokIndex : int; f_PState_pendEvents : Frontend_dCst.t_NodeEvent Core.t_List; f_PState_nextNodeId : int; f_PState_openNodeId : int; f_PState_subStream : bool; f_PState_backtickShapes : (int, bool) B_dData_dTuple.t_Tuple2 Core.t_List; f_PState_sectionShapes : (int, Frontend_dCst.t_SectionShape) B_dData_dTuple.t_Tuple2 Core.t_List; f_PState_interpMultis : (int, bool) B_dData_dTuple.t_Tuple2 Core.t_List; f_PState_templateHoles : (int, Frontend_dCst.t_CstNode Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List; f_PState_layoutStackOf : t_Layout Core.t_List; f_PState_eventMode : t_EventMode }

# 91 "Vunac/Frontend/Parser/State.vuna"
let v_mkState = (fun (file : string) (source : string) (toks : Frontend_dLexer.t_PTok Core.t_List) (mode : t_ParseMode) (events : t_EventMode) -> { f_PState_fileOf = file; f_PState_sourceOf = source; f_PState_toksOf = toks; f_PState_lastPos = { Base_dLoc.f_Pos_posLine = 1; Base_dLoc.f_Pos_posCol = 0; Base_dLoc.f_Pos_posOffset = 0; Base_dLoc.f_Pos_posEndOffset = 0 }; f_PState_toksLeft = (B_dData_dList.v_length toks); f_PState_pmodeOf = mode; f_PState_tokIndex = 0; f_PState_pendEvents = Core.C_List_Nil; f_PState_nextNodeId = 1; f_PState_openNodeId = 0; f_PState_subStream = false; f_PState_backtickShapes = Core.C_List_Nil; f_PState_sectionShapes = Core.C_List_Nil; f_PState_interpMultis = Core.C_List_Nil; f_PState_templateHoles = Core.C_List_Nil; f_PState_layoutStackOf = (Core.C_List__x58__x58_ (C_Layout_LayoutOff, Core.C_List_Nil)); f_PState_eventMode = events })

# 115 "Vunac/Frontend/Parser/State.vuna"
let v_mkStateAt = (fun (file : string) (source : string) (toks : Frontend_dLexer.t_PTok Core.t_List) (last : Base_dLoc.t_Pos) (count : int) (mode : t_ParseMode) (events : t_EventMode) -> { f_PState_fileOf = file; f_PState_sourceOf = source; f_PState_toksOf = toks; f_PState_lastPos = last; f_PState_toksLeft = count; f_PState_pmodeOf = mode; f_PState_tokIndex = 0; f_PState_pendEvents = Core.C_List_Nil; f_PState_nextNodeId = (0 - (2 + (Base_dLoc.v_posOffset last))); f_PState_openNodeId = 0; f_PState_subStream = true; f_PState_backtickShapes = Core.C_List_Nil; f_PState_sectionShapes = Core.C_List_Nil; f_PState_interpMultis = Core.C_List_Nil; f_PState_templateHoles = Core.C_List_Nil; f_PState_layoutStackOf = (Core.C_List__x58__x58_ (C_Layout_LayoutOff, Core.C_List_Nil)); f_PState_eventMode = events })

# 138 "Vunac/Frontend/Parser/State.vuna"
let v_eventsOf = (fun (st : t_PState) -> (B_dData_dList.v_reverse (st).f_PState_pendEvents))

# 168 "Vunac/Frontend/Parser/State.vuna"
let v_openNodeState = (fun (st : t_PState) (kind : Frontend_dCst.t_CstKind) (nid : int) (next : int) -> (match (st).f_PState_eventMode with
  | C_EventMode_EvNone -> { st with f_PState_nextNodeId = next; f_PState_openNodeId = nid }
  | _ -> { st with f_PState_pendEvents = (Core.C_List__x58__x58_ ((Frontend_dCst.C_NodeEvent_EvOpen (kind, (st).f_PState_tokIndex, nid)), (st).f_PState_pendEvents)); f_PState_nextNodeId = next; f_PState_openNodeId = nid }
))

# 189 "Vunac/Frontend/Parser/State.vuna"
let v_addBacktickShape = (fun (nid : int) (st : t_PState) -> { st with f_PState_backtickShapes = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = nid; B_dData_dTuple.f_Tuple2_t2_u1 = true }, (st).f_PState_backtickShapes)) })

# 193 "Vunac/Frontend/Parser/State.vuna"
let v_addSectionShape = (fun (off : int) (shape : Frontend_dCst.t_SectionShape) (st : t_PState) -> { st with f_PState_sectionShapes = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = off; B_dData_dTuple.f_Tuple2_t2_u1 = shape }, (st).f_PState_sectionShapes)) })

# 197 "Vunac/Frontend/Parser/State.vuna"
let v_addInterpMulti = (fun (off : int) (multi : bool) (st : t_PState) -> { st with f_PState_interpMultis = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = off; B_dData_dTuple.f_Tuple2_t2_u1 = multi }, (st).f_PState_interpMultis)) })

# 201 "Vunac/Frontend/Parser/State.vuna"
let v_addTemplateHoles = (fun (nid : int) (trees : Frontend_dCst.t_CstNode Core.t_List) (st : t_PState) -> { st with f_PState_templateHoles = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = nid; B_dData_dTuple.f_Tuple2_t2_u1 = trees }, (st).f_PState_templateHoles)) })

# 213 "Vunac/Frontend/Parser/State.vuna"
let[@tail_mod_cons] rec v_rekeyInfixGo = (fun (mc0 : int) (mc1 : int) (mc2 : (int, bool) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__0) = mc0) then (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__0) }, dtb__1)) else (Core.C_List__x58__x58_ (dtb__0, (((v_rekeyInfixGo mc0) mc1) dtb__1))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 206 "Vunac/Frontend/Parser/State.vuna"
let v_rekeyInfix = (fun (from : int) (to_ : int) (st : t_PState) -> (if (if (from < 0) then true else (from = to_)) then st else { st with f_PState_backtickShapes = (((v_rekeyInfixGo from) to_) (st).f_PState_backtickShapes) }))

# 219 "Vunac/Frontend/Parser/State.vuna"
let v_closedAt = (fun (st : t_PState) -> { st with f_PState_pendEvents = (Core.C_List__x58__x58_ ((Frontend_dCst.C_NodeEvent_EvClose ((st).f_PState_tokIndex)), (st).f_PState_pendEvents)) })

# 181 "Vunac/Frontend/Parser/State.vuna"
let v_closeWithSem = (fun (mc0 : int) (mc1 : Frontend_dCst.t_CstSem B_dData_dMaybe.t_Maybe) (mc2 : t_PState) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2) -> (let st1 = { mc2 with f_PState_pendEvents = (Core.C_List__x58__x58_ ((Frontend_dCst.C_NodeEvent_EvSem (mc0, dtb__2)), (mc2).f_PState_pendEvents)) } in (v_closedAt st1))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_closedAt mc2)
  | _ -> failwith "DT: impossible branch"
))

# 153 "Vunac/Frontend/Parser/State.vuna"
let v_withExtent = (fun (kind : Frontend_dCst.t_CstKind) toSem (st : t_PState) k -> (let nid = (st).f_PState_nextNodeId in (let next = (if (st).f_PState_subStream then (nid - 1) else (nid + 1)) in (let opened = ((((v_openNodeState st) kind) nid) next) in ((Base_dCheck.v_step (k opened)) (fun v (st1 : t_PState) -> (match (st).f_PState_eventMode with
  | C_EventMode_EvFull -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = v; B_dData_dTuple.f_Tuple2_t2_u1 = (((v_closeWithSem nid) (toSem v)) st1) }))
  | C_EventMode_EvLayout -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = v; B_dData_dTuple.f_Tuple2_t2_u1 = (v_closedAt st1) }))
  | C_EventMode_EvNone -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = v; B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))
  | _ -> failwith "DT: impossible branch"
)))))))

# 224 "Vunac/Frontend/Parser/State.vuna"
let v_withLastPos = (fun (p : Base_dLoc.t_Pos) (st : t_PState) -> { st with f_PState_lastPos = p })

# 229 "Vunac/Frontend/Parser/State.vuna"
let v_lastEndCol = (fun (p : Base_dLoc.t_Pos) -> ((Base_dLoc.v_posCol p) + ((Base_dLoc.v_posEndOffset p) - (Base_dLoc.v_posOffset p))))

# 278 "Vunac/Frontend/Parser/State.vuna"
let v_peekTok = (fun (st : t_PState) -> (match (st).f_PState_toksOf with
  | Core.C_List__x58__x58_ (dtb__3, dtb__4) -> dtb__3
  | Core.C_List_Nil -> { Frontend_dLexer.f_PTok_ptokTok = Frontend_dLexer.C_Tok_TEof; Frontend_dLexer.f_PTok_ptokPos = { Base_dLoc.f_Pos_posLine = 1; Base_dLoc.f_Pos_posCol = 1; Base_dLoc.f_Pos_posOffset = 0; Base_dLoc.f_Pos_posEndOffset = 0 } }
  | _ -> failwith "DT: impossible branch"
))

# 284 "Vunac/Frontend/Parser/State.vuna"
let v_peekPos = (fun (st : t_PState) -> ((v_peekTok st)).Frontend_dLexer.f_PTok_ptokPos)

# 299 "Vunac/Frontend/Parser/State.vuna"
let v_advance = (fun (st : t_PState) -> (match (st).f_PState_toksOf with
  | Core.C_List__x58__x58_ (dtb__5, dtb__6) -> (let nd_uscrut4 = dtb__5 in (match nd_uscrut4 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__7; Frontend_dLexer.f_PTok_ptokPos = dtb__8 } -> (match dtb__7 with
  | Frontend_dLexer.C_Tok_TEof -> st
  | _ -> { st with f_PState_toksOf = dtb__6; f_PState_lastPos = (dtb__5).Frontend_dLexer.f_PTok_ptokPos; f_PState_toksLeft = (if ((st).f_PState_toksLeft > 0) then ((st).f_PState_toksLeft - 1) else 0); f_PState_tokIndex = ((st).f_PState_tokIndex + 1) }
)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> st
  | _ -> failwith "DT: impossible branch"
))

# 314 "Vunac/Frontend/Parser/State.vuna"
let v_isEof = (fun (st : t_PState) -> (let nd_uscrut1 = (v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__9; Frontend_dLexer.f_PTok_ptokPos = dtb__10 } -> (match dtb__9 with
  | Frontend_dLexer.C_Tok_TEof -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 346 "Vunac/Frontend/Parser/State.vuna"
let v_parserFuelPerToken = 16

# 352 "Vunac/Frontend/Parser/State.vuna"
let v_parserFuelAuditedChain = 6

# 356 "Vunac/Frontend/Parser/State.vuna"
let v_parserFuelScale = 8

# 360 "Vunac/Frontend/Parser/State.vuna"
let v_parserFuelSlack = 1024

# 367 "Vunac/Frontend/Parser/State.vuna"
let v_stateFuelFor = (fun (tokensLeft : int) -> (((Frontend_dBudget.v_linearFuel (v_parserFuelPerToken * v_parserFuelScale)) tokensLeft) v_parserFuelSlack))

# 363 "Vunac/Frontend/Parser/State.vuna"
let v_stateFuel = (fun (st : t_PState) -> (v_stateFuelFor (st).f_PState_toksLeft))

# 373 "Vunac/Frontend/Parser/State.vuna"
let v_fuelCoversTokens = (fun (fuel : int) (tokensLeft : int) -> (fuel >= ((v_parserFuelPerToken * tokensLeft) + 1)))

# 376 "Vunac/Frontend/Parser/State.vuna"
let v_stateFuelCovers = (fun (st : t_PState) -> ((v_fuelCoversTokens (v_stateFuel st)) (st).f_PState_toksLeft))

# 379 "Vunac/Frontend/Parser/State.vuna"
let v_atSym = (fun (st : t_PState) (s : string) -> (let nd_uscrut2 = (v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__11; Frontend_dLexer.f_PTok_ptokPos = dtb__12 } -> (match dtb__11 with
  | Frontend_dLexer.C_Tok_TSym (dtb__13) -> (dtb__13 = s)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 386 "Vunac/Frontend/Parser/State.vuna"
let rec v_nthTok = (fun (mc0 : Frontend_dLexer.t_PTok Core.t_List) (mc1 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__14, dtb__15) -> (if (mc1 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__14)) else ((v_nthTok dtb__15) (mc1 - 1)))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 390 "Vunac/Frontend/Parser/State.vuna"
let v_peekTokAt = (fun (st : t_PState) (n : int) -> ((v_nthTok (st).f_PState_toksOf) n))

# 409 "Vunac/Frontend/Parser/State.vuna"
let v_tokTail = (fun (mc0 : Frontend_dLexer.t_PTok Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__16, dtb__17) -> dtb__17
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 421 "Vunac/Frontend/Parser/State.vuna"
let rec v_dottedNameRest = (fun (mc0 : string) (mc1 : Frontend_dLexer.t_PTok Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__18, dtb__19) -> (match dtb__18 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__20; Frontend_dLexer.f_PTok_ptokPos = dtb__21 } -> (match dtb__20 with
  | Frontend_dLexer.C_Tok_TSym (dtb__22) -> (if (dtb__22 = ".") then (match dtb__19 with
  | Core.C_List__x58__x58_ (dtb__23, dtb__24) -> (match dtb__23 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__25; Frontend_dLexer.f_PTok_ptokPos = dtb__26 } -> (match dtb__25 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__27) -> ((v_dottedNameRest (String.concat "" [mc0; "."; dtb__27])) dtb__24)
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

# 415 "Vunac/Frontend/Parser/State.vuna"
let v_splitDottedName = (fun (mc0 : Frontend_dLexer.t_PTok Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__28, dtb__29) -> (match dtb__28 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__30; Frontend_dLexer.f_PTok_ptokPos = dtb__31 } -> (match dtb__30 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__32) -> (B_dData_dMaybe.C_Maybe_Just (((v_dottedNameRest dtb__32) dtb__29)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 427 "Vunac/Frontend/Parser/State.vuna"
let v_skipDottedName = (fun (toks : Frontend_dLexer.t_PTok Core.t_List) -> (let nd_uscrut1 = (v_splitDottedName toks) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> toks
  | B_dData_dMaybe.C_Maybe_Just (dtb__33) -> (match dtb__33 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__34; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__35 } -> dtb__35
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 439 "Vunac/Frontend/Parser/State.vuna"
let rec v_binderNamesGo = (fun (fuel : int) (toks : Frontend_dLexer.t_PTok Core.t_List) (acc : string Core.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut3 = toks in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__36, dtb__37) -> (match dtb__36 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__38; Frontend_dLexer.f_PTok_ptokPos = dtb__39 } -> (match dtb__38 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__40) -> ((((v_binderNameSegs (fuel - 1)) dtb__37) acc) dtb__40)
  | Frontend_dLexer.C_Tok_TSym (dtb__41) -> (if (dtb__41 = ":") then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.v_reverse acc))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))))
# 450 "Vunac/Frontend/Parser/State.vuna"
and v_binderNameSegs = (fun (fuel : int) (toks : Frontend_dLexer.t_PTok Core.t_List) (acc : string Core.t_List) (name : string) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut4 = toks in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__42, dtb__43) -> (match dtb__42 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__44; Frontend_dLexer.f_PTok_ptokPos = dtb__45 } -> (match dtb__44 with
  | Frontend_dLexer.C_Tok_TSym (dtb__46) -> (if (dtb__46 = ".") then (match dtb__43 with
  | Core.C_List__x58__x58_ (dtb__47, dtb__48) -> (match dtb__47 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__49; Frontend_dLexer.f_PTok_ptokPos = dtb__50 } -> (match dtb__49 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__51) -> ((((v_binderNameSegs (fuel - 1)) dtb__48) acc) (String.concat "" [name; "."; dtb__51]))
  | _ -> (((v_binderNamesGo (fuel - 1)) toks) (Core.C_List__x58__x58_ (name, acc)))
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (((v_binderNamesGo (fuel - 1)) toks) (Core.C_List__x58__x58_ (name, acc)))
) else (((v_binderNamesGo (fuel - 1)) toks) (Core.C_List__x58__x58_ (name, acc))))
  | _ -> (((v_binderNamesGo (fuel - 1)) toks) (Core.C_List__x58__x58_ (name, acc)))
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (((v_binderNamesGo (fuel - 1)) toks) (Core.C_List__x58__x58_ (name, acc)))
))))

# 435 "Vunac/Frontend/Parser/State.vuna"
let v_binderNamesFrom = (fun (toks : Frontend_dLexer.t_PTok Core.t_List) -> (((v_binderNamesGo ((2 * (B_dData_dList.v_length toks)) + 1)) toks) Core.C_List_Nil))

# 459 "Vunac/Frontend/Parser/State.vuna"
let v_quantifiedHead = (fun (st : t_PState) (q : Frontend_dAst.t_Qty) -> (let nd_uscrut2 = ((v_peekTokAt st) 1) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__52) -> (match dtb__52 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__53; Frontend_dLexer.f_PTok_ptokPos = dtb__54 } -> (match dtb__53 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__55) -> (match (v_binderNamesFrom (v_tokTail (v_tokTail (st).f_PState_toksOf))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__56) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just (q)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__56 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 396 "Vunac/Frontend/Parser/State.vuna"
let v_binderHead = (fun (st : t_PState) -> (let nd_uscrut1 = (v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__57; Frontend_dLexer.f_PTok_ptokPos = dtb__58 } -> (match dtb__57 with
  | Frontend_dLexer.C_Tok_TSym (dtb__59) -> (if (dtb__59 = "?") then ((v_quantifiedHead st) Frontend_dAst.C_Qty_QAtMost1) else B_dData_dMaybe.C_Maybe_Nothing)
  | Frontend_dLexer.C_Tok_TInt (dtb__60) -> (if (dtb__60 = 0) then ((v_quantifiedHead st) Frontend_dAst.C_Qty_Q0) else (if (dtb__60 = 1) then ((v_quantifiedHead st) Frontend_dAst.C_Qty_Q1) else B_dData_dMaybe.C_Maybe_Nothing))
  | Frontend_dLexer.C_Tok_TIdent (dtb__61) -> (match (v_binderNamesFrom (st).f_PState_toksOf) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__62) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__62 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)))

# 469 "Vunac/Frontend/Parser/State.vuna"
let v_dottedNameFollowedBy = (fun (st : t_PState) (s : string) -> (let nd_uscrut2 = (v_skipDottedName (st).f_PState_toksOf) in (match nd_uscrut2 with
  | Core.C_List__x58__x58_ (dtb__63, dtb__64) -> (match dtb__63 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__65; Frontend_dLexer.f_PTok_ptokPos = dtb__66 } -> (match dtb__65 with
  | Frontend_dLexer.C_Tok_TSym (dtb__67) -> (dtb__67 = s)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)))

# 488 "Vunac/Frontend/Parser/State.vuna"
let v_arrowAt = (fun (mc0 : Frontend_dLexer.t_PTok Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__68, dtb__69) -> (match dtb__68 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__70; Frontend_dLexer.f_PTok_ptokPos = dtb__71 } -> (match dtb__70 with
  | Frontend_dLexer.C_Tok_TSym (dtb__72) -> (if (dtb__72 = "->") then true else false)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
))

# 481 "Vunac/Frontend/Parser/State.vuna"
let rec v_piArrowAheadGo = (fun (mc0 : int) (mc1 : Frontend_dLexer.t_PTok Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__73, dtb__74) -> (match dtb__73 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__75; Frontend_dLexer.f_PTok_ptokPos = dtb__76 } -> (match dtb__75 with
  | Frontend_dLexer.C_Tok_TSym (dtb__77) -> (if (dtb__77 = "(") then ((v_piArrowAheadGo (mc0 + 1)) dtb__74) else (if (dtb__77 = ")") then (if (mc0 = 1) then (v_arrowAt dtb__74) else ((v_piArrowAheadGo (mc0 - 1)) dtb__74)) else ((v_piArrowAheadGo mc0) dtb__74)))
  | _ -> ((v_piArrowAheadGo mc0) dtb__74)
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 478 "Vunac/Frontend/Parser/State.vuna"
let v_piArrowAhead = (fun (st : t_PState) -> ((v_piArrowAheadGo 1) (st).f_PState_toksOf))

# 492 "Vunac/Frontend/Parser/State.vuna"
let v_atKw = (fun (st : t_PState) (k : string) -> (let nd_uscrut2 = (v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__78; Frontend_dLexer.f_PTok_ptokPos = dtb__79 } -> (match dtb__78 with
  | Frontend_dLexer.C_Tok_TKw (dtb__80) -> (dtb__80 = k)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 499 "Vunac/Frontend/Parser/State.vuna"
let v_layoutHead = (fun (mc0 : t_Layout Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__81, dtb__82) -> dtb__81
  | Core.C_List_Nil -> C_Layout_LayoutOff
  | _ -> failwith "DT: impossible branch"
))

# 505 "Vunac/Frontend/Parser/State.vuna"
let v_layoutContinuesAt = (fun (st : t_PState) (col : int) -> (match (v_layoutHead (st).f_PState_layoutStackOf) with
  | C_Layout_LayoutOff -> true
  | C_Layout_LayoutBlock (dtb__83) -> (col > dtb__83)
  | _ -> failwith "DT: impossible branch"
))

# 513 "Vunac/Frontend/Parser/State.vuna"
let v_layoutAtOrBelow = (fun (st : t_PState) (col : int) -> (match (v_layoutHead (st).f_PState_layoutStackOf) with
  | C_Layout_LayoutOff -> false
  | C_Layout_LayoutBlock (dtb__84) -> (col <= dtb__84)
  | _ -> failwith "DT: impossible branch"
))

# 521 "Vunac/Frontend/Parser/State.vuna"
let v_withLayout = (fun (frame : t_Layout) (st : t_PState) k -> ((Base_dCheck.v_step (k { st with f_PState_layoutStackOf = (Core.C_List__x58__x58_ (frame, (st).f_PState_layoutStackOf)) })) (fun v (st1 : t_PState) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = v; B_dData_dTuple.f_Tuple2_t2_u1 = { st1 with f_PState_layoutStackOf = (st).f_PState_layoutStackOf } })))))

# 573 "Vunac/Frontend/Parser/State.vuna"
let v_closeDepth = (fun (d : int) -> (if (d > 0) then (d - 1) else 0))

# 564 "Vunac/Frontend/Parser/State.vuna"
let v_tokBracketStep = (fun (mc0 : Frontend_dLexer.t_Tok) (mc1 : int) -> (match mc0 with
  | Frontend_dLexer.C_Tok_TSym (dtb__85) -> (if (dtb__85 = "(") then (B_dData_dMaybe.C_Maybe_Just ((mc1 + 1))) else (if (dtb__85 = "[") then (B_dData_dMaybe.C_Maybe_Just ((mc1 + 1))) else (if (dtb__85 = "{") then (B_dData_dMaybe.C_Maybe_Just ((mc1 + 1))) else (if (dtb__85 = ")") then (B_dData_dMaybe.C_Maybe_Just ((v_closeDepth mc1))) else (if (dtb__85 = "]") then (B_dData_dMaybe.C_Maybe_Just ((v_closeDepth mc1))) else (if (dtb__85 = "}") then (B_dData_dMaybe.C_Maybe_Just ((v_closeDepth mc1))) else B_dData_dMaybe.C_Maybe_Nothing))))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 546 "Vunac/Frontend/Parser/State.vuna"
let rec v_stmtScanGo = (fun (mc0 : (Frontend_dLexer.t_PTok) -> bool B_dData_dMaybe.t_Maybe) (mc1 : int) (mc2 : int) (mc3 : int) (mc4 : Frontend_dLexer.t_PTok Core.t_List) -> (match mc4 with
  | Core.C_List__x58__x58_ (dtb__86, dtb__87) -> (match dtb__86 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__88; Frontend_dLexer.f_PTok_ptokPos = dtb__89 } -> (if (if (if (mc2 = 0) then ((Base_dLoc.v_posLine dtb__89) > mc3) else false) then ((Base_dLoc.v_posCol dtb__89) <= mc1) else false) then false else (match ((v_tokBracketStep dtb__88) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__90) -> (((((v_stmtScanGo mc0) mc1) dtb__90) (Base_dLoc.v_posLine dtb__89)) dtb__87)
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (mc2 > 0) then (((((v_stmtScanGo mc0) mc1) mc2) (Base_dLoc.v_posLine dtb__89)) dtb__87) else (match (mc0 { Frontend_dLexer.f_PTok_ptokTok = dtb__88; Frontend_dLexer.f_PTok_ptokPos = dtb__89 }) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__91) -> dtb__91
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_stmtScanGo mc0) mc1) mc2) (Base_dLoc.v_posLine dtb__89)) dtb__87)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 543 "Vunac/Frontend/Parser/State.vuna"
let v_scanDoStmtLevel = (fun (st : t_PState) (stmtCol : int) (decide : (Frontend_dLexer.t_PTok) -> bool B_dData_dMaybe.t_Maybe) -> (((((v_stmtScanGo decide) stmtCol) 0) (Base_dLoc.v_posLine (v_peekPos st))) (st).f_PState_toksOf))

# 614 "Vunac/Frontend/Parser/State.vuna"
let v_upperFirst = (fun (s : string) -> (match (Core.dtp_unpack s) with
  | Core.C_List__x58__x58_ (dtb__92, dtb__93) -> (if (dtb__92 >= 65) then (dtb__92 <= 90) else false)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 622 "Vunac/Frontend/Parser/State.vuna"
let v_underscoreCtorName = (fun (s : string) -> (match (Core.dtp_unpack s) with
  | Core.C_List__x58__x58_ (dtb__94, dtb__95) -> (if (dtb__94 = 95) then (match dtb__95 with
  | Core.C_List__x58__x58_ (dtb__96, dtb__97) -> (if (dtb__96 >= 65) then (dtb__96 <= 90) else false)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
) else false)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 634 "Vunac/Frontend/Parser/State.vuna"
let v_ctorPatternStart = (fun (name : string) -> (if (if (v_upperFirst name) then true else (v_underscoreCtorName name)) then true else ((B_dData_dString.v_startsWith "@vuna@") name)))

# 640 "Vunac/Frontend/Parser/State.vuna"
let v_recordUpdateAhead = (fun (st : t_PState) -> (let nd_uscrut1 = ((v_peekTokAt st) 1) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__98) -> (match dtb__98 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__99; Frontend_dLexer.f_PTok_ptokPos = dtb__100 } -> (match dtb__99 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__101) -> (let nd_uscrut7 = (v_skipDottedName (v_tokTail (st).f_PState_toksOf)) in (match nd_uscrut7 with
  | Core.C_List__x58__x58_ (dtb__102, dtb__103) -> (match dtb__102 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__104; Frontend_dLexer.f_PTok_ptokPos = dtb__105 } -> (match dtb__104 with
  | Frontend_dLexer.C_Tok_TSym (dtb__106) -> (if (dtb__106 = "|") then true else false)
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

# 684 "Vunac/Frontend/Parser/State.vuna"
let v_startsPatternAtom = (fun (st : t_PState) -> (let nd_uscrut1 = (v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__107; Frontend_dLexer.f_PTok_ptokPos = dtb__108 } -> (match dtb__107 with
  | Frontend_dLexer.C_Tok_TSym (dtb__109) -> (if (dtb__109 = "(") then true else (if (dtb__109 = "[") then true else false))
  | Frontend_dLexer.C_Tok_TTmpl (dtb__110, dtb__111, dtb__112) -> true
  | Frontend_dLexer.C_Tok_TStr (dtb__113) -> true
  | Frontend_dLexer.C_Tok_TInt (dtb__114) -> true
  | Frontend_dLexer.C_Tok_TIdent (dtb__115) -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 697 "Vunac/Frontend/Parser/State.vuna"
let v_isSyntaxSym = (fun (op : string) -> (if (op = "=") then true else (if (op = ":") then true else (if (op = ",") then true else (if (op = ";") then true else (if (op = "|") then true else (if (op = "=>") then true else (if (op = "<-") then true else (if (op = "\\") then true else (if (op = ".") then true else (if (op = "..") then true else (if (op = "@") then true else (if (op = "(") then true else (if (op = ")") then true else (if (op = "[") then true else (if (op = "]") then true else (if (op = "{") then true else (if (op = "}") then true else false))))))))))))))))))

# 724 "Vunac/Frontend/Parser/State.vuna"
let v_isReservedValueName = (fun (name : string) -> (if (if (v_isSyntaxSym name) then true else (name = "->")) then true else (name = "`")))

# 729 "Vunac/Frontend/Parser/State.vuna"
let v_closeParenNext = (fun (st : t_PState) -> (let nd_uscrut1 = ((v_peekTokAt st) 1) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__116) -> (match dtb__116 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__117; Frontend_dLexer.f_PTok_ptokPos = dtb__118 } -> (match dtb__117 with
  | Frontend_dLexer.C_Tok_TSym (dtb__119) -> (if (dtb__119 = ")") then true else false)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)))

# 752 "Vunac/Frontend/Parser/State.vuna"
let v_minusLiteralAt = (fun (p : Base_dLoc.t_Pos) (st : t_PState) -> (let nd_uscrut2 = ((v_peekTokAt st) 2) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__120) -> (match dtb__120 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__121; Frontend_dLexer.f_PTok_ptokPos = dtb__122 } -> (match dtb__121 with
  | Frontend_dLexer.C_Tok_TFloat (dtb__123) -> (if ((Base_dLoc.v_posLine dtb__122) = (Base_dLoc.v_posLine p)) then ((Base_dLoc.v_posCol dtb__122) = ((Base_dLoc.v_posCol p) + 1)) else false)
  | Frontend_dLexer.C_Tok_TInt (dtb__124) -> (if ((Base_dLoc.v_posLine dtb__122) = (Base_dLoc.v_posLine p)) then ((Base_dLoc.v_posCol dtb__122) = ((Base_dLoc.v_posCol p) + 1)) else false)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)))

# 759 "Vunac/Frontend/Parser/State.vuna"
let rec v_countArrows = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__125, dtb__126, dtb__127) -> (match dtb__125 with
  | Frontend_dAst.C_Expr_EVar (dtb__128, dtb__129) -> (if (dtb__128 = "->") then (match dtb__126 with
  | Core.C_List__x58__x58_ (dtb__130, dtb__131) -> (match dtb__131 with
  | Core.C_List__x58__x58_ (dtb__132, dtb__133) -> (match dtb__133 with
  | Core.C_List_Nil -> (1 + (v_countArrows dtb__132))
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

# 793 "Vunac/Frontend/Parser/State.vuna"
let v_closesAtDepthOne = (fun (tok : Frontend_dLexer.t_Tok) -> (match ((v_tokBracketStep tok) 1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__134) -> (dtb__134 = 0)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 782 "Vunac/Frontend/Parser/State.vuna"
let v_followsExpression = (fun (mc0 : Frontend_dLexer.t_PTok) -> (match mc0 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__135; Frontend_dLexer.f_PTok_ptokPos = dtb__136 } -> (match dtb__135 with
  | Frontend_dLexer.C_Tok_TKw (dtb__137) -> (if (dtb__137 = "then") then true else (if (dtb__137 = "else") then true else (if (dtb__137 = "in") then true else (if (dtb__137 = "of") then true else (if (dtb__137 = "where") then true else (v_closesAtDepthOne dtb__135))))))
  | Frontend_dLexer.C_Tok_TSym (dtb__138) -> (if (dtb__138 = ",") then true else (if (dtb__138 = ";") then true else (v_closesAtDepthOne dtb__135)))
  | _ -> (v_closesAtDepthOne dtb__135)
)
  | _ -> failwith "DT: impossible branch"
))

# 773 "Vunac/Frontend/Parser/State.vuna"
let v_badCaseIndent = (fun (st : t_PState) (altCol : int) -> (if (v_isEof st) then false else (match (v_peekPos st) with
  | { Base_dLoc.f_Pos_posLine = dtb__139; Base_dLoc.f_Pos_posCol = dtb__140; Base_dLoc.f_Pos_posOffset = dtb__141; Base_dLoc.f_Pos_posEndOffset = dtb__142 } -> (if (dtb__140 > altCol) then (Core.v_not (v_followsExpression (v_peekTok st))) else false)
  | _ -> failwith "DT: impossible branch"
)))

# 47 "Vunac/Frontend/Parser/State.vuna"
let v_fileOf = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__143; f_PState_sourceOf = dtb__144; f_PState_toksOf = dtb__145; f_PState_lastPos = dtb__146; f_PState_toksLeft = dtb__147; f_PState_pmodeOf = dtb__148; f_PState_tokIndex = dtb__149; f_PState_pendEvents = dtb__150; f_PState_nextNodeId = dtb__151; f_PState_openNodeId = dtb__152; f_PState_subStream = dtb__153; f_PState_backtickShapes = dtb__154; f_PState_sectionShapes = dtb__155; f_PState_interpMultis = dtb__156; f_PState_templateHoles = dtb__157; f_PState_layoutStackOf = dtb__158; f_PState_eventMode = dtb__159 } -> dtb__143
  | _ -> failwith "DT: impossible branch"
))

# 264 "Vunac/Frontend/Parser/State.vuna"
let v_tokenSpan = (fun (st : t_PState) -> (let p = (v_peekPos st) in (let len = ((Base_dLoc.v_posEndOffset p) - (Base_dLoc.v_posOffset p)) in { Base_dLoc.f_Span_spanFile = (v_fileOf st); Base_dLoc.f_Span_spanStartLine = (Base_dLoc.v_posLine p); Base_dLoc.f_Span_spanStartCol = (Base_dLoc.v_posCol p); Base_dLoc.f_Span_spanEndLine = (Base_dLoc.v_posLine p); Base_dLoc.f_Span_spanEndCol = ((Base_dLoc.v_posCol p) + len); Base_dLoc.f_Span_spanStartOffset = (Base_dLoc.v_posOffset p); Base_dLoc.f_Span_spanEndOffset = (Base_dLoc.v_posEndOffset p) })))

# 670 "Vunac/Frontend/Parser/State.vuna"
let v_holeAtomAt = (fun (st : t_PState) -> (let nd_uscrut1 = (v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__160; Frontend_dLexer.f_PTok_ptokPos = dtb__161 } -> (match dtb__160 with
  | Frontend_dLexer.C_Tok_TSym (dtb__162) -> (if (dtb__162 = "?") then (let nd_uscrut5 = ((v_peekTokAt st) 1) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__163) -> (match dtb__163 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__164; Frontend_dLexer.f_PTok_ptokPos = dtb__165 } -> (match dtb__164 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__166) -> (if (if ((Base_dLoc.v_posLine dtb__165) = (Base_dLoc.v_posLine dtb__161)) then ((Base_dLoc.v_posCol dtb__165) = ((Base_dLoc.v_posCol dtb__161) + 1)) else false) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ("?" ^ dtb__166); B_dData_dTuple.f_Tuple2_t2_u1 = { Base_dLoc.f_Span_spanFile = (v_fileOf st); Base_dLoc.f_Span_spanStartLine = (Base_dLoc.v_posLine dtb__161); Base_dLoc.f_Span_spanStartCol = (Base_dLoc.v_posCol dtb__161); Base_dLoc.f_Span_spanEndLine = (Base_dLoc.v_posLine dtb__165); Base_dLoc.f_Span_spanEndCol = ((Base_dLoc.v_posCol dtb__165) + (String.length dtb__166)); Base_dLoc.f_Span_spanStartOffset = (Base_dLoc.v_posOffset dtb__161); Base_dLoc.f_Span_spanEndOffset = ((Base_dLoc.v_posOffset dtb__165) + (String.length dtb__166)) } })) else B_dData_dMaybe.C_Maybe_Nothing)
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

# 649 "Vunac/Frontend/Parser/State.vuna"
let v_startsAtom = (fun (st : t_PState) -> (let nd_uscrut1 = (v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__167; Frontend_dLexer.f_PTok_ptokPos = dtb__168 } -> (match dtb__167 with
  | Frontend_dLexer.C_Tok_TSym (dtb__169) -> (if (dtb__169 = "(") then true else (if (dtb__169 = "[") then true else (if (dtb__169 = "{") then (v_recordUpdateAhead st) else (if (dtb__169 = "?") then (match (v_holeAtomAt st) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__170) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
) else false))))
  | Frontend_dLexer.C_Tok_TKw (dtb__171) -> (if (dtb__171 = "Type") then true else false)
  | Frontend_dLexer.C_Tok_TTmpl (dtb__172, dtb__173, dtb__174) -> true
  | Frontend_dLexer.C_Tok_TStr (dtb__175) -> true
  | Frontend_dLexer.C_Tok_TFloat (dtb__176) -> true
  | Frontend_dLexer.C_Tok_TInt (dtb__177) -> true
  | Frontend_dLexer.C_Tok_TIdent (dtb__178) -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 738 "Vunac/Frontend/Parser/State.vuna"
let v_sectionOpAt = (fun (st : t_PState) -> (let nd_uscrut1 = ((v_peekTokAt st) 1) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__179) -> (match dtb__179 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__180; Frontend_dLexer.f_PTok_ptokPos = dtb__181 } -> (match dtb__180 with
  | Frontend_dLexer.C_Tok_TSym (dtb__182) -> (if (v_isReservedValueName dtb__182) then B_dData_dMaybe.C_Maybe_Nothing else (if (dtb__182 = "?") then (match (v_holeAtomAt (v_advance st)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__183) -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (dtb__182))
  | _ -> failwith "DT: impossible branch"
) else (if (if (dtb__182 = "-") then ((v_minusLiteralAt dtb__181) st) else false) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb__182)))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 49 "Vunac/Frontend/Parser/State.vuna"
let v_sourceOf = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__184; f_PState_sourceOf = dtb__185; f_PState_toksOf = dtb__186; f_PState_lastPos = dtb__187; f_PState_toksLeft = dtb__188; f_PState_pmodeOf = dtb__189; f_PState_tokIndex = dtb__190; f_PState_pendEvents = dtb__191; f_PState_nextNodeId = dtb__192; f_PState_openNodeId = dtb__193; f_PState_subStream = dtb__194; f_PState_backtickShapes = dtb__195; f_PState_sectionShapes = dtb__196; f_PState_interpMultis = dtb__197; f_PState_templateHoles = dtb__198; f_PState_layoutStackOf = dtb__199; f_PState_eventMode = dtb__200 } -> dtb__185
  | _ -> failwith "DT: impossible branch"
))

# 50 "Vunac/Frontend/Parser/State.vuna"
let v_toksOf = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__201; f_PState_sourceOf = dtb__202; f_PState_toksOf = dtb__203; f_PState_lastPos = dtb__204; f_PState_toksLeft = dtb__205; f_PState_pmodeOf = dtb__206; f_PState_tokIndex = dtb__207; f_PState_pendEvents = dtb__208; f_PState_nextNodeId = dtb__209; f_PState_openNodeId = dtb__210; f_PState_subStream = dtb__211; f_PState_backtickShapes = dtb__212; f_PState_sectionShapes = dtb__213; f_PState_interpMultis = dtb__214; f_PState_templateHoles = dtb__215; f_PState_layoutStackOf = dtb__216; f_PState_eventMode = dtb__217 } -> dtb__203
  | _ -> failwith "DT: impossible branch"
))

# 51 "Vunac/Frontend/Parser/State.vuna"
let v_lastPos = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__218; f_PState_sourceOf = dtb__219; f_PState_toksOf = dtb__220; f_PState_lastPos = dtb__221; f_PState_toksLeft = dtb__222; f_PState_pmodeOf = dtb__223; f_PState_tokIndex = dtb__224; f_PState_pendEvents = dtb__225; f_PState_nextNodeId = dtb__226; f_PState_openNodeId = dtb__227; f_PState_subStream = dtb__228; f_PState_backtickShapes = dtb__229; f_PState_sectionShapes = dtb__230; f_PState_interpMultis = dtb__231; f_PState_templateHoles = dtb__232; f_PState_layoutStackOf = dtb__233; f_PState_eventMode = dtb__234 } -> dtb__221
  | _ -> failwith "DT: impossible branch"
))

# 235 "Vunac/Frontend/Parser/State.vuna"
let v_spanOf = (fun (st : t_PState) (st2 : t_PState) -> (let p1 = (v_lastPos st2) in { Base_dLoc.f_Span_spanFile = (v_fileOf st); Base_dLoc.f_Span_spanStartLine = (Base_dLoc.v_posLine (v_peekPos st)); Base_dLoc.f_Span_spanStartCol = (Base_dLoc.v_posCol (v_peekPos st)); Base_dLoc.f_Span_spanEndLine = (Base_dLoc.v_posLine p1); Base_dLoc.f_Span_spanEndCol = (v_lastEndCol p1); Base_dLoc.f_Span_spanStartOffset = (Base_dLoc.v_posOffset (v_peekPos st)); Base_dLoc.f_Span_spanEndOffset = (Base_dLoc.v_posEndOffset p1) }))

# 249 "Vunac/Frontend/Parser/State.vuna"
let v_spanFromStart = (fun (file : string) (start : Base_dLoc.t_Pos) (st : t_PState) -> (let p1 = (v_lastPos st) in { Base_dLoc.f_Span_spanFile = file; Base_dLoc.f_Span_spanStartLine = (Base_dLoc.v_posLine start); Base_dLoc.f_Span_spanStartCol = (Base_dLoc.v_posCol start); Base_dLoc.f_Span_spanEndLine = (Base_dLoc.v_posLine p1); Base_dLoc.f_Span_spanEndCol = (v_lastEndCol p1); Base_dLoc.f_Span_spanStartOffset = (Base_dLoc.v_posOffset start); Base_dLoc.f_Span_spanEndOffset = (Base_dLoc.v_posEndOffset p1) }))

# 289 "Vunac/Frontend/Parser/State.vuna"
let v_tokSpan = (fun (st : t_PState) -> (let nd_uscrut1 = (v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__235; Frontend_dLexer.f_PTok_ptokPos = dtb__236 } -> (match dtb__235 with
  | Frontend_dLexer.C_Tok_TEof -> (let p = (v_lastPos st) in { Base_dLoc.f_Span_spanFile = (v_fileOf st); Base_dLoc.f_Span_spanStartLine = (Base_dLoc.v_posLine p); Base_dLoc.f_Span_spanStartCol = (Base_dLoc.v_posCol p); Base_dLoc.f_Span_spanEndLine = (Base_dLoc.v_posLine p); Base_dLoc.f_Span_spanEndCol = (Base_dLoc.v_posCol p); Base_dLoc.f_Span_spanStartOffset = (Base_dLoc.v_posOffset p); Base_dLoc.f_Span_spanEndOffset = (Base_dLoc.v_posOffset p) })
  | _ -> { Base_dLoc.f_Span_spanFile = (v_fileOf st); Base_dLoc.f_Span_spanStartLine = (Base_dLoc.v_posLine dtb__236); Base_dLoc.f_Span_spanStartCol = (Base_dLoc.v_posCol dtb__236); Base_dLoc.f_Span_spanEndLine = (Base_dLoc.v_posLine dtb__236); Base_dLoc.f_Span_spanEndCol = (Base_dLoc.v_posCol dtb__236); Base_dLoc.f_Span_spanStartOffset = (Base_dLoc.v_posOffset dtb__236); Base_dLoc.f_Span_spanEndOffset = (Base_dLoc.v_posOffset dtb__236) }
)
  | _ -> failwith "DT: impossible branch"
)))

# 528 "Vunac/Frontend/Parser/State.vuna"
let v_canContinue = (fun (st : t_PState) -> (match (v_layoutHead (st).f_PState_layoutStackOf) with
  | C_Layout_LayoutOff -> true
  | C_Layout_LayoutBlock (dtb__237) -> (match (v_peekPos st) with
  | { Base_dLoc.f_Pos_posLine = dtb__238; Base_dLoc.f_Pos_posCol = dtb__239; Base_dLoc.f_Pos_posOffset = dtb__240; Base_dLoc.f_Pos_posEndOffset = dtb__241 } -> (match (v_lastPos st) with
  | { Base_dLoc.f_Pos_posLine = dtb__242; Base_dLoc.f_Pos_posCol = dtb__243; Base_dLoc.f_Pos_posOffset = dtb__244; Base_dLoc.f_Pos_posEndOffset = dtb__245 } -> (if (dtb__238 = dtb__242) then true else (dtb__239 > dtb__237))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 578 "Vunac/Frontend/Parser/State.vuna"
let v_expectSym = (fun (st : t_PState) (s : string) -> (let nd_uscrut2 = (v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__246; Frontend_dLexer.f_PTok_ptokPos = dtb__247 } -> (match dtb__246 with
  | Frontend_dLexer.C_Tok_TSym (dtb__248) -> (if (dtb__248 = s) then (Base_dDiagnostic.C_Check_OkC ((v_advance st))) else (((Base_dErrorCatalog_dLexParse.v_psErr1At (v_tokSpan st)) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken (s))) s))
  | _ -> (((Base_dErrorCatalog_dLexParse.v_psErr1At (v_tokSpan st)) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken (s))) s)
)
  | _ -> failwith "DT: impossible branch"
)))

# 585 "Vunac/Frontend/Parser/State.vuna"
let v_expectKw = (fun (st : t_PState) (k : string) -> (let nd_uscrut2 = (v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__249; Frontend_dLexer.f_PTok_ptokPos = dtb__250 } -> (match dtb__249 with
  | Frontend_dLexer.C_Tok_TKw (dtb__251) -> (if (dtb__251 = k) then (Base_dDiagnostic.C_Check_OkC ((v_advance st))) else (((Base_dErrorCatalog_dLexParse.v_psErr1At (v_tokSpan st)) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken (k))) k))
  | _ -> (((Base_dErrorCatalog_dLexParse.v_psErr1At (v_tokSpan st)) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken (k))) k)
)
  | _ -> failwith "DT: impossible branch"
)))

# 591 "Vunac/Frontend/Parser/State.vuna"
let v_expectIdent = (fun (st : t_PState) -> (let nd_uscrut1 = (v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__252; Frontend_dLexer.f_PTok_ptokPos = dtb__253 } -> (match dtb__252 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__254) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__254; B_dData_dTuple.f_Tuple2_t2_u1 = (v_advance st) }))
  | _ -> ((Base_dErrorCatalog_dLexParse.v_psErr0At (v_tokSpan st)) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedIdentifier)
)
  | _ -> failwith "DT: impossible branch"
)))

# 599 "Vunac/Frontend/Parser/State.vuna"
let v_expectValueName = (fun (st : t_PState) -> (let nd_uscrut1 = (v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__255; Frontend_dLexer.f_PTok_ptokPos = dtb__256 } -> (match dtb__255 with
  | Frontend_dLexer.C_Tok_TSym (dtb__257) -> (if (v_isReservedValueName dtb__257) then (((Base_dErrorCatalog_dLexParse.v_psErr1At (v_tokSpan st)) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("value name"))) "value name") else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__257; B_dData_dTuple.f_Tuple2_t2_u1 = (v_advance st) })))
  | Frontend_dLexer.C_Tok_TIdent (dtb__258) -> (if (v_isReservedValueName dtb__258) then (((Base_dErrorCatalog_dLexParse.v_psErr1At (v_tokSpan st)) (Base_dErrorCatalog_dLexParse.C_PsError_ExpectedToken ("value name"))) "value name") else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__258; B_dData_dTuple.f_Tuple2_t2_u1 = (v_advance st) })))
  | _ -> ((Base_dErrorCatalog_dLexParse.v_psErr0At (v_tokSpan st)) Base_dErrorCatalog_dLexParse.C_PsError_ExpectedIdentifier)
)
  | _ -> failwith "DT: impossible branch"
)))

# 52 "Vunac/Frontend/Parser/State.vuna"
let v_toksLeft = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__259; f_PState_sourceOf = dtb__260; f_PState_toksOf = dtb__261; f_PState_lastPos = dtb__262; f_PState_toksLeft = dtb__263; f_PState_pmodeOf = dtb__264; f_PState_tokIndex = dtb__265; f_PState_pendEvents = dtb__266; f_PState_nextNodeId = dtb__267; f_PState_openNodeId = dtb__268; f_PState_subStream = dtb__269; f_PState_backtickShapes = dtb__270; f_PState_sectionShapes = dtb__271; f_PState_interpMultis = dtb__272; f_PState_templateHoles = dtb__273; f_PState_layoutStackOf = dtb__274; f_PState_eventMode = dtb__275 } -> dtb__263
  | _ -> failwith "DT: impossible branch"
))

# 53 "Vunac/Frontend/Parser/State.vuna"
let v_pmodeOf = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__276; f_PState_sourceOf = dtb__277; f_PState_toksOf = dtb__278; f_PState_lastPos = dtb__279; f_PState_toksLeft = dtb__280; f_PState_pmodeOf = dtb__281; f_PState_tokIndex = dtb__282; f_PState_pendEvents = dtb__283; f_PState_nextNodeId = dtb__284; f_PState_openNodeId = dtb__285; f_PState_subStream = dtb__286; f_PState_backtickShapes = dtb__287; f_PState_sectionShapes = dtb__288; f_PState_interpMultis = dtb__289; f_PState_templateHoles = dtb__290; f_PState_layoutStackOf = dtb__291; f_PState_eventMode = dtb__292 } -> dtb__281
  | _ -> failwith "DT: impossible branch"
))

# 54 "Vunac/Frontend/Parser/State.vuna"
let v_tokIndex = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__293; f_PState_sourceOf = dtb__294; f_PState_toksOf = dtb__295; f_PState_lastPos = dtb__296; f_PState_toksLeft = dtb__297; f_PState_pmodeOf = dtb__298; f_PState_tokIndex = dtb__299; f_PState_pendEvents = dtb__300; f_PState_nextNodeId = dtb__301; f_PState_openNodeId = dtb__302; f_PState_subStream = dtb__303; f_PState_backtickShapes = dtb__304; f_PState_sectionShapes = dtb__305; f_PState_interpMultis = dtb__306; f_PState_templateHoles = dtb__307; f_PState_layoutStackOf = dtb__308; f_PState_eventMode = dtb__309 } -> dtb__299
  | _ -> failwith "DT: impossible branch"
))

# 55 "Vunac/Frontend/Parser/State.vuna"
let v_pendEvents = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__310; f_PState_sourceOf = dtb__311; f_PState_toksOf = dtb__312; f_PState_lastPos = dtb__313; f_PState_toksLeft = dtb__314; f_PState_pmodeOf = dtb__315; f_PState_tokIndex = dtb__316; f_PState_pendEvents = dtb__317; f_PState_nextNodeId = dtb__318; f_PState_openNodeId = dtb__319; f_PState_subStream = dtb__320; f_PState_backtickShapes = dtb__321; f_PState_sectionShapes = dtb__322; f_PState_interpMultis = dtb__323; f_PState_templateHoles = dtb__324; f_PState_layoutStackOf = dtb__325; f_PState_eventMode = dtb__326 } -> dtb__317
  | _ -> failwith "DT: impossible branch"
))

# 58 "Vunac/Frontend/Parser/State.vuna"
let v_nextNodeId = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__327; f_PState_sourceOf = dtb__328; f_PState_toksOf = dtb__329; f_PState_lastPos = dtb__330; f_PState_toksLeft = dtb__331; f_PState_pmodeOf = dtb__332; f_PState_tokIndex = dtb__333; f_PState_pendEvents = dtb__334; f_PState_nextNodeId = dtb__335; f_PState_openNodeId = dtb__336; f_PState_subStream = dtb__337; f_PState_backtickShapes = dtb__338; f_PState_sectionShapes = dtb__339; f_PState_interpMultis = dtb__340; f_PState_templateHoles = dtb__341; f_PState_layoutStackOf = dtb__342; f_PState_eventMode = dtb__343 } -> dtb__335
  | _ -> failwith "DT: impossible branch"
))

# 61 "Vunac/Frontend/Parser/State.vuna"
let v_openNodeId = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__344; f_PState_sourceOf = dtb__345; f_PState_toksOf = dtb__346; f_PState_lastPos = dtb__347; f_PState_toksLeft = dtb__348; f_PState_pmodeOf = dtb__349; f_PState_tokIndex = dtb__350; f_PState_pendEvents = dtb__351; f_PState_nextNodeId = dtb__352; f_PState_openNodeId = dtb__353; f_PState_subStream = dtb__354; f_PState_backtickShapes = dtb__355; f_PState_sectionShapes = dtb__356; f_PState_interpMultis = dtb__357; f_PState_templateHoles = dtb__358; f_PState_layoutStackOf = dtb__359; f_PState_eventMode = dtb__360 } -> dtb__353
  | _ -> failwith "DT: impossible branch"
))

# 66 "Vunac/Frontend/Parser/State.vuna"
let v_subStream = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__361; f_PState_sourceOf = dtb__362; f_PState_toksOf = dtb__363; f_PState_lastPos = dtb__364; f_PState_toksLeft = dtb__365; f_PState_pmodeOf = dtb__366; f_PState_tokIndex = dtb__367; f_PState_pendEvents = dtb__368; f_PState_nextNodeId = dtb__369; f_PState_openNodeId = dtb__370; f_PState_subStream = dtb__371; f_PState_backtickShapes = dtb__372; f_PState_sectionShapes = dtb__373; f_PState_interpMultis = dtb__374; f_PState_templateHoles = dtb__375; f_PState_layoutStackOf = dtb__376; f_PState_eventMode = dtb__377 } -> dtb__371
  | _ -> failwith "DT: impossible branch"
))

# 69 "Vunac/Frontend/Parser/State.vuna"
let v_backtickShapes = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__378; f_PState_sourceOf = dtb__379; f_PState_toksOf = dtb__380; f_PState_lastPos = dtb__381; f_PState_toksLeft = dtb__382; f_PState_pmodeOf = dtb__383; f_PState_tokIndex = dtb__384; f_PState_pendEvents = dtb__385; f_PState_nextNodeId = dtb__386; f_PState_openNodeId = dtb__387; f_PState_subStream = dtb__388; f_PState_backtickShapes = dtb__389; f_PState_sectionShapes = dtb__390; f_PState_interpMultis = dtb__391; f_PState_templateHoles = dtb__392; f_PState_layoutStackOf = dtb__393; f_PState_eventMode = dtb__394 } -> dtb__389
  | _ -> failwith "DT: impossible branch"
))

# 71 "Vunac/Frontend/Parser/State.vuna"
let v_sectionShapes = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__395; f_PState_sourceOf = dtb__396; f_PState_toksOf = dtb__397; f_PState_lastPos = dtb__398; f_PState_toksLeft = dtb__399; f_PState_pmodeOf = dtb__400; f_PState_tokIndex = dtb__401; f_PState_pendEvents = dtb__402; f_PState_nextNodeId = dtb__403; f_PState_openNodeId = dtb__404; f_PState_subStream = dtb__405; f_PState_backtickShapes = dtb__406; f_PState_sectionShapes = dtb__407; f_PState_interpMultis = dtb__408; f_PState_templateHoles = dtb__409; f_PState_layoutStackOf = dtb__410; f_PState_eventMode = dtb__411 } -> dtb__407
  | _ -> failwith "DT: impossible branch"
))

# 73 "Vunac/Frontend/Parser/State.vuna"
let v_interpMultis = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__412; f_PState_sourceOf = dtb__413; f_PState_toksOf = dtb__414; f_PState_lastPos = dtb__415; f_PState_toksLeft = dtb__416; f_PState_pmodeOf = dtb__417; f_PState_tokIndex = dtb__418; f_PState_pendEvents = dtb__419; f_PState_nextNodeId = dtb__420; f_PState_openNodeId = dtb__421; f_PState_subStream = dtb__422; f_PState_backtickShapes = dtb__423; f_PState_sectionShapes = dtb__424; f_PState_interpMultis = dtb__425; f_PState_templateHoles = dtb__426; f_PState_layoutStackOf = dtb__427; f_PState_eventMode = dtb__428 } -> dtb__425
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vunac/Frontend/Parser/State.vuna"
let v_templateHoles = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__429; f_PState_sourceOf = dtb__430; f_PState_toksOf = dtb__431; f_PState_lastPos = dtb__432; f_PState_toksLeft = dtb__433; f_PState_pmodeOf = dtb__434; f_PState_tokIndex = dtb__435; f_PState_pendEvents = dtb__436; f_PState_nextNodeId = dtb__437; f_PState_openNodeId = dtb__438; f_PState_subStream = dtb__439; f_PState_backtickShapes = dtb__440; f_PState_sectionShapes = dtb__441; f_PState_interpMultis = dtb__442; f_PState_templateHoles = dtb__443; f_PState_layoutStackOf = dtb__444; f_PState_eventMode = dtb__445 } -> dtb__443
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vunac/Frontend/Parser/State.vuna"
let v_layoutStackOf = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__446; f_PState_sourceOf = dtb__447; f_PState_toksOf = dtb__448; f_PState_lastPos = dtb__449; f_PState_toksLeft = dtb__450; f_PState_pmodeOf = dtb__451; f_PState_tokIndex = dtb__452; f_PState_pendEvents = dtb__453; f_PState_nextNodeId = dtb__454; f_PState_openNodeId = dtb__455; f_PState_subStream = dtb__456; f_PState_backtickShapes = dtb__457; f_PState_sectionShapes = dtb__458; f_PState_interpMultis = dtb__459; f_PState_templateHoles = dtb__460; f_PState_layoutStackOf = dtb__461; f_PState_eventMode = dtb__462 } -> dtb__461
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vunac/Frontend/Parser/State.vuna"
let v_eventMode = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__463; f_PState_sourceOf = dtb__464; f_PState_toksOf = dtb__465; f_PState_lastPos = dtb__466; f_PState_toksLeft = dtb__467; f_PState_pmodeOf = dtb__468; f_PState_tokIndex = dtb__469; f_PState_pendEvents = dtb__470; f_PState_nextNodeId = dtb__471; f_PState_openNodeId = dtb__472; f_PState_subStream = dtb__473; f_PState_backtickShapes = dtb__474; f_PState_sectionShapes = dtb__475; f_PState_interpMultis = dtb__476; f_PState_templateHoles = dtb__477; f_PState_layoutStackOf = dtb__478; f_PState_eventMode = dtb__479 } -> dtb__479
  | _ -> failwith "DT: impossible branch"
))
