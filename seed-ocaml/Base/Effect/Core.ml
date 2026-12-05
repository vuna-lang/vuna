open Vuna_runtime
type t_Named = |
and t_Row = C_Row_Nil | C_Row__x58__x58_ of (t_Row)
and t_Member = C_Member_Here | C_Member_There of (t_Member)
and t_EffUnit = C_EffUnit_MkEffUnit
and 'a0 t_Eff = Obj.t
and 'a0 t_Scoped = C_Scoped_MkScoped of ((int) -> 'a0)
and t_EffSig = C_EffSig_MkEffSig
and t_Cleanup = C_Cleanup_MkCleanup of ((int) -> int)
and 'a0 t_Rest = C_Rest_MkRestTail | C_Rest_MkRestCont of (('a0) -> 'a0 t_Control)
and 'a0 t_Control = C_Control_MkDone of ('a0) | C_Control_MkApply of (('a0) -> 'a0 t_Control) * ('a0) | C_Control_MkPerform of (int) * (int) * ('a0) * (('a0) -> 'a0 t_Control) | C_Control_MkHandle of (int) * (int) * (('a0) -> 'a0) * (('a0) -> (('a0) -> ('a0 t_Rest) -> 'a0 t_Control) -> (('a0) -> 'a0 t_Control) -> ((Obj.t t_Scoped) -> 'a0) -> 'a0 t_Control) * (('a0) -> (('a0) -> 'a0 t_Control) -> 'a0 t_Control) * (('a0) -> 'a0 t_Control) | C_Control_MkSelf of (('a0) -> (('a0) -> 'a0 t_Control) -> 'a0 t_Control) * (('a0) -> 'a0 t_Control) | C_Control_MkPushCleanup of (t_Cleanup) * (('a0) -> 'a0 t_Control) | C_Control_MkPopCleanup of (('a0) -> 'a0 t_Control) | C_Control_MkSeed of ('a0 t_MSt) * ('a0 t_Control) | C_Control_MkReturn of ('a0 t_Frame) * ('a0) | C_Control_MkKDone of ('a0 t_Frame) * ('a0) | C_Control_MkResume of ('a0 t_Frame) * (('a0) -> 'a0 t_Control) * (int) * (int) * ('a0) * ('a0 t_Rest)
and 'a0 t_Frame = C_Frame_MkFrame of (int) * (int) * (('a0) -> 'a0) * (('a0) -> (('a0) -> ('a0 t_Rest) -> 'a0 t_Control) -> (('a0) -> 'a0 t_Control) -> ((Obj.t t_Scoped) -> 'a0) -> 'a0 t_Control) * (('a0) -> (('a0) -> 'a0 t_Control) -> 'a0 t_Control) * (('a0) -> 'a0 t_Control) * ('a0 t_Frame B_dData_dMaybe.t_Maybe) * (int) * (int)
and 'a0 t_Ctx = C_Ctx_MkCtx of ('a0 t_Frame) * (('a0) -> 'a0 t_Control) * ('a0 t_Ctx B_dData_dMaybe.t_Maybe) * (int)
and t_Used = C_Used_MkUsedSmall of ((int, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) | C_Used_MkUsedBig of ((int, int) B_dContainer_dHashMap.t_HashMap)
and 'a0 t_MSt = { f_MSt_msFrames : 'a0 t_Frame B_dData_dMaybe.t_Maybe; f_MSt_msCtx : 'a0 t_Ctx B_dData_dMaybe.t_Maybe; f_MSt_msUsed : t_Used; f_MSt_msNext : int; f_MSt_msFree : int B_dData_dList.t_List; f_MSt_msEpoch : int; f_MSt_msCleanups : t_Cleanup B_dData_dList.t_List; f_MSt_msCleanDepth : int }

# 74 "Base/Effect/Core.vuna"
let v_Functor_ucb3149af90c98a8e_uBase_x36_46_x36_Effect_x36_46_x36_Core_x36_46_x36_Eff_ur = (B_dClass_dFunctor.C_Functor_Functor (((Obj.magic (fun dtb_u_u4 dtb_u_u5 -> (Obj.repr ((fun (dtb_u_u6 : t_EffUnit) -> (let dtb_u_u7 = Obj.obj (dtb_u_u5) in (dtb_u_u4 (dtb_u_u7 dtb_u_u6)))))))) : Obj.t)))

# 82 "Base/Effect/Core.vuna"
let v_Monad_u36d5386002e94315_uBase_x36_46_x36_Effect_x36_46_x36_Core_x36_46_x36_Eff_ur = (B_dClass_dMonad.C_Monad_Monad (((Obj.magic (fun dtb_u_u11 dtb_u_u12 -> (Obj.repr ((fun (dtb_u_u13 : t_EffUnit) -> (let dtb_u_u14 = Obj.obj (dtb_u_u11) in (let dtb_u_u15 = Obj.obj ((dtb_u_u12 (dtb_u_u14 dtb_u_u13))) in (dtb_u_u15 dtb_u_u13)))))))) : Obj.t)))

# 92 "Base/Effect/Core.vuna"
let v_Applicative_u83f629f6859439d4_uBase_x36_46_x36_Effect_x36_46_x36_Core_x36_46_x36_Eff_ur = (B_dClass_dApplicative.C_Applicative_Applicative (((Obj.magic (fun dtb_u_u18 -> (Obj.repr ((fun (dtb_u_u19 : t_EffUnit) -> dtb_u_u18))))) : Obj.t), ((Obj.magic (fun dtb_u_u22 dtb_u_u23 -> (Obj.repr ((fun (dtb_u_u24 : t_EffUnit) -> (let dtb_u_u25 = Obj.obj (dtb_u_u22) in (let dtb_u_u26 = Obj.obj (dtb_u_u23) in ((dtb_u_u25 dtb_u_u24) (dtb_u_u26 dtb_u_u24))))))))) : Obj.t), ((Obj.magic (fun dtb_u_u30 dtb_u_u31 dtb_u_u32 -> (Obj.repr ((fun (dtb_u_u33 : t_EffUnit) -> (let dtb_u_u34 = Obj.obj (dtb_u_u31) in (let dtb_u_u35 = Obj.obj (dtb_u_u32) in ((dtb_u_u30 (dtb_u_u34 dtb_u_u33)) (dtb_u_u35 dtb_u_u33))))))))) : Obj.t)))

# 61 "Base/Effect/Core.vuna"
let v_defaultInstance = "default"

# 113 "Base/Effect/Core.vuna"
let v_effPrim = (fun dtb_u_u38 -> (Obj.repr ((fun (dtb_u_u39 : t_EffUnit) -> (dtb_u_u38 0)))))

# 113 "Base/Effect/Core.vuna"
let v_effPrim_u_udirect = (fun f _u_ueffTok -> (f 0))

# 117 "Base/Effect/Core.vuna"
let v_weaken = (fun dtb_u_u43 -> (let dtb_u_u44 = Obj.obj (dtb_u_u43) in (Obj.repr (dtb_u_u44))))

# 117 "Base/Effect/Core.vuna"
let v_weaken_u_udirect = (fun comp _u_ueffTok -> (let dtb_u_u44 = Obj.obj (comp) in ((Obj.magic (Obj.repr (dtb_u_u44))) _u_ueffTok)))

# 123 "Base/Effect/Core.vuna"
let v_runThunk = (fun e -> (let dtb__8 = Obj.obj (e) in dtb__8))

# 130 "Base/Effect/Core.vuna"
let v_runPure = (fun e -> ((v_runThunk e) C_EffUnit_MkEffUnit))

# 134 "Base/Effect/Core.vuna"
let v_runEff = (fun e -> ((v_runThunk e) C_EffUnit_MkEffUnit))

# 144 "Base/Effect/Core.vuna"
let v_scope = (fun comp -> (C_Scoped_MkScoped ((fun (_u : int) -> ((v_runThunk comp) C_EffUnit_MkEffUnit)))))

# 150 "Base/Effect/Core.vuna"
let v_handleScoped = (fun mc0 -> (match mc0 with
  | C_Scoped_MkScoped (dtb__9) -> (dtp_effect_self dtb__9)
  | _ -> failwith "DT: impossible branch"
))

# 154 "Base/Effect/Core.vuna"
let v_handleSelf = (fun comp -> (v_handleScoped (v_scope comp)))

# 160 "Base/Effect/Core.vuna"
let v_handleScopedDirect = (fun mc0 -> (match mc0 with
  | C_Scoped_MkScoped (dtb__10) -> (dtb__10 0)
  | _ -> failwith "DT: impossible branch"
))

# 166 "Base/Effect/Core.vuna"
let v_runMain = (fun e -> ((v_runThunk e) C_EffUnit_MkEffUnit))

# 172 "Base/Effect/Core.vuna"
let v_joinEff = (fun dtb_u_u77 -> (Obj.repr ((fun (dtb_u_u78 : t_EffUnit) -> (let dtb_u_u79 = Obj.obj (dtb_u_u77) in (let dtb_u_u80 = Obj.obj ((dtb_u_u79 dtb_u_u78)) in (dtb_u_u80 dtb_u_u78)))))))

# 172 "Base/Effect/Core.vuna"
let v_joinEff_u_udirect = (fun m _u_ueffTok -> (let dtb_u_u79 = Obj.obj (m) in (let dtb_u_u80 = Obj.obj ((dtb_u_u79 _u_ueffTok)) in (dtb_u_u80 _u_ueffTok))))

# 185 "Base/Effect/Core.vuna"
let v_joinEffNilOuter = (fun dtb_u_u83 -> (Obj.repr ((fun (dtb_u_u84 : t_EffUnit) -> (let dtb_u_u85 = Obj.obj (dtb_u_u83) in (let dtb_u_u86 = Obj.obj ((dtb_u_u85 dtb_u_u84)) in (dtb_u_u86 dtb_u_u84)))))))

# 185 "Base/Effect/Core.vuna"
let v_joinEffNilOuter_u_udirect = (fun m _u_ueffTok -> (let dtb_u_u85 = Obj.obj (m) in (let dtb_u_u86 = Obj.obj ((dtb_u_u85 _u_ueffTok)) in (dtb_u_u86 _u_ueffTok))))

# 198 "Base/Effect/Core.vuna"
let v_joinEffNilInner = (fun dtb_u_u89 -> (Obj.repr ((fun (dtb_u_u90 : t_EffUnit) -> (let dtb_u_u91 = Obj.obj (dtb_u_u89) in (let dtb_u_u92 = Obj.obj ((dtb_u_u91 dtb_u_u90)) in (dtb_u_u92 dtb_u_u90)))))))

# 198 "Base/Effect/Core.vuna"
let v_joinEffNilInner_u_udirect = (fun m _u_ueffTok -> (let dtb_u_u91 = Obj.obj (m) in (let dtb_u_u92 = Obj.obj ((dtb_u_u91 _u_ueffTok)) in (dtb_u_u92 _u_ueffTok))))

# 210 "Base/Effect/Core.vuna"
let v_dropEffHead = (fun dtb_u_u96 -> (let dtb_u_u97 = Obj.obj (dtb_u_u96) in (Obj.repr (dtb_u_u97))))

# 210 "Base/Effect/Core.vuna"
let v_dropEffHead_u_udirect = (fun comp _u_ueffTok -> (let dtb_u_u97 = Obj.obj (comp) in ((Obj.magic (Obj.repr (dtb_u_u97))) _u_ueffTok)))

# 217 "Base/Effect/Core.vuna"
let v_weakenRow = (fun (dtb_u_u99 : t_Row) dtb_u_u101 -> (Obj.repr ((fun (dtb_u_u102 : t_EffUnit) -> (let dtb_u_u103 = Obj.obj (dtb_u_u101) in (dtb_u_u103 dtb_u_u102))))))

# 217 "Base/Effect/Core.vuna"
let v_weakenRow_u_udirect = (fun (_u : t_Row) e _u_ueffTok -> (let dtb_u_u103 = Obj.obj (e) in (dtb_u_u103 _u_ueffTok)))

# 226 "Base/Effect/Core.vuna"
let v_raise = (fun dtb_u_u106 -> (let dtb_u_u107 = Obj.obj (dtb_u_u106) in (Obj.repr (dtb_u_u107))))

# 226 "Base/Effect/Core.vuna"
let v_raise_u_udirect = (fun mc0 _u_ueffTok -> (let dtb_u_u107 = Obj.obj (mc0) in ((Obj.magic (Obj.repr (dtb_u_u107))) _u_ueffTok)))

# 231 "Base/Effect/Core.vuna"
let v_raiseTo = (fun (dtb_u_u108 : t_Row) dtb_u_u110 -> (Obj.repr ((fun (dtb_u_u111 : t_EffUnit) -> (let dtb_u_u112 = Obj.obj (dtb_u_u110) in (dtb_u_u112 dtb_u_u111))))))

# 231 "Base/Effect/Core.vuna"
let v_raiseTo_u_udirect = (fun (_u : t_Row) e _u_ueffTok -> (let dtb_u_u112 = Obj.obj (e) in (dtb_u_u112 _u_ueffTok)))

# 244 "Base/Effect/Core.vuna"
let v_sendCoreId = (fun (dtb_u_u117 : string) (dtb_u_u118 : string) (dtb_u_u119 : int) (dtb_u_u120 : int) dtb_u_u121 -> (Obj.repr ((fun (dtb_u_u122 : t_EffUnit) -> ((((((fun key name kid nid v -> Obj.obj (Effect.perform (Perform (kid, nid, key, name, Obj.repr v)))) dtb_u_u117) dtb_u_u118) dtb_u_u119) dtb_u_u120) dtb_u_u121)))))

# 244 "Base/Effect/Core.vuna"
let v_sendCoreId_u_udirect = (fun (key : string) (name : string) (keyId : int) (nameId : int) o _u_ueffTok -> ((((((fun key name kid nid v -> Obj.obj (Effect.perform (Perform (kid, nid, key, name, Obj.repr v)))) key) name) keyId) nameId) o))

# 240 "Base/Effect/Core.vuna"
let v_sendCore = (fun (key : string) (name : string) o -> (((((v_sendCoreId key) name) (dtp_effectId key)) (dtp_effectId name)) o))

# 240 "Base/Effect/Core.vuna"
let v_sendCore_u_udirect = (fun (key : string) (name : string) o _u_ueffTok -> ((((((v_sendCoreId_u_udirect key) name) (dtp_effectId key)) (dtp_effectId name)) o) _u_ueffTok))

# 254 "Base/Effect/Core.vuna"
let v_sigFn = C_EffSig_MkEffSig

# 272 "Base/Effect/Core.vuna"
let v_performCoreId = (fun (n : string) (key : string) (nId : int) (keyId : int) o -> (((((v_sendCoreId key) n) keyId) nId) (Obj.magic o)))

# 272 "Base/Effect/Core.vuna"
let v_performCoreId_u_udirect = (fun (n : string) (key : string) (nId : int) (keyId : int) o _u_ueffTok -> ((((((v_sendCoreId_u_udirect key) n) keyId) nId) (Obj.magic o)) _u_ueffTok))

# 268 "Base/Effect/Core.vuna"
let v_performCore = (fun (n : string) (key : string) o -> (((((v_performCoreId n) key) (dtp_effectId n)) (dtp_effectId key)) (Obj.magic o)))

# 268 "Base/Effect/Core.vuna"
let v_performCore_u_udirect = (fun (n : string) (key : string) o _u_ueffTok -> ((((((v_performCoreId_u_udirect n) key) (dtp_effectId n)) (dtp_effectId key)) (Obj.magic o)) _u_ueffTok))

# 281 "Base/Effect/Core.vuna"
let v_handleCoreId = (fun (dtb_u_u153 : string) (dtb_u_u154 : string) (dtb_u_u155 : int) (dtb_u_u156 : int) dtb_u_u157 dtb_u_u158 dtb_u_u159 -> (Obj.repr ((fun (dtb_u_u160 : t_EffUnit) -> (let dtb_u_u161 = Obj.obj (dtb_u_u159) in ((((((((dtp_effect_handle_id dtb_u_u153) dtb_u_u154) dtb_u_u155) dtb_u_u156) dtb_u_u157) dtb_u_u158) dtb_u_u161) dtb_u_u160))))))

# 281 "Base/Effect/Core.vuna"
let v_handleCoreId_u_udirect = (fun (key : string) (name : string) (keyId : int) (nameId : int) ret opH comp _u_ueffTok -> (let dtb_u_u161 = Obj.obj (comp) in ((((((((dtp_effect_handle_id key) name) keyId) nameId) ret) opH) dtb_u_u161) _u_ueffTok)))

# 276 "Base/Effect/Core.vuna"
let v_handleCore = (fun (key : string) (name : string) ret opH comp -> (((((((v_handleCoreId key) name) (dtp_effectId key)) (dtp_effectId name)) ret) opH) comp))

# 276 "Base/Effect/Core.vuna"
let v_handleCore_u_udirect = (fun (key : string) (name : string) ret opH comp _u_ueffTok -> ((((((((v_handleCoreId_u_udirect key) name) (dtp_effectId key)) (dtp_effectId name)) ret) opH) comp) _u_ueffTok))

# 295 "Base/Effect/Core.vuna"
let v_handleCoreAtId = (fun (dtb_u_u179 : string) (dtb_u_u180 : string) (dtb_u_u181 : int) (dtb_u_u182 : int) dtb_u_u183 dtb_u_u184 dtb_u_u185 -> (Obj.repr ((fun (dtb_u_u186 : t_EffUnit) -> (let dtb_u_u187 = Obj.obj (dtb_u_u185) in ((((((((dtp_effect_handle_id dtb_u_u179) dtb_u_u180) dtb_u_u181) dtb_u_u182) dtb_u_u183) dtb_u_u184) dtb_u_u187) dtb_u_u186))))))

# 295 "Base/Effect/Core.vuna"
let v_handleCoreAtId_u_udirect = (fun (key : string) (name : string) (keyId : int) (nameId : int) ret opH comp _u_ueffTok -> (let dtb_u_u187 = Obj.obj (comp) in ((((((((dtp_effect_handle_id key) name) keyId) nameId) ret) opH) dtb_u_u187) _u_ueffTok)))

# 290 "Base/Effect/Core.vuna"
let v_handleCoreAt = (fun (key : string) (name : string) ret opH comp -> (((((((v_handleCoreAtId key) name) (dtp_effectId key)) (dtp_effectId name)) ret) opH) comp))

# 290 "Base/Effect/Core.vuna"
let v_handleCoreAt_u_udirect = (fun (key : string) (name : string) ret opH comp _u_ueffTok -> ((((((((v_handleCoreAtId_u_udirect key) name) (dtp_effectId key)) (dtp_effectId name)) ret) opH) comp) _u_ueffTok))

# 314 "Base/Effect/Core.vuna"
let v_toObj = (fun x -> (Obj.repr x))

# 318 "Base/Effect/Core.vuna"
let v_fromObj = (fun o -> (Obj.obj (Obj.magic o)))

# 326 "Base/Effect/Core.vuna"
let v_discardLinFun = (fun k -> B_dData_dUnit.C_Unit_MkUnit)

# 337 "Base/Effect/Core.vuna"
let v_handleCoreLinId = (fun (key : string) (name : string) (keyId : int) (nameId : int) ret opH comp -> (((((((v_handleCoreId key) name) keyId) nameId) ret) opH) comp))

# 337 "Base/Effect/Core.vuna"
let v_handleCoreLinId_u_udirect = (fun (key : string) (name : string) (keyId : int) (nameId : int) ret opH comp _u_ueffTok -> ((((((((v_handleCoreId_u_udirect key) name) keyId) nameId) ret) opH) comp) _u_ueffTok))

# 332 "Base/Effect/Core.vuna"
let v_handleCoreLin = (fun (key : string) (name : string) ret opH comp -> (((((((v_handleCoreLinId key) name) (dtp_effectId key)) (dtp_effectId name)) ret) opH) comp))

# 332 "Base/Effect/Core.vuna"
let v_handleCoreLin_u_udirect = (fun (key : string) (name : string) ret opH comp _u_ueffTok -> ((((((((v_handleCoreLinId_u_udirect key) name) (dtp_effectId key)) (dtp_effectId name)) ret) opH) comp) _u_ueffTok))

# 351 "Base/Effect/Core.vuna"
let v_handleWithId = (fun (n : string) (key : string) (nId : int) (keyId : int) comp ret opH -> (((((((v_handleCoreId key) n) keyId) nId) ret) (Obj.magic opH)) comp))

# 351 "Base/Effect/Core.vuna"
let v_handleWithId_u_udirect = (fun (n : string) (key : string) (nId : int) (keyId : int) comp ret opH _u_ueffTok -> ((((((((v_handleCoreId_u_udirect key) n) keyId) nId) ret) (Obj.magic opH)) comp) _u_ueffTok))

# 347 "Base/Effect/Core.vuna"
let v_handleWith = (fun (n : string) (key : string) comp ret opH -> (((((((v_handleWithId n) key) (dtp_effectId n)) (dtp_effectId key)) comp) ret) (Obj.magic opH)))

# 347 "Base/Effect/Core.vuna"
let v_handleWith_u_udirect = (fun (n : string) (key : string) comp ret opH _u_ueffTok -> ((((((((v_handleWithId_u_udirect n) key) (dtp_effectId n)) (dtp_effectId key)) comp) ret) (Obj.magic opH)) _u_ueffTok))

# 362 "Base/Effect/Core.vuna"
let v_handleWithAtId = (fun (n : string) (key : string) (nId : int) (keyId : int) comp ret opH -> (((((((v_handleCoreAtId key) n) keyId) nId) ret) (Obj.magic opH)) comp))

# 362 "Base/Effect/Core.vuna"
let v_handleWithAtId_u_udirect = (fun (n : string) (key : string) (nId : int) (keyId : int) comp ret opH _u_ueffTok -> ((((((((v_handleCoreAtId_u_udirect key) n) keyId) nId) ret) (Obj.magic opH)) comp) _u_ueffTok))

# 357 "Base/Effect/Core.vuna"
let v_handleWithAt = (fun (n : string) (key : string) comp ret opH -> (((((((v_handleWithAtId n) key) (dtp_effectId n)) (dtp_effectId key)) comp) ret) (Obj.magic opH)))

# 357 "Base/Effect/Core.vuna"
let v_handleWithAt_u_udirect = (fun (n : string) (key : string) comp ret opH _u_ueffTok -> ((((((((v_handleWithAtId_u_udirect n) key) (dtp_effectId n)) (dtp_effectId key)) comp) ret) (Obj.magic opH)) _u_ueffTok))

# 372 "Base/Effect/Core.vuna"
let v_pushCleanup = (fun (th : (int) -> int) -> (v_effPrim (fun (_u : int) -> (dtp_cleanup_push th))))

# 372 "Base/Effect/Core.vuna"
let v_pushCleanup_u_udirect = (fun (th : (int) -> int) _u_ueffTok -> ((v_effPrim_u_udirect (fun (dtb_u_u282 : int) -> (dtp_cleanup_push th))) _u_ueffTok))

# 375 "Base/Effect/Core.vuna"
let v_popCleanup = (v_effPrim (fun (_u : int) -> (dtp_cleanup_pop 0)))

# 378 "Base/Effect/Core.vuna"
let v_bracket = (fun dtb_u_u288 dtb_u_u289 dtb_u_u290 -> (Obj.repr ((fun (dtb_u_u295 : t_EffUnit) -> (let dtb_u_u296 = Obj.obj (dtb_u_u288) in (let dtb_u_u298 = (dtb_u_u296 dtb_u_u295) in (let dtb_u_u307 = ((v_pushCleanup_u_udirect (fun (dtb_u_u306 : int) -> (v_runEff (dtb_u_u289 dtb_u_u298)))) dtb_u_u295) in (let dtb_u_u313 = Obj.obj ((dtb_u_u290 dtb_u_u298)) in (let dtb_u_u315 = (dtb_u_u313 dtb_u_u295) in (let dtb_u_u321 = Obj.obj (v_popCleanup) in (let dtb_u_u323 = (dtb_u_u321 dtb_u_u295) in (let dtb_u_u329 = Obj.obj ((dtb_u_u289 dtb_u_u298)) in (let dtb_u_u331 = (dtb_u_u329 dtb_u_u295) in (let dtb_u_u333 = dtb_u_u315 in dtb_u_u333))))))))))))))

# 378 "Base/Effect/Core.vuna"
let v_bracket_u_udirect = (fun acquire release use _u_ueffTok -> (let dtb_u_u296 = Obj.obj (acquire) in (let dtb_u_u298 = (dtb_u_u296 _u_ueffTok) in (let dtb_u_u307 = ((v_pushCleanup_u_udirect (fun (dtb_u_u306 : int) -> (v_runEff (release dtb_u_u298)))) _u_ueffTok) in (let dtb_u_u313 = Obj.obj ((use dtb_u_u298)) in (let dtb_u_u315 = (dtb_u_u313 _u_ueffTok) in (let dtb_u_u321 = Obj.obj (v_popCleanup) in (let dtb_u_u323 = (dtb_u_u321 _u_ueffTok) in (let dtb_u_u329 = Obj.obj ((release dtb_u_u298)) in (let dtb_u_u331 = (dtb_u_u329 _u_ueffTok) in (let dtb_u_u333 = dtb_u_u315 in dtb_u_u333)))))))))))

# 389 "Base/Effect/Core.vuna"
let v_finally = (fun dtb_u_u337 (dtb_u_u338 : int t_Eff) -> (((v_bracket (let dtb_u_u340 = 0 in (Obj.repr ((fun (dtb_u_u341 : t_EffUnit) -> dtb_u_u340))))) (fun (dtb_u_u342 : int) -> dtb_u_u338)) (fun (dtb_u_u343 : int) -> dtb_u_u337)))

# 389 "Base/Effect/Core.vuna"
let v_finally_u_udirect = (fun comp (cleanup : int t_Eff) _u_ueffTok -> ((((v_bracket_u_udirect (let dtb_u_u340 = 0 in (Obj.repr ((fun (dtb_u_u341 : t_EffUnit) -> dtb_u_u340))))) (fun (dtb_u_u342 : int) -> cleanup)) (fun (dtb_u_u343 : int) -> comp)) _u_ueffTok))

# 435 "Base/Effect/Core.vuna"
let v_usedSmallLimit = 8

# 451 "Base/Effect/Core.vuna"
let v_emptySt = { f_MSt_msFrames = B_dData_dMaybe.C_Maybe_Nothing; f_MSt_msCtx = B_dData_dMaybe.C_Maybe_Nothing; f_MSt_msUsed = (C_Used_MkUsedSmall (B_dData_dList.C_List_Nil)); f_MSt_msNext = 0; f_MSt_msFree = B_dData_dList.C_List_Nil; f_MSt_msEpoch = 0; f_MSt_msCleanups = B_dData_dList.C_List_Nil; f_MSt_msCleanDepth = 0 }

# 454 "Base/Effect/Core.vuna"
let v_frameKey = (fun mc0 -> (match mc0 with
  | C_Frame_MkFrame (dtb__33, dtb__34, dtb__35, dtb__36, dtb__37, dtb__38, dtb__39, dtb__40, dtb__41) -> dtb__33
  | _ -> failwith "DT: impossible branch"
))

# 457 "Base/Effect/Core.vuna"
let v_frameName = (fun mc0 -> (match mc0 with
  | C_Frame_MkFrame (dtb__42, dtb__43, dtb__44, dtb__45, dtb__46, dtb__47, dtb__48, dtb__49, dtb__50) -> dtb__43
  | _ -> failwith "DT: impossible branch"
))

# 460 "Base/Effect/Core.vuna"
let v_frameRet = (fun mc0 -> (match mc0 with
  | C_Frame_MkFrame (dtb__51, dtb__52, dtb__53, dtb__54, dtb__55, dtb__56, dtb__57, dtb__58, dtb__59) -> dtb__53
  | _ -> failwith "DT: impossible branch"
))

# 463 "Base/Effect/Core.vuna"
let v_frameOpH = (fun mc0 -> (match mc0 with
  | C_Frame_MkFrame (dtb__60, dtb__61, dtb__62, dtb__63, dtb__64, dtb__65, dtb__66, dtb__67, dtb__68) -> dtb__63
  | _ -> failwith "DT: impossible branch"
))

# 466 "Base/Effect/Core.vuna"
let v_frameKOuter = (fun mc0 -> (match mc0 with
  | C_Frame_MkFrame (dtb__69, dtb__70, dtb__71, dtb__72, dtb__73, dtb__74, dtb__75, dtb__76, dtb__77) -> dtb__74
  | _ -> failwith "DT: impossible branch"
))

# 469 "Base/Effect/Core.vuna"
let v_framePrev = (fun mc0 -> (match mc0 with
  | C_Frame_MkFrame (dtb__78, dtb__79, dtb__80, dtb__81, dtb__82, dtb__83, dtb__84, dtb__85, dtb__86) -> dtb__84
  | _ -> failwith "DT: impossible branch"
))

# 472 "Base/Effect/Core.vuna"
let v_frameCleanDepth = (fun mc0 -> (match mc0 with
  | C_Frame_MkFrame (dtb__87, dtb__88, dtb__89, dtb__90, dtb__91, dtb__92, dtb__93, dtb__94, dtb__95) -> dtb__94
  | _ -> failwith "DT: impossible branch"
))

# 475 "Base/Effect/Core.vuna"
let v_frameIdOf = (fun mc0 -> (match mc0 with
  | C_Frame_MkFrame (dtb__96, dtb__97, dtb__98, dtb__99, dtb__100, dtb__101, dtb__102, dtb__103, dtb__104) -> dtb__104
  | _ -> failwith "DT: impossible branch"
))

# 478 "Base/Effect/Core.vuna"
let v_ctxPrompt = (fun mc0 -> (match mc0 with
  | C_Ctx_MkCtx (dtb__105, dtb__106, dtb__107, dtb__108) -> dtb__105
  | _ -> failwith "DT: impossible branch"
))

# 481 "Base/Effect/Core.vuna"
let v_ctxKRest = (fun mc0 -> (match mc0 with
  | C_Ctx_MkCtx (dtb__109, dtb__110, dtb__111, dtb__112) -> dtb__110
  | _ -> failwith "DT: impossible branch"
))

# 484 "Base/Effect/Core.vuna"
let v_ctxPrev = (fun mc0 -> (match mc0 with
  | C_Ctx_MkCtx (dtb__113, dtb__114, dtb__115, dtb__116) -> dtb__115
  | _ -> failwith "DT: impossible branch"
))

# 487 "Base/Effect/Core.vuna"
let v_ctxSlot = (fun mc0 -> (match mc0 with
  | C_Ctx_MkCtx (dtb__117, dtb__118, dtb__119, dtb__120) -> dtb__120
  | _ -> failwith "DT: impossible branch"
))

# 504 "Base/Effect/Core.vuna"
let rec v_usedEpochSmall = (fun (fuel : int) (slot : int) (epoch : int) (xs : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (fuel <= 0) then false else (let nd_uscrut4 = xs in (match nd_uscrut4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__121, dtb__122) -> (match dtb__121 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__123; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__124 } -> (if (dtb__123 = slot) then (epoch <= dtb__124) else ((((v_usedEpochSmall (fuel - 1)) slot) epoch) dtb__122))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))))

# 492 "Base/Effect/Core.vuna"
let v_usedEpoch = (fun (fuel : int) (slot : int) (epoch : int) (used : t_Used) -> (if (fuel <= 0) then false else (match used with
  | C_Used_MkUsedSmall (dtb__125) -> ((((v_usedEpochSmall (fuel - 1)) slot) epoch) dtb__125)
  | C_Used_MkUsedBig (dtb__126) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) slot) dtb__126) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__127) -> (epoch <= dtb__127)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 514 "Base/Effect/Core.vuna"
let v_tailSlot = (-1)

# 530 "Base/Effect/Core.vuna"
let rec v_markUsedSmall = (fun (fuel : int) (slot : int) (epoch : int) (xs : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (fuel <= 0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = slot; B_dData_dTuple.f_Tuple2_t2_u1 = epoch }, B_dData_dList.C_List_Nil)) else (let nd_uscrut4 = xs in (match nd_uscrut4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__128, dtb__129) -> (match dtb__128 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__130; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__131 } -> (if (dtb__130 = slot) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = slot; B_dData_dTuple.f_Tuple2_t2_u1 = epoch }, dtb__129)) else (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__130; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__131 }, ((((v_markUsedSmall (fuel - 1)) slot) epoch) dtb__129))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = slot; B_dData_dTuple.f_Tuple2_t2_u1 = epoch }, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))))

