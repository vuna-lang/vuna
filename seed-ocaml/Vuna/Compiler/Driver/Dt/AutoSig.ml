open Vuna_runtime
type t_GenMeta = { f_GenMeta_genMetaId : int; f_GenMeta_genMetaName : string; f_GenMeta_genMetaKind : Core_dTerm.t_Term }

# 43 "Vuna/Compiler/Driver/Dt/AutoSig.vuna"
let[@tail_mod_cons] rec v_buildPi = (fun (mc0 : Core_dTerm.t_Term B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (Core_dTerm.C_Term_TPi ("_", false, Core_dTerm.C_Rig_RigOmega, dtb__0, ((v_buildPi dtb__1) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vuna/Compiler/Driver/Dt/AutoSig.vuna"
let rec v_pickFreshName = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : int B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2, dtb__3) -> (let cand = (if (dtb__2 = 0) then mc0 else (String.concat "" [mc0; "_"; (string_of_int dtb__2)])) in (if ((B_dData_dList.v_memName cand) mc1) then (((v_pickFreshName mc0) mc1) dtb__3) else cand))
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vuna/Compiler/Driver/Dt/AutoSig.vuna"
let v_freshMetaName = (fun (base : string) (taken : string B_dData_dList.t_List) -> (((v_pickFreshName base) taken) (B_dData_dList.C_List__x58__x58_ (0, ((B_dData_dList.v_range 1) 64)))))

# 89 "Vuna/Compiler/Driver/Dt/AutoSig.vuna"
let rec v_substGenMetas = (fun (mc0 : Core_dTerm.t_Term) (mc1 : t_GenMeta B_dData_dList.t_List) (mc2 : int) (mc3 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__4, dtb__5) -> ((((v_substGenMetas ((((Core_dTerm.v_substMetaVar (dtb__4).f_GenMeta_genMetaId) (dtb__4).f_GenMeta_genMetaName) ((mc2 + 1) - mc3)) mc0)) dtb__5) (mc2 + 1)) mc3)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 95 "Vuna/Compiler/Driver/Dt/AutoSig.vuna"
let[@tail_mod_cons] rec v_wrapGenMetas = (fun (mc0 : t_GenMeta B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__6, dtb__7) -> (Core_dTerm.C_Term_TPi ((dtb__6).f_GenMeta_genMetaName, true, Core_dTerm.C_Rig_RigOmega, (dtb__6).f_GenMeta_genMetaKind, ((v_wrapGenMetas dtb__7) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 104 "Vuna/Compiler/Driver/Dt/AutoSig.vuna"
let[@tail_mod_cons] rec v_kindArrows = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__9) -> (Core_dTerm.C_Term_TPi ("_", false, Core_dTerm.C_Rig_RigOmega, (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero)), (v_kindArrows dtb__9)))
  | B_dData_dList.C_List_Nil -> (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero))
  | _ -> failwith "DT: impossible branch"
))

# 100 "Vuna/Compiler/Driver/Dt/AutoSig.vuna"
let v_kindOfArity = (fun (k : int) -> (v_kindArrows ((B_dData_dList.v_range 0) k)))

# 109 "Vuna/Compiler/Driver/Dt/AutoSig.vuna"
let rec v_metaIdsOf = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TIf (dtb__10, dtb__11, dtb__12) -> ((B_dData_dList.v_append (v_metaIdsOf dtb__10)) ((B_dData_dList.v_append (v_metaIdsOf dtb__11)) (v_metaIdsOf dtb__12)))
  | Core_dTerm.C_Term_TCase (dtb__13, dtb__14) -> ((B_dData_dList.v_append (v_metaIdsOf dtb__13)) ((B_dData_dList.v_concatMap v_metaIdsOfAlt) dtb__14))
  | Core_dTerm.C_Term_TCon (dtb__15, dtb__16) -> (v_metaIdsOfArgs dtb__16)
  | Core_dTerm.C_Term_TApp (dtb__17, dtb__18, dtb__19, dtb__20) -> ((B_dData_dList.v_append (v_metaIdsOf dtb__17)) (v_metaIdsOf dtb__18))
  | Core_dTerm.C_Term_TLam (dtb__21, dtb__22, dtb__23, dtb__24, dtb__25) -> (let tys = (let nd_uscrut6 = dtb__23 in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__26) -> (match dtb__26 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__27; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__28; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__29 } -> ((B_dData_dList.v_append (v_metaIdsOfMaybe dtb__28)) (v_metaIdsOfMaybe dtb__29))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)) in ((B_dData_dList.v_append tys) (v_metaIdsOf dtb__25)))
  | Core_dTerm.C_Term_TPi (dtb__30, dtb__31, dtb__32, dtb__33, dtb__34) -> ((B_dData_dList.v_append (v_metaIdsOf dtb__33)) (v_metaIdsOf dtb__34))
  | Core_dTerm.C_Term_TMeta (dtb__35) -> (B_dData_dList.C_List__x58__x58_ (dtb__35, B_dData_dList.C_List_Nil))
  | _ -> B_dData_dList.C_List_Nil
))
# 126 "Vuna/Compiler/Driver/Dt/AutoSig.vuna"
and v_metaIdsOfMaybe = (fun (mc0 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__36) -> (v_metaIdsOf dtb__36)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 131 "Vuna/Compiler/Driver/Dt/AutoSig.vuna"
and v_metaIdsOfArgs = (fun (mc0 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__37, dtb__38) -> (match dtb__37 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__39; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__40 } -> ((B_dData_dList.v_append (v_metaIdsOf dtb__39)) (v_metaIdsOfArgs dtb__38))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 136 "Vuna/Compiler/Driver/Dt/AutoSig.vuna"
and v_metaIdsOfAlt = (fun (mc0 : Core_dTerm.t_CaseAlt) -> (match mc0 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__41; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__42; Core_dTerm.f_CaseAlt_caseAltBody = dtb__43 } -> (v_metaIdsOf dtb__43)
  | _ -> failwith "DT: impossible branch"
))

# 140 "Vuna/Compiler/Driver/Dt/AutoSig.vuna"
let[@tail_mod_cons] rec v_dedupInts = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__44, dtb__45) -> (if ((Elab_dMeta.v_memMetaId dtb__44) dtb__45) then (v_dedupInts dtb__45) else (B_dData_dList.C_List__x58__x58_ (dtb__44, (v_dedupInts dtb__45))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 182 "Vuna/Compiler/Driver/Dt/AutoSig.vuna"
let rec v_headIsMeta = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TMeta (dtb__46) -> (mc0 = dtb__46)
  | Core_dTerm.C_Term_TApp (dtb__47, dtb__48, dtb__49, dtb__50) -> ((v_headIsMeta mc0) dtb__47)
  | _ -> false
))

