open Vuna_runtime
type t_ParseMode = C_ParseMode_PmStrict | C_ParseMode_PmTool
and t_EventMode = C_EventMode_EvNone | C_EventMode_EvLayout | C_EventMode_EvFull
and t_Layout = C_Layout_LayoutBlock of (int) | C_Layout_LayoutOff
and t_PState = { f_PState_fileOf : string; f_PState_sourceOf : string; f_PState_toksOf : Frontend_dLexer.t_PTok B_dData_dList.t_List; f_PState_lastPos : Base_dSource.t_Pos; f_PState_toksLeft : int; f_PState_pmodeOf : t_ParseMode; f_PState_tokIndex : int; f_PState_pendEvents : Frontend_dCst.t_NodeEvent B_dData_dList.t_List; f_PState_nextNodeId : int; f_PState_openNodeId : int; f_PState_subStream : bool; f_PState_backtickShapes : (int, bool) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_PState_sectionShapes : (int, Frontend_dCst.t_SectionShape) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_PState_interpMultis : (int, bool) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_PState_templateHoles : (int, Frontend_dCst.t_CstNode B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_PState_layoutStackOf : t_Layout B_dData_dList.t_List; f_PState_eventMode : t_EventMode }

# 90 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_mkState = (fun (file : string) (source : string) (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) (mode : t_ParseMode) (events : t_EventMode) -> { f_PState_fileOf = file; f_PState_sourceOf = source; f_PState_toksOf = toks; f_PState_lastPos = { Base_dSource.f_Pos_posLine = 1; Base_dSource.f_Pos_posCol = 0; Base_dSource.f_Pos_posOffset = 0; Base_dSource.f_Pos_posEndOffset = 0 }; f_PState_toksLeft = (B_dData_dList.v_length toks); f_PState_pmodeOf = mode; f_PState_tokIndex = 0; f_PState_pendEvents = B_dData_dList.C_List_Nil; f_PState_nextNodeId = 1; f_PState_openNodeId = 0; f_PState_subStream = false; f_PState_backtickShapes = B_dData_dList.C_List_Nil; f_PState_sectionShapes = B_dData_dList.C_List_Nil; f_PState_interpMultis = B_dData_dList.C_List_Nil; f_PState_templateHoles = B_dData_dList.C_List_Nil; f_PState_layoutStackOf = (B_dData_dList.C_List__x58__x58_ (C_Layout_LayoutOff, B_dData_dList.C_List_Nil)); f_PState_eventMode = events })

# 114 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_mkStateAt = (fun (file : string) (source : string) (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) (last : Base_dSource.t_Pos) (count : int) (mode : t_ParseMode) (events : t_EventMode) -> { f_PState_fileOf = file; f_PState_sourceOf = source; f_PState_toksOf = toks; f_PState_lastPos = last; f_PState_toksLeft = count; f_PState_pmodeOf = mode; f_PState_tokIndex = 0; f_PState_pendEvents = B_dData_dList.C_List_Nil; f_PState_nextNodeId = (0 - (2 + (Base_dSource.v_posOffset last))); f_PState_openNodeId = 0; f_PState_subStream = true; f_PState_backtickShapes = B_dData_dList.C_List_Nil; f_PState_sectionShapes = B_dData_dList.C_List_Nil; f_PState_interpMultis = B_dData_dList.C_List_Nil; f_PState_templateHoles = B_dData_dList.C_List_Nil; f_PState_layoutStackOf = (B_dData_dList.C_List__x58__x58_ (C_Layout_LayoutOff, B_dData_dList.C_List_Nil)); f_PState_eventMode = events })

# 137 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_eventsOf = (fun (st : t_PState) -> (B_dData_dList.v_reverse (st).f_PState_pendEvents))

# 167 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_openNodeState = (fun (st : t_PState) (kind : Frontend_dCst.t_CstKind) (nid : int) (next : int) -> (match (st).f_PState_eventMode with
  | C_EventMode_EvNone -> { st with f_PState_nextNodeId = next; f_PState_openNodeId = nid }
  | _ -> { st with f_PState_pendEvents = (B_dData_dList.C_List__x58__x58_ ((Frontend_dCst.C_NodeEvent_EvOpen (kind, (st).f_PState_tokIndex, nid)), (st).f_PState_pendEvents)); f_PState_nextNodeId = next; f_PState_openNodeId = nid }
))

# 188 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_addBacktickShape = (fun (nid : int) (st : t_PState) -> { st with f_PState_backtickShapes = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = nid; B_dData_dTuple.f_Tuple2_t2_u1 = true }, (st).f_PState_backtickShapes)) })

# 192 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_addSectionShape = (fun (off : int) (shape : Frontend_dCst.t_SectionShape) (st : t_PState) -> { st with f_PState_sectionShapes = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = off; B_dData_dTuple.f_Tuple2_t2_u1 = shape }, (st).f_PState_sectionShapes)) })

# 196 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_addInterpMulti = (fun (off : int) (multi : bool) (st : t_PState) -> { st with f_PState_interpMultis = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = off; B_dData_dTuple.f_Tuple2_t2_u1 = multi }, (st).f_PState_interpMultis)) })

# 200 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_addTemplateHoles = (fun (nid : int) (trees : Frontend_dCst.t_CstNode B_dData_dList.t_List) (st : t_PState) -> { st with f_PState_templateHoles = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = nid; B_dData_dTuple.f_Tuple2_t2_u1 = trees }, (st).f_PState_templateHoles)) })

# 212 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let[@tail_mod_cons] rec v_rekeyInfixGo = (fun (mc0 : int) (mc1 : int) (mc2 : (int, bool) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__0) = mc0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__0) }, dtb__1)) else (B_dData_dList.C_List__x58__x58_ (dtb__0, (((v_rekeyInfixGo mc0) mc1) dtb__1))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 205 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_rekeyInfix = (fun (from : int) (to_ : int) (st : t_PState) -> (if (if (from < 0) then true else (from = to_)) then st else { st with f_PState_backtickShapes = (((v_rekeyInfixGo from) to_) (st).f_PState_backtickShapes) }))