# 539 "Base/Effect/Core.vuna"
let rec v_usedLen = (fun (fuel : int) (xs : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (fuel <= 0) then 0 else (match xs with
  | B_dData_dList.C_List_Nil -> 0
  | B_dData_dList.C_List__x58__x58_ (dtb__132, dtb__133) -> (1 + ((v_usedLen (fuel - 1)) dtb__133))
  | _ -> failwith "DT: impossible branch"
)))

# 518 "Base/Effect/Core.vuna"
let v_markUsed = (fun (fuel : int) (slot : int) (epoch : int) (used : t_Used) -> (if (fuel <= 0) then (C_Used_MkUsedSmall ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = slot; B_dData_dTuple.f_Tuple2_t2_u1 = epoch }, B_dData_dList.C_List_Nil)))) else (match used with
  | C_Used_MkUsedSmall (dtb__134) -> (let xs1 = ((((v_markUsedSmall (fuel - 1)) slot) epoch) dtb__134) in (if (((v_usedLen (fuel - 1)) xs1) > v_usedSmallLimit) then (C_Used_MkUsedBig ((((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) xs1))) else (C_Used_MkUsedSmall (xs1))))
  | C_Used_MkUsedBig (dtb__135) -> (C_Used_MkUsedBig ((((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) slot) epoch) dtb__135)))
  | _ -> failwith "DT: impossible branch"
)))

