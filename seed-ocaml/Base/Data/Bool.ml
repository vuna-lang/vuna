open Vuna_runtime
# 43 "@builtin/Base.Data.Bool.vuna"
let v_Show_u5d50346ebccee41e_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool = (B_dClass_dShow.C_Show_Show ((fun b -> (if b then "True" else "False"))))

# 47 "@builtin/Base.Data.Bool.vuna"
let v_Hashable_u6a959e8f52297980_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool = (B_dClass_dHashable.C_Hashable_Hashable ((fun b -> (if b then 1 else 0))))

# 19 "@builtin/Base.Data.Bool.vuna"
let v_not = (fun (mc0 : bool) -> (if mc0 then false else true))

# 24 "@builtin/Base.Data.Bool.vuna"
let v_and = (fun (mc0 : bool) (mc1 : bool) -> (if mc0 then mc1 else false))

# 29 "@builtin/Base.Data.Bool.vuna"
let v_or = (fun (mc0 : bool) (mc1 : bool) -> (if mc0 then true else mc1))

# 34 "@builtin/Base.Data.Bool.vuna"
let v_xor = (fun (mc0 : bool) (mc1 : bool) -> (if mc0 then (v_not mc1) else mc1))

# 39 "@builtin/Base.Data.Bool.vuna"
let v_bool = (fun mc0 mc1 (mc2 : bool) -> (if mc2 then mc1 else mc0))
