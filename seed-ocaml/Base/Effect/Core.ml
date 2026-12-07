open Vuna_runtime
type 'a0 t_Scoped = C_Scoped_MkScoped of ((int) -> 'a0)
and t_EffSig = C_EffSig_MkEffSig
and t_Cleanup = C_Cleanup_MkCleanup of ((int) -> int)
and 'a0 t_Rest = C_Rest_MkRestTail | C_Rest_MkRestCont of (('a0) -> 'a0 t_Control)
and 'a0 t_Control = C_Control_MkDone of ('a0) | C_Control_MkApply of (('a0) -> 'a0 t_Control) * ('a0) | C_Control_MkPerform of (int) * (int) * ('a0) * (('a0) -> 'a0 t_Control) | C_Control_MkHandle of (int) * (int) * (('a0) -> 'a0) * (('a0) -> (('a0) -> ('a0 t_Rest) -> 'a0 t_Control) -> (('a0) -> 'a0 t_Control) -> ((Obj.t t_Scoped) -> 'a0) -> 'a0 t_Control) * (('a0) -> (('a0) -> 'a0 t_Control) -> 'a0 t_Control) * (('a0) -> 'a0 t_Control) | C_Control_MkSelf of (('a0) -> (('a0) -> 'a0 t_Control) -> 'a0 t_Control) * (('a0) -> 'a0 t_Control) | C_Control_MkPushCleanup of (t_Cleanup) * (('a0) -> 'a0 t_Control) | C_Control_MkPopCleanup of (('a0) -> 'a0 t_Control) | C_Control_MkSeed of ('a0 t_MSt) * ('a0 t_Control) | C_Control_MkReturn of ('a0 t_Frame) * ('a0) | C_Control_MkKDone of ('a0 t_Frame) * ('a0) | C_Control_MkResume of ('a0 t_Frame) * (('a0) -> 'a0 t_Control) * (int) * (int) * ('a0) * ('a0 t_Rest)
and 'a0 t_Frame = C_Frame_MkFrame of (int) * (int) * (('a0) -> 'a0) * (('a0) -> (('a0) -> ('a0 t_Rest) -> 'a0 t_Control) -> (('a0) -> 'a0 t_Control) -> ((Obj.t t_Scoped) -> 'a0) -> 'a0 t_Control) * (('a0) -> (('a0) -> 'a0 t_Control) -> 'a0 t_Control) * (('a0) -> 'a0 t_Control) * ('a0 t_Frame B_dData_dMaybe.t_Maybe) * (int) * (int)
and 'a0 t_Ctx = C_Ctx_MkCtx of ('a0 t_Frame) * (('a0) -> 'a0 t_Control) * ('a0 t_Ctx B_dData_dMaybe.t_Maybe) * (int)
and t_Used = C_Used_MkUsedSmall of ((int, int) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) | C_Used_MkUsedBig of ((int, int) B_dContainer_dHashMap.t_HashMap)
and 'a0 t_MSt = { f_MSt_msFrames : 'a0 t_Frame B_dData_dMaybe.t_Maybe; f_MSt_msCtx : 'a0 t_Ctx B_dData_dMaybe.t_Maybe; f_MSt_msUsed : t_Used; f_MSt_msNext : int; f_MSt_msFree : int Vuna_dCore.t_List; f_MSt_msEpoch : int; f_MSt_msCleanups : t_Cleanup Vuna_dCore.t_List; f_MSt_msCleanDepth : int }

# 38 "Base/Effect/Core.vuna"
let v_defaultInstance = "default"

# 49 "Base/Effect/Core.vuna"
let v_scope = (fun comp -> (C_Scoped_MkScoped ((fun (_u : int) -> (Vuna_dCore.v_effRun comp)))))

# 55 "Base/Effect/Core.vuna"
let v_handleScoped = (fun mc0 -> (match mc0 with
  | C_Scoped_MkScoped (dtb__0) -> (dtp_effect_self dtb__0)
  | _ -> failwith "DT: impossible branch"
))

# 59 "Base/Effect/Core.vuna"
let v_handleSelf = (fun comp -> (v_handleScoped (v_scope comp)))

# 65 "Base/Effect/Core.vuna"
let v_handleScopedDirect = (fun mc0 -> (match mc0 with
  | C_Scoped_MkScoped (dtb__1) -> (dtb__1 0)
  | _ -> failwith "DT: impossible branch"
))

# 74 "Base/Effect/Core.vuna"
let v_joinEff = (fun m -> (Vuna_dCore.v_effPrim (fun (_u : Vuna_dCore.t_EffUnit) -> (Vuna_dCore.v_effRun (Vuna_dCore.v_effRun m)))))

# 74 "Base/Effect/Core.vuna"
let v_joinEff_u_udirect = (fun m _u_ueffTok -> ((Vuna_dCore.v_effPrim_u_udirect (fun (dtb_u_u22 : Vuna_dCore.t_EffUnit) -> (Vuna_dCore.v_effRun (Vuna_dCore.v_effRun m)))) _u_ueffTok))

# 80 "Base/Effect/Core.vuna"
let v_joinEffNilOuter = (fun m -> (Vuna_dCore.v_effPrim (fun (_u : Vuna_dCore.t_EffUnit) -> (Vuna_dCore.v_effRun (Vuna_dCore.v_effRun m)))))

# 80 "Base/Effect/Core.vuna"
let v_joinEffNilOuter_u_udirect = (fun m _u_ueffTok -> ((Vuna_dCore.v_effPrim_u_udirect (fun (dtb_u_u26 : Vuna_dCore.t_EffUnit) -> (Vuna_dCore.v_effRun (Vuna_dCore.v_effRun m)))) _u_ueffTok))

# 86 "Base/Effect/Core.vuna"
let v_joinEffNilInner = (fun m -> (Vuna_dCore.v_effPrim (fun (_u : Vuna_dCore.t_EffUnit) -> (Vuna_dCore.v_effRun (Vuna_dCore.v_effRun m)))))

# 86 "Base/Effect/Core.vuna"
let v_joinEffNilInner_u_udirect = (fun m _u_ueffTok -> ((Vuna_dCore.v_effPrim_u_udirect (fun (dtb_u_u30 : Vuna_dCore.t_EffUnit) -> (Vuna_dCore.v_effRun (Vuna_dCore.v_effRun m)))) _u_ueffTok))

# 91 "Base/Effect/Core.vuna"
let v_dropEffHead = (fun comp -> (Vuna_dCore.v_effPrim (Vuna_dCore.v_effThunk comp)))

# 91 "Base/Effect/Core.vuna"
let v_dropEffHead_u_udirect = (fun comp _u_ueffTok -> ((Vuna_dCore.v_effPrim_u_udirect (Vuna_dCore.v_effThunk comp)) _u_ueffTok))

# 96 "Base/Effect/Core.vuna"
let v_weakenRow = (fun (_u : Vuna_dCore.t_Row) e -> (Vuna_dCore.v_effPrim (Vuna_dCore.v_effThunk e)))

# 96 "Base/Effect/Core.vuna"
let v_weakenRow_u_udirect = (fun (_u : Vuna_dCore.t_Row) e _u_ueffTok -> ((Vuna_dCore.v_effPrim_u_udirect (Vuna_dCore.v_effThunk e)) _u_ueffTok))

# 100 "Base/Effect/Core.vuna"
let v_raise = (fun e -> (Vuna_dCore.v_effPrim (Vuna_dCore.v_effThunk e)))

# 100 "Base/Effect/Core.vuna"
let v_raise_u_udirect = (fun e _u_ueffTok -> ((Vuna_dCore.v_effPrim_u_udirect (Vuna_dCore.v_effThunk e)) _u_ueffTok))

# 105 "Base/Effect/Core.vuna"
let v_raiseTo = (fun (_u : Vuna_dCore.t_Row) e -> (Vuna_dCore.v_effPrim (Vuna_dCore.v_effThunk e)))

# 105 "Base/Effect/Core.vuna"
let v_raiseTo_u_udirect = (fun (_u : Vuna_dCore.t_Row) e _u_ueffTok -> ((Vuna_dCore.v_effPrim_u_udirect (Vuna_dCore.v_effThunk e)) _u_ueffTok))

# 109 "Base/Effect/Core.vuna"
let v_sendCore = (fun (key : string) (name : string) o -> (((((Vuna_dCore.v_sendCoreId key) name) (dtp_effectId key)) (dtp_effectId name)) o))

# 109 "Base/Effect/Core.vuna"
let v_sendCore_u_udirect = (fun (key : string) (name : string) o _u_ueffTok -> ((((((Vuna_dCore.v_sendCoreId_u_udirect key) name) (dtp_effectId key)) (dtp_effectId name)) o) _u_ueffTok))

# 120 "Base/Effect/Core.vuna"
let v_sigFn = C_EffSig_MkEffSig

# 138 "Base/Effect/Core.vuna"
let v_performCoreId = (fun (n : string) (key : string) (nId : int) (keyId : int) o -> (((((Vuna_dCore.v_sendCoreId key) n) keyId) nId) (Obj.magic o)))

# 138 "Base/Effect/Core.vuna"
let v_performCoreId_u_udirect = (fun (n : string) (key : string) (nId : int) (keyId : int) o _u_ueffTok -> ((((((Vuna_dCore.v_sendCoreId_u_udirect key) n) keyId) nId) (Obj.magic o)) _u_ueffTok))

# 134 "Base/Effect/Core.vuna"
let v_performCore = (fun (n : string) (key : string) o -> (((((v_performCoreId n) key) (dtp_effectId n)) (dtp_effectId key)) (Obj.magic o)))

# 134 "Base/Effect/Core.vuna"
let v_performCore_u_udirect = (fun (n : string) (key : string) o _u_ueffTok -> ((((((v_performCoreId_u_udirect n) key) (dtp_effectId n)) (dtp_effectId key)) (Obj.magic o)) _u_ueffTok))

# 142 "Base/Effect/Core.vuna"
let v_handleCore = (fun (key : string) (name : string) ret opH comp -> (((((((Vuna_dCore.v_handleCoreId key) name) (dtp_effectId key)) (dtp_effectId name)) ret) opH) comp))

# 142 "Base/Effect/Core.vuna"
let v_handleCore_u_udirect = (fun (key : string) (name : string) ret opH comp _u_ueffTok -> ((((((((Vuna_dCore.v_handleCoreId_u_udirect key) name) (dtp_effectId key)) (dtp_effectId name)) ret) opH) comp) _u_ueffTok))

# 148 "Base/Effect/Core.vuna"
let v_handleCoreAt = (fun (key : string) (name : string) ret opH comp -> (((((((Vuna_dCore.v_handleCoreAtId key) name) (dtp_effectId key)) (dtp_effectId name)) ret) opH) comp))

# 148 "Base/Effect/Core.vuna"
let v_handleCoreAt_u_udirect = (fun (key : string) (name : string) ret opH comp _u_ueffTok -> ((((((((Vuna_dCore.v_handleCoreAtId_u_udirect key) name) (dtp_effectId key)) (dtp_effectId name)) ret) opH) comp) _u_ueffTok))

# 164 "Base/Effect/Core.vuna"
let v_toObj = (fun x -> (Obj.repr x))

# 168 "Base/Effect/Core.vuna"
let v_fromObj = (fun o -> (Obj.obj (Obj.magic o)))

# 176 "Base/Effect/Core.vuna"
let v_discardLinFun = (fun k -> Vuna_dCore.C_Unit_MkUnit)

# 187 "Base/Effect/Core.vuna"
let v_handleCoreLinId = (fun (key : string) (name : string) (keyId : int) (nameId : int) ret opH comp -> (((((((Vuna_dCore.v_handleCoreId key) name) keyId) nameId) ret) opH) comp))

# 187 "Base/Effect/Core.vuna"
let v_handleCoreLinId_u_udirect = (fun (key : string) (name : string) (keyId : int) (nameId : int) ret opH comp _u_ueffTok -> ((((((((Vuna_dCore.v_handleCoreId_u_udirect key) name) keyId) nameId) ret) opH) comp) _u_ueffTok))

# 182 "Base/Effect/Core.vuna"
let v_handleCoreLin = (fun (key : string) (name : string) ret opH comp -> (((((((v_handleCoreLinId key) name) (dtp_effectId key)) (dtp_effectId name)) ret) opH) comp))

# 182 "Base/Effect/Core.vuna"
let v_handleCoreLin_u_udirect = (fun (key : string) (name : string) ret opH comp _u_ueffTok -> ((((((((v_handleCoreLinId_u_udirect key) name) (dtp_effectId key)) (dtp_effectId name)) ret) opH) comp) _u_ueffTok))

# 201 "Base/Effect/Core.vuna"
let v_handleWithId = (fun (n : string) (key : string) (nId : int) (keyId : int) comp ret opH -> (((((((Vuna_dCore.v_handleCoreId key) n) keyId) nId) ret) (Obj.magic opH)) comp))

# 201 "Base/Effect/Core.vuna"
let v_handleWithId_u_udirect = (fun (n : string) (key : string) (nId : int) (keyId : int) comp ret opH _u_ueffTok -> ((((((((Vuna_dCore.v_handleCoreId_u_udirect key) n) keyId) nId) ret) (Obj.magic opH)) comp) _u_ueffTok))

# 197 "Base/Effect/Core.vuna"
let v_handleWith = (fun (n : string) (key : string) comp ret opH -> (((((((v_handleWithId n) key) (dtp_effectId n)) (dtp_effectId key)) comp) ret) (Obj.magic opH)))

# 197 "Base/Effect/Core.vuna"
let v_handleWith_u_udirect = (fun (n : string) (key : string) comp ret opH _u_ueffTok -> ((((((((v_handleWithId_u_udirect n) key) (dtp_effectId n)) (dtp_effectId key)) comp) ret) (Obj.magic opH)) _u_ueffTok))

# 212 "Base/Effect/Core.vuna"
let v_handleWithAtId = (fun (n : string) (key : string) (nId : int) (keyId : int) comp ret opH -> (((((((Vuna_dCore.v_handleCoreAtId key) n) keyId) nId) ret) (Obj.magic opH)) comp))

# 212 "Base/Effect/Core.vuna"
let v_handleWithAtId_u_udirect = (fun (n : string) (key : string) (nId : int) (keyId : int) comp ret opH _u_ueffTok -> ((((((((Vuna_dCore.v_handleCoreAtId_u_udirect key) n) keyId) nId) ret) (Obj.magic opH)) comp) _u_ueffTok))

# 207 "Base/Effect/Core.vuna"
let v_handleWithAt = (fun (n : string) (key : string) comp ret opH -> (((((((v_handleWithAtId n) key) (dtp_effectId n)) (dtp_effectId key)) comp) ret) (Obj.magic opH)))

# 207 "Base/Effect/Core.vuna"
let v_handleWithAt_u_udirect = (fun (n : string) (key : string) comp ret opH _u_ueffTok -> ((((((((v_handleWithAtId_u_udirect n) key) (dtp_effectId n)) (dtp_effectId key)) comp) ret) (Obj.magic opH)) _u_ueffTok))

# 222 "Base/Effect/Core.vuna"
let v_pushCleanup = (fun (th : (int) -> int) -> (Vuna_dCore.v_effPrim (fun (_u : Vuna_dCore.t_EffUnit) -> (dtp_cleanup_push th))))

# 222 "Base/Effect/Core.vuna"
let v_pushCleanup_u_udirect = (fun (th : (int) -> int) _u_ueffTok -> ((Vuna_dCore.v_effPrim_u_udirect (fun (dtb_u_u174 : Vuna_dCore.t_EffUnit) -> (dtp_cleanup_push th))) _u_ueffTok))

# 225 "Base/Effect/Core.vuna"
let v_popCleanup = (Vuna_dCore.v_effPrim (fun (_u : Vuna_dCore.t_EffUnit) -> (dtp_cleanup_pop 0)))

# 228 "Base/Effect/Core.vuna"
let v_bracket = (fun dtb_u_u180 dtb_u_u181 dtb_u_u182 -> (Obj.repr ((fun (dtb_u_u187 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u188 = Obj.obj (dtb_u_u180) in (let dtb_u_u190 = (dtb_u_u188 dtb_u_u187) in (let dtb_u_u199 = ((v_pushCleanup_u_udirect (fun (dtb_u_u198 : int) -> (Vuna_dCore.v_runEff (dtb_u_u181 dtb_u_u190)))) dtb_u_u187) in (let dtb_u_u205 = Obj.obj ((dtb_u_u182 dtb_u_u190)) in (let dtb_u_u207 = (dtb_u_u205 dtb_u_u187) in (let dtb_u_u213 = Obj.obj (v_popCleanup) in (let dtb_u_u215 = (dtb_u_u213 dtb_u_u187) in (let dtb_u_u221 = Obj.obj ((dtb_u_u181 dtb_u_u190)) in (let dtb_u_u223 = (dtb_u_u221 dtb_u_u187) in (let dtb_u_u225 = dtb_u_u207 in dtb_u_u225))))))))))))))

# 228 "Base/Effect/Core.vuna"
let v_bracket_u_udirect = (fun acquire release use _u_ueffTok -> (let dtb_u_u188 = Obj.obj (acquire) in (let dtb_u_u190 = (dtb_u_u188 _u_ueffTok) in (let dtb_u_u199 = ((v_pushCleanup_u_udirect (fun (dtb_u_u198 : int) -> (Vuna_dCore.v_runEff (release dtb_u_u190)))) _u_ueffTok) in (let dtb_u_u205 = Obj.obj ((use dtb_u_u190)) in (let dtb_u_u207 = (dtb_u_u205 _u_ueffTok) in (let dtb_u_u213 = Obj.obj (v_popCleanup) in (let dtb_u_u215 = (dtb_u_u213 _u_ueffTok) in (let dtb_u_u221 = Obj.obj ((release dtb_u_u190)) in (let dtb_u_u223 = (dtb_u_u221 _u_ueffTok) in (let dtb_u_u225 = dtb_u_u207 in dtb_u_u225)))))))))))

# 239 "Base/Effect/Core.vuna"
let v_finally = (fun dtb_u_u229 (dtb_u_u230 : int Vuna_dCore.t_Eff) -> (((v_bracket (let dtb_u_u232 = 0 in (Obj.repr ((fun (dtb_u_u233 : Vuna_dCore.t_EffUnit) -> dtb_u_u232))))) (fun (dtb_u_u234 : int) -> dtb_u_u230)) (fun (dtb_u_u235 : int) -> dtb_u_u229)))

# 239 "Base/Effect/Core.vuna"
let v_finally_u_udirect = (fun comp (cleanup : int Vuna_dCore.t_Eff) _u_ueffTok -> ((((v_bracket_u_udirect (let dtb_u_u232 = 0 in (Obj.repr ((fun (dtb_u_u233 : Vuna_dCore.t_EffUnit) -> dtb_u_u232))))) (fun (dtb_u_u234 : int) -> cleanup)) (fun (dtb_u_u235 : int) -> comp)) _u_ueffTok))

# 285 "Base/Effect/Core.vuna"
let v_usedSmallLimit = 8

# 301 "Base/Effect/Core.vuna"
let v_emptySt = { f_MSt_msFrames = B_dData_dMaybe.C_Maybe_Nothing; f_MSt_msCtx = B_dData_dMaybe.C_Maybe_Nothing; f_MSt_msUsed = (C_Used_MkUsedSmall (Vuna_dCore.C_List_Nil)); f_MSt_msNext = 0; f_MSt_msFree = Vuna_dCore.C_List_Nil; f_MSt_msEpoch = 0; f_MSt_msCleanups = Vuna_dCore.C_List_Nil; f_MSt_msCleanDepth = 0 }

# 304 "Base/Effect/Core.vuna"
let v_frameKey = (fun mc0 -> (match mc0 with
  | C_Frame_MkFrame (dtb__12, dtb__13, dtb__14, dtb__15, dtb__16, dtb__17, dtb__18, dtb__19, dtb__20) -> dtb__12
  | _ -> failwith "DT: impossible branch"
))

# 307 "Base/Effect/Core.vuna"
let v_frameName = (fun mc0 -> (match mc0 with
  | C_Frame_MkFrame (dtb__21, dtb__22, dtb__23, dtb__24, dtb__25, dtb__26, dtb__27, dtb__28, dtb__29) -> dtb__22
  | _ -> failwith "DT: impossible branch"
))

# 310 "Base/Effect/Core.vuna"
let v_frameRet = (fun mc0 -> (match mc0 with
  | C_Frame_MkFrame (dtb__30, dtb__31, dtb__32, dtb__33, dtb__34, dtb__35, dtb__36, dtb__37, dtb__38) -> dtb__32
  | _ -> failwith "DT: impossible branch"
))

# 313 "Base/Effect/Core.vuna"
let v_frameOpH = (fun mc0 -> (match mc0 with
  | C_Frame_MkFrame (dtb__39, dtb__40, dtb__41, dtb__42, dtb__43, dtb__44, dtb__45, dtb__46, dtb__47) -> dtb__42
  | _ -> failwith "DT: impossible branch"
))

# 316 "Base/Effect/Core.vuna"
let v_frameKOuter = (fun mc0 -> (match mc0 with
  | C_Frame_MkFrame (dtb__48, dtb__49, dtb__50, dtb__51, dtb__52, dtb__53, dtb__54, dtb__55, dtb__56) -> dtb__53
  | _ -> failwith "DT: impossible branch"
))

# 319 "Base/Effect/Core.vuna"
let v_framePrev = (fun mc0 -> (match mc0 with
  | C_Frame_MkFrame (dtb__57, dtb__58, dtb__59, dtb__60, dtb__61, dtb__62, dtb__63, dtb__64, dtb__65) -> dtb__63
  | _ -> failwith "DT: impossible branch"
))

# 322 "Base/Effect/Core.vuna"
let v_frameCleanDepth = (fun mc0 -> (match mc0 with
  | C_Frame_MkFrame (dtb__66, dtb__67, dtb__68, dtb__69, dtb__70, dtb__71, dtb__72, dtb__73, dtb__74) -> dtb__73
  | _ -> failwith "DT: impossible branch"
))

# 325 "Base/Effect/Core.vuna"
let v_frameIdOf = (fun mc0 -> (match mc0 with
  | C_Frame_MkFrame (dtb__75, dtb__76, dtb__77, dtb__78, dtb__79, dtb__80, dtb__81, dtb__82, dtb__83) -> dtb__83
  | _ -> failwith "DT: impossible branch"
))

# 328 "Base/Effect/Core.vuna"
let v_ctxPrompt = (fun mc0 -> (match mc0 with
  | C_Ctx_MkCtx (dtb__84, dtb__85, dtb__86, dtb__87) -> dtb__84
  | _ -> failwith "DT: impossible branch"
))

# 331 "Base/Effect/Core.vuna"
let v_ctxKRest = (fun mc0 -> (match mc0 with
  | C_Ctx_MkCtx (dtb__88, dtb__89, dtb__90, dtb__91) -> dtb__89
  | _ -> failwith "DT: impossible branch"
))

# 334 "Base/Effect/Core.vuna"
let v_ctxPrev = (fun mc0 -> (match mc0 with
  | C_Ctx_MkCtx (dtb__92, dtb__93, dtb__94, dtb__95) -> dtb__94
  | _ -> failwith "DT: impossible branch"
))

# 337 "Base/Effect/Core.vuna"
let v_ctxSlot = (fun mc0 -> (match mc0 with
  | C_Ctx_MkCtx (dtb__96, dtb__97, dtb__98, dtb__99) -> dtb__99
  | _ -> failwith "DT: impossible branch"
))

# 354 "Base/Effect/Core.vuna"
let rec v_usedEpochSmall = (fun (fuel : int) (slot : int) (epoch : int) (xs : (int, int) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (if (fuel <= 0) then false else (let nd_uscrut4 = xs in (match nd_uscrut4 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__100, dtb__101) -> (match dtb__100 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__102; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__103 } -> (if (dtb__102 = slot) then (epoch <= dtb__103) else ((((v_usedEpochSmall (fuel - 1)) slot) epoch) dtb__101))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))))

# 342 "Base/Effect/Core.vuna"
let v_usedEpoch = (fun (fuel : int) (slot : int) (epoch : int) (used : t_Used) -> (if (fuel <= 0) then false else (match used with
  | C_Used_MkUsedSmall (dtb__104) -> ((((v_usedEpochSmall (fuel - 1)) slot) epoch) dtb__104)
  | C_Used_MkUsedBig (dtb__105) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Int) slot) dtb__105) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__106) -> (epoch <= dtb__106)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 364 "Base/Effect/Core.vuna"
let v_tailSlot = (-1)

# 380 "Base/Effect/Core.vuna"
let rec v_markUsedSmall = (fun (fuel : int) (slot : int) (epoch : int) (xs : (int, int) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (if (fuel <= 0) then (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = slot; B_dData_dTuple.f_Tuple2_t2_u1 = epoch }, Vuna_dCore.C_List_Nil)) else (let nd_uscrut4 = xs in (match nd_uscrut4 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__107, dtb__108) -> (match dtb__107 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__109; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__110 } -> (if (dtb__109 = slot) then (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = slot; B_dData_dTuple.f_Tuple2_t2_u1 = epoch }, dtb__108)) else (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__109; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__110 }, ((((v_markUsedSmall (fuel - 1)) slot) epoch) dtb__108))))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = slot; B_dData_dTuple.f_Tuple2_t2_u1 = epoch }, Vuna_dCore.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))))