# 549 "Base/Effect/Core.vuna"
let v_prependFree = (fun (slot : int) (free : int B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ (slot, free)))

# 552 "Base/Effect/Core.vuna"
let v_samePrompt = (fun a b -> ((v_frameIdOf a) = (v_frameIdOf b)))

# 555 "Base/Effect/Core.vuna"
let rec v_depth = (fun (n : int) chain -> (if (n <= 0) then 0 else (match chain with
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | B_dData_dMaybe.C_Maybe_Just (dtb__136) -> (1 + ((v_depth (n - 1)) (v_framePrev dtb__136)))
  | _ -> failwith "DT: impossible branch"
)))

# 564 "Base/Effect/Core.vuna"
let rec v_inChain = (fun (fuel : int) f chain -> (if (fuel <= 0) then false else (match chain with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__137) -> (if ((v_samePrompt f) dtb__137) then true else (((v_inChain (fuel - 1)) f) (v_framePrev dtb__137)))
  | _ -> failwith "DT: impossible branch"
)))

# 574 "Base/Effect/Core.vuna"
let v_reinstall = (fun mc0 mc1 -> (match mc0 with
  | C_Frame_MkFrame (dtb__138, dtb__139, dtb__140, dtb__141, dtb__142, dtb__143, dtb__144, dtb__145, dtb__146) -> (C_Frame_MkFrame (dtb__138, dtb__139, dtb__140, dtb__141, dtb__142, dtb__143, mc1, dtb__145, dtb__146))
  | _ -> failwith "DT: impossible branch"
))

