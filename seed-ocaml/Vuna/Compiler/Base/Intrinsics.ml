open Vuna_runtime
type t_BuiltinTy = C_BuiltinTy_ITy | C_BuiltinTy_IInt | C_BuiltinTy_IStr | C_BuiltinTy_IBool | C_BuiltinTy_INat | C_BuiltinTy_IList of (t_BuiltinTy) | C_BuiltinTy_IEff of (t_BuiltinTy) | C_BuiltinTy_IEffHost of (t_BuiltinTy) | C_BuiltinTy_IFun of (t_BuiltinTy) * (t_BuiltinTy) | C_BuiltinTy_IFun1 of (t_BuiltinTy) * (t_BuiltinTy) | C_BuiltinTy_ILinFun of (t_BuiltinTy) * (t_BuiltinTy) | C_BuiltinTy_IVar of (string) | C_BuiltinTy_IArray of (t_BuiltinTy) | C_BuiltinTy_ICell of (t_BuiltinTy) | C_BuiltinTy_IMArray of (t_BuiltinTy) | C_BuiltinTy_IMDynArray of (t_BuiltinTy) | C_BuiltinTy_IMBuffer | C_BuiltinTy_IThread of (t_BuiltinTy) | C_BuiltinTy_IMutex | C_BuiltinTy_ICondvar | C_BuiltinTy_IAtomic | C_BuiltinTy_IPi of (string) * (t_BuiltinTy) | C_BuiltinTy_IFloat | C_BuiltinTy_IGlobal of (string) | C_BuiltinTy_IVec of (t_BuiltinTy) * (t_BuiltinTy) | C_BuiltinTy_IPiNat of (string) * (t_BuiltinTy)
and t_TypeIntrinsic = { f_TypeIntrinsic_typeIntrinsicCtorName : string; f_TypeIntrinsic_typeIntrinsicCtorArity : int }
and t_HostClass = C_HostClass_HostHandled | C_HostClass_HostDirect of (string) * (string) | C_HostClass_HostAbort of (string) * (string)
and t_BuiltinEffect = { f_BuiltinEffect_beTag : string; f_BuiltinEffect_beImpl : string; f_BuiltinEffect_beHost : t_HostClass; f_BuiltinEffect_beErrorImpl : string; f_BuiltinEffect_beErrorHost : t_HostClass }
and t_BuiltinEffectKind = C_BuiltinEffectKind_BkConsole | C_BuiltinEffectKind_BkFs | C_BuiltinEffectKind_BkClock | C_BuiltinEffectKind_BkEnv | C_BuiltinEffectKind_BkProcess | C_BuiltinEffectKind_BkStdin | C_BuiltinEffectKind_BkTty | C_BuiltinEffectKind_BkNet
and t_HostSupport = { f_HostSupport_hsTag : string; f_HostSupport_hsOcaml : string; f_HostSupport_hsNative : string; f_HostSupport_hsWasm : string }
and t_IntrinsicOp = C_IntrinsicOp_OpNone | C_IntrinsicOp_OpAdd | C_IntrinsicOp_OpSub | C_IntrinsicOp_OpMul | C_IntrinsicOp_OpDiv | C_IntrinsicOp_OpEqInt | C_IntrinsicOp_OpNeqInt | C_IntrinsicOp_OpLtInt | C_IntrinsicOp_OpLeInt | C_IntrinsicOp_OpGtInt | C_IntrinsicOp_OpGeInt | C_IntrinsicOp_OpEqStr | C_IntrinsicOp_OpNeqStr | C_IntrinsicOp_OpLtValue | C_IntrinsicOp_OpLeValue | C_IntrinsicOp_OpGtValue | C_IntrinsicOp_OpGeValue | C_IntrinsicOp_OpConcat | C_IntrinsicOp_OpAnd | C_IntrinsicOp_OpOr | C_IntrinsicOp_OpStrFromInt | C_IntrinsicOp_OpStrLength | C_IntrinsicOp_OpStrUnpack | C_IntrinsicOp_OpStrPack | C_IntrinsicOp_OpStrConcatMany | C_IntrinsicOp_OpStrSubstTemplate | C_IntrinsicOp_OpStrHash | C_IntrinsicOp_OpStrDispatchId | C_IntrinsicOp_OpStrAt | C_IntrinsicOp_OpStrSubstring | C_IntrinsicOp_OpStrShow | C_IntrinsicOp_OpNatAdd | C_IntrinsicOp_OpNatSub | C_IntrinsicOp_OpNatMul | C_IntrinsicOp_OpNatDiv | C_IntrinsicOp_OpNatToInt | C_IntrinsicOp_OpNatFromInt | C_IntrinsicOp_OpAddF | C_IntrinsicOp_OpSubF | C_IntrinsicOp_OpMulF | C_IntrinsicOp_OpDivF | C_IntrinsicOp_OpEqF | C_IntrinsicOp_OpNeqF | C_IntrinsicOp_OpLtF | C_IntrinsicOp_OpLeF | C_IntrinsicOp_OpGtF | C_IntrinsicOp_OpGeF | C_IntrinsicOp_OpFloatAbs | C_IntrinsicOp_OpFloatSqrt | C_IntrinsicOp_OpStrFromFloat | C_IntrinsicOp_OpFloatFromInt | C_IntrinsicOp_OpIntFromFloat | C_IntrinsicOp_OpIdentity | C_IntrinsicOp_OpBitAnd | C_IntrinsicOp_OpBitOr | C_IntrinsicOp_OpBitXor | C_IntrinsicOp_OpBitNot | C_IntrinsicOp_OpBitShl | C_IntrinsicOp_OpBitShr
and t_Intrinsic = { f_Intrinsic_intrinsicSym : Base_dRuntimeSym.t_IrRtContractSym; f_Intrinsic_intrinsicSignature : t_BuiltinTy; f_Intrinsic_intrinsicOp : t_IntrinsicOp; f_Intrinsic_intrinsicVisible : bool }
and t_FamilyRepr = C_FamilyRepr_FamReprBool | C_FamilyRepr_FamReprNat | C_FamilyRepr_FamReprBoxed
and t_CanonicalFamily = { f_CanonicalFamily_cfName : string; f_CanonicalFamily_cfCtors : string Vuna_dCore.t_List; f_CanonicalFamily_cfRepr : t_FamilyRepr }

# 248 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Intrinsics_x36_46_x36_BuiltinEffectKind = (B_dClass_dEnumerate.C_Enumerate_Enumerate ((Vuna_dCore.C_List__x58__x58_ (C_BuiltinEffectKind_BkConsole, (Vuna_dCore.C_List__x58__x58_ (C_BuiltinEffectKind_BkFs, (Vuna_dCore.C_List__x58__x58_ (C_BuiltinEffectKind_BkClock, (Vuna_dCore.C_List__x58__x58_ (C_BuiltinEffectKind_BkEnv, (Vuna_dCore.C_List__x58__x58_ (C_BuiltinEffectKind_BkProcess, (Vuna_dCore.C_List__x58__x58_ (C_BuiltinEffectKind_BkStdin, (Vuna_dCore.C_List__x58__x58_ (C_BuiltinEffectKind_BkTty, (Vuna_dCore.C_List__x58__x58_ (C_BuiltinEffectKind_BkNet, Vuna_dCore.C_List_Nil))))))))))))))))))

# 80 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_arityOfType = (fun (mc0 : t_BuiltinTy) -> (match mc0 with
  | C_BuiltinTy_IPi (dtb__0, dtb__1) -> (v_arityOfType dtb__1)
  | C_BuiltinTy_IFun1 (dtb__2, dtb__3) -> (1 + (v_arityOfType dtb__3))
  | C_BuiltinTy_IFun (dtb__4, dtb__5) -> (1 + (v_arityOfType dtb__5))
  | _ -> 0
))

# 100 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_arrayTypeName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiArrayTypeName)

# 105 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_linFunTypeName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiLinFunTypeName)

# 109 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_unitTypeName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiUnitTypeName)

# 113 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_unitCtorName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiUnitCtorName)

# 117 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_discardLinFunName = "@vuna@discardLinFun"

# 121 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_vecTypeName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiVecTypeName)

# 125 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_vecGetName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiVecGetName)

# 130 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_vecFlatMarkerName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiVecFlatMarkerName)

# 134 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_cellTypeName = "@vuna@Cell"

# 138 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_marrayTypeName = "@vuna@MArray"

# 142 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_mdynArrayTypeName = "@vuna@MDynArray"

