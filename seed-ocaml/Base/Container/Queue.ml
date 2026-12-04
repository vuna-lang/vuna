open Vuna_runtime
type 'a0 t_Queue = { f_Queue_queueFront : 'a0 B_dData_dList.t_List; f_Queue_queueBack : 'a0 B_dData_dList.t_List; f_Queue_queueCount : int }

# 97 "Base/Container/Queue.vuna"
let v_Functor_ucb3149af90c98a8e_uBase_x36_46_x36_Container_x36_46_x36_Queue_x36_46_x36_Queue = (B_dClass_dFunctor.C_Functor_Functor (((Obj.magic (fun mc0 mc1 -> (match mc1 with
  | { f_Queue_queueFront = dtb__0; f_Queue_queueBack = dtb__1; f_Queue_queueCount = dtb__2 } -> { f_Queue_queueFront = ((B_dData_dList.v_map mc0) dtb__0); f_Queue_queueBack = ((B_dData_dList.v_map mc0) dtb__1); f_Queue_queueCount = dtb__2 }
  | _ -> failwith "DT: impossible branch"
))) : Obj.t)))

# 32 "Base/Container/Queue.vuna"
let rec v_revOnto = (fun mc0 mc1 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__3, dtb__4) -> ((v_revOnto dtb__4) (B_dData_dList.C_List__x58__x58_ (dtb__3, mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 37 "Base/Container/Queue.vuna"
let v_appendLists = (fun xs ys -> ((v_revOnto ((v_revOnto xs) B_dData_dList.C_List_Nil)) ys))

# 45 "Base/Container/Queue.vuna"
let rec v_lenIntGo = (fun (mc0 : int) mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__5, dtb__6) -> ((v_lenIntGo (mc0 + 1)) dtb__6)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 41 "Base/Container/Queue.vuna"
let v_lenInt = (fun xs -> ((v_lenIntGo 0) xs))

# 50 "Base/Container/Queue.vuna"
let v_empty = { f_Queue_queueFront = B_dData_dList.C_List_Nil; f_Queue_queueBack = B_dData_dList.C_List_Nil; f_Queue_queueCount = 0 }

# 54 "Base/Container/Queue.vuna"
let v_push = (fun mc0 mc1 -> (match mc1 with
  | { f_Queue_queueFront = dtb__7; f_Queue_queueBack = dtb__8; f_Queue_queueCount = dtb__9 } -> { f_Queue_queueFront = dtb__7; f_Queue_queueBack = (B_dData_dList.C_List__x58__x58_ (mc0, dtb__8)); f_Queue_queueCount = (dtb__9 + 1) }
  | _ -> failwith "DT: impossible branch"
))

# 58 "Base/Container/Queue.vuna"
let rec v_pushAll = (fun mc0 mc1 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__10, dtb__11) -> ((v_pushAll dtb__11) ((v_push dtb__10) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 63 "Base/Container/Queue.vuna"
let v_pop = (fun mc0 -> (match mc0 with
  | { f_Queue_queueFront = dtb__12; f_Queue_queueBack = dtb__13; f_Queue_queueCount = dtb__14 } -> (match dtb__12 with
  | B_dData_dList.C_List_Nil -> (match (B_dData_dList.v_reverse dtb__13) with
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dList.C_List__x58__x58_ (dtb__15, dtb__16) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__15; B_dData_dTuple.f_Tuple2_t2_u1 = { f_Queue_queueFront = dtb__16; f_Queue_queueBack = B_dData_dList.C_List_Nil; f_Queue_queueCount = (dtb__14 - 1) } }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List__x58__x58_ (dtb__17, dtb__18) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__17; B_dData_dTuple.f_Tuple2_t2_u1 = { f_Queue_queueFront = dtb__18; f_Queue_queueBack = dtb__13; f_Queue_queueCount = (dtb__14 - 1) } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 71 "Base/Container/Queue.vuna"
let v_peek = (fun mc0 -> (match mc0 with
  | { f_Queue_queueFront = dtb__19; f_Queue_queueBack = dtb__20; f_Queue_queueCount = dtb__21 } -> (match dtb__19 with
  | B_dData_dList.C_List_Nil -> (match (B_dData_dList.v_reverse dtb__20) with
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dList.C_List__x58__x58_ (dtb__22, dtb__23) -> (B_dData_dMaybe.C_Maybe_Just (dtb__22))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List__x58__x58_ (dtb__24, dtb__25) -> (B_dData_dMaybe.C_Maybe_Just (dtb__24))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 79 "Base/Container/Queue.vuna"
let v_isEmpty = (fun mc0 -> (match mc0 with
  | { f_Queue_queueFront = dtb__26; f_Queue_queueBack = dtb__27; f_Queue_queueCount = dtb__28 } -> (dtb__28 = 0)
  | _ -> failwith "DT: impossible branch"
))

# 83 "Base/Container/Queue.vuna"
let v_size = (fun mc0 -> (match mc0 with
  | { f_Queue_queueFront = dtb__29; f_Queue_queueBack = dtb__30; f_Queue_queueCount = dtb__31 } -> (bi_natFromInt dtb__31)
  | _ -> failwith "DT: impossible branch"
))

# 87 "Base/Container/Queue.vuna"
let v_fromList = (fun xs -> { f_Queue_queueFront = xs; f_Queue_queueBack = B_dData_dList.C_List_Nil; f_Queue_queueCount = (v_lenInt xs) })

# 91 "Base/Container/Queue.vuna"
let v_toList = (fun mc0 -> (match mc0 with
  | { f_Queue_queueFront = dtb__32; f_Queue_queueBack = dtb__33; f_Queue_queueCount = dtb__34 } -> ((v_appendLists dtb__32) (B_dData_dList.v_reverse dtb__33))
  | _ -> failwith "DT: impossible branch"
))

# 94 "Base/Container/Queue.vuna"
let v_Show_u5d50346ebccee41e_uBase_x36_46_x36_Container_x36_46_x36_Queue_x36_46_x36_Queue_ua = (fun _uctx0 -> (B_dClass_dShow.C_Show_Show ((fun q -> ("fromList " ^ ((B_dClass_dShow.v_show (B_dData_dList.v_Show_u5d50346ebccee41e_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua _uctx0)) (v_toList q)))))))

# 100 "Base/Container/Queue.vuna"
let v_Foldable_u70ed3c8bd287bf69_uBase_x36_46_x36_Container_x36_46_x36_Queue_x36_46_x36_Queue = (B_dClass_dFoldable.C_Foldable_Foldable (((Obj.magic (fun f z q -> (((B_dData_dList.v_foldr f) z) (v_toList q)))) : Obj.t)))

# 24 "Base/Container/Queue.vuna"
let v_queueFront = (fun p -> (match p with
  | { f_Queue_queueFront = dtb__35; f_Queue_queueBack = dtb__36; f_Queue_queueCount = dtb__37 } -> dtb__35
  | _ -> failwith "DT: impossible branch"
))

# 26 "Base/Container/Queue.vuna"
let v_queueBack = (fun p -> (match p with
  | { f_Queue_queueFront = dtb__38; f_Queue_queueBack = dtb__39; f_Queue_queueCount = dtb__40 } -> dtb__39
  | _ -> failwith "DT: impossible branch"
))

# 28 "Base/Container/Queue.vuna"
let v_queueCount = (fun p -> (match p with
  | { f_Queue_queueFront = dtb__41; f_Queue_queueBack = dtb__42; f_Queue_queueCount = dtb__43 } -> dtb__43
  | _ -> failwith "DT: impossible branch"
))