# 578 "Base/Effect/Core.vuna"
let v_reinstallIfMissing = (fun (fuel : int) f chain -> (if (((v_inChain fuel) f) chain) then chain else (B_dData_dMaybe.C_Maybe_Just (((v_reinstall f) chain)))))

# 581 "Base/Effect/Core.vuna"
let rec v_findFrame = (fun (fuel : int) (key : int) (name : int) chain -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match chain with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__147) -> (if (if ((v_frameKey dtb__147) = key) then ((v_frameName dtb__147) = name) else false) then (B_dData_dMaybe.C_Maybe_Just (dtb__147)) else ((((v_findFrame (fuel - 1)) key) name) (v_framePrev dtb__147)))
  | _ -> failwith "DT: impossible branch"
)))

# 793 "Base/Effect/Core.vuna"
let rec v_removeFrame = (fun (fuel : int) f chain -> (if (fuel <= 0) then chain else (match chain with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__148) -> (if ((v_samePrompt dtb__148) f) then (v_framePrev dtb__148) else (match dtb__148 with
  | C_Frame_MkFrame (dtb__149, dtb__150, dtb__151, dtb__152, dtb__153, dtb__154, dtb__155, dtb__156, dtb__157) -> (B_dData_dMaybe.C_Maybe_Just ((C_Frame_MkFrame (dtb__149, dtb__150, dtb__151, dtb__152, dtb__153, dtb__154, (((v_removeFrame (fuel - 1)) f) (v_framePrev dtb__148)), dtb__156, dtb__157))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 822 "Base/Effect/Core.vuna"
let v_cleanupRun = (fun (mc0 : t_Cleanup) -> (match mc0 with
  | C_Cleanup_MkCleanup (dtb__158) -> (dtb__158 0)
  | _ -> failwith "DT: impossible branch"
))

# 826 "Base/Effect/Core.vuna"
let rec v_dropCleanups = (fun (fuel : int) (depth : int) (cs : t_Cleanup B_dData_dList.t_List) (d : int) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = cs; B_dData_dTuple.f_Tuple2_t2_u1 = d } else (if (d <= depth) then { B_dData_dTuple.f_Tuple2_t2_u0 = cs; B_dData_dTuple.f_Tuple2_t2_u1 = d } else (match cs with
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = cs; B_dData_dTuple.f_Tuple2_t2_u1 = d }
  | B_dData_dList.C_List__x58__x58_ (dtb__159, dtb__160) -> (let _u = (v_cleanupRun dtb__159) in ((((v_dropCleanups (fuel - 1)) depth) dtb__160) (d - 1)))
  | _ -> failwith "DT: impossible branch"
))))

# 807 "Base/Effect/Core.vuna"
let v_finish = (fun (fuel : int) st frame r -> (match ((((v_dropCleanups fuel) (v_frameCleanDepth (Obj.magic frame))) ((Obj.magic st)).f_MSt_msCleanups) ((Obj.magic st)).f_MSt_msCleanDepth) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__161; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__162 } -> (Obj.magic { B_dData_dTuple.f_Tuple2_t2_u0 = { f_MSt_msFrames = (((v_removeFrame fuel) (Obj.magic frame)) ((Obj.magic st)).f_MSt_msFrames); f_MSt_msCtx = ((Obj.magic st)).f_MSt_msCtx; f_MSt_msUsed = ((Obj.magic st)).f_MSt_msUsed; f_MSt_msNext = ((Obj.magic st)).f_MSt_msNext; f_MSt_msFree = ((Obj.magic st)).f_MSt_msFree; f_MSt_msEpoch = ((Obj.magic st)).f_MSt_msEpoch; f_MSt_msCleanups = dtb__161; f_MSt_msCleanDepth = dtb__162 }; B_dData_dTuple.f_Tuple2_t2_u1 = ((v_frameKOuter (Obj.magic frame)) (Obj.magic r)) })
  | _ -> failwith "DT: impossible branch"
))

# 772 "Base/Effect/Core.vuna"
let v_unwind = (fun (fuel : int) st frame r -> (match ((Obj.magic st)).f_MSt_msCtx with
  | B_dData_dMaybe.C_Maybe_Just (dtb__163) -> (Obj.magic (if ((v_samePrompt (v_ctxPrompt dtb__163)) (Obj.magic frame)) then { B_dData_dTuple.f_Tuple2_t2_u0 = { f_MSt_msFrames = ((Obj.magic st)).f_MSt_msFrames; f_MSt_msCtx = (v_ctxPrev dtb__163); f_MSt_msUsed = ((Obj.magic st)).f_MSt_msUsed; f_MSt_msNext = ((Obj.magic st)).f_MSt_msNext; f_MSt_msFree = ((v_prependFree (v_ctxSlot dtb__163)) ((Obj.magic st)).f_MSt_msFree); f_MSt_msEpoch = ((Obj.magic st)).f_MSt_msEpoch; f_MSt_msCleanups = ((Obj.magic st)).f_MSt_msCleanups; f_MSt_msCleanDepth = ((Obj.magic st)).f_MSt_msCleanDepth }; B_dData_dTuple.f_Tuple2_t2_u1 = ((v_ctxKRest dtb__163) (Obj.magic r)) } else ((((v_finish fuel) (Obj.magic st)) (Obj.magic frame)) (Obj.magic r))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic ((((v_finish fuel) (Obj.magic st)) (Obj.magic frame)) (Obj.magic r)))
  | _ -> failwith "DT: impossible branch"
))

# 594 "Base/Effect/Core.vuna"
let rec v_machineScoped = (fun (mc0 : int) mc1 mc2 mc3 -> (match (Obj.magic mc3) with
  | C_Scoped_MkScoped (dtb__164) -> (Obj.magic (let frame = (C_Frame_MkFrame ((v_frameKey (Obj.magic mc2)), (v_frameName (Obj.magic mc2)), (v_frameRet (Obj.magic mc2)), (v_frameOpH (Obj.magic mc2)), (fun _u -> (dtb__164 0)), (fun x -> (C_Control_MkDone ((Obj.magic x)))), (B_dData_dMaybe.C_Maybe_Just ((Obj.magic mc2))), ((Obj.magic mc1)).f_MSt_msCleanDepth, ((Obj.magic mc1)).f_MSt_msNext)) in (((v_runGo (mc0 - 1)) { f_MSt_msFrames = (B_dData_dMaybe.C_Maybe_Just ((Obj.magic frame))); f_MSt_msCtx = B_dData_dMaybe.C_Maybe_Nothing; f_MSt_msUsed = ((Obj.magic mc1)).f_MSt_msUsed; f_MSt_msNext = (((Obj.magic mc1)).f_MSt_msNext + 1); f_MSt_msFree = ((Obj.magic mc1)).f_MSt_msFree; f_MSt_msEpoch = ((Obj.magic mc1)).f_MSt_msEpoch; f_MSt_msCleanups = ((Obj.magic mc1)).f_MSt_msCleanups; f_MSt_msCleanDepth = ((Obj.magic mc1)).f_MSt_msCleanDepth }) ((dtb__164 0) (fun x -> (C_Control_MkReturn ((Obj.magic frame), (Obj.magic x))))))))
  | _ -> failwith "DT: impossible branch"
))
# 616 "Base/Effect/Core.vuna"
and v_runGo = (fun (fuel : int) st c -> (if (fuel <= 0) then (
# 618 "Base/Effect/Core.vuna"
try ((fun msg -> failwith msg) "effect machine: fuel exhausted") with dt_at_exn -> dt_at_reraise "Base/Effect/Core.vuna:618:5" dt_at_exn) else (match (Obj.magic c) with
  | C_Control_MkDone (dtb__165) -> (Obj.magic dtb__165)
  | C_Control_MkSeed (dtb__166, dtb__167) -> (Obj.magic (((v_runGo (fuel - 1)) (Obj.magic st)) dtb__167))
  | C_Control_MkApply (dtb__168, dtb__169) -> (Obj.magic (match (((v_step fuel) (Obj.magic st)) (Obj.magic c)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__170; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__171 } -> (Obj.magic (((v_runGo (fuel - 1)) dtb__170) dtb__171))
  | _ -> failwith "DT: impossible branch"
))
  | C_Control_MkPerform (dtb__172, dtb__173, dtb__174, dtb__175) -> (Obj.magic (match (((v_step fuel) (Obj.magic st)) (Obj.magic c)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__176; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__177 } -> (Obj.magic (((v_runGo (fuel - 1)) dtb__176) dtb__177))
  | _ -> failwith "DT: impossible branch"
))
  | C_Control_MkHandle (dtb__178, dtb__179, dtb__180, dtb__181, dtb__182, dtb__183) -> (Obj.magic (match (((v_step fuel) (Obj.magic st)) (Obj.magic c)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__184; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__185 } -> (Obj.magic (((v_runGo (fuel - 1)) dtb__184) dtb__185))
  | _ -> failwith "DT: impossible branch"
))
  | C_Control_MkSelf (dtb__186, dtb__187) -> (Obj.magic (match (((v_step fuel) (Obj.magic st)) (Obj.magic c)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__188; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__189 } -> (Obj.magic (((v_runGo (fuel - 1)) dtb__188) dtb__189))
  | _ -> failwith "DT: impossible branch"
))
  | C_Control_MkPushCleanup (dtb__190, dtb__191) -> (Obj.magic (match (((v_step fuel) (Obj.magic st)) (Obj.magic c)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__192; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__193 } -> (Obj.magic (((v_runGo (fuel - 1)) dtb__192) dtb__193))
  | _ -> failwith "DT: impossible branch"
))
  | C_Control_MkPopCleanup (dtb__194) -> (Obj.magic (match (((v_step fuel) (Obj.magic st)) (Obj.magic c)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__195; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__196 } -> (Obj.magic (((v_runGo (fuel - 1)) dtb__195) dtb__196))
  | _ -> failwith "DT: impossible branch"
))
  | C_Control_MkReturn (dtb__197, dtb__198) -> (Obj.magic (match (((v_step fuel) (Obj.magic st)) (Obj.magic c)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__199; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__200 } -> (Obj.magic (((v_runGo (fuel - 1)) dtb__199) dtb__200))
  | _ -> failwith "DT: impossible branch"
))
  | C_Control_MkKDone (dtb__201, dtb__202) -> (Obj.magic (match (((v_step fuel) (Obj.magic st)) (Obj.magic c)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__203; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__204 } -> (Obj.magic (((v_runGo (fuel - 1)) dtb__203) dtb__204))
  | _ -> failwith "DT: impossible branch"
))
  | C_Control_MkResume (dtb__205, dtb__206, dtb__207, dtb__208, dtb__209, dtb__210) -> (Obj.magic (match (((v_step fuel) (Obj.magic st)) (Obj.magic c)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__211; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__212 } -> (Obj.magic (((v_runGo (fuel - 1)) dtb__211) dtb__212))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 652 "Base/Effect/Core.vuna"
and v_step = (fun (mc0 : int) mc1 mc2 -> (match (Obj.magic mc2) with
  | C_Control_MkHandle (dtb__213, dtb__214, dtb__215, dtb__216, dtb__217, dtb__218) -> (Obj.magic (let frame = (C_Frame_MkFrame (dtb__213, dtb__214, dtb__215, dtb__216, dtb__217, dtb__218, ((Obj.magic mc1)).f_MSt_msFrames, ((Obj.magic mc1)).f_MSt_msCleanDepth, ((Obj.magic mc1)).f_MSt_msNext)) in { B_dData_dTuple.f_Tuple2_t2_u0 = { f_MSt_msFrames = (B_dData_dMaybe.C_Maybe_Just ((Obj.magic frame))); f_MSt_msCtx = ((Obj.magic mc1)).f_MSt_msCtx; f_MSt_msUsed = ((Obj.magic mc1)).f_MSt_msUsed; f_MSt_msNext = (((Obj.magic mc1)).f_MSt_msNext + 1); f_MSt_msFree = ((Obj.magic mc1)).f_MSt_msFree; f_MSt_msEpoch = ((Obj.magic mc1)).f_MSt_msEpoch; f_MSt_msCleanups = ((Obj.magic mc1)).f_MSt_msCleanups; f_MSt_msCleanDepth = ((Obj.magic mc1)).f_MSt_msCleanDepth }; B_dData_dTuple.f_Tuple2_t2_u1 = ((dtb__217 (v_toObj 0)) (fun x -> (C_Control_MkReturn ((Obj.magic frame), (Obj.magic x))))) }))
  | C_Control_MkSelf (dtb__219, dtb__220) -> (Obj.magic (match ((Obj.magic mc1)).f_MSt_msFrames with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (
# 731 "Base/Effect/Core.vuna"
try ((fun msg -> failwith msg) "handleScoped outside handler") with dt_at_exn -> dt_at_reraise "Base/Effect/Core.vuna:731:16" dt_at_exn))
  | B_dData_dMaybe.C_Maybe_Just (dtb__221) -> (Obj.magic (let frame = (C_Frame_MkFrame ((v_frameKey dtb__221), (v_frameName dtb__221), (v_frameRet dtb__221), (v_frameOpH dtb__221), dtb__219, dtb__220, ((Obj.magic mc1)).f_MSt_msFrames, ((Obj.magic mc1)).f_MSt_msCleanDepth, ((Obj.magic mc1)).f_MSt_msNext)) in { B_dData_dTuple.f_Tuple2_t2_u0 = { f_MSt_msFrames = (B_dData_dMaybe.C_Maybe_Just ((Obj.magic frame))); f_MSt_msCtx = ((Obj.magic mc1)).f_MSt_msCtx; f_MSt_msUsed = ((Obj.magic mc1)).f_MSt_msUsed; f_MSt_msNext = (((Obj.magic mc1)).f_MSt_msNext + 1); f_MSt_msFree = ((Obj.magic mc1)).f_MSt_msFree; f_MSt_msEpoch = ((Obj.magic mc1)).f_MSt_msEpoch; f_MSt_msCleanups = ((Obj.magic mc1)).f_MSt_msCleanups; f_MSt_msCleanDepth = ((Obj.magic mc1)).f_MSt_msCleanDepth }; B_dData_dTuple.f_Tuple2_t2_u1 = ((dtb__219 (v_toObj 0)) (fun x -> (C_Control_MkReturn ((Obj.magic frame), (Obj.magic x))))) }))
  | _ -> failwith "DT: impossible branch"
))
  | C_Control_MkPerform (dtb__222, dtb__223, dtb__224, dtb__225) -> (Obj.magic (match ((((v_findFrame (mc0 - 1)) dtb__222) dtb__223) ((Obj.magic mc1)).f_MSt_msFrames) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (
# 706 "Base/Effect/Core.vuna"
try ((fun msg -> failwith msg) "unhandled effect") with dt_at_exn -> dt_at_reraise "Base/Effect/Core.vuna:706:16" dt_at_exn))
  | B_dData_dMaybe.C_Maybe_Just (dtb__226) -> (Obj.magic (let slot = (match ((Obj.magic mc1)).f_MSt_msFree with
  | B_dData_dList.C_List__x58__x58_ (dtb__231, dtb__232) -> dtb__231
  | B_dData_dList.C_List_Nil -> ((Obj.magic mc1)).f_MSt_msNext
  | _ -> failwith "DT: impossible branch"
) in (let free = (match ((Obj.magic mc1)).f_MSt_msFree with
  | B_dData_dList.C_List__x58__x58_ (dtb__229, dtb__230) -> dtb__230
  | B_dData_dList.C_List_Nil -> ((Obj.magic mc1)).f_MSt_msFree
  | _ -> failwith "DT: impossible branch"
) in (let next = (match ((Obj.magic mc1)).f_MSt_msFree with
  | B_dData_dList.C_List__x58__x58_ (dtb__227, dtb__228) -> ((Obj.magic mc1)).f_MSt_msNext
  | B_dData_dList.C_List_Nil -> (((Obj.magic mc1)).f_MSt_msNext + 1)
  | _ -> failwith "DT: impossible branch"
) in (let epoch = (((Obj.magic mc1)).f_MSt_msEpoch + 1) in (let st1 = { f_MSt_msFrames = ((Obj.magic mc1)).f_MSt_msFrames; f_MSt_msCtx = ((Obj.magic mc1)).f_MSt_msCtx; f_MSt_msUsed = ((Obj.magic mc1)).f_MSt_msUsed; f_MSt_msNext = next; f_MSt_msFree = free; f_MSt_msEpoch = epoch; f_MSt_msCleanups = ((Obj.magic mc1)).f_MSt_msCleanups; f_MSt_msCleanDepth = ((Obj.magic mc1)).f_MSt_msCleanDepth } in { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic st1); B_dData_dTuple.f_Tuple2_t2_u1 = (((((v_frameOpH dtb__226) dtb__224) (fun v rest -> (C_Control_MkSeed ((Obj.magic st1), (C_Control_MkResume (dtb__226, dtb__225, slot, epoch, (Obj.magic v), (Obj.magic rest))))))) (fun r -> (C_Control_MkKDone (dtb__226, (Obj.magic r))))) (fun th -> ((((v_machineScoped (mc0 - 1)) (Obj.magic mc1)) dtb__226) (Obj.magic th)))) }))))))
  | _ -> failwith "DT: impossible branch"
))
  | C_Control_MkResume (dtb__233, dtb__234, dtb__235, dtb__236, dtb__237, dtb__238) -> (Obj.magic (match dtb__238 with
  | C_Rest_MkRestTail -> (Obj.magic (if ((((v_usedEpoch (mc0 - 1)) v_tailSlot) dtb__236) ((Obj.magic mc1)).f_MSt_msUsed) then (
# 678 "Base/Effect/Core.vuna"
try ((fun msg -> failwith msg) "continuation already resumed") with dt_at_exn -> dt_at_reraise "Base/Effect/Core.vuna:678:9" dt_at_exn) else { B_dData_dTuple.f_Tuple2_t2_u0 = { f_MSt_msFrames = (((v_reinstallIfMissing (mc0 - 1)) dtb__233) ((Obj.magic mc1)).f_MSt_msFrames); f_MSt_msCtx = ((Obj.magic mc1)).f_MSt_msCtx; f_MSt_msUsed = ((((v_markUsed (mc0 - 1)) v_tailSlot) dtb__236) ((Obj.magic mc1)).f_MSt_msUsed); f_MSt_msNext = ((Obj.magic mc1)).f_MSt_msNext; f_MSt_msFree = ((Obj.magic mc1)).f_MSt_msFree; f_MSt_msEpoch = ((Obj.magic mc1)).f_MSt_msEpoch; f_MSt_msCleanups = ((Obj.magic mc1)).f_MSt_msCleanups; f_MSt_msCleanDepth = ((Obj.magic mc1)).f_MSt_msCleanDepth }; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__234 dtb__237) }))
  | C_Rest_MkRestCont (dtb__239) -> (Obj.magic (if ((((v_usedEpoch (mc0 - 1)) dtb__235) dtb__236) ((Obj.magic mc1)).f_MSt_msUsed) then (
# 692 "Base/Effect/Core.vuna"
try ((fun msg -> failwith msg) "continuation already resumed") with dt_at_exn -> dt_at_reraise "Base/Effect/Core.vuna:692:9" dt_at_exn) else { B_dData_dTuple.f_Tuple2_t2_u0 = { f_MSt_msFrames = (((v_reinstallIfMissing (mc0 - 1)) dtb__233) ((Obj.magic mc1)).f_MSt_msFrames); f_MSt_msCtx = (B_dData_dMaybe.C_Maybe_Just ((C_Ctx_MkCtx (dtb__233, dtb__239, ((Obj.magic mc1)).f_MSt_msCtx, dtb__235)))); f_MSt_msUsed = ((((v_markUsed (mc0 - 1)) dtb__235) dtb__236) ((Obj.magic mc1)).f_MSt_msUsed); f_MSt_msNext = ((Obj.magic mc1)).f_MSt_msNext; f_MSt_msFree = ((Obj.magic mc1)).f_MSt_msFree; f_MSt_msEpoch = ((Obj.magic mc1)).f_MSt_msEpoch; f_MSt_msCleanups = ((Obj.magic mc1)).f_MSt_msCleanups; f_MSt_msCleanDepth = ((Obj.magic mc1)).f_MSt_msCleanDepth }; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__234 dtb__237) }))
  | _ -> failwith "DT: impossible branch"
))
  | C_Control_MkReturn (dtb__240, dtb__241) -> (Obj.magic ((((v_unwind mc0) (Obj.magic mc1)) dtb__240) ((v_frameRet dtb__240) dtb__241)))
  | C_Control_MkKDone (dtb__242, dtb__243) -> (Obj.magic ((((v_unwind mc0) (Obj.magic mc1)) dtb__242) dtb__243))
  | C_Control_MkPopCleanup (dtb__244) -> (Obj.magic (match ((Obj.magic mc1)).f_MSt_msCleanups with
  | B_dData_dList.C_List_Nil -> (Obj.magic { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic mc1); B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__244 (v_toObj 0)) })
  | B_dData_dList.C_List__x58__x58_ (dtb__245, dtb__246) -> (Obj.magic { B_dData_dTuple.f_Tuple2_t2_u0 = { f_MSt_msFrames = ((Obj.magic mc1)).f_MSt_msFrames; f_MSt_msCtx = ((Obj.magic mc1)).f_MSt_msCtx; f_MSt_msUsed = ((Obj.magic mc1)).f_MSt_msUsed; f_MSt_msNext = ((Obj.magic mc1)).f_MSt_msNext; f_MSt_msFree = ((Obj.magic mc1)).f_MSt_msFree; f_MSt_msEpoch = ((Obj.magic mc1)).f_MSt_msEpoch; f_MSt_msCleanups = dtb__246; f_MSt_msCleanDepth = (((Obj.magic mc1)).f_MSt_msCleanDepth - 1) }; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__244 (v_toObj 0)) })
  | _ -> failwith "DT: impossible branch"
))
  | C_Control_MkPushCleanup (dtb__247, dtb__248) -> (Obj.magic { B_dData_dTuple.f_Tuple2_t2_u0 = { f_MSt_msFrames = ((Obj.magic mc1)).f_MSt_msFrames; f_MSt_msCtx = ((Obj.magic mc1)).f_MSt_msCtx; f_MSt_msUsed = ((Obj.magic mc1)).f_MSt_msUsed; f_MSt_msNext = ((Obj.magic mc1)).f_MSt_msNext; f_MSt_msFree = ((Obj.magic mc1)).f_MSt_msFree; f_MSt_msEpoch = ((Obj.magic mc1)).f_MSt_msEpoch; f_MSt_msCleanups = (B_dData_dList.C_List__x58__x58_ (dtb__247, ((Obj.magic mc1)).f_MSt_msCleanups)); f_MSt_msCleanDepth = (((Obj.magic mc1)).f_MSt_msCleanDepth + 1) }; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__248 (v_toObj 0)) })
  | C_Control_MkApply (dtb__249, dtb__250) -> (Obj.magic { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic mc1); B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__249 dtb__250) })
  | C_Control_MkSeed (dtb__251, dtb__252) -> (Obj.magic { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic mc1); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__252 })
  | C_Control_MkDone (dtb__253) -> (Obj.magic { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic mc1); B_dData_dTuple.f_Tuple2_t2_u1 = (C_Control_MkDone (dtb__253)) })
  | _ -> failwith "DT: impossible branch"
))