# 146 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_mbufferTypeName = "@vuna@MBuffer"

# 150 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_threadTypeName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiThreadTypeName)

# 154 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_mutexTypeName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiMutexTypeName)

# 158 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_condvarTypeName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiCondvarTypeName)

# 162 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_atomicTypeName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiAtomicTypeName)

# 166 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_typeIntrinsicArities = (Vuna_dCore.C_List__x58__x58_ ({ f_TypeIntrinsic_typeIntrinsicCtorName = v_arrayTypeName; f_TypeIntrinsic_typeIntrinsicCtorArity = 1 }, (Vuna_dCore.C_List__x58__x58_ ({ f_TypeIntrinsic_typeIntrinsicCtorName = v_cellTypeName; f_TypeIntrinsic_typeIntrinsicCtorArity = 1 }, (Vuna_dCore.C_List__x58__x58_ ({ f_TypeIntrinsic_typeIntrinsicCtorName = v_marrayTypeName; f_TypeIntrinsic_typeIntrinsicCtorArity = 1 }, (Vuna_dCore.C_List__x58__x58_ ({ f_TypeIntrinsic_typeIntrinsicCtorName = v_mdynArrayTypeName; f_TypeIntrinsic_typeIntrinsicCtorArity = 1 }, (Vuna_dCore.C_List__x58__x58_ ({ f_TypeIntrinsic_typeIntrinsicCtorName = v_mbufferTypeName; f_TypeIntrinsic_typeIntrinsicCtorArity = 0 }, (Vuna_dCore.C_List__x58__x58_ ({ f_TypeIntrinsic_typeIntrinsicCtorName = v_threadTypeName; f_TypeIntrinsic_typeIntrinsicCtorArity = 1 }, (Vuna_dCore.C_List__x58__x58_ ({ f_TypeIntrinsic_typeIntrinsicCtorName = v_mutexTypeName; f_TypeIntrinsic_typeIntrinsicCtorArity = 0 }, (Vuna_dCore.C_List__x58__x58_ ({ f_TypeIntrinsic_typeIntrinsicCtorName = v_condvarTypeName; f_TypeIntrinsic_typeIntrinsicCtorArity = 0 }, (Vuna_dCore.C_List__x58__x58_ ({ f_TypeIntrinsic_typeIntrinsicCtorName = v_atomicTypeName; f_TypeIntrinsic_typeIntrinsicCtorArity = 0 }, (Vuna_dCore.C_List__x58__x58_ ({ f_TypeIntrinsic_typeIntrinsicCtorName = v_linFunTypeName; f_TypeIntrinsic_typeIntrinsicCtorArity = 2 }, Vuna_dCore.C_List_Nil))))))))))))))))))))

# 261 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_builtinEffectOf = (fun (mc0 : t_BuiltinEffectKind) -> (match mc0 with
  | C_BuiltinEffectKind_BkNet -> { f_BuiltinEffect_beTag = "Base.Effect.Net.NetOp"; f_BuiltinEffect_beImpl = "Base.Effect.Net.runNetHost"; f_BuiltinEffect_beHost = C_HostClass_HostHandled; f_BuiltinEffect_beErrorImpl = "Base.Effect.Net.runNetErrorHost"; f_BuiltinEffect_beErrorHost = C_HostClass_HostHandled }
  | C_BuiltinEffectKind_BkTty -> { f_BuiltinEffect_beTag = "Base.Effect.Tty.TtyOp"; f_BuiltinEffect_beImpl = "Base.Effect.Tty.runTtyHost"; f_BuiltinEffect_beHost = C_HostClass_HostHandled; f_BuiltinEffect_beErrorImpl = ""; f_BuiltinEffect_beErrorHost = C_HostClass_HostHandled }
  | C_BuiltinEffectKind_BkStdin -> { f_BuiltinEffect_beTag = "Base.Effect.Stdin.StdinOp"; f_BuiltinEffect_beImpl = "Base.Effect.Stdin.runStdinHost"; f_BuiltinEffect_beHost = (C_HostClass_HostDirect ("stdin", "Base.Effect.Stdin.stdinOpHIOHost")); f_BuiltinEffect_beErrorImpl = ""; f_BuiltinEffect_beErrorHost = C_HostClass_HostHandled }
  | C_BuiltinEffectKind_BkProcess -> { f_BuiltinEffect_beTag = "Base.Effect.Process.ProcessOp"; f_BuiltinEffect_beImpl = "Base.Effect.Process.runProcessHost"; f_BuiltinEffect_beHost = C_HostClass_HostHandled; f_BuiltinEffect_beErrorImpl = "Base.Effect.Process.runProcessErrorHost"; f_BuiltinEffect_beErrorHost = C_HostClass_HostHandled }
  | C_BuiltinEffectKind_BkEnv -> { f_BuiltinEffect_beTag = "Base.Effect.Env.EnvOp"; f_BuiltinEffect_beImpl = "Base.Effect.Env.runEnvHost"; f_BuiltinEffect_beHost = (C_HostClass_HostDirect ("env", "Base.Effect.Env.envOpHIOHost")); f_BuiltinEffect_beErrorImpl = ""; f_BuiltinEffect_beErrorHost = C_HostClass_HostHandled }
  | C_BuiltinEffectKind_BkClock -> { f_BuiltinEffect_beTag = "Base.Effect.Clock.ClockOp"; f_BuiltinEffect_beImpl = "Base.Effect.Clock.runClockHost"; f_BuiltinEffect_beHost = (C_HostClass_HostDirect ("clock", "Base.Effect.Clock.clockOpHIOHost")); f_BuiltinEffect_beErrorImpl = ""; f_BuiltinEffect_beErrorHost = C_HostClass_HostHandled }
  | C_BuiltinEffectKind_BkFs -> { f_BuiltinEffect_beTag = "Base.Effect.Fs.FsOp"; f_BuiltinEffect_beImpl = "Base.Effect.Fs.runFsHost"; f_BuiltinEffect_beHost = (C_HostClass_HostDirect ("fs", "Base.Effect.Fs.fsOpHIOHost")); f_BuiltinEffect_beErrorImpl = "Base.Effect.Fs.runFsErrorHost"; f_BuiltinEffect_beErrorHost = (C_HostClass_HostAbort ("fs-error", "Base.Effect.Fs.fsErrorText")) }
  | C_BuiltinEffectKind_BkConsole -> { f_BuiltinEffect_beTag = "Base.Effect.Console.ConsoleOp"; f_BuiltinEffect_beImpl = "Base.Effect.Console.runConsoleHost"; f_BuiltinEffect_beHost = (C_HostClass_HostDirect ("console", "Base.Effect.Console.consoleOpHIOHost")); f_BuiltinEffect_beErrorImpl = ""; f_BuiltinEffect_beErrorHost = C_HostClass_HostHandled }
  | _ -> failwith "DT: impossible branch"
))

# 315 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_builtinEffectTag = (fun (kind : t_BuiltinEffectKind) -> ((v_builtinEffectOf kind)).f_BuiltinEffect_beTag)

# 322 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_builtinKindOfTagRest = (fun (mc0 : string) (mc1 : t_BuiltinEffectKind Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__6, dtb__7) -> (if ((v_builtinEffectTag dtb__6) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__6)) else ((v_builtinKindOfTagRest mc0) dtb__7))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 319 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_builtinKindOfTag = (fun (tag : string) -> ((v_builtinKindOfTagRest tag) (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Intrinsics_x36_46_x36_BuiltinEffectKind)))

# 340 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hostClassRuntimeNames = (fun (mc0 : t_HostClass) -> (match mc0 with
  | C_HostClass_HostAbort (dtb__8, dtb__9) -> (Vuna_dCore.C_List__x58__x58_ (dtb__8, (Vuna_dCore.C_List__x58__x58_ (dtb__9, Vuna_dCore.C_List_Nil))))
  | C_HostClass_HostDirect (dtb__10, dtb__11) -> (Vuna_dCore.C_List__x58__x58_ (dtb__10, (Vuna_dCore.C_List__x58__x58_ (dtb__11, Vuna_dCore.C_List_Nil))))
  | C_HostClass_HostHandled -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 334 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effectRuntimeNames = (fun (e : t_BuiltinEffect) -> ((B_dData_dList.v_append ((B_dData_dList.v_filter (fun (n : string) -> (n <> ""))) (Vuna_dCore.C_List__x58__x58_ ((e).f_BuiltinEffect_beImpl, (Vuna_dCore.C_List__x58__x58_ ((e).f_BuiltinEffect_beErrorImpl, Vuna_dCore.C_List_Nil)))))) ((B_dData_dList.v_append (v_hostClassRuntimeNames (e).f_BuiltinEffect_beHost)) (v_hostClassRuntimeNames (e).f_BuiltinEffect_beErrorHost))))

