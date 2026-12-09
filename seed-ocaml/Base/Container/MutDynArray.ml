open Vuna_runtime
type 'a0 t_MutDynArray = (Obj.t ref)
and 'a0 t_Scoped = (Obj.t ref)

# 26 "Base/Container/MutDynArray.vuna"
let v_raw = (fun mc0 -> (let dtb__0 = mc0 in dtb__0))

# 30 "Base/Container/MutDynArray.vuna"
let v_new = (let dtb_u_u8 = (dtp_dynNew 0) in (Obj.repr ((fun dtb_u_u9 -> dtb_u_u8))))

# 34 "Base/Container/MutDynArray.vuna"
let v_get = (fun dtb_u_u13 (dtb_u_u14 : int) -> (Core.v_raise (((fun dtio_0 dtio_1 -> Obj.repr (fun (_ : Core.t_EffUnit) -> dtp_dynGet dtio_0 dtio_1)) (v_raw dtb_u_u13)) dtb_u_u14)))

# 34 "Base/Container/MutDynArray.vuna"
let v_get_u_udirect = (fun m (i : int) _u_ueffTok -> ((dtp_dynGet (v_raw m)) i))

# 38 "Base/Container/MutDynArray.vuna"
let v_set = (fun dtb_u_u18 (dtb_u_u19 : int) dtb_u_u20 -> (Obj.repr ((fun dtb_u_u25 -> (let dtb_u_u28 = (((dtp_dynSet (v_raw dtb_u_u18)) dtb_u_u19) dtb_u_u20) in (let dtb_u_u30 = Core.C_Unit_MkUnit in dtb_u_u30))))))

# 38 "Base/Container/MutDynArray.vuna"
let v_set_u_udirect = (fun m (i : int) v _u_ueffTok -> (let dtb_u_u28 = (((dtp_dynSet (v_raw m)) i) v) in (let dtb_u_u30 = Core.C_Unit_MkUnit in dtb_u_u30)))

# 45 "Base/Container/MutDynArray.vuna"
let v_push = (fun dtb_u_u35 dtb_u_u36 -> (Obj.repr ((fun dtb_u_u41 -> (let dtb_u_u44 = ((dtp_dynPush (v_raw dtb_u_u35)) dtb_u_u36) in (let dtb_u_u46 = Core.C_Unit_MkUnit in dtb_u_u46))))))

# 45 "Base/Container/MutDynArray.vuna"
let v_push_u_udirect = (fun m v _u_ueffTok -> (let dtb_u_u44 = ((dtp_dynPush (v_raw m)) v) in (let dtb_u_u46 = Core.C_Unit_MkUnit in dtb_u_u46)))

# 52 "Base/Container/MutDynArray.vuna"
let v_size = (fun dtb_u_u51 -> (let dtb_u_u53 = (bi_natFromInt (dtp_dynLen (v_raw dtb_u_u51))) in (Obj.repr ((fun dtb_u_u54 -> dtb_u_u53)))))

# 52 "Base/Container/MutDynArray.vuna"
let v_size_u_udirect = (fun m _u_ueffTok -> (let dtb_u_u53 = (bi_natFromInt (dtp_dynLen (v_raw m))) in dtb_u_u53))

# 56 "Base/Container/MutDynArray.vuna"
let v_clear = (fun dtb_u_u58 -> (Obj.repr ((fun dtb_u_u63 -> (let dtb_u_u66 = (dtp_dynClear (v_raw dtb_u_u58)) in (let dtb_u_u68 = Core.C_Unit_MkUnit in dtb_u_u68))))))

# 56 "Base/Container/MutDynArray.vuna"
let v_clear_u_udirect = (fun m _u_ueffTok -> (let dtb_u_u66 = (dtp_dynClear (v_raw m)) in (let dtb_u_u68 = Core.C_Unit_MkUnit in dtb_u_u68)))

# 70 "Base/Container/MutDynArray.vuna"
let rec v_toListFrom = (fun dtb_u_u73 (dtb_u_u74 : int) (dtb_u_u75 : int) dtb_u_u76 -> (if (dtb_u_u75 <= 0) then (let dtb_u_u78 = (B_dData_dList.v_reverse dtb_u_u76) in (Obj.repr ((fun dtb_u_u79 -> dtb_u_u78)))) else (Obj.repr ((fun dtb_u_u84 -> (let dtb_u_u87 = (((v_get_u_udirect dtb_u_u73) (bi_natFromInt dtb_u_u74)) dtb_u_u84) in (((((v_toListFrom_u_udirect dtb_u_u73) (dtb_u_u74 + 1)) (dtb_u_u75 - 1)) (Core.C_List__x58__x58_ (dtb_u_u87, dtb_u_u76))) dtb_u_u84)))))))
# 70 "Base/Container/MutDynArray.vuna"
and v_toListFrom_u_udirect = (fun m (i : int) (k : int) acc _u_ueffTok -> (if (k <= 0) then (let dtb_u_u78 = (B_dData_dList.v_reverse acc) in dtb_u_u78) else (let dtb_u_u87 = (((v_get_u_udirect m) (bi_natFromInt i)) _u_ueffTok) in (((((v_toListFrom_u_udirect m) (i + 1)) (k - 1)) (Core.C_List__x58__x58_ (dtb_u_u87, acc))) _u_ueffTok))))