# 218 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_closedAt = (fun (st : t_PState) -> { st with f_PState_pendEvents = (B_dData_dList.C_List__x58__x58_ ((Frontend_dCst.C_NodeEvent_EvClose ((st).f_PState_tokIndex)), (st).f_PState_pendEvents)) })

# 180 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_closeWithSem = (fun (mc0 : int) (mc1 : Frontend_dCst.t_CstSem B_dData_dMaybe.t_Maybe) (mc2 : t_PState) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2) -> (let st1 = { mc2 with f_PState_pendEvents = (B_dData_dList.C_List__x58__x58_ ((Frontend_dCst.C_NodeEvent_EvSem (mc0, dtb__2)), (mc2).f_PState_pendEvents)) } in (v_closedAt st1))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_closedAt mc2)
  | _ -> failwith "DT: impossible branch"
))

# 152 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_withExtent = (fun (kind : Frontend_dCst.t_CstKind) toSem (st : t_PState) k -> (let nid = (st).f_PState_nextNodeId in (let next = (if (st).f_PState_subStream then (nid - 1) else (nid + 1)) in (let opened = ((((v_openNodeState st) kind) nid) next) in ((Base_dCommon.v_step (k opened)) (fun v (st1 : t_PState) -> (match (st).f_PState_eventMode with
  | C_EventMode_EvFull -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = v; B_dData_dTuple.f_Tuple2_t2_u1 = (((v_closeWithSem nid) (toSem v)) st1) }))
  | C_EventMode_EvLayout -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = v; B_dData_dTuple.f_Tuple2_t2_u1 = (v_closedAt st1) }))
  | C_EventMode_EvNone -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = v; B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))
  | _ -> failwith "DT: impossible branch"
)))))))

# 223 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_withLastPos = (fun (p : Base_dSource.t_Pos) (st : t_PState) -> { st with f_PState_lastPos = p })

# 228 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_lastEndCol = (fun (p : Base_dSource.t_Pos) -> ((Base_dSource.v_posCol p) + ((Base_dSource.v_posEndOffset p) - (Base_dSource.v_posOffset p))))

# 277 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_peekTok = (fun (st : t_PState) -> (match (st).f_PState_toksOf with
  | B_dData_dList.C_List__x58__x58_ (dtb__3, dtb__4) -> dtb__3
  | B_dData_dList.C_List_Nil -> { Frontend_dLexer.f_PTok_ptokTok = Frontend_dLexer.C_Tok_TEof; Frontend_dLexer.f_PTok_ptokPos = { Base_dSource.f_Pos_posLine = 1; Base_dSource.f_Pos_posCol = 1; Base_dSource.f_Pos_posOffset = 0; Base_dSource.f_Pos_posEndOffset = 0 } }
  | _ -> failwith "DT: impossible branch"
))

# 283 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_peekPos = (fun (st : t_PState) -> ((v_peekTok st)).Frontend_dLexer.f_PTok_ptokPos)

# 298 "Vuna/Compiler/Frontend/Parser/Support.vuna"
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

# 313 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_isEof = (fun (st : t_PState) -> (let nd_uscrut1 = (v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__9; Frontend_dLexer.f_PTok_ptokPos = dtb__10 } -> (match dtb__9 with
  | Frontend_dLexer.C_Tok_TEof -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 345 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_parserFuelPerToken = 16

# 351 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_parserFuelAuditedChain = 6

# 355 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_parserFuelScale = 8

# 359 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_parserFuelSlack = 1024

# 366 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_stateFuelFor = (fun (tokensLeft : int) -> (((Frontend_dBudget.v_linearFuel (v_parserFuelPerToken * v_parserFuelScale)) tokensLeft) v_parserFuelSlack))

# 362 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_stateFuel = (fun (st : t_PState) -> (v_stateFuelFor (st).f_PState_toksLeft))

# 372 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_fuelCoversTokens = (fun (fuel : int) (tokensLeft : int) -> (fuel >= ((v_parserFuelPerToken * tokensLeft) + 1)))

# 375 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_stateFuelCovers = (fun (st : t_PState) -> ((v_fuelCoversTokens (v_stateFuel st)) (st).f_PState_toksLeft))

# 378 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_atSym = (fun (st : t_PState) (s : string) -> (let nd_uscrut2 = (v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__11; Frontend_dLexer.f_PTok_ptokPos = dtb__12 } -> (match dtb__11 with
  | Frontend_dLexer.C_Tok_TSym (dtb__13) -> (dtb__13 = s)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 385 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let rec v_nthTok = (fun (mc0 : Frontend_dLexer.t_PTok B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__14, dtb__15) -> (if (mc1 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__14)) else ((v_nthTok dtb__15) (mc1 - 1)))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 389 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_peekTokAt = (fun (st : t_PState) (n : int) -> ((v_nthTok (st).f_PState_toksOf) n))