# 188 "Vuna/Compiler/Driver/Dt/AutoSig.vuna"
let rec v_spineLen = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__51, dtb__52, dtb__53, dtb__54) -> (1 + (v_spineLen dtb__51))
  | _ -> 0
))

# 178 "Vuna/Compiler/Driver/Dt/AutoSig.vuna"
let v_applyArity = (fun (m : int) (t : Core_dTerm.t_Term) -> (if ((v_headIsMeta m) t) then (v_spineLen t) else 0))

# 193 "Vuna/Compiler/Driver/Dt/AutoSig.vuna"
let v_imax = (fun (a : int) (b : int) -> (if (a >= b) then a else b))

# 145 "Vuna/Compiler/Driver/Dt/AutoSig.vuna"
let rec v_maxMetaArity = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TIf (dtb__55, dtb__56, dtb__57) -> ((v_imax ((v_maxMetaArity mc0) dtb__55)) ((v_imax ((v_maxMetaArity mc0) dtb__56)) ((v_maxMetaArity mc0) dtb__57)))
  | Core_dTerm.C_Term_TCase (dtb__58, dtb__59) -> ((v_imax ((v_maxMetaArity mc0) dtb__58)) ((v_maxMetaArityAlts mc0) dtb__59))
  | Core_dTerm.C_Term_TCon (dtb__60, dtb__61) -> ((v_maxMetaArityArgs mc0) dtb__61)
  | Core_dTerm.C_Term_TLam (dtb__62, dtb__63, dtb__64, dtb__65, dtb__66) -> (let tys = (let nd_uscrut7 = dtb__64 in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__67) -> (match dtb__67 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__68; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__69; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__70 } -> ((v_imax ((v_maxMetaArityMaybe mc0) dtb__69)) ((v_maxMetaArityMaybe mc0) dtb__70))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
)) in ((v_imax tys) ((v_maxMetaArity mc0) dtb__66)))
  | Core_dTerm.C_Term_TPi (dtb__71, dtb__72, dtb__73, dtb__74, dtb__75) -> ((v_imax ((v_maxMetaArity mc0) dtb__74)) ((v_maxMetaArity mc0) dtb__75))
  | Core_dTerm.C_Term_TApp (dtb__76, dtb__77, dtb__78, dtb__79) -> ((v_imax ((v_applyArity mc0) (Core_dTerm.C_Term_TApp (dtb__76, dtb__77, dtb__78, dtb__79)))) ((v_imax ((v_maxMetaArity mc0) dtb__76)) ((v_maxMetaArity mc0) dtb__77)))
  | _ -> 0
))
# 163 "Vuna/Compiler/Driver/Dt/AutoSig.vuna"
and v_maxMetaArityMaybe = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__80) -> ((v_maxMetaArity mc0) dtb__80)
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))
# 168 "Vuna/Compiler/Driver/Dt/AutoSig.vuna"
and v_maxMetaArityArgs = (fun (mc0 : int) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__81, dtb__82) -> (match dtb__81 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__83; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__84 } -> ((v_imax ((v_maxMetaArity mc0) dtb__83)) ((v_maxMetaArityArgs mc0) dtb__82))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 173 "Vuna/Compiler/Driver/Dt/AutoSig.vuna"
and v_maxMetaArityAlts = (fun (mc0 : int) (mc1 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__85, dtb__86) -> ((v_imax ((v_maxMetaArity mc0) (Core_dTerm.v_caseAltBody dtb__85))) ((v_maxMetaArityAlts mc0) dtb__86))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vuna/Compiler/Driver/Dt/AutoSig.vuna"
let rec v_buildGenMetas = (fun (mc0 : int B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : int) (mc3 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__87, dtb__88) -> (let name = ((v_freshMetaName ("t" ^ (string_of_int mc2))) mc1) in (let kind = (v_kindOfArity ((v_maxMetaArity dtb__87) mc3)) in (B_dData_dList.C_List__x58__x58_ ({ f_GenMeta_genMetaId = dtb__87; f_GenMeta_genMetaName = name; f_GenMeta_genMetaKind = kind }, ((((v_buildGenMetas dtb__88) (B_dData_dList.C_List__x58__x58_ (name, mc1))) (mc2 + 1)) mc3)))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 197 "Vuna/Compiler/Driver/Dt/AutoSig.vuna"
let rec v_listLen = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__89, dtb__90) -> (1 + (v_listLen dtb__90))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 35 "Vuna/Compiler/Driver/Dt/AutoSig.vuna"
let rec v_findArity = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__91, dtb__92) -> (match dtb__91 with
  | Frontend_dAst.C_Decl_DFun (dtb__93, dtb__94, dtb__95, dtb__96) -> (if (dtb__93 = mc0) then (B_dData_dMaybe.C_Maybe_Just ((v_listLen dtb__94))) else ((v_findArity mc0) dtb__92))
  | _ -> ((v_findArity mc0) dtb__92)
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 26 "Vuna/Compiler/Driver/Dt/AutoSig.vuna"
let rec v_aritiesOf = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__97, dtb__98) -> (match ((v_findArity dtb__97) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_err (String.concat "" ["\232\135\170\229\138\168\231\173\190\229\144\141\239\188\154\230\137\190\228\184\141\229\136\176\229\174\154\228\185\137 "; dtb__97; "\239\188\136\233\156\128\232\166\129 DFun\239\188\137"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__99) -> ((Base_dCommon.v_bind ((v_aritiesOf dtb__98) mc1)) (fun (more : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__97; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__99 }, more))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 48 "Vuna/Compiler/Driver/Dt/AutoSig.vuna"
let v_generalizeSignature = (fun (ty : Core_dTerm.t_Term) (taken : string B_dData_dList.t_List) -> (let metas = (v_dedupInts (v_metaIdsOf ty)) in (if ((B_dData_dList.v_length metas) = 0) then (Base_dDiagnostic.C_Check_OkC ((Core_dTerm.v_showTypeSig ty))) else (if ((B_dData_dList.v_length metas) > 8) then (Base_dDiagnostic.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\231\154\132\231\177\187\229\158\139\229\143\130\230\149\176\232\182\133\232\191\135 8 \228\184\170\239\188\140\232\175\183\229\133\136\229\134\153\231\177\187\229\158\139\231\173\190\229\144\141") else (let entries = ((((v_buildGenMetas metas) taken) 0) ty) in (let total = (v_listLen entries) in (let body = ((((v_substGenMetas ty) entries) 0) total) in (let sigText = (Core_dTerm.v_showTypeSig ((v_wrapGenMetas entries) body)) in (if ((B_dData_dString.v_contains "?") sigText) then (Base_dDiagnostic.v_err "\232\135\170\229\138\168\231\173\190\229\144\141\231\154\132\231\187\147\230\158\156\228\187\141\229\144\171\230\156\170\232\167\163\229\133\131\229\143\152\233\135\143\239\188\140\232\175\183\229\133\136\229\134\153\231\177\187\229\158\139\231\173\190\229\144\141") else (Base_dDiagnostic.C_Check_OkC (sigText)))))))))))

# 20 "Vuna/Compiler/Driver/Dt/AutoSig.vuna"
let v_genMetaId = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__100; f_GenMeta_genMetaName = dtb__101; f_GenMeta_genMetaKind = dtb__102 } -> dtb__100
  | _ -> failwith "DT: impossible branch"
))

# 21 "Vuna/Compiler/Driver/Dt/AutoSig.vuna"
let v_genMetaName = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__103; f_GenMeta_genMetaName = dtb__104; f_GenMeta_genMetaKind = dtb__105 } -> dtb__104
  | _ -> failwith "DT: impossible branch"
))

# 22 "Vuna/Compiler/Driver/Dt/AutoSig.vuna"
let v_genMetaKind = (fun (p : t_GenMeta) -> (match p with
  | { f_GenMeta_genMetaId = dtb__106; f_GenMeta_genMetaName = dtb__107; f_GenMeta_genMetaKind = dtb__108 } -> dtb__108
  | _ -> failwith "DT: impossible branch"
))