# 348 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_builtinEffects = ((B_dData_dList.v_map v_builtinEffectOf) (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Intrinsics_x36_46_x36_BuiltinEffectKind))

# 331 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_runtimeContractNames = (Vuna_dCore.C_List__x58__x58_ ("Base.Effect.Core.runMain", ((B_dData_dList.v_concatMap v_effectRuntimeNames) v_builtinEffects)))

# 352 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_builtinEffectTags = ((B_dData_dList.v_map v_builtinEffectTag) (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Intrinsics_x36_46_x36_BuiltinEffectKind))

# 359 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_builtinEffectImplOfRest = (fun (mc0 : string) (mc1 : t_BuiltinEffect Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__12, dtb__13) -> (if ((dtb__12).f_BuiltinEffect_beTag = mc0) then (dtb__12).f_BuiltinEffect_beImpl else ((v_builtinEffectImplOfRest mc0) dtb__13))
  | Vuna_dCore.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 356 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_builtinEffectImplOf = (fun (tag : string) -> ((v_builtinEffectImplOfRest tag) v_builtinEffects))

# 368 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_builtinEffectErrorRunHostOfRest = (fun (mc0 : string) (mc1 : t_BuiltinEffect Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__14, dtb__15) -> (if ((dtb__14).f_BuiltinEffect_beTag = mc0) then (dtb__14).f_BuiltinEffect_beErrorImpl else ((v_builtinEffectErrorRunHostOfRest mc0) dtb__15))
  | Vuna_dCore.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 365 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_builtinEffectErrorRunHostOf = (fun (tag : string) -> ((v_builtinEffectErrorRunHostOfRest tag) v_builtinEffects))

# 377 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_hostClassOfRest = (fun (mc0 : string) (mc1 : t_BuiltinEffect Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__16, dtb__17) -> (if (if (mc0 = (dtb__16).f_BuiltinEffect_beImpl) then ((dtb__16).f_BuiltinEffect_beImpl <> "") else false) then (B_dData_dMaybe.C_Maybe_Just ((dtb__16).f_BuiltinEffect_beHost)) else (if (if (mc0 = (dtb__16).f_BuiltinEffect_beErrorImpl) then ((dtb__16).f_BuiltinEffect_beErrorImpl <> "") else false) then (B_dData_dMaybe.C_Maybe_Just ((dtb__16).f_BuiltinEffect_beErrorHost)) else ((v_hostClassOfRest mc0) dtb__17)))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 374 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hostClassOf = (fun (name : string) -> ((v_hostClassOfRest name) v_builtinEffects))

# 402 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_directClassForKey = (fun (mc0 : string) (mc1 : t_HostClass) -> (match mc1 with
  | C_HostClass_HostHandled -> B_dData_dMaybe.C_Maybe_Nothing
  | C_HostClass_HostAbort (dtb__18, dtb__19) -> (if (dtb__18 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc1)) else B_dData_dMaybe.C_Maybe_Nothing)
  | C_HostClass_HostDirect (dtb__20, dtb__21) -> (if (dtb__20 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc1)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 392 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_hostClassOfSendKeyRest = (fun (mc0 : string) (mc1 : t_BuiltinEffect Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__22, dtb__23) -> (match ((v_directClassForKey mc0) (dtb__22).f_BuiltinEffect_beHost) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__24) -> (B_dData_dMaybe.C_Maybe_Just (dtb__24))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_directClassForKey mc0) (dtb__22).f_BuiltinEffect_beErrorHost) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__25) -> (B_dData_dMaybe.C_Maybe_Just (dtb__25))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_hostClassOfSendKeyRest mc0) dtb__23)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 389 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hostClassOfSendKey = (fun (key : string) -> ((v_hostClassOfSendKeyRest key) v_builtinEffects))

# 411 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_builtinEffectExistsRest = (fun (mc0 : string) (mc1 : t_BuiltinEffect Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__26, dtb__27) -> (if ((dtb__26).f_BuiltinEffect_beTag = mc0) then true else ((v_builtinEffectExistsRest mc0) dtb__27))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 408 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_isBuiltinEffectTag = (fun (tag : string) -> ((v_builtinEffectExistsRest tag) v_builtinEffects))

# 420 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hostTargetNames = (Vuna_dCore.C_List__x58__x58_ ("ocaml", (Vuna_dCore.C_List__x58__x58_ ("native", (Vuna_dCore.C_List__x58__x58_ ("wasm", Vuna_dCore.C_List_Nil))))))

# 447 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_unknownHostSupport = { f_HostSupport_hsTag = ""; f_HostSupport_hsOcaml = "none"; f_HostSupport_hsNative = "none"; f_HostSupport_hsWasm = "none" }

# 451 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hostSupportTable = (Vuna_dCore.C_List__x58__x58_ ({ f_HostSupport_hsTag = "Base.Effect.Console.ConsoleOp"; f_HostSupport_hsOcaml = "full"; f_HostSupport_hsNative = "full"; f_HostSupport_hsWasm = "full" }, (Vuna_dCore.C_List__x58__x58_ ({ f_HostSupport_hsTag = "Base.Effect.Fs.FsOp"; f_HostSupport_hsOcaml = "full"; f_HostSupport_hsNative = "full"; f_HostSupport_hsWasm = "partial" }, (Vuna_dCore.C_List__x58__x58_ ({ f_HostSupport_hsTag = "Base.Effect.Clock.ClockOp"; f_HostSupport_hsOcaml = "full"; f_HostSupport_hsNative = "full"; f_HostSupport_hsWasm = "partial" }, (Vuna_dCore.C_List__x58__x58_ ({ f_HostSupport_hsTag = "Base.Effect.Env.EnvOp"; f_HostSupport_hsOcaml = "full"; f_HostSupport_hsNative = "full"; f_HostSupport_hsWasm = "full" }, (Vuna_dCore.C_List__x58__x58_ ({ f_HostSupport_hsTag = "Base.Effect.Process.ProcessOp"; f_HostSupport_hsOcaml = "full"; f_HostSupport_hsNative = "full"; f_HostSupport_hsWasm = "none" }, (Vuna_dCore.C_List__x58__x58_ ({ f_HostSupport_hsTag = "Base.Effect.Stdin.StdinOp"; f_HostSupport_hsOcaml = "full"; f_HostSupport_hsNative = "none"; f_HostSupport_hsWasm = "none" }, (Vuna_dCore.C_List__x58__x58_ ({ f_HostSupport_hsTag = "Base.Effect.Net.NetOp"; f_HostSupport_hsOcaml = "full"; f_HostSupport_hsNative = "none"; f_HostSupport_hsWasm = "none" }, (Vuna_dCore.C_List__x58__x58_ ({ f_HostSupport_hsTag = "Base.Effect.Tty.TtyOp"; f_HostSupport_hsOcaml = "full"; f_HostSupport_hsNative = "full"; f_HostSupport_hsWasm = "full" }, Vuna_dCore.C_List_Nil))))))))))))))))

# 464 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_findHostSupport = (fun (mc0 : string) (mc1 : t_HostSupport Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__28, dtb__29) -> (if ((dtb__28).f_HostSupport_hsTag = mc0) then dtb__28 else ((v_findHostSupport mc0) dtb__29))
  | Vuna_dCore.C_List_Nil -> v_unknownHostSupport
  | _ -> failwith "DT: impossible branch"
))

# 468 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_pickHostSupport = (fun (mc0 : string) (mc1 : t_HostSupport) -> (if (mc0 = "ocaml") then (mc1).f_HostSupport_hsOcaml else (if (mc0 = "native") then (mc1).f_HostSupport_hsNative else (if (mc0 = "wasm") then (mc1).f_HostSupport_hsWasm else "none"))))

# 434 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hostSupportOf = (fun (target : string) (tag : string) -> ((v_pickHostSupport target) ((v_findHostSupport tag) v_hostSupportTable)))

# 438 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_unsupportedHostTags = (fun (target : string) (tags : string Vuna_dCore.t_List) -> ((B_dData_dList.v_filter (fun (t : string) -> (((v_hostSupportOf target) t) <> "full"))) tags))

# 476 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effSendCoreName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiEffSendCoreName)