# 389 "Base/Effect/Core.vuna"
let rec v_usedLen = (fun (fuel : int) (xs : (int, int) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (if (fuel <= 0) then 0 else (match xs with
  | Vuna_dCore.C_List_Nil -> 0
  | Vuna_dCore.C_List__x58__x58_ (dtb__111, dtb__112) -> (1 + ((v_usedLen (fuel - 1)) dtb__112))
  | _ -> failwith "DT: impossible branch"
)))

# 368 "Base/Effect/Core.vuna"
let v_markUsed = (fun (fuel : int) (slot : int) (epoch : int) (used : t_Used) -> (if (fuel <= 0) then (C_Used_MkUsedSmall ((Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = slot; B_dData_dTuple.f_Tuple2_t2_u1 = epoch }, Vuna_dCore.C_List_Nil)))) else (match used with
  | C_Used_MkUsedSmall (dtb__113) -> (let xs1 = ((((v_markUsedSmall (fuel - 1)) slot) epoch) dtb__113) in (if (((v_usedLen (fuel - 1)) xs1) > v_usedSmallLimit) then (C_Used_MkUsedBig ((((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Int) xs1))) else (C_Used_MkUsedSmall (xs1))))
  | C_Used_MkUsedBig (dtb__114) -> (C_Used_MkUsedBig ((((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_Int) Vuna_dCore.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_Int) slot) epoch) dtb__114)))
  | _ -> failwith "DT: impossible branch"
)))

