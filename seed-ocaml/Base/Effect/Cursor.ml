open Vuna_runtime
type ('a0, 'a1) t_Cursor = C_Cursor_MkCursor of ('a0) * (('a0) -> ('a1 B_dData_dMaybe.t_Maybe, 'a0) B_dData_dTuple.t_Tuple2 B_dEffect_dCore.t_Eff)

# 28 "Base/Effect/Cursor.vuna"
let v_cursorOfState = (fun s step -> (C_Cursor_MkCursor (s, step)))

# 32 "Base/Effect/Cursor.vuna"
let v_next = (fun dtb_u_u9 -> (match dtb_u_u9 with
  | C_Cursor_MkCursor (dtb_u_u10, dtb_u_u11) -> (Obj.repr ((fun (dtb_u_u16 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u17 = Obj.obj ((dtb_u_u11 dtb_u_u10)) in (let dtb_u_u19 = (dtb_u_u17 dtb_u_u16) in (let dtb_u_u21 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u19); B_dData_dTuple.f_Tuple2_t2_u1 = (C_Cursor_MkCursor ((B_dData_dTuple_dOps.v_secondOf dtb_u_u19), dtb_u_u11)) } in dtb_u_u21))))))
  | _ -> failwith "DT: impossible branch"
))

# 32 "Base/Effect/Cursor.vuna"
let v_next_u_udirect = (fun mc0 _u_ueffTok -> (match mc0 with
  | C_Cursor_MkCursor (dtb_u_u10, dtb_u_u11) -> (let dtb_u_u17 = Obj.obj ((dtb_u_u11 dtb_u_u10)) in (let dtb_u_u19 = (dtb_u_u17 _u_ueffTok) in (let dtb_u_u21 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u19); B_dData_dTuple.f_Tuple2_t2_u1 = (C_Cursor_MkCursor ((B_dData_dTuple_dOps.v_secondOf dtb_u_u19), dtb_u_u11)) } in dtb_u_u21)))
  | _ -> failwith "DT: impossible branch"
))

# 39 "Base/Effect/Cursor.vuna"
let v_mapStep = (fun dtb_u_u27 dtb_u_u28 dtb_u_u29 -> (Obj.repr ((fun (dtb_u_u34 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u35 = Obj.obj ((dtb_u_u28 dtb_u_u29)) in (let dtb_u_u37 = (dtb_u_u35 dtb_u_u34) in (match dtb_u_u37 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u38; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u39 } -> (let dtb_u_u41 = { B_dData_dTuple.f_Tuple2_t2_u0 = (((B_dClass_dFunctor.v_fmap B_dData_dMaybe.v_Functor_ucb3149af90c98a8e_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) dtb_u_u27) dtb_u_u38); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u39 } in dtb_u_u41)
  | _ -> failwith "DT: impossible branch"
)))))))

# 39 "Base/Effect/Cursor.vuna"
let v_mapStep_u_udirect = (fun f step s _u_ueffTok -> (let dtb_u_u35 = Obj.obj ((step s)) in (let dtb_u_u37 = (dtb_u_u35 _u_ueffTok) in (match dtb_u_u37 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u38; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u39 } -> (let dtb_u_u41 = { B_dData_dTuple.f_Tuple2_t2_u0 = (((B_dClass_dFunctor.v_fmap B_dData_dMaybe.v_Functor_ucb3149af90c98a8e_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) f) dtb_u_u38); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u39 } in dtb_u_u41)
  | _ -> failwith "DT: impossible branch"
))))

# 36 "Base/Effect/Cursor.vuna"
let v_mapC = (fun mc0 mc1 -> (match mc1 with
  | C_Cursor_MkCursor (dtb__8, dtb__9) -> (C_Cursor_MkCursor (dtb__8, ((v_mapStep mc0) dtb__9)))
  | _ -> failwith "DT: impossible branch"
))

# 81 "Base/Effect/Cursor.vuna"
let v_Functor_ucb3149af90c98a8e_uBase_x36_46_x36_Effect_x36_46_x36_Cursor_x36_46_x36_Cursor_ur_us = (B_dClass_dFunctor.C_Functor_Functor (((Obj.magic (fun f c -> ((v_mapC f) c))) : Obj.t)))

