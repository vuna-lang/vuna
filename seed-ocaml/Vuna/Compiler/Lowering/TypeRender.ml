open Vuna_runtime
type t_CtorArgShape = C_CtorArgShape_CtorArgsFull | C_CtorArgShape_CtorArgsKept

# 37 "Vuna/Compiler/Lowering/TypeRender.vuna"
let v_reprTyIr = (fun (name : string) -> (if (name = Base_dIntrinsics.v_intTypeName) then (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyInt)) else (if (name = Base_dIntrinsics.v_strTypeName) then (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyStr)) else (if (name = Base_dIntrinsics.v_floatTypeName) then (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyFloat)) else (let nd_uscrut1 = (Base_dIntrinsics.v_canonicalReprOf name) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> (match dtb__0 with
  | Base_dIntrinsics.C_FamilyRepr_FamReprBool -> (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyBool))
  | Base_dIntrinsics.C_FamilyRepr_FamReprNat -> (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyInt))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))))))

# 69 "Vuna/Compiler/Lowering/TypeRender.vuna"
let v_renderTyIntrinsicWith = (fun (render : (Core_dTerm.t_Value) -> Vuna_dIr_dModel.t_IrTy) (g : string) (args : Core_dTerm.t_Value Vuna_dCore.t_List) -> (if (g = Base_dIntrinsics.v_arrayTypeName) then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1, dtb__2) -> (match dtb__2 with
  | Vuna_dCore.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_IrTy_IrTyArray ((render dtb__1)))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else (if (g = Base_dIntrinsics.v_linFunTypeName) then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__3, dtb__4) -> (match dtb__4 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__5, dtb__6) -> (match dtb__6 with
  | Vuna_dCore.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_IrTy_IrTyFun ((render dtb__3), (render dtb__5)))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else (if (g = Base_dIntrinsics.v_cellTypeName) then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__7, dtb__8) -> (match dtb__8 with
  | Vuna_dCore.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_IrTy_IrTyRef ((render dtb__7)))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else (if (g = Base_dIntrinsics.v_marrayTypeName) then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__9, dtb__10) -> (match dtb__10 with
  | Vuna_dCore.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_IrTy_IrTyArray ((render dtb__9)))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else (if (g = Base_dIntrinsics.v_mdynArrayTypeName) then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__11, dtb__12) -> (match dtb__12 with
  | Vuna_dCore.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_IrTy_IrTyRef (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else (if (g = Base_dIntrinsics.v_mbufferTypeName) then (match args with
  | Vuna_dCore.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_IrTy_IrTyRef (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else (if (g = Base_dIntrinsics.v_threadTypeName) then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__13, dtb__14) -> (match dtb__14 with
  | Vuna_dCore.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else (if (g = Base_dIntrinsics.v_mutexTypeName) then (match args with
  | Vuna_dCore.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else (if (g = Base_dIntrinsics.v_condvarTypeName) then (match args with
  | Vuna_dCore.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else (if (g = Base_dIntrinsics.v_atomicTypeName) then (match args with
  | Vuna_dCore.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else B_dData_dMaybe.C_Maybe_Nothing)))))))))))

# 20 "Vuna/Compiler/Lowering/TypeRender.vuna"
let rec v_renderTyFuel = (fun (fuel : int) (levels : int Vuna_dCore.t_List) (table : (string, int Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (dataTbl : (string, Elab_dTypes.t_DtData) B_dContainer_dHashMap.t_HashMap) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then Vuna_dIr_dModel.C_IrTy_IrTyOpaque else (match v with
  | Core_dTerm.C_Value_VNeutral (dtb__15) -> (match dtb__15 with
  | Core_dTerm.C_Neutral_NVar (dtb__16, dtb__17, dtb__18) -> (match ((Lowering_dContext.v_levelSlotIn levels) dtb__17) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__19) -> (Vuna_dIr_dModel.C_IrTy_IrTyVar (dtb__19))
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dIr_dModel.C_IrTy_IrTyOpaque
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Neutral_NGlobal (dtb__20, dtb__21) -> ((((((v_renderTyGlobal fuel) levels) table) dataTbl) dtb__20) dtb__21)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> Vuna_dIr_dModel.C_IrTy_IrTyOpaque
)))
# 51 "Vuna/Compiler/Lowering/TypeRender.vuna"
and v_renderTyGlobal = (fun (fuel : int) (levels : int Vuna_dCore.t_List) (table : (string, int Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (dataTbl : (string, Elab_dTypes.t_DtData) B_dContainer_dHashMap.t_HashMap) (g : string) (sp : Core_dTerm.t_Value Vuna_dCore.t_List) -> (match (((v_renderTyIntrinsicWith (fun (x : Core_dTerm.t_Value) -> (((((v_renderTyFuel (fuel - 1)) levels) table) dataTbl) x))) g) sp) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__22) -> dtb__22
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_reprTyIr g) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__23) -> dtb__23
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) g) dataTbl) then (Vuna_dIr_dModel.C_IrTy_IrTyData (g, ((((((v_renderFamilyArgs (fuel - 1)) levels) table) dataTbl) ((Lowering_dContext.v_lookupTyParamsIn table) g)) sp))) else Vuna_dIr_dModel.C_IrTy_IrTyOpaque)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 114 "Vuna/Compiler/Lowering/TypeRender.vuna"
and v_renderFamilyArgs = (fun (fuel : int) (levels : int Vuna_dCore.t_List) (table : (string, int Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (dataTbl : (string, Elab_dTypes.t_DtData) B_dContainer_dHashMap.t_HashMap) (usedPats : int Vuna_dCore.t_List) (args : Core_dTerm.t_Value Vuna_dCore.t_List) -> (if (fuel <= 0) then Vuna_dCore.C_List_Nil else (match usedPats with
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | Vuna_dCore.C_List__x58__x58_ (dtb__24, dtb__25) -> (match ((Lowering_dContext.v_nthValueIn args) dtb__24) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__26) -> (Vuna_dCore.C_List__x58__x58_ ((((((v_renderTyFuel (fuel - 1)) levels) table) dataTbl) dtb__26), ((((((v_renderFamilyArgs (fuel - 1)) levels) table) dataTbl) dtb__25) args)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dCore.C_List__x58__x58_ (Vuna_dIr_dModel.C_IrTy_IrTyOpaque, ((((((v_renderFamilyArgs (fuel - 1)) levels) table) dataTbl) dtb__25) args)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 133 "Vuna/Compiler/Lowering/TypeRender.vuna"
let rec v_renderPiTyFuel = (fun (fuel : int) (levels : int Vuna_dCore.t_List) (table : (string, int Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (dataTbl : (string, Elab_dTypes.t_DtData) B_dContainer_dHashMap.t_HashMap) (lvl : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then (((((v_renderTyFuel fuel) levels) table) dataTbl) v) else (match v with
  | Core_dTerm.C_Value_VPi (dtb__27, dtb__28, dtb__29, dtb__30, dtb__31) -> (let next = ((Core_dEval.v_applyClosure dtb__31) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__27, lvl, Vuna_dCore.C_List_Nil))))) in (if (Core_dTerm.v_rigIsErased dtb__29) then ((((((v_renderPiTyFuel (fuel - 1)) levels) table) dataTbl) (lvl + 1)) next) else (Vuna_dIr_dModel.C_IrTy_IrTyFun (((((((v_renderPiTyFuel (fuel - 1)) levels) table) dataTbl) lvl) dtb__30), ((((((v_renderPiTyFuel (fuel - 1)) levels) table) dataTbl) (lvl + 1)) next)))))
  | _ -> (((((v_renderTyFuel fuel) levels) table) dataTbl) v)
)))

# 130 "Vuna/Compiler/Lowering/TypeRender.vuna"
let v_renderPiTy = (fun (levels : int Vuna_dCore.t_List) (table : (string, int Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (dataTbl : (string, Elab_dTypes.t_DtData) B_dContainer_dHashMap.t_HashMap) (lvl : int) (v : Core_dTerm.t_Value) -> ((((((v_renderPiTyFuel 256) levels) table) dataTbl) lvl) v))

# 148 "Vuna/Compiler/Lowering/TypeRender.vuna"
let v_renderFieldTy = (fun (mc0 : int Vuna_dCore.t_List) (mc1 : (string, int Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, Elab_dTypes.t_DtData) B_dContainer_dHashMap.t_HashMap) (mc3 : int) (mc4 : Core_dTerm.t_Value) (mc5 : int) -> (match mc4 with
  | Core_dTerm.C_Value_VNeutral (dtb__32) -> (match dtb__32 with
  | Core_dTerm.C_Neutral_NVar (dtb__33, dtb__34, dtb__35) -> (match ((Lowering_dContext.v_levelSlotIn mc0) dtb__34) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__36) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_IrTy_IrTyVar (dtb__36)); B_dData_dTuple.f_Tuple2_t2_u1 = mc5 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal "constructor field type mentions a type variable outside the family's runtime parameter slots")
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Neutral_NGlobal (dtb__37, dtb__38) -> (match (((v_renderTyIntrinsicWith (fun (x : Core_dTerm.t_Value) -> (((((v_renderTyFuel 256) mc0) mc1) mc2) x))) dtb__37) dtb__38) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__39) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__39; B_dData_dTuple.f_Tuple2_t2_u1 = mc5 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_reprTyIr dtb__37) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__40) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__40; B_dData_dTuple.f_Tuple2_t2_u1 = mc5 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__37) mc2) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__37, ((((((v_renderFamilyArgs 256) mc0) mc1) mc2) ((Lowering_dContext.v_lookupTyParamsIn mc1) dtb__37)) dtb__38))); B_dData_dTuple.f_Tuple2_t2_u1 = mc5 })) else (Base_dDiagnostic.v_icInternal ("constructor field type head is not a known family: " ^ dtb__37)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VPi (dtb__41, dtb__42, dtb__43, dtb__44, dtb__45) -> (if dtb__42 then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_IrTy_IrTyVar (mc5)); B_dData_dTuple.f_Tuple2_t2_u1 = (mc5 + 1) })) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((((v_renderPiTy mc0) mc1) mc2) mc3) mc4); B_dData_dTuple.f_Tuple2_t2_u1 = mc5 })))
  | _ -> (Base_dDiagnostic.v_icInternal "constructor field type has no runtime rendering")
))

