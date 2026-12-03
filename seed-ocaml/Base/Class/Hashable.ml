open Vuna_runtime
type 'a0 t_Hashable = C_Hashable_Hashable of (('a0) -> int)

# 19 "Base/Class/Hashable.vuna"
let v_hash = (fun _ud x0 -> (match _ud with
  | C_Hashable_Hashable (dtb__0) -> (dtb__0 x0)
  | _ -> failwith "DT: impossible branch"
))

# 23 "Base/Class/Hashable.vuna"
let v__uhashMix = (fun (x : int) -> (let a = ((B_dData_dBits.v_bxor x) ((B_dData_dBits.v_shr x) 30)) in (let b = (a * 3935559000370003845) in (let c = ((B_dData_dBits.v_bxor b) ((B_dData_dBits.v_shr b) 27)) in (let d = (c * 2862933555777941757) in ((B_dData_dBits.v_bxor d) ((B_dData_dBits.v_shr d) 31)))))))

# 33 "Base/Class/Hashable.vuna"
let v_hashStr = (fun (s : string) -> (v__uhashMix (dtp_strHash s)))

# 37 "Base/Class/Hashable.vuna"
let v_hashCombine = (fun (a : int) (b : int) -> (v__uhashMix ((a * 31) + b)))
