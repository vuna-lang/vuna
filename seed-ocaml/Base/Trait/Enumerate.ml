open Vuna_runtime
type 'a0 t_Enumerate = C_Enumerate_Enumerate of ('a0 B_dData_dList.t_List)

# 13 "Base/Trait/Enumerate.vuna"
let v_allValues = (fun _ud -> (match _ud with
  | C_Enumerate_Enumerate (dtb__0) -> dtb__0
  | _ -> failwith "DT: impossible branch"
))