# 399 "Base/Effect/Core.vuna"
let v_prependFree = (fun (slot : int) (free : int Vuna_dCore.t_List) -> (Vuna_dCore.C_List__x58__x58_ (slot, free)))

# 402 "Base/Effect/Core.vuna"
let v_samePrompt = (fun a b -> ((v_frameIdOf a) = (v_frameIdOf b)))

# 405 "Base/Effect/Core.vuna"
let rec v_depth = (fun (n : int) chain -> (if (n <= 0) then 0 else (match chain with
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | B_dData_dMaybe.C_Maybe_Just (dtb__115) -> (1 + ((v_depth (n - 1)) (v_framePrev dtb__115)))
  | _ -> failwith "DT: impossible branch"
)))

# 414 "Base/Effect/Core.vuna"
let rec v_inChain = (fun (fuel : int) f chain -> (if (fuel <= 0) then false else (match chain with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__116) -> (if ((v_samePrompt f) dtb__116) then true else (((v_inChain (fuel - 1)) f) (v_framePrev dtb__116)))
  | _ -> failwith "DT: impossible branch"
)))

# 424 "Base/Effect/Core.vuna"
let v_reinstall = (fun mc0 mc1 -> (match mc0 with
  | C_Frame_MkFrame (dtb__117, dtb__118, dtb__119, dtb__120, dtb__121, dtb__122, dtb__123, dtb__124, dtb__125) -> (C_Frame_MkFrame (dtb__117, dtb__118, dtb__119, dtb__120, dtb__121, dtb__122, mc1, dtb__124, dtb__125))
  | _ -> failwith "DT: impossible branch"
))