# 841 "Base/Effect/Core.vuna"
let v_machineRun = (fun c -> (((v_runGo 1000000000) v_emptySt) (Obj.magic c)))

# 848 "Base/Effect/Core.vuna"
let v_runDetached = (fun mc0 -> (match (Obj.magic mc0) with
  | C_Control_MkSeed (dtb__254, dtb__255) -> (Obj.magic (((v_runGo 1000000000) { f_MSt_msFrames = (dtb__254).f_MSt_msFrames; f_MSt_msCtx = B_dData_dMaybe.C_Maybe_Nothing; f_MSt_msUsed = (dtb__254).f_MSt_msUsed; f_MSt_msNext = (dtb__254).f_MSt_msNext; f_MSt_msFree = (dtb__254).f_MSt_msFree; f_MSt_msEpoch = (dtb__254).f_MSt_msEpoch; f_MSt_msCleanups = (dtb__254).f_MSt_msCleanups; f_MSt_msCleanDepth = (dtb__254).f_MSt_msCleanDepth }) dtb__255))
  | _ -> (Obj.magic (v_machineRun (Obj.magic mc0)))
))

# 441 "Base/Effect/Core.vuna"
let v_msFrames = (fun p -> (match p with
  | { f_MSt_msFrames = dtb__256; f_MSt_msCtx = dtb__257; f_MSt_msUsed = dtb__258; f_MSt_msNext = dtb__259; f_MSt_msFree = dtb__260; f_MSt_msEpoch = dtb__261; f_MSt_msCleanups = dtb__262; f_MSt_msCleanDepth = dtb__263 } -> dtb__256
  | _ -> failwith "DT: impossible branch"
))

