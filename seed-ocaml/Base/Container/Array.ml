open Vuna_runtime
# 46 "Base/Container/Array.vuna"
let v_Foldable_u70ed3c8bd287bf69_uCore_x36_46_x36_Array = (B_dClass_dFoldable.C_Foldable_Foldable (((Obj.magic (fun f z a -> (((B_dContainer_dArrayCore.v_foldr f) z) a))) : Obj.t)))

# 18 "Base/Container/Array.vuna"
let v_fromDynArray = (fun m -> (dtp_dynToArray (B_dContainer_dMutDynArray.v_raw m)))

# 27 "Base/Container/Array.vuna"
let rec v_mapFrom = (fun f a out (i : int) (k : int) -> (if (k <= 0) then out else (((((v_mapFrom f) a) ((B_dContainer_dMutDynArray.v_pushScoped out) (f (
# 31 "Base/Container/Array.vuna"
try ((Array.get a) i) with dt_at_exn -> dt_at_reraise "Base/Container/Array.vuna:31:49" dt_at_exn)))) (i + 1)) (k - 1))))

# 22 "Base/Container/Array.vuna"
let v_map = (fun f a -> (B_dContainer_dMutDynArray.v_withScoped (fun out -> (B_dContainer_dMutDynArray.v_toArrayScoped (((((v_mapFrom f) a) out) 0) (Array.length a))))))

# 43 "Base/Container/Array.vuna"
let v_Functor_u1585bd5821564ec3_uCore_x36_46_x36_Array = (Core.C_Functor_Functor (((Obj.magic (fun f a -> ((v_map f) a))) : Obj.t)))

# 40 "Base/Container/Array.vuna"
let rec v_initFrom = (fun f out (i : int) (k : int) -> (if (k <= 0) then out else ((((v_initFrom f) ((B_dContainer_dMutDynArray.v_pushScoped out) (f (bi_natFromInt i)))) (i + 1)) (k - 1))))

# 35 "Base/Container/Array.vuna"
let v_init = (fun (n : int) f -> (B_dContainer_dMutDynArray.v_withScoped (fun out -> (B_dContainer_dMutDynArray.v_toArrayScoped ((((v_initFrom f) out) 0) n)))))