# 177 "Vuna/Compiler/Lowering/TypeRender.vuna"
let v_flagMatchesRigIn = (fun (mc0 : bool) (mc1 : Core_dTerm.t_Rig) -> (if mc0 then (Vuna_dCore.v_not (Core_dTerm.v_rigIsErased mc1)) else (Core_dTerm.v_rigIsErased mc1)))

# 194 "Vuna/Compiler/Lowering/TypeRender.vuna"
let rec v_countKeptFlags = (fun (mc0 : bool Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__46, dtb__47) -> (if dtb__46 then (1 + (v_countKeptFlags dtb__47)) else (v_countKeptFlags dtb__47))
  | Vuna_dCore.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 188 "Vuna/Compiler/Lowering/TypeRender.vuna"
let v_ctorArgShapeOf = (fun (count : int) (flags : bool Vuna_dCore.t_List) -> (if (count = (Lowering_dContext.v_listLength flags)) then (B_dData_dMaybe.C_Maybe_Just (C_CtorArgShape_CtorArgsFull)) else (if (count = (v_countKeptFlags flags)) then (B_dData_dMaybe.C_Maybe_Just (C_CtorArgShape_CtorArgsKept)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 199 "Vuna/Compiler/Lowering/TypeRender.vuna"
let rec v_ctorFieldTys = (fun (mc0 : int Vuna_dCore.t_List) (mc1 : (string, int Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, Elab_dTypes.t_DtData) B_dContainer_dHashMap.t_HashMap) (mc3 : bool Vuna_dCore.t_List) (mc4 : bool Vuna_dCore.t_List) (mc5 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc6 : int) (mc7 : Core_dTerm.t_Value) (mc8 : int) -> (match mc3 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__48, dtb__49) -> (match mc4 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__50, dtb__51) -> (match mc5 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__52, dtb__53) -> (match dtb__52 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__54; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__55 } -> (if ((v_flagMatchesRigIn dtb__48) dtb__55) then (match mc7 with
  | Core_dTerm.C_Value_VPi (dtb__56, dtb__57, dtb__58, dtb__59, dtb__60) -> (let next = ((Core_dEval.v_applyClosure dtb__60) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__56, mc6, Vuna_dCore.C_List_Nil))))) in (if dtb__48 then (if dtb__50 then ((Base_dCheck.v_bind (((((((((v_ctorFieldTys mc0) mc1) mc2) dtb__49) dtb__51) dtb__53) (mc6 + 1)) next) mc8)) (fun (p : (Vuna_dIr_dModel.t_IrTy Vuna_dCore.t_List, int) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__61; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__62 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dCore.C_List__x58__x58_ (Vuna_dIr_dModel.C_IrTy_IrTyOpaque, dtb__61)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__62 }))
  | _ -> failwith "DT: impossible branch"
))) else ((Base_dCheck.v_bind ((((((v_renderFieldTy mc0) mc1) mc2) mc6) dtb__59) mc8)) (fun (p : (Vuna_dIr_dModel.t_IrTy, int) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__63; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__64 } -> ((Base_dCheck.v_bind (((((((((v_ctorFieldTys mc0) mc1) mc2) dtb__49) dtb__51) dtb__53) (mc6 + 1)) next) dtb__64)) (fun (q : (Vuna_dIr_dModel.t_IrTy Vuna_dCore.t_List, int) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__65; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__66 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dCore.C_List__x58__x58_ (dtb__63, dtb__65)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__66 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))) else (((((((((v_ctorFieldTys mc0) mc1) mc2) dtb__49) dtb__51) dtb__53) (mc6 + 1)) next) mc8)))
  | _ -> (Base_dDiagnostic.v_icInternal "constructor telescope does not match its type")
) else (Base_dDiagnostic.v_icInternal "constructor keep flag disagrees with telescope rig"))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dCore.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc8 }))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (match mc5 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__67, dtb__68) -> (Base_dDiagnostic.v_icInternal "constructor opaque flags shorter than its shape")
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dCore.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc8 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (match mc4 with
  | Vuna_dCore.C_List_Nil -> (match mc5 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__69, dtb__70) -> (Base_dDiagnostic.v_icInternal "constructor shape has more binders than its telescope")
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dCore.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc8 }))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List__x58__x58_ (dtb__71, dtb__72) -> (match mc5 with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dCore.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc8 }))
  | _ -> (Base_dDiagnostic.v_icInternal "constructor opaque flags longer than its shape")
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 238 "Vuna/Compiler/Lowering/TypeRender.vuna"
let v_ctorArityNeed = (fun (dataTbl : (string, Elab_dTypes.t_DtData) B_dContainer_dHashMap.t_HashMap) (levels : int Vuna_dCore.t_List) (table : (string, int Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (datas : Elab_dTypes.t_DtData Vuna_dCore.t_List) (c : Elab_dTypes.t_DtCtor) -> ((Base_dCheck.v_bind (((((((((v_ctorFieldTys levels) table) dataTbl) (Elab_dRepresentation.v_ctorKeepFlags c)) ((Lowering_dContext.v_ctorOpaqueFlagsOf datas) c)) (Elab_dTypes.v_dtCtorTelescope c)) 0) ((Core_dEval.v_eval Vuna_dCore.C_List_Nil) (Elab_dTypes.v_dtCtorType c))) (Lowering_dContext.v_listLength levels))) (fun (p : (Vuna_dIr_dModel.t_IrTy Vuna_dCore.t_List, int) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dTuple_dOps.v_secondOf p) - (Lowering_dContext.v_listLength levels)))))))