# 479 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effSendCoreIdName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiEffSendCoreIdName)

# 483 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_isSendCoreName = (fun (name : string) -> (if (name = v_effSendCoreName) then true else (name = v_effSendCoreIdName)))

# 487 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effPerformCoreName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiEffPerformCoreName)

# 491 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effSigFnName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiEffSigFnName)

# 495 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effHandleWithName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiEffHandleWithName)

# 499 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effHandleWithAtName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiEffHandleWithAtName)

# 503 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effWeakenName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiEffWeakenName)

# 507 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effRaiseName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiEffRaiseName)

# 513 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_primEraseName = "prim_erase"

# 519 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_mainShowDefName = "@vuna@main_show"

# 523 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effRunName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiEffRunName)

# 528 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effMainRunName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiEffMainRunName)

# 551 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_logOnIntrinsicName = "@vuna@log@on"

# 555 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_logEmitIntrinsicName = "@vuna@log@emit"

# 570 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_obsLevelIntrinsicName = "@vuna@obs@level"

# 574 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_obsSpanIntrinsicName = "@vuna@obs@span"

# 581 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_obsSpanLabIntrinsicName = "@vuna@obs@spanLab"

# 585 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_obsCounterIntrinsicName = "@vuna@obs@counter"

# 589 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_obsMarkIntrinsicName = "@vuna@obs@mark"

# 593 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_obsSpanBeginIntrinsicName = "@vuna@obs@spanBegin"

# 597 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_obsSpanEndIntrinsicName = "@vuna@obs@spanEnd"

# 601 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_obsSampleStartIntrinsicName = "@vuna@obs@sampleStart"

# 605 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_obsSampleStopIntrinsicName = "@vuna@obs@sampleStop"

# 609 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_assertIntrinsicName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiAssertIntrinsicName)

# 613 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_todoIntrinsicName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiTodoIntrinsicName)

# 617 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_isDebugOnlyName = (fun (name : string) -> (if (name = v_assertIntrinsicName) then true else (name = v_todoIntrinsicName)))

# 630 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effRowFamilyName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiEffRowFamilyName)

# 634 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effRowNilCtor = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiEffRowNilCtor)

# 638 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effRowConsCtor = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiEffRowConsCtor)

# 642 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effNamedName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiEffNamedName)

# 646 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effRowRemName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiEffRowRemName)

# 650 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effRowAppendName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiEffRowAppendName)

# 654 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effMemberFamilyName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiEffMemberFamilyName)

# 658 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effMemberHereCtor = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiEffMemberHereCtor)

# 662 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effMemberThereCtor = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiEffMemberThereCtor)

# 666 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effTypeName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiEffTypeName)

# 671 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effHostOpName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiEffHostOpName)

# 676 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effUnitTypeName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiEffUnitTypeName)

# 680 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effMkCtor = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiEffMkCtor)

# 685 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effDefaultInstance = "default"

# 810 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_typeReturnsEff = (fun (mc0 : t_BuiltinTy) -> (match mc0 with
  | C_BuiltinTy_IPi (dtb__30, dtb__31) -> (v_typeReturnsEff dtb__31)
  | C_BuiltinTy_IFun1 (dtb__32, dtb__33) -> (v_typeReturnsEff dtb__33)
  | C_BuiltinTy_IFun (dtb__34, dtb__35) -> (v_typeReturnsEff dtb__35)
  | C_BuiltinTy_IEffHost (dtb__36) -> true
  | C_BuiltinTy_IEff (dtb__37) -> true
  | _ -> false
))

# 823 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_intTypeName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiIntTypeName)

# 827 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_strTypeName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiStrTypeName)

# 831 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_floatTypeName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiFloatTypeName)

# 819 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_typeIntrinsicNames = (Vuna_dCore.C_List__x58__x58_ (v_intTypeName, (Vuna_dCore.C_List__x58__x58_ (v_strTypeName, (Vuna_dCore.C_List__x58__x58_ (v_floatTypeName, Vuna_dCore.C_List_Nil))))))

# 835 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_boolTypeName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiBoolTypeName)

# 839 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_boolTrueCtor = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiBoolTrueCtor)

# 843 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_boolFalseCtor = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiBoolFalseCtor)

# 848 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_natTypeName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiNatTypeName)

# 852 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_natZeroCtor = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiNatZeroCtor)

# 856 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_natSuccCtor = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiNatSuccCtor)

# 861 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_finTypeName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiFinTypeName)

# 865 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_finZeroCtor = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiFinZeroCtor)

# 869 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_finSuccCtor = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiFinSuccCtor)

# 873 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_finToNatName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiFinToNatName)

# 877 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_finOfNatSuccName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiFinOfNatSuccName)

# 898 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_lastSegmentGo = (fun (mc0 : string) (mc1 : string Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__38, dtb__39) -> ((v_lastSegmentGo dtb__38) dtb__39)
  | Vuna_dCore.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 903 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_lastSegment = (fun (s : string) -> (match ((B_dData_dString.v_split ".") s) with
  | Vuna_dCore.C_List_Nil -> s
  | Vuna_dCore.C_List__x58__x58_ (dtb__40, dtb__41) -> ((v_lastSegmentGo dtb__40) dtb__41)
  | _ -> failwith "DT: impossible branch"
))

# 919 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_listFamilyName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiListFamilyName)

# 923 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_listNilCtor = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiListNilCtor)

# 927 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_listConsCtor = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiListConsCtor)

# 931 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hasFieldLabelName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiHasFieldLabelName)

# 935 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hasFieldClassName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiHasFieldClassName)

# 939 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hasFieldGetFieldName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiHasFieldGetFieldName)

# 943 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hasFieldMethodName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiHasFieldMethodName)

# 965 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_canonicalFamilies = (Vuna_dCore.C_List__x58__x58_ ({ f_CanonicalFamily_cfName = v_boolTypeName; f_CanonicalFamily_cfCtors = (Vuna_dCore.C_List__x58__x58_ (v_boolTrueCtor, (Vuna_dCore.C_List__x58__x58_ (v_boolFalseCtor, Vuna_dCore.C_List_Nil)))); f_CanonicalFamily_cfRepr = C_FamilyRepr_FamReprBool }, (Vuna_dCore.C_List__x58__x58_ ({ f_CanonicalFamily_cfName = v_natTypeName; f_CanonicalFamily_cfCtors = (Vuna_dCore.C_List__x58__x58_ (v_natZeroCtor, (Vuna_dCore.C_List__x58__x58_ (v_natSuccCtor, Vuna_dCore.C_List_Nil)))); f_CanonicalFamily_cfRepr = C_FamilyRepr_FamReprNat }, (Vuna_dCore.C_List__x58__x58_ ({ f_CanonicalFamily_cfName = v_finTypeName; f_CanonicalFamily_cfCtors = (Vuna_dCore.C_List__x58__x58_ (v_finZeroCtor, (Vuna_dCore.C_List__x58__x58_ (v_finSuccCtor, Vuna_dCore.C_List_Nil)))); f_CanonicalFamily_cfRepr = C_FamilyRepr_FamReprNat }, (Vuna_dCore.C_List__x58__x58_ ({ f_CanonicalFamily_cfName = v_listFamilyName; f_CanonicalFamily_cfCtors = (Vuna_dCore.C_List__x58__x58_ (v_listNilCtor, (Vuna_dCore.C_List__x58__x58_ (v_listConsCtor, Vuna_dCore.C_List_Nil)))); f_CanonicalFamily_cfRepr = C_FamilyRepr_FamReprBoxed }, Vuna_dCore.C_List_Nil))))))))

# 1007 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_cmpSpecializedTyNames = (Vuna_dCore.C_List__x58__x58_ (v_intTypeName, (Vuna_dCore.C_List__x58__x58_ (v_strTypeName, (Vuna_dCore.C_List__x58__x58_ (v_floatTypeName, (Vuna_dCore.C_List__x58__x58_ (v_boolTypeName, Vuna_dCore.C_List_Nil))))))))

# 1011 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_ffiScalarNames = (Vuna_dCore.C_List__x58__x58_ (v_intTypeName, (Vuna_dCore.C_List__x58__x58_ (v_strTypeName, (Vuna_dCore.C_List__x58__x58_ (v_boolTypeName, Vuna_dCore.C_List_Nil))))))

# 1015 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_isFfiScalarName = (fun (name : string) -> ((B_dData_dList.v_memName name) v_ffiScalarNames))

