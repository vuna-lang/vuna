open Vuna_runtime
# 32 "Vuna/Compiler/Lowering/Erased.vuna"
let rec v_runtimeIndexGo = (fun (mc0 : int) (mc1 : bool B_dData_dList.t_List) (mc2 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (if (mc2 <= 0) then (if dtb__0 then (B_dData_dMaybe.C_Maybe_Just (mc0)) else B_dData_dMaybe.C_Maybe_Nothing) else (((v_runtimeIndexGo (if dtb__0 then (mc0 + 1) else mc0)) dtb__1) (mc2 - 1)))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 29 "Vuna/Compiler/Lowering/Erased.vuna"
let v_runtimeIndexAt = (fun (ctx : bool B_dData_dList.t_List) (i : int) -> (((v_runtimeIndexGo 0) ctx) i))

# 40 "Vuna/Compiler/Lowering/Erased.vuna"
let rec v_countKept = (fun (mc0 : bool B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2, dtb__3) -> (if dtb__2 then (1 + (v_countKept dtb__3)) else (v_countKept dtb__3))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 44 "Vuna/Compiler/Lowering/Erased.vuna"
let v_binderKept = (fun (b : Core_dTerm.t_Binder) -> (B_dData_dBool.v_not (Core_dTerm.v_rigIsErased (Core_dTerm.v_binderRigOf b))))

# 57 "Vuna/Compiler/Lowering/Erased.vuna"
let rec v_eraseTermIn = (fun (allowErased : bool) (ctx : bool B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (match t with
  | Core_dTerm.C_Term_TVar (dtb__4, dtb__5, dtb__6) -> (match ((v_runtimeIndexAt ctx) dtb__5) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__7) -> (Base_dDiag.C_Check_OkC ((Core_dTerm.C_Term_TVar (dtb__4, dtb__7, dtb__6))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if allowErased then (Base_dDiag.C_Check_OkC ((Core_dTerm.C_Term_TVar (dtb__4, dtb__5, dtb__6)))) else (Base_dDiag.v_icInternal (String.concat "" ["erased core: erased binder "; dtb__4; " used at runtime"])))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Term_TGlobal (dtb__8) -> (Base_dDiag.C_Check_OkC ((Core_dTerm.C_Term_TGlobal (dtb__8))))
  | Core_dTerm.C_Term_TInt (dtb__9) -> (Base_dDiag.C_Check_OkC ((Core_dTerm.C_Term_TInt (dtb__9))))
  | Core_dTerm.C_Term_TNat (dtb__10) -> (Base_dDiag.C_Check_OkC ((Core_dTerm.C_Term_TNat (dtb__10))))
  | Core_dTerm.C_Term_TStr (dtb__11) -> (Base_dDiag.C_Check_OkC ((Core_dTerm.C_Term_TStr (dtb__11))))
  | Core_dTerm.C_Term_TFloat (dtb__12) -> (Base_dDiag.C_Check_OkC ((Core_dTerm.C_Term_TFloat (dtb__12))))
  | Core_dTerm.C_Term_TBool (dtb__13) -> (Base_dDiag.C_Check_OkC ((Core_dTerm.C_Term_TBool (dtb__13))))
  | Core_dTerm.C_Term_TIf (dtb__14, dtb__15, dtb__16) -> ((Base_dCommon.v_bind (((v_eraseTermIn allowErased) ctx) dtb__14)) (fun (c2 : Core_dTerm.t_Term) -> ((Base_dCommon.v_bind (((v_eraseTermIn allowErased) ctx) dtb__15)) (fun (th2 : Core_dTerm.t_Term) -> ((Base_dCommon.v_bind (((v_eraseTermIn allowErased) ctx) dtb__16)) (fun (el2 : Core_dTerm.t_Term) -> (Base_dDiag.C_Check_OkC ((Core_dTerm.C_Term_TIf (c2, th2, el2))))))))))
  | Core_dTerm.C_Term_TLam (dtb__17, dtb__18, dtb__19, dtb__20, dtb__21) -> ((Base_dCommon.v_bind (((v_eraseTermIn allowErased) (B_dData_dList.C_List__x58__x58_ ((B_dData_dBool.v_not (Core_dTerm.v_rigIsErased dtb__18)), ctx))) dtb__21)) (fun (body2 : Core_dTerm.t_Term) -> (Base_dDiag.C_Check_OkC ((Core_dTerm.C_Term_TLam (dtb__17, dtb__18, dtb__19, dtb__20, body2))))))
  | Core_dTerm.C_Term_TApp (dtb__22, dtb__23, dtb__24) -> ((Base_dCommon.v_bind (((v_eraseTermIn allowErased) ctx) dtb__22)) (fun (f2 : Core_dTerm.t_Term) -> (if (Core_dTerm.v_rigIsErased dtb__24) then (Base_dDiag.C_Check_OkC ((Core_dTerm.C_Term_TApp (f2, dtb__23, dtb__24)))) else ((Base_dCommon.v_bind (((v_eraseTermIn allowErased) ctx) dtb__23)) (fun (a2 : Core_dTerm.t_Term) -> (Base_dDiag.C_Check_OkC ((Core_dTerm.C_Term_TApp (f2, a2, dtb__24)))))))))
  | Core_dTerm.C_Term_TCon (dtb__25, dtb__26) -> (((((v_eraseCtorArgs allowErased) ctx) dtb__25) dtb__26) false)
  | Core_dTerm.C_Term_TMk (dtb__27, dtb__28) -> (((((v_eraseCtorArgs allowErased) ctx) dtb__27) dtb__28) true)
  | Core_dTerm.C_Term_TRecord (dtb__29, dtb__30) -> ((Base_dCommon.v_bind (((v_eraseArgs allowErased) ctx) dtb__30)) (fun (args2 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Core_dTerm.C_Term_TRecord (dtb__29, args2))))))
  | Core_dTerm.C_Term_TProj (dtb__31, dtb__32, dtb__33, dtb__34, dtb__35) -> ((Base_dCommon.v_bind (((v_eraseTermIn allowErased) ctx) dtb__31)) (fun (base2 : Core_dTerm.t_Term) -> (Base_dDiag.C_Check_OkC ((Core_dTerm.C_Term_TProj (base2, dtb__32, dtb__33, dtb__34, dtb__35))))))
  | Core_dTerm.C_Term_TRecUpd (dtb__36, dtb__37, dtb__38, dtb__39, dtb__40) -> (let ctx2 = ((B_dData_dList.v_append (B_dData_dList.v_reverse ((B_dData_dList.v_map (fun (_u : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> false)) dtb__38))) ctx) in ((Base_dCommon.v_bind (((v_eraseTermIn allowErased) ctx) dtb__36)) (fun (base2 : Core_dTerm.t_Term) -> ((Base_dCommon.v_bind (((v_eraseTermIn true) ctx2) dtb__40)) (fun (body2 : Core_dTerm.t_Term) -> (Base_dDiag.C_Check_OkC ((Core_dTerm.C_Term_TRecUpd (base2, dtb__37, dtb__38, dtb__39, body2)))))))))
  | Core_dTerm.C_Term_TCase (dtb__41, dtb__42) -> ((Base_dCommon.v_bind (((v_eraseTermIn allowErased) ctx) dtb__41)) (fun (scrut2 : Core_dTerm.t_Term) -> ((Base_dCommon.v_bind (((v_eraseAlts allowErased) ctx) dtb__42)) (fun (alts2 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Core_dTerm.C_Term_TCase (scrut2, alts2))))))))
  | Core_dTerm.C_Term_TPi (dtb__43, dtb__44, dtb__45, dtb__46, dtb__47) -> (Base_dDiag.C_Check_OkC ((Core_dTerm.C_Term_TPi (dtb__43, dtb__44, dtb__45, dtb__46, dtb__47))))
  | Core_dTerm.C_Term_TType (dtb__48) -> (Base_dDiag.C_Check_OkC ((Core_dTerm.C_Term_TType (dtb__48))))
  | Core_dTerm.C_Term_TMeta (dtb__49) -> (Base_dDiag.C_Check_OkC ((Core_dTerm.C_Term_TMeta (dtb__49))))
  | _ -> failwith "DT: impossible branch"
))
# 113 "Vuna/Compiler/Lowering/Erased.vuna"
and v_eraseAlts = (fun (mc0 : bool) (mc1 : bool B_dData_dList.t_List) (mc2 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__50, dtb__51) -> (match dtb__50 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__52; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__53; Core_dTerm.f_CaseAlt_caseAltBody = dtb__54 } -> (let ctx2 = ((B_dData_dList.v_append (B_dData_dList.v_reverse ((B_dData_dList.v_map v_binderKept) dtb__53))) mc1) in ((Base_dCommon.v_bind (((v_eraseTermIn mc0) ctx2) dtb__54)) (fun (body2 : Core_dTerm.t_Term) -> ((Base_dCommon.v_bind (((v_eraseAlts mc0) mc1) dtb__51)) (fun (rest2 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Core_dTerm.f_CaseAlt_caseAltName = dtb__52; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__53; Core_dTerm.f_CaseAlt_caseAltBody = body2 }, rest2)))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
# 122 "Vuna/Compiler/Lowering/Erased.vuna"
and v_eraseCtorArgs = (fun (allowErased : bool) (ctx : bool B_dData_dList.t_List) (c : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (isMk : bool) -> ((Base_dCommon.v_bind (((v_eraseArgs allowErased) ctx) args)) (fun (args2 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((if isMk then (Core_dTerm.C_Term_TMk (c, args2)) else (Core_dTerm.C_Term_TCon (c, args2))))))))
# 129 "Vuna/Compiler/Lowering/Erased.vuna"
and v_eraseArgs = (fun (mc0 : bool) (mc1 : bool B_dData_dList.t_List) (mc2 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__55, dtb__56) -> (if (Core_dTerm.v_rigIsErased (B_dData_dTuple_dOps.v_secondOf dtb__55)) then ((Base_dCommon.v_bind (((v_eraseArgs mc0) mc1) dtb__56)) (fun (rest2 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__55); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__55) }, rest2)))))) else ((Base_dCommon.v_bind (((v_eraseTermIn mc0) mc1) (B_dData_dTuple_dOps.v_firstOf dtb__55))) (fun (a2 : Core_dTerm.t_Term) -> ((Base_dCommon.v_bind (((v_eraseArgs mc0) mc1) dtb__56)) (fun (rest2 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = a2; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__55) }, rest2)))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 148 "Vuna/Compiler/Lowering/Erased.vuna"
let rec v_validateErasedIn = (fun (ctx : bool B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (match t with
  | Core_dTerm.C_Term_TVar (dtb__57, dtb__58, dtb__59) -> (if (if (dtb__58 < 0) then true else (dtb__58 >= (v_countKept ctx))) then (Base_dDiag.v_icInternal "erased core: runtime variable out of scope") else (Base_dDiag.C_Check_OkC (0)))
  | Core_dTerm.C_Term_TGlobal (dtb__60) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TInt (dtb__61) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TNat (dtb__62) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TStr (dtb__63) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TFloat (dtb__64) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TBool (dtb__65) -> (Base_dDiag.C_Check_OkC (0))
  | Core_dTerm.C_Term_TIf (dtb__66, dtb__67, dtb__68) -> ((Base_dCommon.v_bind ((v_validateErasedIn ctx) dtb__66)) (fun (_u : int) -> ((Base_dCommon.v_bind ((v_validateErasedIn ctx) dtb__67)) (fun (_u : int) -> ((v_validateErasedIn ctx) dtb__68)))))
  | Core_dTerm.C_Term_TLam (dtb__69, dtb__70, dtb__71, dtb__72, dtb__73) -> ((v_validateErasedIn (B_dData_dList.C_List__x58__x58_ ((B_dData_dBool.v_not (Core_dTerm.v_rigIsErased dtb__70)), ctx))) dtb__73)
  | Core_dTerm.C_Term_TApp (dtb__74, dtb__75, dtb__76) -> ((Base_dCommon.v_bind ((v_validateErasedIn ctx) dtb__74)) (fun (_u : int) -> (if (Core_dTerm.v_rigIsErased dtb__76) then (Base_dDiag.C_Check_OkC (0)) else ((v_validateErasedIn ctx) dtb__75))))
  | Core_dTerm.C_Term_TCon (dtb__77, dtb__78) -> ((v_validateErasedArgs ctx) dtb__78)
  | Core_dTerm.C_Term_TMk (dtb__79, dtb__80) -> ((v_validateErasedArgs ctx) dtb__80)
  | Core_dTerm.C_Term_TRecord (dtb__81, dtb__82) -> ((v_validateErasedArgs ctx) dtb__82)
  | Core_dTerm.C_Term_TProj (dtb__83, dtb__84, dtb__85, dtb__86, dtb__87) -> ((v_validateErasedIn ctx) dtb__83)
  | Core_dTerm.C_Term_TRecUpd (dtb__88, dtb__89, dtb__90, dtb__91, dtb__92) -> ((v_validateErasedIn ctx) dtb__88)
  | Core_dTerm.C_Term_TCase (dtb__93, dtb__94) -> ((Base_dCommon.v_bind ((v_validateErasedIn ctx) dtb__93)) (fun (_u : int) -> ((v_validateErasedAlts ctx) dtb__94)))
  | Core_dTerm.C_Term_TPi (dtb__95, dtb__96, dtb__97, dtb__98, dtb__99) -> (Base_dDiag.v_icInternal "erased core: Pi at runtime")
  | Core_dTerm.C_Term_TType (dtb__100) -> (Base_dDiag.v_icInternal "erased core: Type at runtime")
  | Core_dTerm.C_Term_TMeta (dtb__101) -> (Base_dDiag.v_icInternal "erased core: unsolved meta at runtime")
  | _ -> failwith "DT: impossible branch"
))
# 185 "Vuna/Compiler/Lowering/Erased.vuna"
and v_validateErasedArgs = (fun (mc0 : bool B_dData_dList.t_List) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__102, dtb__103) -> (if (Core_dTerm.v_rigIsErased (B_dData_dTuple_dOps.v_secondOf dtb__102)) then ((v_validateErasedArgs mc0) dtb__103) else ((Base_dCommon.v_bind ((v_validateErasedIn mc0) (B_dData_dTuple_dOps.v_firstOf dtb__102))) (fun (_u : int) -> ((v_validateErasedArgs mc0) dtb__103))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))
# 195 "Vuna/Compiler/Lowering/Erased.vuna"
and v_validateErasedAlts = (fun (mc0 : bool B_dData_dList.t_List) (mc1 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__104, dtb__105) -> (match dtb__104 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__106; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__107; Core_dTerm.f_CaseAlt_caseAltBody = dtb__108 } -> ((Base_dCommon.v_bind ((v_validateErasedIn ((B_dData_dList.v_append (B_dData_dList.v_reverse ((B_dData_dList.v_map v_binderKept) dtb__107))) mc0)) dtb__108)) (fun (_u : int) -> ((v_validateErasedAlts mc0) dtb__105)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 51 "Vuna/Compiler/Lowering/Erased.vuna"
let v_eraseTerm = (fun (t : Core_dTerm.t_Term) -> ((Base_dCommon.v_bind (((v_eraseTermIn false) B_dData_dList.C_List_Nil) t)) (fun (t2 : Core_dTerm.t_Term) -> ((Base_dCommon.v_bind ((v_validateErasedIn B_dData_dList.C_List_Nil) t2)) (fun (_u : int) -> (Base_dDiag.C_Check_OkC (t2)))))))

# 145 "Vuna/Compiler/Lowering/Erased.vuna"
let v_validateErased = (fun (t : Core_dTerm.t_Term) -> ((v_validateErasedIn B_dData_dList.C_List_Nil) t))