# 428 "Base/Effect/Core.vuna"
let v_reinstallIfMissing = (fun (fuel : int) f chain -> (if (((v_inChain fuel) f) chain) then chain else (B_dData_dMaybe.C_Maybe_Just (((v_reinstall f) chain)))))

# 431 "Base/Effect/Core.vuna"
let rec v_findFrame = (fun (fuel : int) (key : int) (name : int) chain -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match chain with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__126) -> (if (if ((v_frameKey dtb__126) = key) then ((v_frameName dtb__126) = name) else false) then (B_dData_dMaybe.C_Maybe_Just (dtb__126)) else ((((v_findFrame (fuel - 1)) key) name) (v_framePrev dtb__126)))
  | _ -> failwith "DT: impossible branch"
)))

# 643 "Base/Effect/Core.vuna"
let rec v_removeFrame = (fun (fuel : int) f chain -> (if (fuel <= 0) then chain else (match chain with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__127) -> (if ((v_samePrompt dtb__127) f) then (v_framePrev dtb__127) else (match dtb__127 with
  | C_Frame_MkFrame (dtb__128, dtb__129, dtb__130, dtb__131, dtb__132, dtb__133, dtb__134, dtb__135, dtb__136) -> (B_dData_dMaybe.C_Maybe_Just ((C_Frame_MkFrame (dtb__128, dtb__129, dtb__130, dtb__131, dtb__132, dtb__133, (((v_removeFrame (fuel - 1)) f) (v_framePrev dtb__127)), dtb__135, dtb__136))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 672 "Base/Effect/Core.vuna"
let v_cleanupRun = (fun (mc0 : t_Cleanup) -> (match mc0 with
  | C_Cleanup_MkCleanup (dtb__137) -> (dtb__137 0)
  | _ -> failwith "DT: impossible branch"
))

# 676 "Base/Effect/Core.vuna"
let rec v_dropCleanups = (fun (fuel : int) (depth : int) (cs : t_Cleanup Vuna_dCore.t_List) (d : int) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = cs; B_dData_dTuple.f_Tuple2_t2_u1 = d } else (if (d <= depth) then { B_dData_dTuple.f_Tuple2_t2_u0 = cs; B_dData_dTuple.f_Tuple2_t2_u1 = d } else (match cs with
  | Vuna_dCore.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = cs; B_dData_dTuple.f_Tuple2_t2_u1 = d }
  | Vuna_dCore.C_List__x58__x58_ (dtb__138, dtb__139) -> (let _u = (v_cleanupRun dtb__138) in ((((v_dropCleanups (fuel - 1)) depth) dtb__139) (d - 1)))
  | _ -> failwith "DT: impossible branch"
))))

# 657 "Base/Effect/Core.vuna"
let v_finish = (fun (fuel : int) st frame r -> (match ((((v_dropCleanups fuel) (v_frameCleanDepth (Obj.magic frame))) ((Obj.magic st)).f_MSt_msCleanups) ((Obj.magic st)).f_MSt_msCleanDepth) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__140; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__141 } -> (Obj.magic { B_dData_dTuple.f_Tuple2_t2_u0 = { f_MSt_msFrames = (((v_removeFrame fuel) (Obj.magic frame)) ((Obj.magic st)).f_MSt_msFrames); f_MSt_msCtx = ((Obj.magic st)).f_MSt_msCtx; f_MSt_msUsed = ((Obj.magic st)).f_MSt_msUsed; f_MSt_msNext = ((Obj.magic st)).f_MSt_msNext; f_MSt_msFree = ((Obj.magic st)).f_MSt_msFree; f_MSt_msEpoch = ((Obj.magic st)).f_MSt_msEpoch; f_MSt_msCleanups = dtb__140; f_MSt_msCleanDepth = dtb__141 }; B_dData_dTuple.f_Tuple2_t2_u1 = ((v_frameKOuter (Obj.magic frame)) (Obj.magic r)) })
  | _ -> failwith "DT: impossible branch"
))

# 622 "Base/Effect/Core.vuna"
let v_unwind = (fun (fuel : int) st frame r -> (match ((Obj.magic st)).f_MSt_msCtx with
  | B_dData_dMaybe.C_Maybe_Just (dtb__142) -> (Obj.magic (if ((v_samePrompt (v_ctxPrompt dtb__142)) (Obj.magic frame)) then { B_dData_dTuple.f_Tuple2_t2_u0 = { f_MSt_msFrames = ((Obj.magic st)).f_MSt_msFrames; f_MSt_msCtx = (v_ctxPrev dtb__142); f_MSt_msUsed = ((Obj.magic st)).f_MSt_msUsed; f_MSt_msNext = ((Obj.magic st)).f_MSt_msNext; f_MSt_msFree = ((v_prependFree (v_ctxSlot dtb__142)) ((Obj.magic st)).f_MSt_msFree); f_MSt_msEpoch = ((Obj.magic st)).f_MSt_msEpoch; f_MSt_msCleanups = ((Obj.magic st)).f_MSt_msCleanups; f_MSt_msCleanDepth = ((Obj.magic st)).f_MSt_msCleanDepth }; B_dData_dTuple.f_Tuple2_t2_u1 = ((v_ctxKRest dtb__142) (Obj.magic r)) } else ((((v_finish fuel) (Obj.magic st)) (Obj.magic frame)) (Obj.magic r))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic ((((v_finish fuel) (Obj.magic st)) (Obj.magic frame)) (Obj.magic r)))
  | _ -> failwith "DT: impossible branch"
))

# 444 "Base/Effect/Core.vuna"
let rec v_machineScoped = (fun (mc0 : int) mc1 mc2 mc3 -> (match (Obj.magic mc3) with
  | C_Scoped_MkScoped (dtb__143) -> (Obj.magic (let frame = (C_Frame_MkFrame ((v_frameKey (Obj.magic mc2)), (v_frameName (Obj.magic mc2)), (v_frameRet (Obj.magic mc2)), (v_frameOpH (Obj.magic mc2)), (fun _u -> (dtb__143 0)), (fun x -> (C_Control_MkDone ((Obj.magic x)))), (B_dData_dMaybe.C_Maybe_Just ((Obj.magic mc2))), ((Obj.magic mc1)).f_MSt_msCleanDepth, ((Obj.magic mc1)).f_MSt_msNext)) in (((v_runGo (mc0 - 1)) { f_MSt_msFrames = (B_dData_dMaybe.C_Maybe_Just ((Obj.magic frame))); f_MSt_msCtx = B_dData_dMaybe.C_Maybe_Nothing; f_MSt_msUsed = ((Obj.magic mc1)).f_MSt_msUsed; f_MSt_msNext = (((Obj.magic mc1)).f_MSt_msNext + 1); f_MSt_msFree = ((Obj.magic mc1)).f_MSt_msFree; f_MSt_msEpoch = ((Obj.magic mc1)).f_MSt_msEpoch; f_MSt_msCleanups = ((Obj.magic mc1)).f_MSt_msCleanups; f_MSt_msCleanDepth = ((Obj.magic mc1)).f_MSt_msCleanDepth }) ((dtb__143 0) (fun x -> (C_Control_MkReturn ((Obj.magic frame), (Obj.magic x))))))))
  | _ -> failwith "DT: impossible branch"
))
# 466 "Base/Effect/Core.vuna"
and v_runGo = (fun (fuel : int) st c -> (if (fuel <= 0) then (
# 468 "Base/Effect/Core.vuna"
try ((fun msg -> failwith msg) "effect machine: fuel exhausted") with dt_at_exn -> dt_at_reraise "Base/Effect/Core.vuna:468:5" dt_at_exn) else (match (Obj.magic c) with
  | C_Control_MkDone (dtb__144) -> (Obj.magic dtb__144)
  | C_Control_MkSeed (dtb__145, dtb__146) -> (Obj.magic (((v_runGo (fuel - 1)) (Obj.magic st)) dtb__146))
  | C_Control_MkApply (dtb__147, dtb__148) -> (Obj.magic (match (((v_step fuel) (Obj.magic st)) (Obj.magic c)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__149; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__150 } -> (Obj.magic (((v_runGo (fuel - 1)) dtb__149) dtb__150))
  | _ -> failwith "DT: impossible branch"
))
  | C_Control_MkPerform (dtb__151, dtb__152, dtb__153, dtb__154) -> (Obj.magic (match (((v_step fuel) (Obj.magic st)) (Obj.magic c)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__155; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__156 } -> (Obj.magic (((v_runGo (fuel - 1)) dtb__155) dtb__156))
  | _ -> failwith "DT: impossible branch"
))
  | C_Control_MkHandle (dtb__157, dtb__158, dtb__159, dtb__160, dtb__161, dtb__162) -> (Obj.magic (match (((v_step fuel) (Obj.magic st)) (Obj.magic c)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__163; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__164 } -> (Obj.magic (((v_runGo (fuel - 1)) dtb__163) dtb__164))
  | _ -> failwith "DT: impossible branch"
))
  | C_Control_MkSelf (dtb__165, dtb__166) -> (Obj.magic (match (((v_step fuel) (Obj.magic st)) (Obj.magic c)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__167; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__168 } -> (Obj.magic (((v_runGo (fuel - 1)) dtb__167) dtb__168))
  | _ -> failwith "DT: impossible branch"
))
  | C_Control_MkPushCleanup (dtb__169, dtb__170) -> (Obj.magic (match (((v_step fuel) (Obj.magic st)) (Obj.magic c)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__171; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__172 } -> (Obj.magic (((v_runGo (fuel - 1)) dtb__171) dtb__172))
  | _ -> failwith "DT: impossible branch"
))
  | C_Control_MkPopCleanup (dtb__173) -> (Obj.magic (match (((v_step fuel) (Obj.magic st)) (Obj.magic c)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__174; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__175 } -> (Obj.magic (((v_runGo (fuel - 1)) dtb__174) dtb__175))
  | _ -> failwith "DT: impossible branch"
))
  | C_Control_MkReturn (dtb__176, dtb__177) -> (Obj.magic (match (((v_step fuel) (Obj.magic st)) (Obj.magic c)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__178; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__179 } -> (Obj.magic (((v_runGo (fuel - 1)) dtb__178) dtb__179))
  | _ -> failwith "DT: impossible branch"
))
  | C_Control_MkKDone (dtb__180, dtb__181) -> (Obj.magic (match (((v_step fuel) (Obj.magic st)) (Obj.magic c)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__182; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__183 } -> (Obj.magic (((v_runGo (fuel - 1)) dtb__182) dtb__183))
  | _ -> failwith "DT: impossible branch"
))
  | C_Control_MkResume (dtb__184, dtb__185, dtb__186, dtb__187, dtb__188, dtb__189) -> (Obj.magic (match (((v_step fuel) (Obj.magic st)) (Obj.magic c)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__190; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__191 } -> (Obj.magic (((v_runGo (fuel - 1)) dtb__190) dtb__191))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 502 "Base/Effect/Core.vuna"
and v_step = (fun (mc0 : int) mc1 mc2 -> (match (Obj.magic mc2) with
  | C_Control_MkHandle (dtb__192, dtb__193, dtb__194, dtb__195, dtb__196, dtb__197) -> (Obj.magic (let frame = (C_Frame_MkFrame (dtb__192, dtb__193, dtb__194, dtb__195, dtb__196, dtb__197, ((Obj.magic mc1)).f_MSt_msFrames, ((Obj.magic mc1)).f_MSt_msCleanDepth, ((Obj.magic mc1)).f_MSt_msNext)) in { B_dData_dTuple.f_Tuple2_t2_u0 = { f_MSt_msFrames = (B_dData_dMaybe.C_Maybe_Just ((Obj.magic frame))); f_MSt_msCtx = ((Obj.magic mc1)).f_MSt_msCtx; f_MSt_msUsed = ((Obj.magic mc1)).f_MSt_msUsed; f_MSt_msNext = (((Obj.magic mc1)).f_MSt_msNext + 1); f_MSt_msFree = ((Obj.magic mc1)).f_MSt_msFree; f_MSt_msEpoch = ((Obj.magic mc1)).f_MSt_msEpoch; f_MSt_msCleanups = ((Obj.magic mc1)).f_MSt_msCleanups; f_MSt_msCleanDepth = ((Obj.magic mc1)).f_MSt_msCleanDepth }; B_dData_dTuple.f_Tuple2_t2_u1 = ((dtb__196 (v_toObj 0)) (fun x -> (C_Control_MkReturn ((Obj.magic frame), (Obj.magic x))))) }))
  | C_Control_MkSelf (dtb__198, dtb__199) -> (Obj.magic (match ((Obj.magic mc1)).f_MSt_msFrames with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (
# 581 "Base/Effect/Core.vuna"
try ((fun msg -> failwith msg) "handleScoped outside handler") with dt_at_exn -> dt_at_reraise "Base/Effect/Core.vuna:581:16" dt_at_exn))
  | B_dData_dMaybe.C_Maybe_Just (dtb__200) -> (Obj.magic (let frame = (C_Frame_MkFrame ((v_frameKey dtb__200), (v_frameName dtb__200), (v_frameRet dtb__200), (v_frameOpH dtb__200), dtb__198, dtb__199, ((Obj.magic mc1)).f_MSt_msFrames, ((Obj.magic mc1)).f_MSt_msCleanDepth, ((Obj.magic mc1)).f_MSt_msNext)) in { B_dData_dTuple.f_Tuple2_t2_u0 = { f_MSt_msFrames = (B_dData_dMaybe.C_Maybe_Just ((Obj.magic frame))); f_MSt_msCtx = ((Obj.magic mc1)).f_MSt_msCtx; f_MSt_msUsed = ((Obj.magic mc1)).f_MSt_msUsed; f_MSt_msNext = (((Obj.magic mc1)).f_MSt_msNext + 1); f_MSt_msFree = ((Obj.magic mc1)).f_MSt_msFree; f_MSt_msEpoch = ((Obj.magic mc1)).f_MSt_msEpoch; f_MSt_msCleanups = ((Obj.magic mc1)).f_MSt_msCleanups; f_MSt_msCleanDepth = ((Obj.magic mc1)).f_MSt_msCleanDepth }; B_dData_dTuple.f_Tuple2_t2_u1 = ((dtb__198 (v_toObj 0)) (fun x -> (C_Control_MkReturn ((Obj.magic frame), (Obj.magic x))))) }))
  | _ -> failwith "DT: impossible branch"
))
  | C_Control_MkPerform (dtb__201, dtb__202, dtb__203, dtb__204) -> (Obj.magic (match ((((v_findFrame (mc0 - 1)) dtb__201) dtb__202) ((Obj.magic mc1)).f_MSt_msFrames) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (
# 556 "Base/Effect/Core.vuna"
try ((fun msg -> failwith msg) "unhandled effect") with dt_at_exn -> dt_at_reraise "Base/Effect/Core.vuna:556:16" dt_at_exn))
  | B_dData_dMaybe.C_Maybe_Just (dtb__205) -> (Obj.magic (let slot = (match ((Obj.magic mc1)).f_MSt_msFree with
  | Vuna_dCore.C_List__x58__x58_ (dtb__210, dtb__211) -> dtb__210
  | Vuna_dCore.C_List_Nil -> ((Obj.magic mc1)).f_MSt_msNext
  | _ -> failwith "DT: impossible branch"
) in (let free = (match ((Obj.magic mc1)).f_MSt_msFree with
  | Vuna_dCore.C_List__x58__x58_ (dtb__208, dtb__209) -> dtb__209
  | Vuna_dCore.C_List_Nil -> ((Obj.magic mc1)).f_MSt_msFree
  | _ -> failwith "DT: impossible branch"
) in (let next = (match ((Obj.magic mc1)).f_MSt_msFree with
  | Vuna_dCore.C_List__x58__x58_ (dtb__206, dtb__207) -> ((Obj.magic mc1)).f_MSt_msNext
  | Vuna_dCore.C_List_Nil -> (((Obj.magic mc1)).f_MSt_msNext + 1)
  | _ -> failwith "DT: impossible branch"
) in (let epoch = (((Obj.magic mc1)).f_MSt_msEpoch + 1) in (let st1 = { f_MSt_msFrames = ((Obj.magic mc1)).f_MSt_msFrames; f_MSt_msCtx = ((Obj.magic mc1)).f_MSt_msCtx; f_MSt_msUsed = ((Obj.magic mc1)).f_MSt_msUsed; f_MSt_msNext = next; f_MSt_msFree = free; f_MSt_msEpoch = epoch; f_MSt_msCleanups = ((Obj.magic mc1)).f_MSt_msCleanups; f_MSt_msCleanDepth = ((Obj.magic mc1)).f_MSt_msCleanDepth } in { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic st1); B_dData_dTuple.f_Tuple2_t2_u1 = (((((v_frameOpH dtb__205) dtb__203) (fun v rest -> (C_Control_MkSeed ((Obj.magic st1), (C_Control_MkResume (dtb__205, dtb__204, slot, epoch, (Obj.magic v), (Obj.magic rest))))))) (fun r -> (C_Control_MkKDone (dtb__205, (Obj.magic r))))) (fun th -> ((((v_machineScoped (mc0 - 1)) (Obj.magic mc1)) dtb__205) (Obj.magic th)))) }))))))
  | _ -> failwith "DT: impossible branch"
))
  | C_Control_MkResume (dtb__212, dtb__213, dtb__214, dtb__215, dtb__216, dtb__217) -> (Obj.magic (match dtb__217 with
  | C_Rest_MkRestTail -> (Obj.magic (if ((((v_usedEpoch (mc0 - 1)) v_tailSlot) dtb__215) ((Obj.magic mc1)).f_MSt_msUsed) then (
# 528 "Base/Effect/Core.vuna"
try ((fun msg -> failwith msg) "continuation already resumed") with dt_at_exn -> dt_at_reraise "Base/Effect/Core.vuna:528:9" dt_at_exn) else { B_dData_dTuple.f_Tuple2_t2_u0 = { f_MSt_msFrames = (((v_reinstallIfMissing (mc0 - 1)) dtb__212) ((Obj.magic mc1)).f_MSt_msFrames); f_MSt_msCtx = ((Obj.magic mc1)).f_MSt_msCtx; f_MSt_msUsed = ((((v_markUsed (mc0 - 1)) v_tailSlot) dtb__215) ((Obj.magic mc1)).f_MSt_msUsed); f_MSt_msNext = ((Obj.magic mc1)).f_MSt_msNext; f_MSt_msFree = ((Obj.magic mc1)).f_MSt_msFree; f_MSt_msEpoch = ((Obj.magic mc1)).f_MSt_msEpoch; f_MSt_msCleanups = ((Obj.magic mc1)).f_MSt_msCleanups; f_MSt_msCleanDepth = ((Obj.magic mc1)).f_MSt_msCleanDepth }; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__213 dtb__216) }))
  | C_Rest_MkRestCont (dtb__218) -> (Obj.magic (if ((((v_usedEpoch (mc0 - 1)) dtb__214) dtb__215) ((Obj.magic mc1)).f_MSt_msUsed) then (
# 542 "Base/Effect/Core.vuna"
try ((fun msg -> failwith msg) "continuation already resumed") with dt_at_exn -> dt_at_reraise "Base/Effect/Core.vuna:542:9" dt_at_exn) else { B_dData_dTuple.f_Tuple2_t2_u0 = { f_MSt_msFrames = (((v_reinstallIfMissing (mc0 - 1)) dtb__212) ((Obj.magic mc1)).f_MSt_msFrames); f_MSt_msCtx = (B_dData_dMaybe.C_Maybe_Just ((C_Ctx_MkCtx (dtb__212, dtb__218, ((Obj.magic mc1)).f_MSt_msCtx, dtb__214)))); f_MSt_msUsed = ((((v_markUsed (mc0 - 1)) dtb__214) dtb__215) ((Obj.magic mc1)).f_MSt_msUsed); f_MSt_msNext = ((Obj.magic mc1)).f_MSt_msNext; f_MSt_msFree = ((Obj.magic mc1)).f_MSt_msFree; f_MSt_msEpoch = ((Obj.magic mc1)).f_MSt_msEpoch; f_MSt_msCleanups = ((Obj.magic mc1)).f_MSt_msCleanups; f_MSt_msCleanDepth = ((Obj.magic mc1)).f_MSt_msCleanDepth }; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__213 dtb__216) }))
  | _ -> failwith "DT: impossible branch"
))
  | C_Control_MkReturn (dtb__219, dtb__220) -> (Obj.magic ((((v_unwind mc0) (Obj.magic mc1)) dtb__219) ((v_frameRet dtb__219) dtb__220)))
  | C_Control_MkKDone (dtb__221, dtb__222) -> (Obj.magic ((((v_unwind mc0) (Obj.magic mc1)) dtb__221) dtb__222))
  | C_Control_MkPopCleanup (dtb__223) -> (Obj.magic (match ((Obj.magic mc1)).f_MSt_msCleanups with
  | Vuna_dCore.C_List_Nil -> (Obj.magic { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic mc1); B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__223 (v_toObj 0)) })
  | Vuna_dCore.C_List__x58__x58_ (dtb__224, dtb__225) -> (Obj.magic { B_dData_dTuple.f_Tuple2_t2_u0 = { f_MSt_msFrames = ((Obj.magic mc1)).f_MSt_msFrames; f_MSt_msCtx = ((Obj.magic mc1)).f_MSt_msCtx; f_MSt_msUsed = ((Obj.magic mc1)).f_MSt_msUsed; f_MSt_msNext = ((Obj.magic mc1)).f_MSt_msNext; f_MSt_msFree = ((Obj.magic mc1)).f_MSt_msFree; f_MSt_msEpoch = ((Obj.magic mc1)).f_MSt_msEpoch; f_MSt_msCleanups = dtb__225; f_MSt_msCleanDepth = (((Obj.magic mc1)).f_MSt_msCleanDepth - 1) }; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__223 (v_toObj 0)) })
  | _ -> failwith "DT: impossible branch"
))
  | C_Control_MkPushCleanup (dtb__226, dtb__227) -> (Obj.magic { B_dData_dTuple.f_Tuple2_t2_u0 = { f_MSt_msFrames = ((Obj.magic mc1)).f_MSt_msFrames; f_MSt_msCtx = ((Obj.magic mc1)).f_MSt_msCtx; f_MSt_msUsed = ((Obj.magic mc1)).f_MSt_msUsed; f_MSt_msNext = ((Obj.magic mc1)).f_MSt_msNext; f_MSt_msFree = ((Obj.magic mc1)).f_MSt_msFree; f_MSt_msEpoch = ((Obj.magic mc1)).f_MSt_msEpoch; f_MSt_msCleanups = (Vuna_dCore.C_List__x58__x58_ (dtb__226, ((Obj.magic mc1)).f_MSt_msCleanups)); f_MSt_msCleanDepth = (((Obj.magic mc1)).f_MSt_msCleanDepth + 1) }; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__227 (v_toObj 0)) })
  | C_Control_MkApply (dtb__228, dtb__229) -> (Obj.magic { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic mc1); B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__228 dtb__229) })
  | C_Control_MkSeed (dtb__230, dtb__231) -> (Obj.magic { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic mc1); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__231 })
  | C_Control_MkDone (dtb__232) -> (Obj.magic { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic mc1); B_dData_dTuple.f_Tuple2_t2_u1 = (C_Control_MkDone (dtb__232)) })
  | _ -> failwith "DT: impossible branch"
))