# 1020 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_interpTypeName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiInterpTypeName)

# 1024 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_interpMethodName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiInterpMethodName)

# 1029 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_fromStringTypeName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiFromStringTypeName)

# 1033 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_fromStringMethodName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiFromStringMethodName)

# 1037 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_fromIntTypeName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiFromIntTypeName)

# 1041 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_fromIntMethodName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiFromIntMethodName)

# 1045 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_fromFloatTypeName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiFromFloatTypeName)

# 1049 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_fromFloatMethodName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiFromFloatMethodName)

# 1081 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_baseIntrinsics = (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtAdd; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpAdd; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtSub; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpSub; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtMul; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpMul; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtDiv; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpDiv; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtBitAnd; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpBitAnd; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtBitOr; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpBitOr; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtBitXor; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpBitXor; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtBitNot; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpBitNot; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtBitShl; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpBitShl; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtBitShr; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpBitShr; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtConcat; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpConcat; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtAndThen; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IBool, (C_BuiltinTy_IFun (C_BuiltinTy_IBool, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpAnd; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtOrElse; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IBool, (C_BuiltinTy_IFun (C_BuiltinTy_IBool, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpOr; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtStrFromInt; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrFromInt; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtStrUnpack; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IList (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrUnpack; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtStrPack; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun ((C_BuiltinTy_IList (C_BuiltinTy_IInt)), C_BuiltinTy_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrPack; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtStrLength; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrLength; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtStrConcatMany; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun ((C_BuiltinTy_IList (C_BuiltinTy_IStr)), C_BuiltinTy_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrConcatMany; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtStrSubstTemplate; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun ((C_BuiltinTy_IList (C_BuiltinTy_IStr)), C_BuiltinTy_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrSubstTemplate; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtStrHash; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrHash; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtEffectId; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrDispatchId; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtStrAt; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrAt; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtStrSubstring; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IStr)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrSubstring; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtStrShow; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrShow; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtErase; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("a")), (C_BuiltinTy_IVar ("a")))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpIdentity; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtNatAdd; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_INat, (C_BuiltinTy_IFun (C_BuiltinTy_INat, C_BuiltinTy_INat)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNatAdd; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtNatSub; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_INat, (C_BuiltinTy_IFun (C_BuiltinTy_INat, C_BuiltinTy_INat)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNatSub; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtNatMul; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_INat, (C_BuiltinTy_IFun (C_BuiltinTy_INat, C_BuiltinTy_INat)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNatMul; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtNatDiv; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_INat, (C_BuiltinTy_IFun (C_BuiltinTy_INat, C_BuiltinTy_INat)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNatDiv; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtNatToInt; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_INat, C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNatToInt; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtNatFromInt; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_INat)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNatFromInt; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtArrayLength; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))), C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtArrayEmpty; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtArrayGet; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IVar ("a")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtArraySet; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("a")), (C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtArrayInsertAt; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("a")), (C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtArrayRemoveAt; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtArrayMake; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("a")), (C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimVecToArray; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPiNat ("n", (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IVec ((C_BuiltinTy_IVar ("n")), (C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimVecFromArray; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPiNat ("n", (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IVec ((C_BuiltinTy_IVar ("n")), (C_BuiltinTy_IVar ("a")))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimVecGet; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPiNat ("n", (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IVec ((C_BuiltinTy_IVar ("n")), (C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IVar ("a")))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtArrayFromList; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IList ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtArrayToList; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IList ((C_BuiltinTy_IVar ("a")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IPi ("b", (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("a")), (C_BuiltinTy_IVar ("b")))))))))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtEffectHandleId; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("u", (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IPi ("b", (C_BuiltinTy_IPi ("ret", (C_BuiltinTy_IPi ("h", (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("ret")), (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("h")), (C_BuiltinTy_IFun ((C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("u")), (C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("u")), (C_BuiltinTy_IVar ("b")))))))))))))))))))))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IPi ("b", (C_BuiltinTy_IFun ((C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IVar ("b")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtCleanupPush; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun ((C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)), C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtCleanupPop; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtFail; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IVar ("a")))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtAssert; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun (C_BuiltinTy_IBool, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("a")), (C_BuiltinTy_IVar ("a")))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtTodo; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IVar ("a")))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtEqInt; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpEqInt; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtNeqInt; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNeqInt; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtEqStr; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpEqStr; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtNeqStr; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNeqStr; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtLtInt; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpLtInt; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtLeInt; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpLeInt; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtGtInt; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpGtInt; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtGeInt; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpGeInt; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtLtStr; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpLtValue; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtLeStr; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpLeValue; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtGtStr; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpGtValue; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtGeStr; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpGeValue; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtLtBool; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IBool, (C_BuiltinTy_IFun (C_BuiltinTy_IBool, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpLtValue; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtLeBool; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IBool, (C_BuiltinTy_IFun (C_BuiltinTy_IBool, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpLeValue; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtGtBool; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IBool, (C_BuiltinTy_IFun (C_BuiltinTy_IBool, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpGtValue; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtGeBool; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IBool, (C_BuiltinTy_IFun (C_BuiltinTy_IBool, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpGeValue; f_Intrinsic_intrinsicVisible = false }, Vuna_dCore.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 1187 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_floatIntrinsics = (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtStrFromFloat; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, C_BuiltinTy_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrFromFloat; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtFloatFromInt; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IFloat)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpFloatFromInt; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtIntFromFloat; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpIntFromFloat; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtFloatAbs; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, C_BuiltinTy_IFloat)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpFloatAbs; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtFloatSqrt; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, C_BuiltinTy_IFloat)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpFloatSqrt; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtAddFloat; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, C_BuiltinTy_IFloat)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpAddF; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtSubFloat; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, C_BuiltinTy_IFloat)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpSubF; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtMulFloat; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, C_BuiltinTy_IFloat)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpMulF; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtDivFloat; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, C_BuiltinTy_IFloat)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpDivF; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtEqFloat; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpEqF; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtNeqFloat; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNeqF; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtLtFloat; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpLtF; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtLeFloat; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpLeF; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtGtFloat; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpGtF; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtGeFloat; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpGeF; f_Intrinsic_intrinsicVisible = false }, Vuna_dCore.C_List_Nil))))))))))))))))))))))))))))))