# 407 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_tokTail = (fun (mc0 : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__16, dtb__17) -> dtb__17
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 419 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let rec v_dottedNameRest = (fun (mc0 : string) (mc1 : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__18, dtb__19) -> (match dtb__18 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__20; Frontend_dLexer.f_PTok_ptokPos = dtb__21 } -> (match dtb__20 with
  | Frontend_dLexer.C_Tok_TSym (dtb__22) -> (if (dtb__22 = ".") then (match dtb__19 with
  | B_dData_dList.C_List__x58__x58_ (dtb__23, dtb__24) -> (match dtb__23 with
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

# 413 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_splitDottedName = (fun (mc0 : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__28, dtb__29) -> (match dtb__28 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__30; Frontend_dLexer.f_PTok_ptokPos = dtb__31 } -> (match dtb__30 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__32) -> (B_dData_dMaybe.C_Maybe_Just (((v_dottedNameRest dtb__32) dtb__29)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 425 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_skipDottedName = (fun (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (let nd_uscrut1 = (v_splitDottedName toks) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> toks
  | B_dData_dMaybe.C_Maybe_Just (dtb__33) -> (match dtb__33 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__34; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__35 } -> dtb__35
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 437 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let rec v_binderNamesGo = (fun (fuel : int) (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut3 = toks in (match nd_uscrut3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__36, dtb__37) -> (match dtb__36 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__38; Frontend_dLexer.f_PTok_ptokPos = dtb__39 } -> (match dtb__38 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__40) -> ((((v_binderNameSegs (fuel - 1)) dtb__37) acc) dtb__40)
  | Frontend_dLexer.C_Tok_TSym (dtb__41) -> (if (dtb__41 = ":") then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.v_reverse acc))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))))
# 448 "Vuna/Compiler/Frontend/Parser/Support.vuna"
and v_binderNameSegs = (fun (fuel : int) (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) (acc : string B_dData_dList.t_List) (name : string) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut4 = toks in (match nd_uscrut4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__42, dtb__43) -> (match dtb__42 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__44; Frontend_dLexer.f_PTok_ptokPos = dtb__45 } -> (match dtb__44 with
  | Frontend_dLexer.C_Tok_TSym (dtb__46) -> (if (dtb__46 = ".") then (match dtb__43 with
  | B_dData_dList.C_List__x58__x58_ (dtb__47, dtb__48) -> (match dtb__47 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__49; Frontend_dLexer.f_PTok_ptokPos = dtb__50 } -> (match dtb__49 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__51) -> ((((v_binderNameSegs (fuel - 1)) dtb__48) acc) (String.concat "" [name; "."; dtb__51]))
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

# 433 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_binderNamesFrom = (fun (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (((v_binderNamesGo ((2 * (B_dData_dList.v_length toks)) + 1)) toks) B_dData_dList.C_List_Nil))

# 457 "Vuna/Compiler/Frontend/Parser/Support.vuna"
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

# 395 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_binderHead = (fun (st : t_PState) -> (let nd_uscrut1 = (v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__57; Frontend_dLexer.f_PTok_ptokPos = dtb__58 } -> (match dtb__57 with
  | Frontend_dLexer.C_Tok_TInt (dtb__59) -> (if (dtb__59 = 0) then ((v_quantifiedHead st) Frontend_dAst.C_Qty_Q0) else (if (dtb__59 = 1) then ((v_quantifiedHead st) Frontend_dAst.C_Qty_Q1) else B_dData_dMaybe.C_Maybe_Nothing))
  | Frontend_dLexer.C_Tok_TIdent (dtb__60) -> (match (v_binderNamesFrom (st).f_PState_toksOf) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__61) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__61 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)))

# 467 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_dottedNameFollowedBy = (fun (st : t_PState) (s : string) -> (let nd_uscrut2 = (v_skipDottedName (st).f_PState_toksOf) in (match nd_uscrut2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__62, dtb__63) -> (match dtb__62 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__64; Frontend_dLexer.f_PTok_ptokPos = dtb__65 } -> (match dtb__64 with
  | Frontend_dLexer.C_Tok_TSym (dtb__66) -> (dtb__66 = s)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)))

# 486 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_arrowAt = (fun (mc0 : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__67, dtb__68) -> (match dtb__67 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__69; Frontend_dLexer.f_PTok_ptokPos = dtb__70 } -> (match dtb__69 with
  | Frontend_dLexer.C_Tok_TSym (dtb__71) -> (if (dtb__71 = "->") then true else false)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
))

# 479 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let rec v_piArrowAheadGo = (fun (mc0 : int) (mc1 : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__72, dtb__73) -> (match dtb__72 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__74; Frontend_dLexer.f_PTok_ptokPos = dtb__75 } -> (match dtb__74 with
  | Frontend_dLexer.C_Tok_TSym (dtb__76) -> (if (dtb__76 = "(") then ((v_piArrowAheadGo (mc0 + 1)) dtb__73) else (if (dtb__76 = ")") then (if (mc0 = 1) then (v_arrowAt dtb__73) else ((v_piArrowAheadGo (mc0 - 1)) dtb__73)) else ((v_piArrowAheadGo mc0) dtb__73)))
  | _ -> ((v_piArrowAheadGo mc0) dtb__73)
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 476 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_piArrowAhead = (fun (st : t_PState) -> ((v_piArrowAheadGo 1) (st).f_PState_toksOf))

# 490 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_atKw = (fun (st : t_PState) (k : string) -> (let nd_uscrut2 = (v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__77; Frontend_dLexer.f_PTok_ptokPos = dtb__78 } -> (match dtb__77 with
  | Frontend_dLexer.C_Tok_TKw (dtb__79) -> (dtb__79 = k)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 497 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_layoutHead = (fun (mc0 : t_Layout B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__80, dtb__81) -> dtb__80
  | B_dData_dList.C_List_Nil -> C_Layout_LayoutOff
  | _ -> failwith "DT: impossible branch"
))

# 503 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_layoutContinuesAt = (fun (st : t_PState) (col : int) -> (match (v_layoutHead (st).f_PState_layoutStackOf) with
  | C_Layout_LayoutOff -> true
  | C_Layout_LayoutBlock (dtb__82) -> (col > dtb__82)
  | _ -> failwith "DT: impossible branch"
))

# 511 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_layoutAtOrBelow = (fun (st : t_PState) (col : int) -> (match (v_layoutHead (st).f_PState_layoutStackOf) with
  | C_Layout_LayoutOff -> false
  | C_Layout_LayoutBlock (dtb__83) -> (col <= dtb__83)
  | _ -> failwith "DT: impossible branch"
))

# 519 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_withLayout = (fun (frame : t_Layout) (st : t_PState) k -> ((Base_dCommon.v_step (k { st with f_PState_layoutStackOf = (B_dData_dList.C_List__x58__x58_ (frame, (st).f_PState_layoutStackOf)) })) (fun v (st1 : t_PState) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = v; B_dData_dTuple.f_Tuple2_t2_u1 = { st1 with f_PState_layoutStackOf = (st).f_PState_layoutStackOf } })))))

# 571 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_closeDepth = (fun (d : int) -> (if (d > 0) then (d - 1) else 0))