# 250 "Vuna/Compiler/Lowering/TypeRender.vuna"
let rec v_maxIntListIn = (fun (mc0 : int Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__73, dtb__74) -> (if (dtb__73 >= (v_maxIntListIn dtb__74)) then dtb__73 else (v_maxIntListIn dtb__74))
  | Vuna_dCore.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 244 "Vuna/Compiler/Lowering/TypeRender.vuna"
let v_dataArityNeed = (fun (dataTbl : (string, Elab_dTypes.t_DtData) B_dContainer_dHashMap.t_HashMap) (levels : int Vuna_dCore.t_List) (table : (string, int Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (datas : Elab_dTypes.t_DtData Vuna_dCore.t_List) (ctors : Elab_dTypes.t_DtCtor Vuna_dCore.t_List) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((((v_ctorArityNeed dataTbl) levels) table) datas)) ctors)) (fun (ns : int Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC (((Lowering_dContext.v_listLength levels) + (v_maxIntListIn ns)))))))

# 270 "Vuna/Compiler/Lowering/TypeRender.vuna"
let v_tempAnnotBinderId = (0 - 1)

# 341 "Vuna/Compiler/Lowering/TypeRender.vuna"
let rec v_binderTyAtIn = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrBinder Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__75, dtb__76) -> (if (mc0 <= 0) then (if (dtb__75).Vuna_dIr_dModel.f_IrBinder_irBinderErased then B_dData_dMaybe.C_Maybe_Nothing else (dtb__75).Vuna_dIr_dModel.f_IrBinder_irBinderTy) else ((v_binderTyAtIn (mc0 - 1)) dtb__76))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 350 "Vuna/Compiler/Lowering/TypeRender.vuna"
let rec v_flattenAnnotAppGo = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Core_dTerm.t_Term Vuna_dCore.t_List) -> (match mc0 with
  | Core_dTerm.C_Term_TRecord (dtb__77, dtb__78) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TGlobal (dtb__77)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__78)) mc1) }
  | Core_dTerm.C_Term_TApp (dtb__79, dtb__80, dtb__81, dtb__82) -> ((v_flattenAnnotAppGo dtb__79) (Vuna_dCore.C_List__x58__x58_ (dtb__80, mc1)))
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
))

# 347 "Vuna/Compiler/Lowering/TypeRender.vuna"
let v_flattenAnnotApp = (fun (t : Core_dTerm.t_Term) -> ((v_flattenAnnotAppGo t) Vuna_dCore.C_List_Nil))

# 434 "Vuna/Compiler/Lowering/TypeRender.vuna"
let rec v_binderTyAtRuntime = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrBinder Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__83, dtb__84) -> (if (dtb__83).Vuna_dIr_dModel.f_IrBinder_irBinderErased then ((v_binderTyAtRuntime mc0) dtb__84) else (if (mc0 <= 0) then (dtb__83).Vuna_dIr_dModel.f_IrBinder_irBinderTy else ((v_binderTyAtRuntime (mc0 - 1)) dtb__84)))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 472 "Vuna/Compiler/Lowering/TypeRender.vuna"
let v_globalTyTermOf = (fun (env : Lowering_dContext.t_LwEnv) (g : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) g) (env).Lowering_dContext.f_LwEnv_lwDefTbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__85) -> (B_dData_dMaybe.C_Maybe_Just ((Elab_dTypes.v_dtDefType dtb__85)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) g) (env).Lowering_dContext.f_LwEnv_lwGlobals)
  | _ -> failwith "DT: impossible branch"
))

# 492 "Vuna/Compiler/Lowering/TypeRender.vuna"
let rec v_flattenAnnotAppRigGo = (fun (mc0 : Core_dTerm.t_Term) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | Core_dTerm.C_Term_TRecord (dtb__86, dtb__87) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TGlobal (dtb__86)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__87) mc1) }
  | Core_dTerm.C_Term_TApp (dtb__88, dtb__89, dtb__90, dtb__91) -> ((v_flattenAnnotAppRigGo dtb__88) (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__89; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__90 }, mc1)))
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
))