# 49 "Base/Effect/Cursor.vuna"
let v_ofListStep = (fun dtb_u_u59 -> (match dtb_u_u59 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u60, dtb_u_u61) -> (let dtb_u_u63 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u60)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u61 } in (Obj.repr ((fun (dtb_u_u64 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u63))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u66 = { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil } in (Obj.repr ((fun (dtb_u_u67 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u66))))
  | _ -> failwith "DT: impossible branch"
))

# 49 "Base/Effect/Cursor.vuna"
let v_ofListStep_u_udirect = (fun mc0 _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u60, dtb_u_u61) -> (let dtb_u_u63 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just (dtb_u_u60)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u61 } in dtb_u_u63)
  | B_dData_dList.C_List_Nil -> (let dtb_u_u66 = { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil } in dtb_u_u66)
  | _ -> failwith "DT: impossible branch"
))

# 46 "Base/Effect/Cursor.vuna"
let v_ofList = (fun xs -> (C_Cursor_MkCursor (xs, v_ofListStep)))

# 54 "Base/Effect/Cursor.vuna"
let rec v_takeC = (fun (dtb_u_u74 : int) dtb_u_u75 -> (if (dtb_u_u74 <= 0) then (let dtb_u_u77 = { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u75 } in (Obj.repr ((fun (dtb_u_u78 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u77)))) else (Obj.repr ((fun (dtb_u_u83 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u86 = ((v_next_u_udirect dtb_u_u75) dtb_u_u83) in (match dtb_u_u86 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u87; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u88 } -> (match dtb_u_u87 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u90 = { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u88 } in dtb_u_u90)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u92) -> (let dtb_u_u100 = (((v_takeC_u_udirect (dtb_u_u74 - 1)) dtb_u_u88) dtb_u_u83) in (match dtb_u_u100 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u101; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u102 } -> (let dtb_u_u104 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u92, dtb_u_u101)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u102 } in dtb_u_u104)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))
# 54 "Base/Effect/Cursor.vuna"
and v_takeC_u_udirect = (fun (n : int) c _u_ueffTok -> (if (n <= 0) then (let dtb_u_u77 = { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = c } in dtb_u_u77) else (let dtb_u_u86 = ((v_next_u_udirect c) _u_ueffTok) in (match dtb_u_u86 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u87; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u88 } -> (match dtb_u_u87 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u90 = { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u88 } in dtb_u_u90)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u92) -> (let dtb_u_u100 = (((v_takeC_u_udirect (n - 1)) dtb_u_u88) _u_ueffTok) in (match dtb_u_u100 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u101; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u102 } -> (let dtb_u_u104 = { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb_u_u92, dtb_u_u101)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u102 } in dtb_u_u104)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 70 "Base/Effect/Cursor.vuna"
let rec v_foldC = (fun (dtb_u_u110 : int) dtb_u_u111 dtb_u_u112 dtb_u_u113 -> (if (dtb_u_u110 <= 0) then (let dtb_u_u115 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u112; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u113 } in (Obj.repr ((fun (dtb_u_u116 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u115)))) else (Obj.repr ((fun (dtb_u_u121 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u124 = ((v_next_u_udirect dtb_u_u113) dtb_u_u121) in (match dtb_u_u124 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u125; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u126 } -> (match dtb_u_u125 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u128 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u112; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u126 } in dtb_u_u128)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u130) -> ((Obj.magic ((((v_foldC (dtb_u_u110 - 1)) dtb_u_u111) ((dtb_u_u111 dtb_u_u112) dtb_u_u130)) dtb_u_u126)) dtb_u_u121)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))
# 70 "Base/Effect/Cursor.vuna"
and v_foldC_u_udirect = (fun (n : int) f acc c _u_ueffTok -> (if (n <= 0) then (let dtb_u_u115 = { B_dData_dTuple.f_Tuple2_t2_u0 = acc; B_dData_dTuple.f_Tuple2_t2_u1 = c } in dtb_u_u115) else (let dtb_u_u124 = ((v_next_u_udirect c) _u_ueffTok) in (match dtb_u_u124 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u125; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u126 } -> (match dtb_u_u125 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u128 = { B_dData_dTuple.f_Tuple2_t2_u0 = acc; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u126 } in dtb_u_u128)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u130) -> ((Obj.magic ((((v_foldC (n - 1)) f) ((f acc) dtb_u_u130)) dtb_u_u126)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