# 562 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_tokBracketStep = (fun (mc0 : Frontend_dLexer.t_Tok) (mc1 : int) -> (match mc0 with
  | Frontend_dLexer.C_Tok_TSym (dtb__84) -> (if (dtb__84 = "(") then (B_dData_dMaybe.C_Maybe_Just ((mc1 + 1))) else (if (dtb__84 = "[") then (B_dData_dMaybe.C_Maybe_Just ((mc1 + 1))) else (if (dtb__84 = "{") then (B_dData_dMaybe.C_Maybe_Just ((mc1 + 1))) else (if (dtb__84 = ")") then (B_dData_dMaybe.C_Maybe_Just ((v_closeDepth mc1))) else (if (dtb__84 = "]") then (B_dData_dMaybe.C_Maybe_Just ((v_closeDepth mc1))) else (if (dtb__84 = "}") then (B_dData_dMaybe.C_Maybe_Just ((v_closeDepth mc1))) else B_dData_dMaybe.C_Maybe_Nothing))))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 544 "Vuna/Compiler/Frontend/Parser/Support.vuna"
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

# 541 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_scanDoStmtLevel = (fun (st : t_PState) (stmtCol : int) (decide : (Frontend_dLexer.t_PTok) -> bool B_dData_dMaybe.t_Maybe) -> (((((v_stmtScanGo decide) stmtCol) 0) (Base_dSource.v_posLine (v_peekPos st))) (st).f_PState_toksOf))

# 612 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_upperFirst = (fun (s : string) -> (match (B_dData_dList.dtp_unpack s) with
  | B_dData_dList.C_List__x58__x58_ (dtb__91, dtb__92) -> (if (dtb__91 >= 65) then (dtb__91 <= 90) else false)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 620 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_underscoreCtorName = (fun (s : string) -> (match (B_dData_dList.dtp_unpack s) with
  | B_dData_dList.C_List__x58__x58_ (dtb__93, dtb__94) -> (if (dtb__93 = 95) then (match dtb__94 with
  | B_dData_dList.C_List__x58__x58_ (dtb__95, dtb__96) -> (if (dtb__95 >= 65) then (dtb__95 <= 90) else false)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
) else false)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 632 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_ctorPatternStart = (fun (name : string) -> (if (v_upperFirst name) then true else (v_underscoreCtorName name)))

# 638 "Vuna/Compiler/Frontend/Parser/Support.vuna"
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

# 682 "Vuna/Compiler/Frontend/Parser/Support.vuna"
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

# 695 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_isSyntaxSym = (fun (op : string) -> (if (op = "=") then true else (if (op = ":") then true else (if (op = ",") then true else (if (op = ";") then true else (if (op = "|") then true else (if (op = "=>") then true else (if (op = "<-") then true else (if (op = "\\") then true else (if (op = ".") then true else (if (op = "..") then true else (if (op = "@") then true else (if (op = "(") then true else (if (op = ")") then true else (if (op = "[") then true else (if (op = "]") then true else (if (op = "{") then true else (if (op = "}") then true else false))))))))))))))))))

# 722 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_isReservedValueName = (fun (name : string) -> (if (if (v_isSyntaxSym name) then true else (name = "->")) then true else (name = "`")))

# 727 "Vuna/Compiler/Frontend/Parser/Support.vuna"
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

# 750 "Vuna/Compiler/Frontend/Parser/Support.vuna"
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

# 757 "Vuna/Compiler/Frontend/Parser/Support.vuna"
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

# 791 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_closesAtDepthOne = (fun (tok : Frontend_dLexer.t_Tok) -> (match ((v_tokBracketStep tok) 1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__133) -> (dtb__133 = 0)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 780 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_followsExpression = (fun (mc0 : Frontend_dLexer.t_PTok) -> (match mc0 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__134; Frontend_dLexer.f_PTok_ptokPos = dtb__135 } -> (match dtb__134 with
  | Frontend_dLexer.C_Tok_TKw (dtb__136) -> (if (dtb__136 = "then") then true else (if (dtb__136 = "else") then true else (if (dtb__136 = "in") then true else (if (dtb__136 = "of") then true else (if (dtb__136 = "where") then true else (v_closesAtDepthOne dtb__134))))))
  | Frontend_dLexer.C_Tok_TSym (dtb__137) -> (if (dtb__137 = ",") then true else (if (dtb__137 = ";") then true else (v_closesAtDepthOne dtb__134)))
  | _ -> (v_closesAtDepthOne dtb__134)
)
  | _ -> failwith "DT: impossible branch"
))

# 771 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_badCaseIndent = (fun (st : t_PState) (altCol : int) -> (if (v_isEof st) then false else (match (v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__138; Base_dSource.f_Pos_posCol = dtb__139; Base_dSource.f_Pos_posOffset = dtb__140; Base_dSource.f_Pos_posEndOffset = dtb__141 } -> (if (dtb__139 > altCol) then (B_dData_dBool.v_not (v_followsExpression (v_peekTok st))) else false)
  | _ -> failwith "DT: impossible branch"
)))

# 46 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_fileOf = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__142; f_PState_sourceOf = dtb__143; f_PState_toksOf = dtb__144; f_PState_lastPos = dtb__145; f_PState_toksLeft = dtb__146; f_PState_pmodeOf = dtb__147; f_PState_tokIndex = dtb__148; f_PState_pendEvents = dtb__149; f_PState_nextNodeId = dtb__150; f_PState_openNodeId = dtb__151; f_PState_subStream = dtb__152; f_PState_backtickShapes = dtb__153; f_PState_sectionShapes = dtb__154; f_PState_interpMultis = dtb__155; f_PState_templateHoles = dtb__156; f_PState_layoutStackOf = dtb__157; f_PState_eventMode = dtb__158 } -> dtb__142
  | _ -> failwith "DT: impossible branch"
))