# 489 "Vuna/Compiler/Lowering/TypeRender.vuna"
let v_flattenAnnotAppRig = (fun (t : Core_dTerm.t_Term) -> ((v_flattenAnnotAppRigGo t) Vuna_dCore.C_List_Nil))

# 497 "Vuna/Compiler/Lowering/TypeRender.vuna"
let rec v_countRuntimeArgs = (fun (mc0 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__92, dtb__93) -> (match dtb__92 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__94; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__95 } -> (if (Core_dTerm.v_rigIsErased dtb__95) then (v_countRuntimeArgs dtb__93) else (1 + (v_countRuntimeArgs dtb__93)))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 510 "Vuna/Compiler/Lowering/TypeRender.vuna"
let rec v_effArityHeadTy = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TRecord (dtb__96, dtb__97) -> (dtb__96 = Vuna_dIr_dModel.v_irEffTypeName)
  | Core_dTerm.C_Term_TApp (dtb__98, dtb__99, dtb__100, dtb__101) -> (v_effArityHeadTy dtb__98)
  | Core_dTerm.C_Term_TGlobal (dtb__102) -> (dtb__102 = Vuna_dIr_dModel.v_irEffTypeName)
  | _ -> false
))

# 516 "Vuna/Compiler/Lowering/TypeRender.vuna"
let rec v_effArityPeelTy = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TPi (dtb__103, dtb__104, dtb__105, dtb__106, dtb__107) -> ((v_effArityPeelTy (if (Core_dTerm.v_rigIsErased dtb__105) then mc0 else (mc0 + 1))) dtb__107)
  | _ -> (if (v_effArityHeadTy mc1) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else B_dData_dMaybe.C_Maybe_Nothing)
))

# 520 "Vuna/Compiler/Lowering/TypeRender.vuna"
let v_effArityOfTy = (fun (ty : Core_dTerm.t_Term) -> ((v_effArityPeelTy 0) ty))

# 523 "Vuna/Compiler/Lowering/TypeRender.vuna"
let rec v_peelIrFuns = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__108) -> (if (mc0 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__108)) else (match dtb__108 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__109, dtb__110) -> ((v_peelIrFuns (mc0 - 1)) (B_dData_dMaybe.C_Maybe_Just (dtb__110)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 535 "Vuna/Compiler/Lowering/TypeRender.vuna"
let rec v_peelPiArgsTy = (fun (fuel : int) (env : Lowering_dContext.t_LwEnv) (v : Core_dTerm.t_Value) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match v with
  | Core_dTerm.C_Value_VPi (dtb__111, dtb__112, dtb__113, dtb__114, dtb__115) -> (if (Core_dTerm.v_rigIsErased dtb__113) then (let nd_uscrut9 = args in (match nd_uscrut9 with
  | Vuna_dCore.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ((((((v_renderPiTy Vuna_dCore.C_List_Nil) (env).Lowering_dContext.f_LwEnv_lwTyParams) (env).Lowering_dContext.f_LwEnv_lwDataTbl) 0) v)))
  | Vuna_dCore.C_List__x58__x58_ (dtb__116, dtb__117) -> (match dtb__116 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__118; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__119 } -> (if (Core_dTerm.v_rigIsErased dtb__119) then ((((v_peelPiArgsTy (fuel - 1)) env) ((Core_dEval.v_applyClosure dtb__115) ((Core_dEval.v_eval Vuna_dCore.C_List_Nil) dtb__118))) dtb__117) else ((((v_peelPiArgsTy (fuel - 1)) env) ((Core_dEval.v_applyClosure dtb__115) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__111, 0, Vuna_dCore.C_List_Nil)))))) args))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else (let nd_uscrut9 = args in (match nd_uscrut9 with
  | Vuna_dCore.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ((((((v_renderPiTy Vuna_dCore.C_List_Nil) (env).Lowering_dContext.f_LwEnv_lwTyParams) (env).Lowering_dContext.f_LwEnv_lwDataTbl) 0) v)))
  | Vuna_dCore.C_List__x58__x58_ (dtb__120, dtb__121) -> (match dtb__120 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__122; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__123 } -> ((((v_peelPiArgsTy (fuel - 1)) env) ((Core_dEval.v_applyClosure dtb__115) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__111, 0, Vuna_dCore.C_List_Nil)))))) dtb__121)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just ((((((v_renderPiTy Vuna_dCore.C_List_Nil) (env).Lowering_dContext.f_LwEnv_lwTyParams) (env).Lowering_dContext.f_LwEnv_lwDataTbl) 0) v)))
)))