# 691 "Base/Effect/Core.vuna"
let v_machineRun = (fun c -> (((v_runGo 1000000000) v_emptySt) (Obj.magic c)))

# 698 "Base/Effect/Core.vuna"
let v_runDetached = (fun mc0 -> (match (Obj.magic mc0) with
  | C_Control_MkSeed (dtb__233, dtb__234) -> (Obj.magic (((v_runGo 1000000000) { f_MSt_msFrames = (dtb__233).f_MSt_msFrames; f_MSt_msCtx = B_dData_dMaybe.C_Maybe_Nothing; f_MSt_msUsed = (dtb__233).f_MSt_msUsed; f_MSt_msNext = (dtb__233).f_MSt_msNext; f_MSt_msFree = (dtb__233).f_MSt_msFree; f_MSt_msEpoch = (dtb__233).f_MSt_msEpoch; f_MSt_msCleanups = (dtb__233).f_MSt_msCleanups; f_MSt_msCleanDepth = (dtb__233).f_MSt_msCleanDepth }) dtb__234))
  | _ -> (Obj.magic (v_machineRun (Obj.magic mc0)))
))

# 291 "Base/Effect/Core.vuna"
let v_msFrames = (fun p -> (match p with
  | { f_MSt_msFrames = dtb__235; f_MSt_msCtx = dtb__236; f_MSt_msUsed = dtb__237; f_MSt_msNext = dtb__238; f_MSt_msFree = dtb__239; f_MSt_msEpoch = dtb__240; f_MSt_msCleanups = dtb__241; f_MSt_msCleanDepth = dtb__242 } -> dtb__235
  | _ -> failwith "DT: impossible branch"
))