# 263 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_tokenSpan = (fun (st : t_PState) -> (let p = (v_peekPos st) in (let len = ((Base_dSource.v_posEndOffset p) - (Base_dSource.v_posOffset p)) in { Base_dSource.f_Span_spanFile = (v_fileOf st); Base_dSource.f_Span_spanStartLine = (Base_dSource.v_posLine p); Base_dSource.f_Span_spanStartCol = (Base_dSource.v_posCol p); Base_dSource.f_Span_spanEndLine = (Base_dSource.v_posLine p); Base_dSource.f_Span_spanEndCol = ((Base_dSource.v_posCol p) + len); Base_dSource.f_Span_spanStartOffset = (Base_dSource.v_posOffset p); Base_dSource.f_Span_spanEndOffset = (Base_dSource.v_posEndOffset p) })))

# 668 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_holeAtomAt = (fun (st : t_PState) -> (let nd_uscrut1 = (v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__159; Frontend_dLexer.f_PTok_ptokPos = dtb__160 } -> (match dtb__159 with
  | Frontend_dLexer.C_Tok_TSym (dtb__161) -> (if (dtb__161 = "?") then (let nd_uscrut5 = ((v_peekTokAt st) 1) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__162) -> (match dtb__162 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__163; Frontend_dLexer.f_PTok_ptokPos = dtb__164 } -> (match dtb__163 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__165) -> (if (if ((Base_dSource.v_posLine dtb__164) = (Base_dSource.v_posLine dtb__160)) then ((Base_dSource.v_posCol dtb__164) = ((Base_dSource.v_posCol dtb__160) + 1)) else false) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ("?" ^ dtb__165); B_dData_dTuple.f_Tuple2_t2_u1 = { Base_dSource.f_Span_spanFile = (v_fileOf st); Base_dSource.f_Span_spanStartLine = (Base_dSource.v_posLine dtb__160); Base_dSource.f_Span_spanStartCol = (Base_dSource.v_posCol dtb__160); Base_dSource.f_Span_spanEndLine = (Base_dSource.v_posLine dtb__164); Base_dSource.f_Span_spanEndCol = ((Base_dSource.v_posCol dtb__164) + (String.length dtb__165)); Base_dSource.f_Span_spanStartOffset = (Base_dSource.v_posOffset dtb__160); Base_dSource.f_Span_spanEndOffset = ((Base_dSource.v_posOffset dtb__164) + (String.length dtb__165)) } })) else B_dData_dMaybe.C_Maybe_Nothing)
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

# 647 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_startsAtom = (fun (st : t_PState) -> (let nd_uscrut1 = (v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__166; Frontend_dLexer.f_PTok_ptokPos = dtb__167 } -> (match dtb__166 with
  | Frontend_dLexer.C_Tok_TSym (dtb__168) -> (if (dtb__168 = "(") then true else (if (dtb__168 = "[") then true else (if (dtb__168 = "{") then (v_recordUpdateAhead st) else (if (dtb__168 = "?") then (match (v_holeAtomAt st) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__169) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
) else false))))
  | Frontend_dLexer.C_Tok_TKw (dtb__170) -> (if (dtb__170 = "Type") then true else false)
  | Frontend_dLexer.C_Tok_TTmpl (dtb__171, dtb__172, dtb__173) -> true
  | Frontend_dLexer.C_Tok_TStr (dtb__174) -> true
  | Frontend_dLexer.C_Tok_TFloat (dtb__175) -> true
  | Frontend_dLexer.C_Tok_TInt (dtb__176) -> true
  | Frontend_dLexer.C_Tok_TIdent (dtb__177) -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)))

# 736 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_sectionOpAt = (fun (st : t_PState) -> (let nd_uscrut1 = ((v_peekTokAt st) 1) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__178) -> (match dtb__178 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__179; Frontend_dLexer.f_PTok_ptokPos = dtb__180 } -> (match dtb__179 with
  | Frontend_dLexer.C_Tok_TSym (dtb__181) -> (if (v_isReservedValueName dtb__181) then B_dData_dMaybe.C_Maybe_Nothing else (if (dtb__181 = "?") then (match (v_holeAtomAt (v_advance st)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__182) -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (dtb__181))
  | _ -> failwith "DT: impossible branch"
) else (if (if (dtb__181 = "-") then ((v_minusLiteralAt dtb__180) st) else false) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (dtb__181)))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 48 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_sourceOf = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__183; f_PState_sourceOf = dtb__184; f_PState_toksOf = dtb__185; f_PState_lastPos = dtb__186; f_PState_toksLeft = dtb__187; f_PState_pmodeOf = dtb__188; f_PState_tokIndex = dtb__189; f_PState_pendEvents = dtb__190; f_PState_nextNodeId = dtb__191; f_PState_openNodeId = dtb__192; f_PState_subStream = dtb__193; f_PState_backtickShapes = dtb__194; f_PState_sectionShapes = dtb__195; f_PState_interpMultis = dtb__196; f_PState_templateHoles = dtb__197; f_PState_layoutStackOf = dtb__198; f_PState_eventMode = dtb__199 } -> dtb__184
  | _ -> failwith "DT: impossible branch"
))

# 49 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_toksOf = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__200; f_PState_sourceOf = dtb__201; f_PState_toksOf = dtb__202; f_PState_lastPos = dtb__203; f_PState_toksLeft = dtb__204; f_PState_pmodeOf = dtb__205; f_PState_tokIndex = dtb__206; f_PState_pendEvents = dtb__207; f_PState_nextNodeId = dtb__208; f_PState_openNodeId = dtb__209; f_PState_subStream = dtb__210; f_PState_backtickShapes = dtb__211; f_PState_sectionShapes = dtb__212; f_PState_interpMultis = dtb__213; f_PState_templateHoles = dtb__214; f_PState_layoutStackOf = dtb__215; f_PState_eventMode = dtb__216 } -> dtb__202
  | _ -> failwith "DT: impossible branch"
))