# 572 "Vuna/Compiler/Lowering/TypeRender.vuna"
let rec v_nthTermIn = (fun (mc0 : Core_dTerm.t_Term Vuna_dCore.t_List) (mc1 : int) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__124, dtb__125) -> (if (mc1 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__124)) else ((v_nthTermIn dtb__125) (mc1 - 1)))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 281 "Vuna/Compiler/Lowering/TypeRender.vuna"
let rec v_annotTyOfFuel = (fun (fuel : int) (dflt : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (env : Lowering_dContext.t_LwEnv) (binders : Vuna_dIr_dModel.t_IrBinder Vuna_dCore.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then dflt else (match t with
  | Core_dTerm.C_Term_TVar (dtb__126, dtb__127, dtb__128) -> (match ((v_binderTyAtIn dtb__127) binders) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__129) -> (B_dData_dMaybe.C_Maybe_Just (dtb__129))
  | B_dData_dMaybe.C_Maybe_Nothing -> dflt
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Term_TGlobal (dtb__130) -> ((((((v_annotHeadTy (fuel - 1)) dflt) env) binders) dtb__130) Vuna_dCore.C_List_Nil)
  | Core_dTerm.C_Term_TApp (dtb__131, dtb__132, dtb__133, dtb__134) -> (match (v_flattenAnnotApp t) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__135; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__136 } -> (match dtb__135 with
  | Core_dTerm.C_Term_TGlobal (dtb__137) -> ((((((v_annotHeadTy (fuel - 1)) dflt) env) binders) dtb__137) dtb__136)
  | _ -> dflt
)
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Term_TRecord (dtb__138, dtb__139) -> ((((((v_annotHeadTy (fuel - 1)) dflt) env) binders) dtb__138) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__139))
  | Core_dTerm.C_Term_TCon (dtb__140, dtb__141) -> (((((v_annotConTy (fuel - 1)) dflt) env) dtb__140) dtb__141)
  | Core_dTerm.C_Term_TMk (dtb__142, dtb__143) -> (((((v_annotConTy (fuel - 1)) dflt) env) dtb__142) dtb__143)
  | Core_dTerm.C_Term_TInt (dtb__144) -> (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyInt))
  | Core_dTerm.C_Term_TNat (dtb__145) -> (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyInt))
  | Core_dTerm.C_Term_TStr (dtb__146) -> (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyStr))
  | Core_dTerm.C_Term_TBool (dtb__147) -> (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyBool))
  | Core_dTerm.C_Term_TFloat (dtb__148) -> (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyFloat))
  | Core_dTerm.C_Term_TIf (dtb__149, dtb__150, dtb__151) -> (((((v_annotTyOfFuel (fuel - 1)) dflt) env) binders) dtb__150)
  | Core_dTerm.C_Term_TPi (dtb__152, dtb__153, dtb__154, dtb__155, dtb__156) -> (if (Core_dTerm.v_rigIsErased dtb__154) then dflt else (match (((((v_annotTyOfFuel (fuel - 1)) dflt) env) binders) dtb__155) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__157) -> (match (((((v_annotTyOfFuel (fuel - 1)) dflt) env) (Vuna_dCore.C_List__x58__x58_ ((((Vuna_dIr_dModel.v_mkIrBinderTyped v_tempAnnotBinderId) dtb__152) dtb__157), binders))) dtb__156) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__158) -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__157, dtb__158))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Term_TMeta (dtb__159) -> dflt
  | Core_dTerm.C_Term_TType (dtb__160) -> dflt
  | Core_dTerm.C_Term_TLam (dtb__161, dtb__162, dtb__163, dtb__164, dtb__165) -> dflt
  | Core_dTerm.C_Term_TCase (dtb__166, dtb__167) -> dflt
  | Core_dTerm.C_Term_TProj (dtb__168, dtb__169, dtb__170, dtb__171, dtb__172) -> dflt
  | Core_dTerm.C_Term_TRecUpd (dtb__173, dtb__174, dtb__175, dtb__176, dtb__177) -> dflt
  | _ -> failwith "DT: impossible branch"
)))
# 324 "Vuna/Compiler/Lowering/TypeRender.vuna"
and v_annotConTy = (fun (fuel : int) (dflt : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (env : Lowering_dContext.t_LwEnv) (c : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (if (fuel <= 0) then dflt else (let nd_uscrut5 = ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) c) (env).Lowering_dContext.f_LwEnv_lwCtors) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__178) -> (match dtb__178 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__179; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__180 } -> (match (v_reprTyIr dtb__179) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__181) -> (B_dData_dMaybe.C_Maybe_Just (dtb__181))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_ctorTypeArgsOf env) c) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__182) -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__179, dtb__182))))
  | B_dData_dMaybe.C_Maybe_Nothing -> dflt
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> dflt
  | _ -> failwith "DT: impossible branch"
))))
# 355 "Vuna/Compiler/Lowering/TypeRender.vuna"
and v_annotHeadTy = (fun (fuel : int) (dflt : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (env : Lowering_dContext.t_LwEnv) (binders : Vuna_dIr_dModel.t_IrBinder Vuna_dCore.t_List) (g : string) (args : Core_dTerm.t_Term Vuna_dCore.t_List) -> (if (fuel <= 0) then dflt else (if (g = Base_dIntrinsics.v_arrayTypeName) then (let nd_uscrut6 = args in (match nd_uscrut6 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__183, dtb__184) -> (match dtb__184 with
  | Vuna_dCore.C_List_Nil -> (match (((((v_annotTyOfFuel (fuel - 1)) dflt) env) binders) dtb__183) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__185) -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_IrTy_IrTyArray (dtb__185))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> dflt
)
  | _ -> dflt
)) else (if (g = Base_dIntrinsics.v_linFunTypeName) then (let nd_uscrut6 = args in (match nd_uscrut6 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__186, dtb__187) -> (match dtb__187 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__188, dtb__189) -> (match dtb__189 with
  | Vuna_dCore.C_List_Nil -> (match (((((v_annotTyOfFuel (fuel - 1)) dflt) env) binders) dtb__186) with
  | B_dData_dMaybe.C_Maybe_Nothing -> dflt
  | B_dData_dMaybe.C_Maybe_Just (dtb__190) -> (match (((((v_annotTyOfFuel (fuel - 1)) dflt) env) binders) dtb__188) with
  | B_dData_dMaybe.C_Maybe_Nothing -> dflt
  | B_dData_dMaybe.C_Maybe_Just (dtb__191) -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__190, dtb__191))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> dflt
)
  | _ -> dflt
)
  | _ -> dflt
)) else (if (g = Base_dIntrinsics.v_cellTypeName) then (let nd_uscrut6 = args in (match nd_uscrut6 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__192, dtb__193) -> (match dtb__193 with
  | Vuna_dCore.C_List_Nil -> (match (((((v_annotTyOfFuel (fuel - 1)) dflt) env) binders) dtb__192) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__194) -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_IrTy_IrTyRef (dtb__194))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> dflt
)
  | _ -> dflt
)) else (if (g = Base_dIntrinsics.v_marrayTypeName) then (let nd_uscrut6 = args in (match nd_uscrut6 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__195, dtb__196) -> (match dtb__196 with
  | Vuna_dCore.C_List_Nil -> (match (((((v_annotTyOfFuel (fuel - 1)) dflt) env) binders) dtb__195) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__197) -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_IrTy_IrTyArray (dtb__197))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> dflt
)
  | _ -> dflt
)) else (if (g = Base_dIntrinsics.v_mdynArrayTypeName) then (let nd_uscrut6 = args in (match nd_uscrut6 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__198, dtb__199) -> (match dtb__199 with
  | Vuna_dCore.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_IrTy_IrTyRef (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))))
  | _ -> dflt
)
  | _ -> dflt
)) else (if (g = Base_dIntrinsics.v_mbufferTypeName) then (match args with
  | Vuna_dCore.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_IrTy_IrTyRef (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))))
  | _ -> dflt
) else (if (g = Base_dIntrinsics.v_threadTypeName) then (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)) else (if (g = Base_dIntrinsics.v_mutexTypeName) then (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)) else (if (g = Base_dIntrinsics.v_condvarTypeName) then (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)) else (if (g = Base_dIntrinsics.v_atomicTypeName) then (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)) else (match (v_reprTyIr g) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__200) -> (match args with
  | Vuna_dCore.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__200))
  | _ -> dflt
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) g) (env).Lowering_dContext.f_LwEnv_lwDataTbl) then (match ((((((v_annotFamilyArgs (fuel - 1)) dflt) env) binders) ((Lowering_dContext.v_lookupTyParamsIn (env).Lowering_dContext.f_LwEnv_lwTyParams) g)) args) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__201) -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_IrTy_IrTyData (g, dtb__201))))
  | _ -> failwith "DT: impossible branch"
) else dflt)
  | _ -> failwith "DT: impossible branch"
)))))))))))))
# 554 "Vuna/Compiler/Lowering/TypeRender.vuna"
and v_annotFamilyArgs = (fun (fuel : int) (dflt : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (env : Lowering_dContext.t_LwEnv) (binders : Vuna_dIr_dModel.t_IrBinder Vuna_dCore.t_List) (usedPats : int Vuna_dCore.t_List) (args : Core_dTerm.t_Term Vuna_dCore.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match usedPats with
  | Vuna_dCore.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (Vuna_dCore.C_List_Nil))
  | Vuna_dCore.C_List__x58__x58_ (dtb__202, dtb__203) -> (match ((v_nthTermIn args) dtb__202) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__204) -> (match (((((v_annotTyOfFuel (fuel - 1)) dflt) env) binders) dtb__204) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__205) -> (match ((((((v_annotFamilyArgs (fuel - 1)) dflt) env) binders) dtb__203) args) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__206) -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dCore.C_List__x58__x58_ (dtb__205, dtb__206))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 577 "Vuna/Compiler/Lowering/TypeRender.vuna"
and v_ctorTypeArgsOf = (fun (env : Lowering_dContext.t_LwEnv) (ctor : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (let nd_uscrut3 = ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) ctor) (env).Lowering_dContext.f_LwEnv_lwCtors) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__207) -> (match dtb__207 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__208; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__209 } -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__208) (env).Lowering_dContext.f_LwEnv_lwDataTbl) then ((((((v_annotFamilyArgs 256) B_dData_dMaybe.C_Maybe_Nothing) env) Vuna_dCore.C_List_Nil) ((Lowering_dContext.v_lookupTyParamsIn (env).Lowering_dContext.f_LwEnv_lwTyParams) dtb__208)) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) args)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 266 "Vuna/Compiler/Lowering/TypeRender.vuna"
let v_annotTyOf = (fun (env : Lowering_dContext.t_LwEnv) (binders : Vuna_dIr_dModel.t_IrBinder Vuna_dCore.t_List) (t : Core_dTerm.t_Term) -> (((((v_annotTyOfFuel 256) B_dData_dMaybe.C_Maybe_Nothing) env) binders) t))