# 1222 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effIntrinsics = (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimToObj; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("a")), (C_BuiltinTy_IGlobal ("Base.Effect.Core.Obj")))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimFromObj; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IGlobal ("Base.Effect.Core.Obj")), (C_BuiltinTy_IVar ("a")))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtEffTimeUs; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffSleep; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMrefNew; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("a")), (C_BuiltinTy_ICell ((C_BuiltinTy_IVar ("a")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMrefRead; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_ICell ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IEff ((C_BuiltinTy_IVar ("a")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMrefWrite; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_ICell ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("a")), (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrNew; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("a")), (C_BuiltinTy_IMArray ((C_BuiltinTy_IVar ("a")))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrGet; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IMArray ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEff ((C_BuiltinTy_IVar ("a")))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrSet; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IMArray ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("a")), (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrLen; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IMArray ((C_BuiltinTy_IVar ("a")))), C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrFromList; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IList ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IMArray ((C_BuiltinTy_IVar ("a")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrFromArray; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IMArray ((C_BuiltinTy_IVar ("a")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrToArray; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IMArray ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynNew; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IMDynArray ((C_BuiltinTy_IVar ("a")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynGet; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IMDynArray ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEff ((C_BuiltinTy_IVar ("a")))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynSet; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IMDynArray ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("a")), (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynPush; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IMDynArray ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("a")), (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynLen; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IMDynArray ((C_BuiltinTy_IVar ("a")))), C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynClear; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IMDynArray ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynToArray; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IMDynArray ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMbufNew; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IMBuffer)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMbufAppend; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IMBuffer, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMbufAppendChar; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IMBuffer, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMbufLen; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IMBuffer, C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMbufClear; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IMBuffer, (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMbufToString; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IMBuffer, C_BuiltinTy_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimRegionAppend; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IMBuffer, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IMBuffer)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimRegionAppendChar; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IMBuffer, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IMBuffer)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimRegionClear; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IMBuffer, C_BuiltinTy_IMBuffer)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimRegionNew; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IMBuffer)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimRegionFinish; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IMBuffer, C_BuiltinTy_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimRegionRelease; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IMBuffer, C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffPrint; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostPrint; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffEprint; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffReadLine; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffReadBytes; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffGetArgs; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEffHost ((C_BuiltinTy_IList (C_BuiltinTy_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryReadFileRange; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostFileExists; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostFileMtime; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostFileSize; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffHostStatus; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryReadFile; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryWriteFile; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryWriteFileAtomic; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryReadDir; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost ((C_BuiltinTy_IList (C_BuiltinTy_IStr)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryIsDirectory; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryMakeDir; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryRemoveFile; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryRemoveTree; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryRename; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTrySymlink; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryMakeDirExclusive; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostIsTty; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEffHost (C_BuiltinTy_IBool)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryRunIn; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun ((C_BuiltinTy_IList (C_BuiltinTy_IStr)), (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffExit; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffRunIn; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun ((C_BuiltinTy_IList (C_BuiltinTy_IStr)), (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtEffTimeUsHost; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostSleep; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostGetenv; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostGetcwd; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostExecPath; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostRealPath; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffGetArgsProcessHost; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEffHost ((C_BuiltinTy_IList (C_BuiltinTy_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffExitProcessHost; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostExitOp; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostReadLine; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostReadBytes; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostGetArgs; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEffHost ((C_BuiltinTy_IList (C_BuiltinTy_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryNetListen; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryNetPort; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryNetAccept; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryNetRecv; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryNetSend; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryNetClose; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryNetConnect; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryNetAcceptWithin; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryNetRecvWithin; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryNetSendWithin; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffSpawn; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun ((C_BuiltinTy_IList (C_BuiltinTy_IStr)), (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffWait; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffGetenv; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffGetcwd; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffExecPath; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffRealPath; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, Vuna_dCore.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 1379 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_threadIntrinsics = (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadSpawn; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IEff ((C_BuiltinTy_IThread ((C_BuiltinTy_IVar ("a")))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadJoin; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IThread ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IEff ((C_BuiltinTy_IVar ("a")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadDetach; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IThread ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadYield; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEff (C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadId; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEff (C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadParallelism; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEff (C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexNew; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEff (C_BuiltinTy_IMutex)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexLock; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IMutex, (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexTryLock; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IMutex, (C_BuiltinTy_IEff (C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexUnlock; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IMutex, (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarNew; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEff (C_BuiltinTy_ICondvar)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarWait; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_ICondvar, (C_BuiltinTy_IFun (C_BuiltinTy_IMutex, (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarSignal; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_ICondvar, (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarBroadcast; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_ICondvar, (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicNew; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEff (C_BuiltinTy_IAtomic)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicLoad; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IAtomic, (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicStore; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IAtomic, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicFetchAdd; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IAtomic, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicExchange; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IAtomic, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicCompareExchange; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IAtomic, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, Vuna_dCore.C_List_Nil))))))))))))))))))))))))))))))))))))))))

# 1431 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_logIntrinsicNames = (Vuna_dCore.C_List__x58__x58_ (v_logOnIntrinsicName, (Vuna_dCore.C_List__x58__x58_ (v_logEmitIntrinsicName, Vuna_dCore.C_List_Nil))))

# 1437 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_obsIntrinsicNames = (Vuna_dCore.C_List__x58__x58_ (v_obsLevelIntrinsicName, (Vuna_dCore.C_List__x58__x58_ (v_obsSpanIntrinsicName, (Vuna_dCore.C_List__x58__x58_ (v_obsSpanLabIntrinsicName, (Vuna_dCore.C_List__x58__x58_ (v_obsCounterIntrinsicName, (Vuna_dCore.C_List__x58__x58_ (v_obsMarkIntrinsicName, (Vuna_dCore.C_List__x58__x58_ (v_obsSpanBeginIntrinsicName, (Vuna_dCore.C_List__x58__x58_ (v_obsSpanEndIntrinsicName, (Vuna_dCore.C_List__x58__x58_ (v_obsSampleStartIntrinsicName, (Vuna_dCore.C_List__x58__x58_ (v_obsSampleStopIntrinsicName, Vuna_dCore.C_List_Nil))))))))))))))))))

# 1464 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_floatIntrinsicNames = (Vuna_dCore.C_List__x58__x58_ ("strFromFloat", (Vuna_dCore.C_List__x58__x58_ ("floatFromInt", (Vuna_dCore.C_List__x58__x58_ ("intFromFloat", (Vuna_dCore.C_List__x58__x58_ ("floatAbs", (Vuna_dCore.C_List__x58__x58_ ("floatSqrt", (Vuna_dCore.C_List__x58__x58_ ("bi_add_float", (Vuna_dCore.C_List__x58__x58_ ("bi_sub_float", (Vuna_dCore.C_List__x58__x58_ ("bi_mul_float", (Vuna_dCore.C_List__x58__x58_ ("bi_div_float", (Vuna_dCore.C_List__x58__x58_ ("bi_eq_float", (Vuna_dCore.C_List__x58__x58_ ("bi_neq_float", (Vuna_dCore.C_List__x58__x58_ ("bi_lt_float", (Vuna_dCore.C_List__x58__x58_ ("bi_le_float", (Vuna_dCore.C_List__x58__x58_ ("bi_gt_float", (Vuna_dCore.C_List__x58__x58_ ("bi_ge_float", Vuna_dCore.C_List_Nil))))))))))))))))))))))))))))))

# 1487 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effIntrinsicNames = (Vuna_dCore.C_List__x58__x58_ ("prim_effectPerformId", (Vuna_dCore.C_List__x58__x58_ ("effectId", (Vuna_dCore.C_List__x58__x58_ ("prim_effectHandleId", (Vuna_dCore.C_List__x58__x58_ ("prim_effectSelf", (Vuna_dCore.C_List__x58__x58_ ("prim_cleanupPush", (Vuna_dCore.C_List__x58__x58_ ("prim_cleanupPop", Vuna_dCore.C_List_Nil))))))))))))

# 1537 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_orderingTypeName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiOrderingTypeName)

# 208 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_builtinFamilyTypeNames = (Vuna_dCore.C_List__x58__x58_ (v_boolTypeName, (Vuna_dCore.C_List__x58__x58_ (v_natTypeName, (Vuna_dCore.C_List__x58__x58_ (v_unitTypeName, (Vuna_dCore.C_List__x58__x58_ (v_finTypeName, (Vuna_dCore.C_List__x58__x58_ (v_vecTypeName, (Vuna_dCore.C_List__x58__x58_ (v_listFamilyName, (Vuna_dCore.C_List__x58__x58_ (v_orderingTypeName, (Vuna_dCore.C_List__x58__x58_ (v_arrayTypeName, Vuna_dCore.C_List_Nil))))))))))))))))

# 1541 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_eqClassName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiEqClassName)

# 1545 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_ordClassName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiOrdClassName)

# 1549 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_numClassName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiNumClassName)

# 1553 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_showClassName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiShowClassName)

# 1557 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_numAddName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiNumAddName)

# 1561 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_numSubName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiNumSubName)

# 1565 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_numPlusName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiNumPlusName)

# 1569 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_numMinusName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiNumMinusName)

# 1573 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_dispatchIdIntrinsicName = (Base_dLangItem.v_langItemText Base_dLangItem.C_LangItem_LiDispatchIdIntrinsicName)

# 1583 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_dispatchIdChars = (fun (mc0 : int Vuna_dCore.t_List) (mc1 : int) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__42, dtb__43) -> ((v_dispatchIdChars dtb__43) (((mc1 lxor dtb__42) * 16777619) land 4294967295))
  | Vuna_dCore.C_List_Nil -> (mc1 land 1073741823)
  | _ -> failwith "DT: impossible branch"
))

# 1579 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_dispatchIdOf = (fun (s : string) -> ((v_dispatchIdChars (Vuna_dCore.dtp_unpack s)) 2166136261))

# 94 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_typeIntrinsicCtorName = (fun (p : t_TypeIntrinsic) -> (match p with
  | { f_TypeIntrinsic_typeIntrinsicCtorName = dtb__44; f_TypeIntrinsic_typeIntrinsicCtorArity = dtb__45 } -> dtb__44
  | _ -> failwith "DT: impossible branch"
))

# 195 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_typeIntrinsicCtorNames = ((B_dData_dList.v_map v_typeIntrinsicCtorName) v_typeIntrinsicArities)

