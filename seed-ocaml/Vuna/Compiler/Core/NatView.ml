open Vuna_runtime
type t_NatView = C_NatView_NatZero | C_NatView_NatSucc of (Core_dTerm.t_Value) | C_NatView_NatStuck

# 32 "Vuna/Compiler/Core/NatView.vuna"
let v_natCtorView = (fun (c : string) (args : Core_dTerm.t_Value B_dData_dList.t_List) -> (if (c = Base_dIntrinsics.v_natZeroCtor) then (match args with
  | B_dData_dList.C_List_Nil -> C_NatView_NatZero
  | _ -> C_NatView_NatStuck
) else (if (c = Base_dIntrinsics.v_natSuccCtor) then (let nd_uscrut2 = args in (match nd_uscrut2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (match dtb__1 with
  | B_dData_dList.C_List_Nil -> (C_NatView_NatSucc (dtb__0))
  | _ -> C_NatView_NatStuck
)
  | _ -> C_NatView_NatStuck
)) else C_NatView_NatStuck)))

# 46 "Vuna/Compiler/Core/NatView.vuna"
let v_isNatSuccHead = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__2) -> (match dtb__2 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__3, dtb__4) -> (match dtb__4 with
  | B_dData_dList.C_List_Nil -> (dtb__3 = Base_dIntrinsics.v_natSuccCtor)
  | _ -> false
)
  | _ -> false
)
  | Core_dTerm.C_Value_VCon (dtb__5, dtb__6) -> (match dtb__6 with
  | B_dData_dList.C_List_Nil -> (dtb__5 = Base_dIntrinsics.v_natSuccCtor)
  | _ -> false
)
  | _ -> false
))

# 22 "Vuna/Compiler/Core/NatView.vuna"
let v_natView = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VApp (dtb__7, dtb__8) -> (if (v_isNatSuccHead dtb__7) then (C_NatView_NatSucc (dtb__8)) else C_NatView_NatStuck)
  | Core_dTerm.C_Value_VNeutral (dtb__9) -> (match dtb__9 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__10, dtb__11) -> ((v_natCtorView dtb__10) dtb__11)
  | Core_dTerm.C_Neutral_NVar (dtb__12, dtb__13, dtb__14) -> C_NatView_NatStuck
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VCon (dtb__15, dtb__16) -> ((v_natCtorView dtb__15) dtb__16)
  | Core_dTerm.C_Value_VNat (dtb__17) -> (if (dtb__17 <= 0) then C_NatView_NatZero else (C_NatView_NatSucc ((Core_dTerm.C_Value_VNat ((dtb__17 - 1))))))
  | _ -> C_NatView_NatStuck
))

# 52 "Vuna/Compiler/Core/NatView.vuna"
let v_natCtorOf = (fun (mc0 : t_NatView) -> (match mc0 with
  | C_NatView_NatStuck -> B_dData_dMaybe.C_Maybe_Nothing
  | C_NatView_NatSucc (dtb__18) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Base_dIntrinsics.v_natSuccCtor; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.C_List__x58__x58_ (dtb__18, B_dData_dList.C_List_Nil)) }))
  | C_NatView_NatZero -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Base_dIntrinsics.v_natZeroCtor; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }))
  | _ -> failwith "DT: impossible branch"
))

# 62 "Vuna/Compiler/Core/NatView.vuna"
let v_natLiteralMax = 4611686018427387903

# 65 "Vuna/Compiler/Core/NatView.vuna"
let v_natLiteralNext = (fun (n : int) -> (if (n >= v_natLiteralMax) then v_natLiteralMax else (n + 1)))

# 71 "Vuna/Compiler/Core/NatView.vuna"
let rec v_natTermGo = (fun (fuel : int) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match (Core_dTerm.v_flattenTermApp t) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__19; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__20 } -> (match dtb__19 with
  | Core_dTerm.C_Term_TNat (dtb__21) -> (B_dData_dMaybe.C_Maybe_Just (dtb__21))
  | Core_dTerm.C_Term_TCon (dtb__22, dtb__23) -> (((v_natTermArgs (fuel - 1)) dtb__22) ((B_dData_dList.v_append dtb__23) dtb__20))
  | Core_dTerm.C_Term_TGlobal (dtb__24) -> (((v_natTermArgs (fuel - 1)) dtb__24) dtb__20)
  | Core_dTerm.C_Term_TVar (dtb__25, dtb__26, dtb__27) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TMeta (dtb__28) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TType (dtb__29) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TPi (dtb__30, dtb__31, dtb__32, dtb__33, dtb__34) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TLam (dtb__35, dtb__36, dtb__37, dtb__38, dtb__39) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TApp (dtb__40, dtb__41, dtb__42, dtb__43) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TMk (dtb__44, dtb__45) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TCase (dtb__46, dtb__47) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TProj (dtb__48, dtb__49, dtb__50, dtb__51, dtb__52) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TRecUpd (dtb__53, dtb__54, dtb__55, dtb__56, dtb__57) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TInt (dtb__58) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TStr (dtb__59) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TBool (dtb__60) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TIf (dtb__61, dtb__62, dtb__63) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TFloat (dtb__64) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Term_TRecord (dtb__65, dtb__66) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 99 "Vuna/Compiler/Core/NatView.vuna"
and v_natTermArgs = (fun (fuel : int) (c : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (c = Base_dIntrinsics.v_natZeroCtor) then (match args with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (0))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else (if (c = Base_dIntrinsics.v_natSuccCtor) then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__67, dtb__68) -> (match dtb__67 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__69; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__70 } -> (match dtb__68 with
  | B_dData_dList.C_List_Nil -> (match ((v_natTermGo fuel) dtb__69) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__71) -> (B_dData_dMaybe.C_Maybe_Just ((v_natLiteralNext dtb__71)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 68 "Vuna/Compiler/Core/NatView.vuna"
let v_natTermValue = (fun (t : Core_dTerm.t_Term) -> ((v_natTermGo 1000000) t))