# 292 "Base/Effect/Core.vuna"
let v_msCtx = (fun p -> (match p with
  | { f_MSt_msFrames = dtb__243; f_MSt_msCtx = dtb__244; f_MSt_msUsed = dtb__245; f_MSt_msNext = dtb__246; f_MSt_msFree = dtb__247; f_MSt_msEpoch = dtb__248; f_MSt_msCleanups = dtb__249; f_MSt_msCleanDepth = dtb__250 } -> dtb__244
  | _ -> failwith "DT: impossible branch"
))

# 293 "Base/Effect/Core.vuna"
let v_msUsed = (fun p -> (match p with
  | { f_MSt_msFrames = dtb__251; f_MSt_msCtx = dtb__252; f_MSt_msUsed = dtb__253; f_MSt_msNext = dtb__254; f_MSt_msFree = dtb__255; f_MSt_msEpoch = dtb__256; f_MSt_msCleanups = dtb__257; f_MSt_msCleanDepth = dtb__258 } -> dtb__253
  | _ -> failwith "DT: impossible branch"
))

# 294 "Base/Effect/Core.vuna"
let v_msNext = (fun p -> (match p with
  | { f_MSt_msFrames = dtb__259; f_MSt_msCtx = dtb__260; f_MSt_msUsed = dtb__261; f_MSt_msNext = dtb__262; f_MSt_msFree = dtb__263; f_MSt_msEpoch = dtb__264; f_MSt_msCleanups = dtb__265; f_MSt_msCleanDepth = dtb__266 } -> dtb__262
  | _ -> failwith "DT: impossible branch"
))