# 889 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_lookupShortType = (fun (mc0 : string) (mc1 : t_TypeIntrinsic Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__46, dtb__47) -> (if ((v_lastSegment (v_typeIntrinsicCtorName dtb__46)) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((v_typeIntrinsicCtorName dtb__46))) else ((v_lookupShortType mc0) dtb__47))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 882 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_intrinsicTypeTarget = (fun (mc0 : string) -> (if (mc0 = "Int") then (B_dData_dMaybe.C_Maybe_Just (v_intTypeName)) else (if (mc0 = "String") then (B_dData_dMaybe.C_Maybe_Just (v_strTypeName)) else (if (mc0 = "Float") then (B_dData_dMaybe.C_Maybe_Just (v_floatTypeName)) else ((v_lookupShortType mc0) v_typeIntrinsicArities)))))

# 910 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_intrinsicSourceTypeNames = ((B_dData_dList.v_append ((B_dData_dList.v_map v_lastSegment) v_typeIntrinsicNames)) ((B_dData_dList.v_map v_lastSegment) v_typeIntrinsicCtorNames))

# 689 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_preludeTypeNames = ((B_dData_dList.v_append ((B_dData_dList.v_append v_typeIntrinsicNames) v_intrinsicSourceTypeNames)) v_typeIntrinsicCtorNames)

# 915 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_isIntrinsicTypeName = (fun (name : string) -> ((B_dData_dList.v_memName name) v_preludeTypeNames))

# 96 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_typeIntrinsicCtorArity = (fun (p : t_TypeIntrinsic) -> (match p with
  | { f_TypeIntrinsic_typeIntrinsicCtorName = dtb__48; f_TypeIntrinsic_typeIntrinsicCtorArity = dtb__49 } -> dtb__49
  | _ -> failwith "DT: impossible branch"
))

# 186 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_typeIntrinsicArityOfRest = (fun (mc0 : string) (mc1 : t_TypeIntrinsic Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__50, dtb__51) -> (if ((v_typeIntrinsicCtorName dtb__50) = mc0) then (v_typeIntrinsicCtorArity dtb__50) else ((v_typeIntrinsicArityOfRest mc0) dtb__51))
  | Vuna_dCore.C_List_Nil -> (0 - 1)
  | _ -> failwith "DT: impossible branch"
))

# 182 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_typeIntrinsicArityOf = (fun (name : string) -> ((v_typeIntrinsicArityOfRest name) v_typeIntrinsicArities))

# 200 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_isTypeConstructorName = (fun (name : string) -> (if (if (if (name = v_intTypeName) then true else (name = v_strTypeName)) then true else (name = v_floatTypeName)) then true else ((v_typeIntrinsicArityOf name) >= 0)))

# 222 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_isBuiltinTypeHead = (fun (name : string) -> (if (v_isTypeConstructorName name) then true else ((B_dData_dList.v_memName name) v_builtinFamilyTypeNames)))

# 236 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_beTag = (fun (p : t_BuiltinEffect) -> (match p with
  | { f_BuiltinEffect_beTag = dtb__52; f_BuiltinEffect_beImpl = dtb__53; f_BuiltinEffect_beHost = dtb__54; f_BuiltinEffect_beErrorImpl = dtb__55; f_BuiltinEffect_beErrorHost = dtb__56 } -> dtb__52
  | _ -> failwith "DT: impossible branch"
))

# 238 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_beImpl = (fun (p : t_BuiltinEffect) -> (match p with
  | { f_BuiltinEffect_beTag = dtb__57; f_BuiltinEffect_beImpl = dtb__58; f_BuiltinEffect_beHost = dtb__59; f_BuiltinEffect_beErrorImpl = dtb__60; f_BuiltinEffect_beErrorHost = dtb__61 } -> dtb__58
  | _ -> failwith "DT: impossible branch"
))

# 240 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_beHost = (fun (p : t_BuiltinEffect) -> (match p with
  | { f_BuiltinEffect_beTag = dtb__62; f_BuiltinEffect_beImpl = dtb__63; f_BuiltinEffect_beHost = dtb__64; f_BuiltinEffect_beErrorImpl = dtb__65; f_BuiltinEffect_beErrorHost = dtb__66 } -> dtb__64
  | _ -> failwith "DT: impossible branch"
))

# 242 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_beErrorImpl = (fun (p : t_BuiltinEffect) -> (match p with
  | { f_BuiltinEffect_beTag = dtb__67; f_BuiltinEffect_beImpl = dtb__68; f_BuiltinEffect_beHost = dtb__69; f_BuiltinEffect_beErrorImpl = dtb__70; f_BuiltinEffect_beErrorHost = dtb__71 } -> dtb__70
  | _ -> failwith "DT: impossible branch"
))

# 244 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_beErrorHost = (fun (p : t_BuiltinEffect) -> (match p with
  | { f_BuiltinEffect_beTag = dtb__72; f_BuiltinEffect_beImpl = dtb__73; f_BuiltinEffect_beHost = dtb__74; f_BuiltinEffect_beErrorImpl = dtb__75; f_BuiltinEffect_beErrorHost = dtb__76 } -> dtb__76
  | _ -> failwith "DT: impossible branch"
))

# 441 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hsTag = (fun (p : t_HostSupport) -> (match p with
  | { f_HostSupport_hsTag = dtb__77; f_HostSupport_hsOcaml = dtb__78; f_HostSupport_hsNative = dtb__79; f_HostSupport_hsWasm = dtb__80 } -> dtb__77
  | _ -> failwith "DT: impossible branch"
))

# 442 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hsOcaml = (fun (p : t_HostSupport) -> (match p with
  | { f_HostSupport_hsTag = dtb__81; f_HostSupport_hsOcaml = dtb__82; f_HostSupport_hsNative = dtb__83; f_HostSupport_hsWasm = dtb__84 } -> dtb__82
  | _ -> failwith "DT: impossible branch"
))

# 443 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hsNative = (fun (p : t_HostSupport) -> (match p with
  | { f_HostSupport_hsTag = dtb__85; f_HostSupport_hsOcaml = dtb__86; f_HostSupport_hsNative = dtb__87; f_HostSupport_hsWasm = dtb__88 } -> dtb__87
  | _ -> failwith "DT: impossible branch"
))

# 444 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hsWasm = (fun (p : t_HostSupport) -> (match p with
  | { f_HostSupport_hsTag = dtb__89; f_HostSupport_hsOcaml = dtb__90; f_HostSupport_hsNative = dtb__91; f_HostSupport_hsWasm = dtb__92 } -> dtb__92
  | _ -> failwith "DT: impossible branch"
))

# 778 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_intrinsicSym = (fun (p : t_Intrinsic) -> (match p with
  | { f_Intrinsic_intrinsicSym = dtb__93; f_Intrinsic_intrinsicSignature = dtb__94; f_Intrinsic_intrinsicOp = dtb__95; f_Intrinsic_intrinsicVisible = dtb__96 } -> dtb__93
  | _ -> failwith "DT: impossible branch"
))

# 788 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_intrinsicName = (fun (i : t_Intrinsic) -> (Base_dRuntimeSym.v_irRtContractSymText (v_intrinsicSym i)))

# 1417 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_threadIntrinsicNames = ((B_dData_dList.v_map v_intrinsicName) v_threadIntrinsics)