# 50 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_lastPos = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__217; f_PState_sourceOf = dtb__218; f_PState_toksOf = dtb__219; f_PState_lastPos = dtb__220; f_PState_toksLeft = dtb__221; f_PState_pmodeOf = dtb__222; f_PState_tokIndex = dtb__223; f_PState_pendEvents = dtb__224; f_PState_nextNodeId = dtb__225; f_PState_openNodeId = dtb__226; f_PState_subStream = dtb__227; f_PState_backtickShapes = dtb__228; f_PState_sectionShapes = dtb__229; f_PState_interpMultis = dtb__230; f_PState_templateHoles = dtb__231; f_PState_layoutStackOf = dtb__232; f_PState_eventMode = dtb__233 } -> dtb__220
  | _ -> failwith "DT: impossible branch"
))

# 234 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_spanOf = (fun (st : t_PState) (st2 : t_PState) -> (let p1 = (v_lastPos st2) in { Base_dSource.f_Span_spanFile = (v_fileOf st); Base_dSource.f_Span_spanStartLine = (Base_dSource.v_posLine (v_peekPos st)); Base_dSource.f_Span_spanStartCol = (Base_dSource.v_posCol (v_peekPos st)); Base_dSource.f_Span_spanEndLine = (Base_dSource.v_posLine p1); Base_dSource.f_Span_spanEndCol = (v_lastEndCol p1); Base_dSource.f_Span_spanStartOffset = (Base_dSource.v_posOffset (v_peekPos st)); Base_dSource.f_Span_spanEndOffset = (Base_dSource.v_posEndOffset p1) }))

# 248 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_spanFromStart = (fun (file : string) (start : Base_dSource.t_Pos) (st : t_PState) -> (let p1 = (v_lastPos st) in { Base_dSource.f_Span_spanFile = file; Base_dSource.f_Span_spanStartLine = (Base_dSource.v_posLine start); Base_dSource.f_Span_spanStartCol = (Base_dSource.v_posCol start); Base_dSource.f_Span_spanEndLine = (Base_dSource.v_posLine p1); Base_dSource.f_Span_spanEndCol = (v_lastEndCol p1); Base_dSource.f_Span_spanStartOffset = (Base_dSource.v_posOffset start); Base_dSource.f_Span_spanEndOffset = (Base_dSource.v_posEndOffset p1) }))

# 288 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_tokSpan = (fun (st : t_PState) -> (let nd_uscrut1 = (v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__234; Frontend_dLexer.f_PTok_ptokPos = dtb__235 } -> (match dtb__234 with
  | Frontend_dLexer.C_Tok_TEof -> (let p = (v_lastPos st) in { Base_dSource.f_Span_spanFile = (v_fileOf st); Base_dSource.f_Span_spanStartLine = (Base_dSource.v_posLine p); Base_dSource.f_Span_spanStartCol = (Base_dSource.v_posCol p); Base_dSource.f_Span_spanEndLine = (Base_dSource.v_posLine p); Base_dSource.f_Span_spanEndCol = (Base_dSource.v_posCol p); Base_dSource.f_Span_spanStartOffset = (Base_dSource.v_posOffset p); Base_dSource.f_Span_spanEndOffset = (Base_dSource.v_posOffset p) })
  | _ -> { Base_dSource.f_Span_spanFile = (v_fileOf st); Base_dSource.f_Span_spanStartLine = (Base_dSource.v_posLine dtb__235); Base_dSource.f_Span_spanStartCol = (Base_dSource.v_posCol dtb__235); Base_dSource.f_Span_spanEndLine = (Base_dSource.v_posLine dtb__235); Base_dSource.f_Span_spanEndCol = (Base_dSource.v_posCol dtb__235); Base_dSource.f_Span_spanStartOffset = (Base_dSource.v_posOffset dtb__235); Base_dSource.f_Span_spanEndOffset = (Base_dSource.v_posOffset dtb__235) }
)
  | _ -> failwith "DT: impossible branch"
)))

# 526 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_canContinue = (fun (st : t_PState) -> (match (v_layoutHead (st).f_PState_layoutStackOf) with
  | C_Layout_LayoutOff -> true
  | C_Layout_LayoutBlock (dtb__236) -> (match (v_peekPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__237; Base_dSource.f_Pos_posCol = dtb__238; Base_dSource.f_Pos_posOffset = dtb__239; Base_dSource.f_Pos_posEndOffset = dtb__240 } -> (match (v_lastPos st) with
  | { Base_dSource.f_Pos_posLine = dtb__241; Base_dSource.f_Pos_posCol = dtb__242; Base_dSource.f_Pos_posOffset = dtb__243; Base_dSource.f_Pos_posEndOffset = dtb__244 } -> (if (dtb__237 = dtb__241) then true else (dtb__238 > dtb__236))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 576 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_expectSym = (fun (st : t_PState) (s : string) -> (let nd_uscrut2 = (v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__245; Frontend_dLexer.f_PTok_ptokPos = dtb__246 } -> (match dtb__245 with
  | Frontend_dLexer.C_Tok_TSym (dtb__247) -> (if (dtb__247 = s) then (Base_dDiag.C_Check_OkC ((v_advance st))) else (((Base_dDiagnostics_dFrontend.v_psErr1At (v_tokSpan st)) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken (s))) s))
  | _ -> (((Base_dDiagnostics_dFrontend.v_psErr1At (v_tokSpan st)) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken (s))) s)
)
  | _ -> failwith "DT: impossible branch"
)))

# 583 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_expectKw = (fun (st : t_PState) (k : string) -> (let nd_uscrut2 = (v_peekTok st) in (match nd_uscrut2 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__248; Frontend_dLexer.f_PTok_ptokPos = dtb__249 } -> (match dtb__248 with
  | Frontend_dLexer.C_Tok_TKw (dtb__250) -> (if (dtb__250 = k) then (Base_dDiag.C_Check_OkC ((v_advance st))) else (((Base_dDiagnostics_dFrontend.v_psErr1At (v_tokSpan st)) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken (k))) k))
  | _ -> (((Base_dDiagnostics_dFrontend.v_psErr1At (v_tokSpan st)) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken (k))) k)
)
  | _ -> failwith "DT: impossible branch"
)))