# 273 "Vuna/Compiler/Lowering/TypeRender.vuna"
let v_annotTyOfTotal = (fun (env : Lowering_dContext.t_LwEnv) (binders : Vuna_dIr_dModel.t_IrBinder Vuna_dCore.t_List) (t : Core_dTerm.t_Term) -> (match (((((v_annotTyOfFuel 256) (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))) env) binders) t) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__210) -> dtb__210
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dIr_dModel.C_IrTy_IrTyOpaque
  | _ -> failwith "DT: impossible branch"
))

# 428 "Vuna/Compiler/Lowering/TypeRender.vuna"
let rec v_annotRunTyOf = (fun (mc0 : Lowering_dContext.t_LwEnv) (mc1 : Vuna_dIr_dModel.t_IrBinder Vuna_dCore.t_List) (mc2 : Core_dTerm.t_Term) -> (match mc2 with
  | Core_dTerm.C_Term_TIf (dtb__211, dtb__212, dtb__213) -> (((v_annotRunTyOf mc0) mc1) dtb__212)
  | Core_dTerm.C_Term_TVar (dtb__214, dtb__215, dtb__216) -> ((v_binderTyAtRuntime dtb__215) mc1)
  | _ -> (((v_annotTyOf mc0) mc1) mc2)
))

# 450 "Vuna/Compiler/Lowering/TypeRender.vuna"
let v_annotRunTyOfTotal = (fun (env : Lowering_dContext.t_LwEnv) (binders : Vuna_dIr_dModel.t_IrBinder Vuna_dCore.t_List) (t : Core_dTerm.t_Term) -> (match (((v_annotRunTyOf env) binders) t) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__217) -> dtb__217
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dIr_dModel.C_IrTy_IrTyOpaque
  | _ -> failwith "DT: impossible branch"
))

# 479 "Vuna/Compiler/Lowering/TypeRender.vuna"
let v_annotGlobalTy = (fun (env : Lowering_dContext.t_LwEnv) (binders : Vuna_dIr_dModel.t_IrBinder Vuna_dCore.t_List) (g : string) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) g) (env).Lowering_dContext.f_LwEnv_lwDataTbl) then (((v_annotTyOf env) binders) (Core_dTerm.C_Term_TGlobal (g))) else (match ((v_globalTyTermOf env) g) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__218) -> (B_dData_dMaybe.C_Maybe_Just ((((((v_renderPiTy Vuna_dCore.C_List_Nil) (env).Lowering_dContext.f_LwEnv_lwTyParams) (env).Lowering_dContext.f_LwEnv_lwDataTbl) 0) ((Core_dEval.v_eval Vuna_dCore.C_List_Nil) dtb__218))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_annotTyOf env) binders) (Core_dTerm.C_Term_TGlobal (g)))
  | _ -> failwith "DT: impossible branch"
)))

# 456 "Vuna/Compiler/Lowering/TypeRender.vuna"
let v_annotCalleeTy = (fun (mc0 : Lowering_dContext.t_LwEnv) (mc1 : Vuna_dIr_dModel.t_IrBinder Vuna_dCore.t_List) (mc2 : Core_dTerm.t_Term) -> (match mc2 with
  | Core_dTerm.C_Term_TApp (dtb__219, dtb__220, dtb__221, dtb__222) -> (let nd_uscrut7 = (v_flattenAnnotAppRig mc2) in (match nd_uscrut7 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__223; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__224 } -> (match dtb__223 with
  | Core_dTerm.C_Term_TGlobal (dtb__225) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__225) (mc0).Lowering_dContext.f_LwEnv_lwDataTbl) then (((v_annotTyOf mc0) mc1) mc2) else (match ((v_globalTyTermOf mc0) dtb__225) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__226) -> ((((v_peelPiArgsTy 256) mc0) ((Core_dEval.v_eval Vuna_dCore.C_List_Nil) dtb__226)) dtb__224)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_peelIrFuns (v_countRuntimeArgs dtb__224)) (((v_annotTyOf mc0) mc1) (Core_dTerm.C_Term_TGlobal (dtb__225))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> ((v_peelIrFuns (v_countRuntimeArgs dtb__224)) (B_dData_dMaybe.C_Maybe_Just ((((v_annotTyOfTotal mc0) mc1) dtb__223))))
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Term_TGlobal (dtb__227) -> (((v_annotGlobalTy mc0) mc1) dtb__227)
  | _ -> (((v_annotTyOf mc0) mc1) mc2)
))