# 1501 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hostIntrinsicNames = ((B_dData_dList.v_append (Vuna_dCore.C_List__x58__x58_ ("effTimeUs", (Vuna_dCore.C_List__x58__x58_ ("effTimeUs_host", (Vuna_dCore.C_List__x58__x58_ ("@vuna@prim_eff_sleep", (Vuna_dCore.C_List__x58__x58_ ("@vuna@prim_eff_spawn", (Vuna_dCore.C_List__x58__x58_ ("@vuna@prim_eff_wait", (Vuna_dCore.C_List__x58__x58_ ("@vuna@prim_eff_runIn", (Vuna_dCore.C_List__x58__x58_ ("@vuna@prim_eff_execPath", (Vuna_dCore.C_List__x58__x58_ ("@vuna@prim_eff_realPath", (Vuna_dCore.C_List__x58__x58_ ("@vuna@host@sleep", (Vuna_dCore.C_List__x58__x58_ ("@vuna@host@fileMtime", (Vuna_dCore.C_List__x58__x58_ ("@vuna@host@fileSize", (Vuna_dCore.C_List__x58__x58_ ("@vuna@host@execPath", (Vuna_dCore.C_List__x58__x58_ ("@vuna@host@realPath", (Vuna_dCore.C_List__x58__x58_ ("@vuna@host@tryRunIn", (Vuna_dCore.C_List__x58__x58_ ("@vuna@host@tryReadFileRange", (Vuna_dCore.C_List__x58__x58_ ("@vuna@host@tryReadFile", (Vuna_dCore.C_List__x58__x58_ ("@vuna@host@tryWriteFile", (Vuna_dCore.C_List__x58__x58_ ("@vuna@host@tryWriteFileAtomic", (Vuna_dCore.C_List__x58__x58_ ("@vuna@host@tryReadDir", (Vuna_dCore.C_List__x58__x58_ ("@vuna@host@tryIsDirectory", (Vuna_dCore.C_List__x58__x58_ ("@vuna@host@tryMakeDir", (Vuna_dCore.C_List__x58__x58_ ("@vuna@host@tryRemoveFile", (Vuna_dCore.C_List__x58__x58_ ("@vuna@host@tryRemoveTree", (Vuna_dCore.C_List__x58__x58_ ("@vuna@host@tryRename", (Vuna_dCore.C_List__x58__x58_ ("@vuna@host@trySymlink", (Vuna_dCore.C_List__x58__x58_ ("@vuna@host@tryMakeDirExclusive", (Vuna_dCore.C_List__x58__x58_ ("@vuna@host@isTty", (Vuna_dCore.C_List__x58__x58_ ("@vuna@host@tryNetListen", (Vuna_dCore.C_List__x58__x58_ ("@vuna@host@tryNetPort", (Vuna_dCore.C_List__x58__x58_ ("@vuna@host@tryNetAccept", (Vuna_dCore.C_List__x58__x58_ ("@vuna@host@tryNetRecv", (Vuna_dCore.C_List__x58__x58_ ("@vuna@host@tryNetSend", (Vuna_dCore.C_List__x58__x58_ ("@vuna@host@tryNetClose", (Vuna_dCore.C_List__x58__x58_ ("@vuna@host@tryNetConnect", (Vuna_dCore.C_List__x58__x58_ ("@vuna@host@tryNetAcceptWithin", (Vuna_dCore.C_List__x58__x58_ ("@vuna@host@tryNetRecvWithin", (Vuna_dCore.C_List__x58__x58_ ("@vuna@host@tryNetSendWithin", Vuna_dCore.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))) v_threadIntrinsicNames)

# 780 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_intrinsicSignature = (fun (p : t_Intrinsic) -> (match p with
  | { f_Intrinsic_intrinsicSym = dtb__97; f_Intrinsic_intrinsicSignature = dtb__98; f_Intrinsic_intrinsicOp = dtb__99; f_Intrinsic_intrinsicVisible = dtb__100 } -> dtb__98
  | _ -> failwith "DT: impossible branch"
))

# 800 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_intrinsicArity = (fun (i : t_Intrinsic) -> (v_arityOfType (v_intrinsicSignature i)))

# 806 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_intrinsicReturnsEff = (fun (i : t_Intrinsic) -> (v_typeReturnsEff (v_intrinsicSignature i)))

# 782 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_intrinsicOp = (fun (p : t_Intrinsic) -> (match p with
  | { f_Intrinsic_intrinsicSym = dtb__101; f_Intrinsic_intrinsicSignature = dtb__102; f_Intrinsic_intrinsicOp = dtb__103; f_Intrinsic_intrinsicVisible = dtb__104 } -> dtb__103
  | _ -> failwith "DT: impossible branch"
))

# 784 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_intrinsicVisible = (fun (p : t_Intrinsic) -> (match p with
  | { f_Intrinsic_intrinsicSym = dtb__105; f_Intrinsic_intrinsicSignature = dtb__106; f_Intrinsic_intrinsicOp = dtb__107; f_Intrinsic_intrinsicVisible = dtb__108 } -> dtb__108
  | _ -> failwith "DT: impossible branch"
))

# 1424 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_internalIntrinsics = ((B_dData_dList.v_append (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtLogOn; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtLogEmit; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtObsLevel; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtObsSpan; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun ((C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IVar ("a")))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtObsSpanLab; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun ((C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IVar ("a")))))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtObsCounter; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtObsMark; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtObsSpanBegin; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtObsSpanEnd; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtObsSampleStart; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (Vuna_dCore.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtObsSampleStop; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, Vuna_dCore.C_List_Nil))))))))))))))))))))))) ((B_dData_dList.v_append ((B_dData_dList.v_filter (fun (i : t_Intrinsic) -> (Vuna_dCore.v_not (v_intrinsicVisible i)))) v_effIntrinsics)) ((B_dData_dList.v_filter (fun (i : t_Intrinsic) -> (Vuna_dCore.v_not (v_intrinsicVisible i)))) v_threadIntrinsics)))

# 1454 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_internalIntrinsicNames = ((B_dData_dList.v_append ((B_dData_dList.v_map v_intrinsicName) v_internalIntrinsics)) (Vuna_dCore.C_List__x58__x58_ (v_discardLinFunName, Vuna_dCore.C_List_Nil)))

# 1458 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_allIntrinsics = ((B_dData_dList.v_append v_baseIntrinsics) ((B_dData_dList.v_append v_floatIntrinsics) ((B_dData_dList.v_append v_effIntrinsics) v_internalIntrinsics)))

# 1508 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_intrinsicTbl = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) ((B_dData_dList.v_map (fun (i : t_Intrinsic) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_intrinsicName i); B_dData_dTuple.f_Tuple2_t2_u1 = i })) v_allIntrinsics)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil))

# 1513 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_findIntrinsic = (fun (name : string) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) name) v_intrinsicTbl))

# 1517 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_isIntrinsicName = (fun (name : string) -> (match (v_findIntrinsic name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__109) -> (v_intrinsicVisible dtb__109)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1524 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_userIntrinsics = ((B_dData_dList.v_filter v_intrinsicVisible) v_allIntrinsics)

# 1528 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_preludeValueNames = ((B_dData_dList.v_map v_intrinsicName) v_userIntrinsics)

# 1533 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_preludeIntrinsicNames = ((B_dData_dList.v_append v_preludeTypeNames) v_preludeValueNames)

# 959 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_cfName = (fun (p : t_CanonicalFamily) -> (match p with
  | { f_CanonicalFamily_cfName = dtb__110; f_CanonicalFamily_cfCtors = dtb__111; f_CanonicalFamily_cfRepr = dtb__112 } -> dtb__110
  | _ -> failwith "DT: impossible branch"
))

# 979 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_findCanonicalFamilyGo = (fun (mc0 : string) (mc1 : t_CanonicalFamily Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__113, dtb__114) -> (if ((v_cfName dtb__113) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__113)) else ((v_findCanonicalFamilyGo mc0) dtb__114))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 975 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_findCanonicalFamily = (fun (name : string) -> ((v_findCanonicalFamilyGo name) v_canonicalFamilies))

# 960 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_cfCtors = (fun (p : t_CanonicalFamily) -> (match p with
  | { f_CanonicalFamily_cfName = dtb__115; f_CanonicalFamily_cfCtors = dtb__116; f_CanonicalFamily_cfRepr = dtb__117 } -> dtb__116
  | _ -> failwith "DT: impossible branch"
))

# 793 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_canonicalCtorsFor = (fun (name : string) -> (match (v_findCanonicalFamily name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__118) -> (B_dData_dMaybe.C_Maybe_Just ((v_cfCtors dtb__118)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 961 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_cfRepr = (fun (p : t_CanonicalFamily) -> (match p with
  | { f_CanonicalFamily_cfName = dtb__119; f_CanonicalFamily_cfCtors = dtb__120; f_CanonicalFamily_cfRepr = dtb__121 } -> dtb__121
  | _ -> failwith "DT: impossible branch"
))

# 985 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_canonicalReprOf = (fun (name : string) -> (match (v_findCanonicalFamily name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__122) -> (B_dData_dMaybe.C_Maybe_Just ((v_cfRepr dtb__122)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 992 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_isUnboxedCanonical = (fun (name : string) -> (let nd_uscrut1 = (v_canonicalReprOf name) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__123) -> (match dtb__123 with
  | C_FamilyRepr_FamReprBoxed -> false
  | _ -> true
)
  | _ -> failwith "DT: impossible branch"
)))

# 1000 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_isBoolCanonical = (fun (name : string) -> (let nd_uscrut1 = (v_canonicalReprOf name) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__124) -> (match dtb__124 with
  | C_FamilyRepr_FamReprBool -> true
  | _ -> false
)
  | _ -> false
)))