# 295 "Base/Effect/Core.vuna"
let v_msFree = (fun p -> (match p with
  | { f_MSt_msFrames = dtb__267; f_MSt_msCtx = dtb__268; f_MSt_msUsed = dtb__269; f_MSt_msNext = dtb__270; f_MSt_msFree = dtb__271; f_MSt_msEpoch = dtb__272; f_MSt_msCleanups = dtb__273; f_MSt_msCleanDepth = dtb__274 } -> dtb__271
  | _ -> failwith "DT: impossible branch"
))

# 296 "Base/Effect/Core.vuna"
let v_msEpoch = (fun p -> (match p with
  | { f_MSt_msFrames = dtb__275; f_MSt_msCtx = dtb__276; f_MSt_msUsed = dtb__277; f_MSt_msNext = dtb__278; f_MSt_msFree = dtb__279; f_MSt_msEpoch = dtb__280; f_MSt_msCleanups = dtb__281; f_MSt_msCleanDepth = dtb__282 } -> dtb__280
  | _ -> failwith "DT: impossible branch"
))

# 297 "Base/Effect/Core.vuna"
let v_msCleanups = (fun p -> (match p with
  | { f_MSt_msFrames = dtb__283; f_MSt_msCtx = dtb__284; f_MSt_msUsed = dtb__285; f_MSt_msNext = dtb__286; f_MSt_msFree = dtb__287; f_MSt_msEpoch = dtb__288; f_MSt_msCleanups = dtb__289; f_MSt_msCleanDepth = dtb__290 } -> dtb__289
  | _ -> failwith "DT: impossible branch"
))

# 298 "Base/Effect/Core.vuna"
let v_msCleanDepth = (fun p -> (match p with
  | { f_MSt_msFrames = dtb__291; f_MSt_msCtx = dtb__292; f_MSt_msUsed = dtb__293; f_MSt_msNext = dtb__294; f_MSt_msFree = dtb__295; f_MSt_msEpoch = dtb__296; f_MSt_msCleanups = dtb__297; f_MSt_msCleanDepth = dtb__298 } -> dtb__298
  | _ -> failwith "DT: impossible branch"
))
