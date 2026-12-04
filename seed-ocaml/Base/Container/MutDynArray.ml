open Vuna_runtime
type 'a0 t_MutDynArray = (Obj.t ref)

# 23 "Base/Container/MutDynArray.vuna"
let v_raw = (fun mc0 -> (let dtb__0 = mc0 in dtb__0))

# 27 "Base/Container/MutDynArray.vuna"
let v_new = (let dtb_u_u8 = (dtp_dynNew 0) in (Obj.repr ((fun (dtb_u_u9 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u8))))

# 31 "Base/Container/MutDynArray.vuna"
let v_get = (fun dtb_u_u13 (dtb_u_u14 : int) -> (B_dEffect_dCore.v_raise (((fun dtio_0 dtio_1 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_dynGet dtio_0 dtio_1)) (v_raw dtb_u_u13)) dtb_u_u14)))

# 31 "Base/Container/MutDynArray.vuna"
let v_get_u_udirect = (fun m (i : int) _u_ueffTok -> ((Obj.magic (B_dEffect_dCore.v_raise (((fun dtio_0 dtio_1 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_dynGet dtio_0 dtio_1)) (v_raw m)) i))) _u_ueffTok))

# 35 "Base/Container/MutDynArray.vuna"
let v_set = (fun dtb_u_u18 (dtb_u_u19 : int) dtb_u_u20 -> (Obj.repr ((fun (dtb_u_u25 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u28 = ((B_dEffect_dCore.v_raise_u_udirect ((((fun dtio_0 dtio_1 dtio_2 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_dynSet dtio_0 dtio_1 dtio_2)) (v_raw dtb_u_u18)) dtb_u_u19) dtb_u_u20)) dtb_u_u25) in (let dtb_u_u30 = B_dData_dUnit.C_Unit_MkUnit in dtb_u_u30))))))

# 35 "Base/Container/MutDynArray.vuna"
let v_set_u_udirect = (fun m (i : int) v _u_ueffTok -> (let dtb_u_u28 = ((B_dEffect_dCore.v_raise_u_udirect ((((fun dtio_0 dtio_1 dtio_2 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_dynSet dtio_0 dtio_1 dtio_2)) (v_raw m)) i) v)) _u_ueffTok) in (let dtb_u_u30 = B_dData_dUnit.C_Unit_MkUnit in dtb_u_u30)))

# 42 "Base/Container/MutDynArray.vuna"
let v_push = (fun dtb_u_u35 dtb_u_u36 -> (Obj.repr ((fun (dtb_u_u41 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u44 = ((B_dEffect_dCore.v_raise_u_udirect (((fun dtio_0 dtio_1 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_dynPush dtio_0 dtio_1)) (v_raw dtb_u_u35)) dtb_u_u36)) dtb_u_u41) in (let dtb_u_u46 = B_dData_dUnit.C_Unit_MkUnit in dtb_u_u46))))))

# 42 "Base/Container/MutDynArray.vuna"
let v_push_u_udirect = (fun m v _u_ueffTok -> (let dtb_u_u44 = ((B_dEffect_dCore.v_raise_u_udirect (((fun dtio_0 dtio_1 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_dynPush dtio_0 dtio_1)) (v_raw m)) v)) _u_ueffTok) in (let dtb_u_u46 = B_dData_dUnit.C_Unit_MkUnit in dtb_u_u46)))

# 49 "Base/Container/MutDynArray.vuna"
let v_size = (fun dtb_u_u51 -> (let dtb_u_u53 = (bi_natFromInt (dtp_dynLen (v_raw dtb_u_u51))) in (Obj.repr ((fun (dtb_u_u54 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u53)))))

# 49 "Base/Container/MutDynArray.vuna"
let v_size_u_udirect = (fun m _u_ueffTok -> (let dtb_u_u53 = (bi_natFromInt (dtp_dynLen (v_raw m))) in dtb_u_u53))

# 53 "Base/Container/MutDynArray.vuna"
let v_clear = (fun dtb_u_u58 -> (Obj.repr ((fun (dtb_u_u63 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u66 = ((B_dEffect_dCore.v_raise_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_dynClear dtio_0)) (v_raw dtb_u_u58))) dtb_u_u63) in (let dtb_u_u68 = B_dData_dUnit.C_Unit_MkUnit in dtb_u_u68))))))