# 442 "Base/Effect/Core.vuna"
let v_msCtx = (fun p -> (match p with
  | { f_MSt_msFrames = dtb__264; f_MSt_msCtx = dtb__265; f_MSt_msUsed = dtb__266; f_MSt_msNext = dtb__267; f_MSt_msFree = dtb__268; f_MSt_msEpoch = dtb__269; f_MSt_msCleanups = dtb__270; f_MSt_msCleanDepth = dtb__271 } -> dtb__265
  | _ -> failwith "DT: impossible branch"
))

# 443 "Base/Effect/Core.vuna"
let v_msUsed = (fun p -> (match p with
  | { f_MSt_msFrames = dtb__272; f_MSt_msCtx = dtb__273; f_MSt_msUsed = dtb__274; f_MSt_msNext = dtb__275; f_MSt_msFree = dtb__276; f_MSt_msEpoch = dtb__277; f_MSt_msCleanups = dtb__278; f_MSt_msCleanDepth = dtb__279 } -> dtb__274
  | _ -> failwith "DT: impossible branch"
))

# 444 "Base/Effect/Core.vuna"
let v_msNext = (fun p -> (match p with
  | { f_MSt_msFrames = dtb__280; f_MSt_msCtx = dtb__281; f_MSt_msUsed = dtb__282; f_MSt_msNext = dtb__283; f_MSt_msFree = dtb__284; f_MSt_msEpoch = dtb__285; f_MSt_msCleanups = dtb__286; f_MSt_msCleanDepth = dtb__287 } -> dtb__283
  | _ -> failwith "DT: impossible branch"
))

