open Vuna_runtime
# 10 "Base/Data/Tuple/Ops.vuna"
let v_firstOf = (fun mc0 -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1 } -> dtb__0
  | _ -> failwith "DT: impossible branch"
))

# 14 "Base/Data/Tuple/Ops.vuna"
let v_secondOf = (fun mc0 -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__3 } -> dtb__3
  | _ -> failwith "DT: impossible branch"
))