# 442 "Vuna/Compiler/Lowering/TypeRender.vuna"
let v_annotRunCalleeTy = (fun (mc0 : Lowering_dContext.t_LwEnv) (mc1 : Vuna_dIr_dModel.t_IrBinder Vuna_dCore.t_List) (mc2 : Core_dTerm.t_Term) -> (match mc2 with
  | Core_dTerm.C_Term_TApp (dtb__228, dtb__229, dtb__230, dtb__231) -> (let nd_uscrut7 = (v_flattenAnnotAppRig mc2) in (match nd_uscrut7 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__232; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__233 } -> (match dtb__232 with
  | Core_dTerm.C_Term_TGlobal (dtb__234) -> (((v_annotCalleeTy mc0) mc1) mc2)
  | _ -> ((v_peelIrFuns (v_countRuntimeArgs dtb__233)) (B_dData_dMaybe.C_Maybe_Just ((((v_annotRunTyOfTotal mc0) mc1) dtb__232))))
)
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Term_TGlobal (dtb__235) -> (((v_annotGlobalTy mc0) mc1) dtb__235)
  | _ -> (((v_annotRunTyOf mc0) mc1) mc2)
))

# 593 "Vuna/Compiler/Lowering/TypeRender.vuna"
let rec v_findCtorInLocal = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtCtor Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__236, dtb__237) -> (if ((Elab_dTypes.v_dtCtorName dtb__236) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__236)) else ((v_findCtorInLocal mc0) dtb__237))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 599 "Vuna/Compiler/Lowering/TypeRender.vuna"
let v_ctorKeptFieldTys = (fun (env : Lowering_dContext.t_LwEnv) (ctor : string) -> (let nd_uscrut2 = ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) ctor) (env).Lowering_dContext.f_LwEnv_lwCtors) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__238) -> (match dtb__238 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__239; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__240 } -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__239) (env).Lowering_dContext.f_LwEnv_lwDataTbl) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Just (dtb__241) -> (match ((v_findCtorInLocal ctor) (Elab_dTypes.v_dtDataCtors dtb__241)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Just (dtb__242) -> (let levels = ((Lowering_dContext.v_lookupTyParamsIn (env).Lowering_dContext.f_LwEnv_lwTyParams) dtb__239) in ((Base_dCheck.v_bind (((((((((v_ctorFieldTys levels) (env).Lowering_dContext.f_LwEnv_lwTyParams) (env).Lowering_dContext.f_LwEnv_lwDataTbl) dtb__240) ((Lowering_dContext.v_ctorOpaqueFlagsOf (env).Lowering_dContext.f_LwEnv_lwDatas) dtb__242)) (Elab_dTypes.v_dtCtorTelescope dtb__242)) 0) ((Core_dEval.v_eval Vuna_dCore.C_List_Nil) (Elab_dTypes.v_dtCtorType dtb__242))) (Lowering_dContext.v_listLength levels))) (fun (p : (Vuna_dIr_dModel.t_IrTy Vuna_dCore.t_List, int) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_firstOf p))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)))

# 633 "Vuna/Compiler/Lowering/TypeRender.vuna"
let v_tyDeclOf = (fun (dataTbl : (string, Elab_dTypes.t_DtData) B_dContainer_dHashMap.t_HashMap) (table : (string, int Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (allDatas : Elab_dTypes.t_DtData Vuna_dCore.t_List) (unboxed : (string, Elab_dTypes.t_DtCtor, int) B_dData_dTuple.t_Tuple3 Vuna_dCore.t_List) (d : Elab_dTypes.t_DtData) -> (let levels = ((Lowering_dContext.v_lookupTyParamsIn table) (Elab_dTypes.v_dtDataName d)) in (let arity = (Lowering_dContext.v_listLength levels) in (let nd_uscrut7 = ((Elab_dRepresentation.v_lookupUnboxedInfo (Elab_dTypes.v_dtDataName d)) unboxed) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Lowering_dContext.v_hasRecordRepr d) then (let nd_uscrut9 = (Elab_dTypes.v_dtDataCtors d) in (match nd_uscrut9 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__243, dtb__244) -> (match dtb__244 with
  | Vuna_dCore.C_List_Nil -> ((Base_dCheck.v_bind (((((((((v_ctorFieldTys levels) table) dataTbl) (Elab_dRepresentation.v_ctorKeepFlags dtb__243)) ((Lowering_dContext.v_ctorOpaqueFlagsOf allDatas) dtb__243)) (Elab_dTypes.v_dtCtorTelescope dtb__243)) 0) ((Core_dEval.v_eval Vuna_dCore.C_List_Nil) (Elab_dTypes.v_dtCtorType dtb__243))) arity)) (fun (p : (Vuna_dIr_dModel.t_IrTy Vuna_dCore.t_List, int) B_dData_dTuple.t_Tuple2) -> (let fields = (Lowering_dContext.v_recordRtFields d) in (let tys = (B_dData_dTuple_dOps.v_firstOf p) in (if ((Lowering_dContext.v_listLength fields) = (Lowering_dContext.v_listLength tys)) then (Base_dDiagnostic.C_Check_OkC ((Vuna_dIr_dModel.C_IrTyDecl_IrRecordDecl ((Elab_dTypes.v_dtDataName d), (B_dData_dTuple_dOps.v_secondOf p), fields, tys)))) else (Base_dDiagnostic.v_icInternal (String.concat "" ["record `"; (Elab_dTypes.v_dtDataName d); "` has "; (string_of_int (Lowering_dContext.v_listLength fields)); " runtime fields but "; (string_of_int (Lowering_dContext.v_listLength tys)); " field types"])))))))
  | _ -> (Base_dDiagnostic.v_icInternal ("record family must have exactly one constructor: " ^ (Elab_dTypes.v_dtDataName d)))
)
  | _ -> (Base_dDiagnostic.v_icInternal ("record family must have exactly one constructor: " ^ (Elab_dTypes.v_dtDataName d)))
)) else ((Base_dCheck.v_bind (((((v_dataArityNeed dataTbl) levels) table) allDatas) (Elab_dTypes.v_dtDataCtors d))) (fun (fullArity : int) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (fun (c : Elab_dTypes.t_DtCtor) -> ((Base_dCheck.v_bind (((((((((v_ctorFieldTys levels) table) dataTbl) (Elab_dRepresentation.v_ctorKeepFlags c)) ((Lowering_dContext.v_ctorOpaqueFlagsOf allDatas) c)) (Elab_dTypes.v_dtCtorTelescope c)) 0) ((Core_dEval.v_eval Vuna_dCore.C_List_Nil) (Elab_dTypes.v_dtCtorType c))) (Lowering_dContext.v_listLength levels))) (fun (p : (Vuna_dIr_dModel.t_IrTy Vuna_dCore.t_List, int) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtCtorName c); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_firstOf p) })))))) (Elab_dTypes.v_dtDataCtors d))) (fun (ctors : (string, Vuna_dIr_dModel.t_IrTy Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Vuna_dIr_dModel.C_IrTyDecl_IrVariantDecl ((Elab_dTypes.v_dtDataName d), fullArity, ctors)))))))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__245) -> (match dtb__245 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__246; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__247 } -> ((Base_dCheck.v_bind (((((((((v_ctorFieldTys levels) table) dataTbl) (Elab_dRepresentation.v_ctorKeepFlags dtb__246)) ((Lowering_dContext.v_ctorOpaqueFlagsOf allDatas) dtb__246)) (Elab_dTypes.v_dtCtorTelescope dtb__246)) 0) ((Core_dEval.v_eval Vuna_dCore.C_List_Nil) (Elab_dTypes.v_dtCtorType dtb__246))) arity)) (fun (p : (Vuna_dIr_dModel.t_IrTy Vuna_dCore.t_List, int) B_dData_dTuple.t_Tuple2) -> (let nd_uscrut15 = (B_dData_dTuple_dOps.v_firstOf p) in (match nd_uscrut15 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__248, dtb__249) -> (match dtb__249 with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((Vuna_dIr_dModel.C_IrTyDecl_IrUnboxedDecl ((Elab_dTypes.v_dtDataName d), (B_dData_dTuple_dOps.v_secondOf p), dtb__248))))
  | _ -> (Base_dDiagnostic.v_icInternal ("unboxed constructor does not have exactly one kept field: " ^ (Elab_dTypes.v_dtCtorName dtb__246)))
)
  | _ -> (Base_dDiagnostic.v_icInternal ("unboxed constructor does not have exactly one kept field: " ^ (Elab_dTypes.v_dtCtorName dtb__246)))
))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))