# 589 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_expectIdent = (fun (st : t_PState) -> (let nd_uscrut1 = (v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__251; Frontend_dLexer.f_PTok_ptokPos = dtb__252 } -> (match dtb__251 with
  | Frontend_dLexer.C_Tok_TIdent (dtb__253) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__253; B_dData_dTuple.f_Tuple2_t2_u1 = (v_advance st) }))
  | _ -> ((Base_dDiagnostics_dFrontend.v_psErr0At (v_tokSpan st)) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedIdentifier)
)
  | _ -> failwith "DT: impossible branch"
)))

# 597 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_expectValueName = (fun (st : t_PState) -> (let nd_uscrut1 = (v_peekTok st) in (match nd_uscrut1 with
  | { Frontend_dLexer.f_PTok_ptokTok = dtb__254; Frontend_dLexer.f_PTok_ptokPos = dtb__255 } -> (match dtb__254 with
  | Frontend_dLexer.C_Tok_TSym (dtb__256) -> (if (v_isReservedValueName dtb__256) then (((Base_dDiagnostics_dFrontend.v_psErr1At (v_tokSpan st)) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value name"))) "value name") else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__256; B_dData_dTuple.f_Tuple2_t2_u1 = (v_advance st) })))
  | Frontend_dLexer.C_Tok_TIdent (dtb__257) -> (if (v_isReservedValueName dtb__257) then (((Base_dDiagnostics_dFrontend.v_psErr1At (v_tokSpan st)) (Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedToken ("value name"))) "value name") else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__257; B_dData_dTuple.f_Tuple2_t2_u1 = (v_advance st) })))
  | _ -> ((Base_dDiagnostics_dFrontend.v_psErr0At (v_tokSpan st)) Base_dDiagnostics_dFrontend.C_PsDiag_ExpectedIdentifier)
)
  | _ -> failwith "DT: impossible branch"
)))

# 51 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_toksLeft = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__258; f_PState_sourceOf = dtb__259; f_PState_toksOf = dtb__260; f_PState_lastPos = dtb__261; f_PState_toksLeft = dtb__262; f_PState_pmodeOf = dtb__263; f_PState_tokIndex = dtb__264; f_PState_pendEvents = dtb__265; f_PState_nextNodeId = dtb__266; f_PState_openNodeId = dtb__267; f_PState_subStream = dtb__268; f_PState_backtickShapes = dtb__269; f_PState_sectionShapes = dtb__270; f_PState_interpMultis = dtb__271; f_PState_templateHoles = dtb__272; f_PState_layoutStackOf = dtb__273; f_PState_eventMode = dtb__274 } -> dtb__262
  | _ -> failwith "DT: impossible branch"
))

# 52 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_pmodeOf = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__275; f_PState_sourceOf = dtb__276; f_PState_toksOf = dtb__277; f_PState_lastPos = dtb__278; f_PState_toksLeft = dtb__279; f_PState_pmodeOf = dtb__280; f_PState_tokIndex = dtb__281; f_PState_pendEvents = dtb__282; f_PState_nextNodeId = dtb__283; f_PState_openNodeId = dtb__284; f_PState_subStream = dtb__285; f_PState_backtickShapes = dtb__286; f_PState_sectionShapes = dtb__287; f_PState_interpMultis = dtb__288; f_PState_templateHoles = dtb__289; f_PState_layoutStackOf = dtb__290; f_PState_eventMode = dtb__291 } -> dtb__280
  | _ -> failwith "DT: impossible branch"
))

# 53 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_tokIndex = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__292; f_PState_sourceOf = dtb__293; f_PState_toksOf = dtb__294; f_PState_lastPos = dtb__295; f_PState_toksLeft = dtb__296; f_PState_pmodeOf = dtb__297; f_PState_tokIndex = dtb__298; f_PState_pendEvents = dtb__299; f_PState_nextNodeId = dtb__300; f_PState_openNodeId = dtb__301; f_PState_subStream = dtb__302; f_PState_backtickShapes = dtb__303; f_PState_sectionShapes = dtb__304; f_PState_interpMultis = dtb__305; f_PState_templateHoles = dtb__306; f_PState_layoutStackOf = dtb__307; f_PState_eventMode = dtb__308 } -> dtb__298
  | _ -> failwith "DT: impossible branch"
))

# 54 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_pendEvents = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__309; f_PState_sourceOf = dtb__310; f_PState_toksOf = dtb__311; f_PState_lastPos = dtb__312; f_PState_toksLeft = dtb__313; f_PState_pmodeOf = dtb__314; f_PState_tokIndex = dtb__315; f_PState_pendEvents = dtb__316; f_PState_nextNodeId = dtb__317; f_PState_openNodeId = dtb__318; f_PState_subStream = dtb__319; f_PState_backtickShapes = dtb__320; f_PState_sectionShapes = dtb__321; f_PState_interpMultis = dtb__322; f_PState_templateHoles = dtb__323; f_PState_layoutStackOf = dtb__324; f_PState_eventMode = dtb__325 } -> dtb__316
  | _ -> failwith "DT: impossible branch"
))

# 57 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_nextNodeId = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__326; f_PState_sourceOf = dtb__327; f_PState_toksOf = dtb__328; f_PState_lastPos = dtb__329; f_PState_toksLeft = dtb__330; f_PState_pmodeOf = dtb__331; f_PState_tokIndex = dtb__332; f_PState_pendEvents = dtb__333; f_PState_nextNodeId = dtb__334; f_PState_openNodeId = dtb__335; f_PState_subStream = dtb__336; f_PState_backtickShapes = dtb__337; f_PState_sectionShapes = dtb__338; f_PState_interpMultis = dtb__339; f_PState_templateHoles = dtb__340; f_PState_layoutStackOf = dtb__341; f_PState_eventMode = dtb__342 } -> dtb__334
  | _ -> failwith "DT: impossible branch"
))