# 63 "Base/Container/MutDynArray.vuna"
let v_toList = (fun dtb_u_u91 -> (Obj.repr ((fun dtb_u_u96 -> (let dtb_u_u99 = ((v_size_u_udirect dtb_u_u91) dtb_u_u96) in (((((v_toListFrom_u_udirect dtb_u_u91) 0) dtb_u_u99) Core.C_List_Nil) dtb_u_u96))))))

# 63 "Base/Container/MutDynArray.vuna"
let v_toList_u_udirect = (fun m _u_ueffTok -> (let dtb_u_u99 = ((v_size_u_udirect m) _u_ueffTok) in (((((v_toListFrom_u_udirect m) 0) dtb_u_u99) Core.C_List_Nil) _u_ueffTok)))

# 80 "Base/Container/MutDynArray.vuna"
let v_withMutDynArray = (fun body -> (Core.v_dropEffHead (body (dtp_dynNew 0))))

# 80 "Base/Container/MutDynArray.vuna"
let v_withMutDynArray_u_udirect = (fun body _u_ueffTok -> ((Core.v_dropEffHead_u_udirect (body (dtp_dynNew 0))) _u_ueffTok))

# 84 "Base/Container/MutDynArray.vuna"
let v_withMutDynArrayPure = (fun body -> (Core.v_runPure (v_withMutDynArray body)))

# 96 "Base/Container/MutDynArray.vuna"
let v_newScoped = (fun (_u : B_dContainer_dScope.t_Scope) -> (dtp_dynNew 0))

# 92 "Base/Container/MutDynArray.vuna"
let v_withScoped = (fun body -> (B_dContainer_dScope.v_withScope (fun (s : B_dContainer_dScope.t_Scope) -> (body (v_newScoped s)))))

# 100 "Base/Container/MutDynArray.vuna"
let v_getScoped = (fun dtb_u_u118 (dtb_u_u119 : int) -> (let dtb_u_u120 = dtb_u_u118 in (B_dContainer_dScope.C_ScopedRead_MkScopedRead (dtb_u_u120, (Core.v_runPure (((fun dtio_0 dtio_1 -> Obj.repr (fun (_ : Core.t_EffUnit) -> dtp_dynGet dtio_0 dtio_1)) dtb_u_u120) dtb_u_u119))))))

# 106 "Base/Container/MutDynArray.vuna"
let v_setScoped = (fun dtb_u_u123 (dtb_u_u124 : int) dtb_u_u125 -> (let dtb_u_u126 = dtb_u_u123 in (let dtb_u_u127 = (Core.v_runPure ((((fun dtio_0 dtio_1 dtio_2 -> Obj.repr (fun (_ : Core.t_EffUnit) -> dtp_dynSet dtio_0 dtio_1 dtio_2)) dtb_u_u126) dtb_u_u124) dtb_u_u125)) in dtb_u_u126)))

# 115 "Base/Container/MutDynArray.vuna"
let v_pushScoped = (fun dtb_u_u130 dtb_u_u131 -> (let dtb_u_u132 = dtb_u_u130 in (let dtb_u_u133 = (Core.v_runPure (((fun dtio_0 dtio_1 -> Obj.repr (fun (_ : Core.t_EffUnit) -> dtp_dynPush dtio_0 dtio_1)) dtb_u_u132) dtb_u_u131)) in dtb_u_u132)))

# 124 "Base/Container/MutDynArray.vuna"
let v_sizeScoped = (fun h -> (let dtb__14 = h in (B_dContainer_dScope.C_ScopedRead_MkScopedRead (dtb__14, (bi_natFromInt (dtp_dynLen dtb__14))))))

# 130 "Base/Container/MutDynArray.vuna"
let v_clearScoped = (fun dtb_u_u140 -> (let dtb_u_u141 = dtb_u_u140 in (let dtb_u_u142 = (Core.v_runPure ((fun dtio_0 -> Obj.repr (fun (_ : Core.t_EffUnit) -> dtp_dynClear dtio_0)) dtb_u_u141)) in dtb_u_u141)))

# 139 "Base/Container/MutDynArray.vuna"
let v_toArrayScoped = (fun h -> (let dtb__16 = h in (dtp_dynToArray dtb__16)))

# 151 "Base/Container/MutDynArray.vuna"
let rec v_dynToList = (fun dtb_u_u148 (dtb_u_u149 : int) (dtb_u_u150 : int) dtb_u_u151 -> (if (dtb_u_u150 <= 0) then (B_dData_dList.v_reverse dtb_u_u151) else ((((v_dynToList dtb_u_u148) (dtb_u_u149 + 1)) (dtb_u_u150 - 1)) (Core.C_List__x58__x58_ ((Core.v_runPure (((fun dtio_0 dtio_1 -> Obj.repr (fun (_ : Core.t_EffUnit) -> dtp_dynGet dtio_0 dtio_1)) dtb_u_u148) dtb_u_u149)), dtb_u_u151)))))

# 145 "Base/Container/MutDynArray.vuna"
let v_toListScoped = (fun h -> (let dtb__17 = h in ((((v_dynToList dtb__17) 0) (dtp_dynLen dtb__17)) Core.C_List_Nil)))

# 159 "Base/Container/MutDynArray.vuna"
let v_releaseScoped = (fun mc0 -> (let dtb__18 = mc0 in Core.C_Unit_MkUnit))