# 445 "Base/Effect/Core.vuna"
let v_msFree = (fun p -> (match p with
  | { f_MSt_msFrames = dtb__288; f_MSt_msCtx = dtb__289; f_MSt_msUsed = dtb__290; f_MSt_msNext = dtb__291; f_MSt_msFree = dtb__292; f_MSt_msEpoch = dtb__293; f_MSt_msCleanups = dtb__294; f_MSt_msCleanDepth = dtb__295 } -> dtb__292
  | _ -> failwith "DT: impossible branch"
))

# 446 "Base/Effect/Core.vuna"
let v_msEpoch = (fun p -> (match p with
  | { f_MSt_msFrames = dtb__296; f_MSt_msCtx = dtb__297; f_MSt_msUsed = dtb__298; f_MSt_msNext = dtb__299; f_MSt_msFree = dtb__300; f_MSt_msEpoch = dtb__301; f_MSt_msCleanups = dtb__302; f_MSt_msCleanDepth = dtb__303 } -> dtb__301
  | _ -> failwith "DT: impossible branch"
))

# 447 "Base/Effect/Core.vuna"
let v_msCleanups = (fun p -> (match p with
  | { f_MSt_msFrames = dtb__304; f_MSt_msCtx = dtb__305; f_MSt_msUsed = dtb__306; f_MSt_msNext = dtb__307; f_MSt_msFree = dtb__308; f_MSt_msEpoch = dtb__309; f_MSt_msCleanups = dtb__310; f_MSt_msCleanDepth = dtb__311 } -> dtb__310
  | _ -> failwith "DT: impossible branch"
))

# 448 "Base/Effect/Core.vuna"
let v_msCleanDepth = (fun p -> (match p with
  | { f_MSt_msFrames = dtb__312; f_MSt_msCtx = dtb__313; f_MSt_msUsed = dtb__314; f_MSt_msNext = dtb__315; f_MSt_msFree = dtb__316; f_MSt_msEpoch = dtb__317; f_MSt_msCleanups = dtb__318; f_MSt_msCleanDepth = dtb__319 } -> dtb__319
  | _ -> failwith "DT: impossible branch"
))