# 60 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_openNodeId = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__343; f_PState_sourceOf = dtb__344; f_PState_toksOf = dtb__345; f_PState_lastPos = dtb__346; f_PState_toksLeft = dtb__347; f_PState_pmodeOf = dtb__348; f_PState_tokIndex = dtb__349; f_PState_pendEvents = dtb__350; f_PState_nextNodeId = dtb__351; f_PState_openNodeId = dtb__352; f_PState_subStream = dtb__353; f_PState_backtickShapes = dtb__354; f_PState_sectionShapes = dtb__355; f_PState_interpMultis = dtb__356; f_PState_templateHoles = dtb__357; f_PState_layoutStackOf = dtb__358; f_PState_eventMode = dtb__359 } -> dtb__352
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_subStream = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__360; f_PState_sourceOf = dtb__361; f_PState_toksOf = dtb__362; f_PState_lastPos = dtb__363; f_PState_toksLeft = dtb__364; f_PState_pmodeOf = dtb__365; f_PState_tokIndex = dtb__366; f_PState_pendEvents = dtb__367; f_PState_nextNodeId = dtb__368; f_PState_openNodeId = dtb__369; f_PState_subStream = dtb__370; f_PState_backtickShapes = dtb__371; f_PState_sectionShapes = dtb__372; f_PState_interpMultis = dtb__373; f_PState_templateHoles = dtb__374; f_PState_layoutStackOf = dtb__375; f_PState_eventMode = dtb__376 } -> dtb__370
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_backtickShapes = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__377; f_PState_sourceOf = dtb__378; f_PState_toksOf = dtb__379; f_PState_lastPos = dtb__380; f_PState_toksLeft = dtb__381; f_PState_pmodeOf = dtb__382; f_PState_tokIndex = dtb__383; f_PState_pendEvents = dtb__384; f_PState_nextNodeId = dtb__385; f_PState_openNodeId = dtb__386; f_PState_subStream = dtb__387; f_PState_backtickShapes = dtb__388; f_PState_sectionShapes = dtb__389; f_PState_interpMultis = dtb__390; f_PState_templateHoles = dtb__391; f_PState_layoutStackOf = dtb__392; f_PState_eventMode = dtb__393 } -> dtb__388
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_sectionShapes = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__394; f_PState_sourceOf = dtb__395; f_PState_toksOf = dtb__396; f_PState_lastPos = dtb__397; f_PState_toksLeft = dtb__398; f_PState_pmodeOf = dtb__399; f_PState_tokIndex = dtb__400; f_PState_pendEvents = dtb__401; f_PState_nextNodeId = dtb__402; f_PState_openNodeId = dtb__403; f_PState_subStream = dtb__404; f_PState_backtickShapes = dtb__405; f_PState_sectionShapes = dtb__406; f_PState_interpMultis = dtb__407; f_PState_templateHoles = dtb__408; f_PState_layoutStackOf = dtb__409; f_PState_eventMode = dtb__410 } -> dtb__406
  | _ -> failwith "DT: impossible branch"
))

# 72 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_interpMultis = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__411; f_PState_sourceOf = dtb__412; f_PState_toksOf = dtb__413; f_PState_lastPos = dtb__414; f_PState_toksLeft = dtb__415; f_PState_pmodeOf = dtb__416; f_PState_tokIndex = dtb__417; f_PState_pendEvents = dtb__418; f_PState_nextNodeId = dtb__419; f_PState_openNodeId = dtb__420; f_PState_subStream = dtb__421; f_PState_backtickShapes = dtb__422; f_PState_sectionShapes = dtb__423; f_PState_interpMultis = dtb__424; f_PState_templateHoles = dtb__425; f_PState_layoutStackOf = dtb__426; f_PState_eventMode = dtb__427 } -> dtb__424
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_templateHoles = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__428; f_PState_sourceOf = dtb__429; f_PState_toksOf = dtb__430; f_PState_lastPos = dtb__431; f_PState_toksLeft = dtb__432; f_PState_pmodeOf = dtb__433; f_PState_tokIndex = dtb__434; f_PState_pendEvents = dtb__435; f_PState_nextNodeId = dtb__436; f_PState_openNodeId = dtb__437; f_PState_subStream = dtb__438; f_PState_backtickShapes = dtb__439; f_PState_sectionShapes = dtb__440; f_PState_interpMultis = dtb__441; f_PState_templateHoles = dtb__442; f_PState_layoutStackOf = dtb__443; f_PState_eventMode = dtb__444 } -> dtb__442
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_layoutStackOf = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__445; f_PState_sourceOf = dtb__446; f_PState_toksOf = dtb__447; f_PState_lastPos = dtb__448; f_PState_toksLeft = dtb__449; f_PState_pmodeOf = dtb__450; f_PState_tokIndex = dtb__451; f_PState_pendEvents = dtb__452; f_PState_nextNodeId = dtb__453; f_PState_openNodeId = dtb__454; f_PState_subStream = dtb__455; f_PState_backtickShapes = dtb__456; f_PState_sectionShapes = dtb__457; f_PState_interpMultis = dtb__458; f_PState_templateHoles = dtb__459; f_PState_layoutStackOf = dtb__460; f_PState_eventMode = dtb__461 } -> dtb__460
  | _ -> failwith "DT: impossible branch"
))

# 82 "Vuna/Compiler/Frontend/Parser/Support.vuna"
let v_eventMode = (fun (p : t_PState) -> (match p with
  | { f_PState_fileOf = dtb__462; f_PState_sourceOf = dtb__463; f_PState_toksOf = dtb__464; f_PState_lastPos = dtb__465; f_PState_toksLeft = dtb__466; f_PState_pmodeOf = dtb__467; f_PState_tokIndex = dtb__468; f_PState_pendEvents = dtb__469; f_PState_nextNodeId = dtb__470; f_PState_openNodeId = dtb__471; f_PState_subStream = dtb__472; f_PState_backtickShapes = dtb__473; f_PState_sectionShapes = dtb__474; f_PState_interpMultis = dtb__475; f_PState_templateHoles = dtb__476; f_PState_layoutStackOf = dtb__477; f_PState_eventMode = dtb__478 } -> dtb__478
  | _ -> failwith "DT: impossible branch"
))