# 626 "Vuna/Compiler/Lowering/TypeRender.vuna"
let rec v_tyDeclsGo = (fun (mc0 : (string, Elab_dTypes.t_DtData) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, int Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (mc2 : Elab_dTypes.t_DtData Vuna_dCore.t_List) (mc3 : (string, Elab_dTypes.t_DtCtor, int) B_dData_dTuple.t_Tuple3 Vuna_dCore.t_List) (mc4 : Elab_dTypes.t_DtData Vuna_dCore.t_List) -> (match mc4 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__250, dtb__251) -> ((Base_dCheck.v_bind (((((v_tyDeclOf mc0) mc1) mc2) mc3) dtb__250)) (fun (decl : Vuna_dIr_dModel.t_IrTyDecl) -> ((Base_dCheck.v_bind (((((v_tyDeclsGo mc0) mc1) mc2) mc3) dtb__251)) (fun (tail : Vuna_dIr_dModel.t_IrTyDecl Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Vuna_dCore.C_List__x58__x58_ (decl, tail))))))))
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 622 "Vuna/Compiler/Lowering/TypeRender.vuna"
let v_tyDeclsOf = (fun (dataTbl : (string, Elab_dTypes.t_DtData) B_dContainer_dHashMap.t_HashMap) (tyParams : (string, int Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) (unboxed : (string, Elab_dTypes.t_DtCtor, int) B_dData_dTuple.t_Tuple3 Vuna_dCore.t_List) (allDatas : Elab_dTypes.t_DtData Vuna_dCore.t_List) (subset : Elab_dTypes.t_DtData Vuna_dCore.t_List) -> (((((v_tyDeclsGo dataTbl) tyParams) allDatas) unboxed) subset))

# 667 "Vuna/Compiler/Lowering/TypeRender.vuna"
let v_tyDeclTys = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrTyDecl_IrUnboxedDecl (dtb__252, dtb__253, dtb__254) -> (Vuna_dCore.C_List__x58__x58_ (dtb__254, Vuna_dCore.C_List_Nil))
  | Vuna_dIr_dModel.C_IrTyDecl_IrRecordDecl (dtb__255, dtb__256, dtb__257, dtb__258) -> dtb__258
  | Vuna_dIr_dModel.C_IrTyDecl_IrVariantDecl (dtb__259, dtb__260, dtb__261) -> ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) dtb__261)
  | _ -> failwith "DT: impossible branch"
))

# 676 "Vuna/Compiler/Lowering/TypeRender.vuna"
let rec v_foldlTyNames = (fun (mc0 : Vuna_dIr_dModel.t_IrTy Vuna_dCore.t_List) (mc1 : string Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__262, dtb__263) -> ((v_foldlTyNames dtb__263) ((v_tyNamesInto dtb__262) mc1))
  | Vuna_dCore.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))
# 680 "Vuna/Compiler/Lowering/TypeRender.vuna"
and v_tyNamesInto = (fun (mc0 : Vuna_dIr_dModel.t_IrTy) (mc1 : string Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__264, dtb__265) -> ((v_foldlTyNames dtb__265) ((Lowering_dContext.v_pushDep dtb__264) mc1))
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__266, dtb__267) -> ((v_tyNamesInto dtb__267) ((v_tyNamesInto dtb__266) mc1))
  | Vuna_dIr_dModel.C_IrTy_IrTyRef (dtb__268) -> ((v_tyNamesInto dtb__268) mc1)
  | Vuna_dIr_dModel.C_IrTy_IrTyArray (dtb__269) -> ((v_tyNamesInto dtb__269) mc1)
  | Vuna_dIr_dModel.C_IrTy_IrTyOpaque -> mc1
  | Vuna_dIr_dModel.C_IrTy_IrTyFloat -> mc1
  | Vuna_dIr_dModel.C_IrTy_IrTyBool -> mc1
  | Vuna_dIr_dModel.C_IrTy_IrTyStr -> mc1
  | Vuna_dIr_dModel.C_IrTy_IrTyInt -> mc1
  | Vuna_dIr_dModel.C_IrTy_IrTyVar (dtb__270) -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 672 "Vuna/Compiler/Lowering/TypeRender.vuna"
let rec v_tyDeclRefsGo = (fun (mc0 : Vuna_dIr_dModel.t_IrTy Vuna_dCore.t_List Vuna_dCore.t_List) (mc1 : string Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__271, dtb__272) -> ((v_tyDeclRefsGo dtb__272) ((v_foldlTyNames dtb__271) mc1))
  | Vuna_dCore.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 664 "Vuna/Compiler/Lowering/TypeRender.vuna"
let v_tyDeclRefs = (fun (decls : Vuna_dIr_dModel.t_IrTyDecl Vuna_dCore.t_List) -> ((v_tyDeclRefsGo ((B_dData_dList.v_map v_tyDeclTys) decls)) Vuna_dCore.C_List_Nil))
