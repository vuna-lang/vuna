open Vuna_runtime
type t_Scope = C_Scope_MkScope
and ('a0, 'a1) t_ScopedRead = C_ScopedRead_MkScopedRead of ('a0) * ('a1)

# 17 "Base/Container/Scope.vuna"
let v_withScope = (fun body -> (body C_Scope_MkScope))