# 53 "Base/Container/MutDynArray.vuna"
let v_clear_u_udirect = (fun m _u_ueffTok -> (let dtb_u_u66 = ((B_dEffect_dCore.v_raise_u_udirect ((fun dtio_0 -> Obj.repr (fun (_ : B_dEffect_dCore.t_EffUnit) -> dtp_dynClear dtio_0)) (v_raw m))) _u_ueffTok) in (let dtb_u_u68 = B_dData_dUnit.C_Unit_MkUnit in dtb_u_u68)))

# 67 "Base/Container/MutDynArray.vuna"
let rec v_toListFrom = (fun dtb_u_u73 (dtb_u_u74 : int) (dtb_u_u75 : int) dtb_u_u76 -> (if (dtb_u_u75 <= 0) then (let dtb_u_u78 = (B_dData_dList.v_reverse dtb_u_u76) in (Obj.repr ((fun (dtb_u_u79 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u78)))) else (Obj.repr ((fun (dtb_u_u84 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u87 = (((v_get_u_udirect dtb_u_u73) (bi_natFromInt dtb_u_u74)) dtb_u_u84) in ((Obj.magic ((((v_toListFrom dtb_u_u73) (dtb_u_u74 + 1)) (dtb_u_u75 - 1)) (B_dData_dList.C_List__x58__x58_ (dtb_u_u87, dtb_u_u76)))) dtb_u_u84)))))))
# 67 "Base/Container/MutDynArray.vuna"
and v_toListFrom_u_udirect = (fun m (i : int) (k : int) acc _u_ueffTok -> (if (k <= 0) then (let dtb_u_u78 = (B_dData_dList.v_reverse acc) in dtb_u_u78) else (let dtb_u_u87 = (((v_get_u_udirect m) (bi_natFromInt i)) _u_ueffTok) in ((Obj.magic ((((v_toListFrom m) (i + 1)) (k - 1)) (B_dData_dList.C_List__x58__x58_ (dtb_u_u87, acc)))) _u_ueffTok))))

# 60 "Base/Container/MutDynArray.vuna"
let v_toList = (fun dtb_u_u91 -> (Obj.repr ((fun (dtb_u_u96 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u99 = ((v_size_u_udirect dtb_u_u91) dtb_u_u96) in ((Obj.magic ((((v_toListFrom dtb_u_u91) 0) dtb_u_u99) B_dData_dList.C_List_Nil)) dtb_u_u96))))))

# 60 "Base/Container/MutDynArray.vuna"
let v_toList_u_udirect = (fun m _u_ueffTok -> (let dtb_u_u99 = ((v_size_u_udirect m) _u_ueffTok) in ((Obj.magic ((((v_toListFrom m) 0) dtb_u_u99) B_dData_dList.C_List_Nil)) _u_ueffTok)))

# 77 "Base/Container/MutDynArray.vuna"
let v_withMutDynArray = (fun body -> (B_dEffect_dCore.v_dropEffHead (body (dtp_dynNew 0))))

# 77 "Base/Container/MutDynArray.vuna"
let v_withMutDynArray_u_udirect = (fun body _u_ueffTok -> ((Obj.magic (B_dEffect_dCore.v_dropEffHead (body (dtp_dynNew 0)))) _u_ueffTok))

# 81 "Base/Container/MutDynArray.vuna"
let v_withMutDynArrayPure = (fun body -> (B_dEffect_dCore.v_runPure (v_withMutDynArray body)))
