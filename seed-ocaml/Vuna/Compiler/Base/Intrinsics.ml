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
and t_CanonicalFamily = { f_CanonicalFamily_cfName : string; f_CanonicalFamily_cfCtors : string B_dData_dList.t_List; f_CanonicalFamily_cfRepr : t_FamilyRepr }

# 237 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Intrinsics_x36_46_x36_BuiltinEffectKind = (B_dClass_dEnumerate.C_Enumerate_Enumerate ((B_dData_dList.C_List__x58__x58_ (C_BuiltinEffectKind_BkConsole, (B_dData_dList.C_List__x58__x58_ (C_BuiltinEffectKind_BkFs, (B_dData_dList.C_List__x58__x58_ (C_BuiltinEffectKind_BkClock, (B_dData_dList.C_List__x58__x58_ (C_BuiltinEffectKind_BkEnv, (B_dData_dList.C_List__x58__x58_ (C_BuiltinEffectKind_BkProcess, (B_dData_dList.C_List__x58__x58_ (C_BuiltinEffectKind_BkStdin, (B_dData_dList.C_List__x58__x58_ (C_BuiltinEffectKind_BkTty, (B_dData_dList.C_List__x58__x58_ (C_BuiltinEffectKind_BkNet, B_dData_dList.C_List_Nil))))))))))))))))))

# 79 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_arityOfType = (fun (mc0 : t_BuiltinTy) -> (match mc0 with
  | C_BuiltinTy_IPi (dtb__0, dtb__1) -> (v_arityOfType dtb__1)
  | C_BuiltinTy_IFun1 (dtb__2, dtb__3) -> (1 + (v_arityOfType dtb__3))
  | C_BuiltinTy_IFun (dtb__4, dtb__5) -> (1 + (v_arityOfType dtb__5))
  | _ -> 0
))

# 99 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_arrayTypeName = "Array"

# 104 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_linFunTypeName = "LinFun"

# 108 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_unitTypeName = "Base.Data.Unit.Unit"

# 112 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_unitCtorName = "Base.Data.Unit.Unit.MkUnit"

# 116 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_discardLinFunName = "@vuna@discardLinFun"

# 120 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_vecTypeName = "Base.Data.Vec.Vec"

# 124 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_vecGetName = "Base.Data.Vec.get"

# 129 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_vecFlatMarkerName = "_VecFlatMarker"

# 133 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_cellTypeName = "@vuna@Cell"

# 137 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_marrayTypeName = "@vuna@MArray"

# 141 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_mdynArrayTypeName = "@vuna@MDynArray"

# 145 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_mbufferTypeName = "@vuna@MBuffer"

# 149 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_threadTypeName = "Thread"

# 153 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_mutexTypeName = "Mutex"

# 157 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_condvarTypeName = "Condvar"

# 161 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_atomicTypeName = "Atomic"

# 165 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_typeIntrinsicArities = (B_dData_dList.C_List__x58__x58_ ({ f_TypeIntrinsic_typeIntrinsicCtorName = v_arrayTypeName; f_TypeIntrinsic_typeIntrinsicCtorArity = 1 }, (B_dData_dList.C_List__x58__x58_ ({ f_TypeIntrinsic_typeIntrinsicCtorName = v_cellTypeName; f_TypeIntrinsic_typeIntrinsicCtorArity = 1 }, (B_dData_dList.C_List__x58__x58_ ({ f_TypeIntrinsic_typeIntrinsicCtorName = v_marrayTypeName; f_TypeIntrinsic_typeIntrinsicCtorArity = 1 }, (B_dData_dList.C_List__x58__x58_ ({ f_TypeIntrinsic_typeIntrinsicCtorName = v_mdynArrayTypeName; f_TypeIntrinsic_typeIntrinsicCtorArity = 1 }, (B_dData_dList.C_List__x58__x58_ ({ f_TypeIntrinsic_typeIntrinsicCtorName = v_mbufferTypeName; f_TypeIntrinsic_typeIntrinsicCtorArity = 0 }, (B_dData_dList.C_List__x58__x58_ ({ f_TypeIntrinsic_typeIntrinsicCtorName = v_threadTypeName; f_TypeIntrinsic_typeIntrinsicCtorArity = 1 }, (B_dData_dList.C_List__x58__x58_ ({ f_TypeIntrinsic_typeIntrinsicCtorName = v_mutexTypeName; f_TypeIntrinsic_typeIntrinsicCtorArity = 0 }, (B_dData_dList.C_List__x58__x58_ ({ f_TypeIntrinsic_typeIntrinsicCtorName = v_condvarTypeName; f_TypeIntrinsic_typeIntrinsicCtorArity = 0 }, (B_dData_dList.C_List__x58__x58_ ({ f_TypeIntrinsic_typeIntrinsicCtorName = v_atomicTypeName; f_TypeIntrinsic_typeIntrinsicCtorArity = 0 }, (B_dData_dList.C_List__x58__x58_ ({ f_TypeIntrinsic_typeIntrinsicCtorName = v_linFunTypeName; f_TypeIntrinsic_typeIntrinsicCtorArity = 2 }, B_dData_dList.C_List_Nil))))))))))))))))))))

# 250 "Vuna/Compiler/Base/Intrinsics.vuna"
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

# 304 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_builtinEffectTag = (fun (kind : t_BuiltinEffectKind) -> ((v_builtinEffectOf kind)).f_BuiltinEffect_beTag)

# 311 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_builtinKindOfTagRest = (fun (mc0 : string) (mc1 : t_BuiltinEffectKind B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__6, dtb__7) -> (if ((v_builtinEffectTag dtb__6) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__6)) else ((v_builtinKindOfTagRest mc0) dtb__7))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 308 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_builtinKindOfTag = (fun (tag : string) -> ((v_builtinKindOfTagRest tag) (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Intrinsics_x36_46_x36_BuiltinEffectKind)))

# 329 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hostClassRuntimeNames = (fun (mc0 : t_HostClass) -> (match mc0 with
  | C_HostClass_HostAbort (dtb__8, dtb__9) -> (B_dData_dList.C_List__x58__x58_ (dtb__8, (B_dData_dList.C_List__x58__x58_ (dtb__9, B_dData_dList.C_List_Nil))))
  | C_HostClass_HostDirect (dtb__10, dtb__11) -> (B_dData_dList.C_List__x58__x58_ (dtb__10, (B_dData_dList.C_List__x58__x58_ (dtb__11, B_dData_dList.C_List_Nil))))
  | C_HostClass_HostHandled -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 323 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effectRuntimeNames = (fun (e : t_BuiltinEffect) -> ((B_dData_dList.v_append ((B_dData_dList.v_filter (fun (n : string) -> (n <> ""))) (B_dData_dList.C_List__x58__x58_ ((e).f_BuiltinEffect_beImpl, (B_dData_dList.C_List__x58__x58_ ((e).f_BuiltinEffect_beErrorImpl, B_dData_dList.C_List_Nil)))))) ((B_dData_dList.v_append (v_hostClassRuntimeNames (e).f_BuiltinEffect_beHost)) (v_hostClassRuntimeNames (e).f_BuiltinEffect_beErrorHost))))

# 337 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_builtinEffects = ((B_dData_dList.v_map v_builtinEffectOf) (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Intrinsics_x36_46_x36_BuiltinEffectKind))

# 320 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_runtimeContractNames = (B_dData_dList.C_List__x58__x58_ ("Base.Effect.Core.runMain", ((B_dData_dList.v_concatMap v_effectRuntimeNames) v_builtinEffects)))

# 341 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_builtinEffectTags = ((B_dData_dList.v_map v_builtinEffectTag) (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Intrinsics_x36_46_x36_BuiltinEffectKind))

# 348 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_builtinEffectImplOfRest = (fun (mc0 : string) (mc1 : t_BuiltinEffect B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__12, dtb__13) -> (if ((dtb__12).f_BuiltinEffect_beTag = mc0) then (dtb__12).f_BuiltinEffect_beImpl else ((v_builtinEffectImplOfRest mc0) dtb__13))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 345 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_builtinEffectImplOf = (fun (tag : string) -> ((v_builtinEffectImplOfRest tag) v_builtinEffects))

# 357 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_builtinEffectErrorRunHostOfRest = (fun (mc0 : string) (mc1 : t_BuiltinEffect B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__14, dtb__15) -> (if ((dtb__14).f_BuiltinEffect_beTag = mc0) then (dtb__14).f_BuiltinEffect_beErrorImpl else ((v_builtinEffectErrorRunHostOfRest mc0) dtb__15))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 354 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_builtinEffectErrorRunHostOf = (fun (tag : string) -> ((v_builtinEffectErrorRunHostOfRest tag) v_builtinEffects))

# 366 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_hostClassOfRest = (fun (mc0 : string) (mc1 : t_BuiltinEffect B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__16, dtb__17) -> (if (if (mc0 = (dtb__16).f_BuiltinEffect_beImpl) then ((dtb__16).f_BuiltinEffect_beImpl <> "") else false) then (B_dData_dMaybe.C_Maybe_Just ((dtb__16).f_BuiltinEffect_beHost)) else (if (if (mc0 = (dtb__16).f_BuiltinEffect_beErrorImpl) then ((dtb__16).f_BuiltinEffect_beErrorImpl <> "") else false) then (B_dData_dMaybe.C_Maybe_Just ((dtb__16).f_BuiltinEffect_beErrorHost)) else ((v_hostClassOfRest mc0) dtb__17)))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 363 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hostClassOf = (fun (name : string) -> ((v_hostClassOfRest name) v_builtinEffects))

# 391 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_directClassForKey = (fun (mc0 : string) (mc1 : t_HostClass) -> (match mc1 with
  | C_HostClass_HostHandled -> B_dData_dMaybe.C_Maybe_Nothing
  | C_HostClass_HostAbort (dtb__18, dtb__19) -> (if (dtb__18 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc1)) else B_dData_dMaybe.C_Maybe_Nothing)
  | C_HostClass_HostDirect (dtb__20, dtb__21) -> (if (dtb__20 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc1)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 381 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_hostClassOfSendKeyRest = (fun (mc0 : string) (mc1 : t_BuiltinEffect B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__22, dtb__23) -> (match ((v_directClassForKey mc0) (dtb__22).f_BuiltinEffect_beHost) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__24) -> (B_dData_dMaybe.C_Maybe_Just (dtb__24))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_directClassForKey mc0) (dtb__22).f_BuiltinEffect_beErrorHost) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__25) -> (B_dData_dMaybe.C_Maybe_Just (dtb__25))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_hostClassOfSendKeyRest mc0) dtb__23)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 378 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hostClassOfSendKey = (fun (key : string) -> ((v_hostClassOfSendKeyRest key) v_builtinEffects))

# 400 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_builtinEffectExistsRest = (fun (mc0 : string) (mc1 : t_BuiltinEffect B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__26, dtb__27) -> (if ((dtb__26).f_BuiltinEffect_beTag = mc0) then true else ((v_builtinEffectExistsRest mc0) dtb__27))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 397 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_isBuiltinEffectTag = (fun (tag : string) -> ((v_builtinEffectExistsRest tag) v_builtinEffects))

# 409 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hostTargetNames = (B_dData_dList.C_List__x58__x58_ ("ocaml", (B_dData_dList.C_List__x58__x58_ ("native", (B_dData_dList.C_List__x58__x58_ ("wasm", B_dData_dList.C_List_Nil))))))

# 436 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_unknownHostSupport = { f_HostSupport_hsTag = ""; f_HostSupport_hsOcaml = "none"; f_HostSupport_hsNative = "none"; f_HostSupport_hsWasm = "none" }

# 440 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hostSupportTable = (B_dData_dList.C_List__x58__x58_ ({ f_HostSupport_hsTag = "Base.Effect.Console.ConsoleOp"; f_HostSupport_hsOcaml = "full"; f_HostSupport_hsNative = "full"; f_HostSupport_hsWasm = "full" }, (B_dData_dList.C_List__x58__x58_ ({ f_HostSupport_hsTag = "Base.Effect.Fs.FsOp"; f_HostSupport_hsOcaml = "full"; f_HostSupport_hsNative = "full"; f_HostSupport_hsWasm = "partial" }, (B_dData_dList.C_List__x58__x58_ ({ f_HostSupport_hsTag = "Base.Effect.Clock.ClockOp"; f_HostSupport_hsOcaml = "full"; f_HostSupport_hsNative = "full"; f_HostSupport_hsWasm = "partial" }, (B_dData_dList.C_List__x58__x58_ ({ f_HostSupport_hsTag = "Base.Effect.Env.EnvOp"; f_HostSupport_hsOcaml = "full"; f_HostSupport_hsNative = "full"; f_HostSupport_hsWasm = "full" }, (B_dData_dList.C_List__x58__x58_ ({ f_HostSupport_hsTag = "Base.Effect.Process.ProcessOp"; f_HostSupport_hsOcaml = "full"; f_HostSupport_hsNative = "full"; f_HostSupport_hsWasm = "none" }, (B_dData_dList.C_List__x58__x58_ ({ f_HostSupport_hsTag = "Base.Effect.Stdin.StdinOp"; f_HostSupport_hsOcaml = "full"; f_HostSupport_hsNative = "none"; f_HostSupport_hsWasm = "none" }, (B_dData_dList.C_List__x58__x58_ ({ f_HostSupport_hsTag = "Base.Effect.Net.NetOp"; f_HostSupport_hsOcaml = "full"; f_HostSupport_hsNative = "none"; f_HostSupport_hsWasm = "none" }, (B_dData_dList.C_List__x58__x58_ ({ f_HostSupport_hsTag = "Base.Effect.Tty.TtyOp"; f_HostSupport_hsOcaml = "full"; f_HostSupport_hsNative = "full"; f_HostSupport_hsWasm = "full" }, B_dData_dList.C_List_Nil))))))))))))))))

# 453 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_findHostSupport = (fun (mc0 : string) (mc1 : t_HostSupport B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__28, dtb__29) -> (if ((dtb__28).f_HostSupport_hsTag = mc0) then dtb__28 else ((v_findHostSupport mc0) dtb__29))
  | B_dData_dList.C_List_Nil -> v_unknownHostSupport
  | _ -> failwith "DT: impossible branch"
))

# 457 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_pickHostSupport = (fun (mc0 : string) (mc1 : t_HostSupport) -> (if (mc0 = "ocaml") then (mc1).f_HostSupport_hsOcaml else (if (mc0 = "native") then (mc1).f_HostSupport_hsNative else (if (mc0 = "wasm") then (mc1).f_HostSupport_hsWasm else "none"))))

# 423 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hostSupportOf = (fun (target : string) (tag : string) -> ((v_pickHostSupport target) ((v_findHostSupport tag) v_hostSupportTable)))

# 427 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_unsupportedHostTags = (fun (target : string) (tags : string B_dData_dList.t_List) -> ((B_dData_dList.v_filter (fun (t : string) -> (((v_hostSupportOf target) t) <> "full"))) tags))

# 465 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effSendCoreName = "Base.Effect.Core.sendCore"

# 468 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effSendCoreIdName = "Base.Effect.Core.sendCoreId"

# 472 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_isSendCoreName = (fun (name : string) -> (if (name = v_effSendCoreName) then true else (name = v_effSendCoreIdName)))

# 476 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effPerformCoreName = "Base.Effect.Core.performCore"

# 480 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effSigFnName = "Base.Effect.Core.sigFn"

# 484 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effHandleWithName = "Base.Effect.Core.handleWith"

# 488 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effHandleWithAtName = "Base.Effect.Core.handleWithAt"

# 492 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effWeakenName = "Base.Effect.Core.weaken"

# 496 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effRaiseName = "Base.Effect.Core.raise"

# 502 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_primEraseName = "prim_erase"

# 508 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_mainShowDefName = "@vuna@main_show"

# 512 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effRunName = "Base.Effect.Core.runPure"

# 517 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effMainRunName = "Base.Effect.Core.runMain"

# 540 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_logOnIntrinsicName = "@vuna@log@on"

# 544 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_logEmitIntrinsicName = "@vuna@log@emit"

# 559 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_obsLevelIntrinsicName = "@vuna@obs@level"

# 563 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_obsSpanIntrinsicName = "@vuna@obs@span"

# 570 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_obsSpanLabIntrinsicName = "@vuna@obs@spanLab"

# 574 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_obsCounterIntrinsicName = "@vuna@obs@counter"

# 578 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_obsMarkIntrinsicName = "@vuna@obs@mark"

# 582 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_obsSpanBeginIntrinsicName = "@vuna@obs@spanBegin"

# 586 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_obsSpanEndIntrinsicName = "@vuna@obs@spanEnd"

# 590 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_obsSampleStartIntrinsicName = "@vuna@obs@sampleStart"

# 594 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_obsSampleStopIntrinsicName = "@vuna@obs@sampleStop"

# 598 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_assertIntrinsicName = "assert"

# 602 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_todoIntrinsicName = "todo"

# 606 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_isDebugOnlyName = (fun (name : string) -> (if (name = v_assertIntrinsicName) then true else (name = v_todoIntrinsicName)))

# 619 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effRowFamilyName = "Base.Effect.Core.Row"

# 623 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effRowNilCtor = "Base.Effect.Core.Row.Nil"

# 627 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effRowConsCtor = "Base.Effect.Core.Row.::"

# 631 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effNamedName = "Base.Effect.Core.Named"

# 635 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effRowRemName = "Base.Effect.Core.rowRem"

# 639 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effRowAppendName = "Base.Effect.Core.rowAppend"

# 643 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effMemberFamilyName = "Base.Effect.Core.Member"

# 647 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effMemberHereCtor = "Base.Effect.Core.Member.Here"

# 651 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effMemberThereCtor = "Base.Effect.Core.Member.There"

# 655 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effTypeName = "Base.Effect.Core.Eff"

# 660 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effHostOpName = "Base.Effect.Host.HostOp"

# 665 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effUnitTypeName = "Base.Effect.Core.EffUnit"

# 669 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effMkCtor = "Base.Effect.Core.Eff.MkEff"

# 674 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effDefaultInstance = "default"

# 798 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_typeReturnsEff = (fun (mc0 : t_BuiltinTy) -> (match mc0 with
  | C_BuiltinTy_IPi (dtb__30, dtb__31) -> (v_typeReturnsEff dtb__31)
  | C_BuiltinTy_IFun1 (dtb__32, dtb__33) -> (v_typeReturnsEff dtb__33)
  | C_BuiltinTy_IFun (dtb__34, dtb__35) -> (v_typeReturnsEff dtb__35)
  | C_BuiltinTy_IEffHost (dtb__36) -> true
  | C_BuiltinTy_IEff (dtb__37) -> true
  | _ -> false
))

# 811 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_intTypeName = "Int"

# 815 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_strTypeName = "String"

# 819 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_floatTypeName = "Float"

# 807 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_typeIntrinsicNames = (B_dData_dList.C_List__x58__x58_ (v_intTypeName, (B_dData_dList.C_List__x58__x58_ (v_strTypeName, (B_dData_dList.C_List__x58__x58_ (v_floatTypeName, B_dData_dList.C_List_Nil))))))

# 823 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_boolTypeName = "Base.Data.Bool.Bool"

# 207 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_builtinFamilyTypeNames = (B_dData_dList.C_List__x58__x58_ (v_boolTypeName, B_dData_dList.C_List_Nil))

# 827 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_boolTrueCtor = "Base.Data.Bool.Bool.True"

# 831 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_boolFalseCtor = "Base.Data.Bool.Bool.False"

# 836 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_natTypeName = "Base.Data.Nat.Nat"

# 840 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_natZeroCtor = "Base.Data.Nat.Nat.Zero"

# 844 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_natSuccCtor = "Base.Data.Nat.Nat.Succ"

# 849 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_finTypeName = "Base.Data.Fin.Fin"

# 853 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_finZeroCtor = "Base.Data.Fin.Fin.FZero"

# 857 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_finSuccCtor = "Base.Data.Fin.Fin.FSucc"

# 861 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_finToNatName = "Base.Data.Fin.finToNat"

# 865 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_finOfNatSuccName = "Base.Data.Vec.finOfNatSucc"

# 873 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_listFamilyName = "Base.Data.List.List"

# 877 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_listNilCtor = "Base.Data.List.List.Nil"

# 881 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_listConsCtor = "Base.Data.List.List.::"

# 885 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hasFieldLabelName = "Base.Class.Field.Field"

# 889 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hasFieldClassName = "Base.Class.Record.HasField"

# 893 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hasFieldGetFieldName = "Base.Class.Record.getField"

# 897 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hasFieldMethodName = "getField"

# 919 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_canonicalFamilies = (B_dData_dList.C_List__x58__x58_ ({ f_CanonicalFamily_cfName = v_boolTypeName; f_CanonicalFamily_cfCtors = (B_dData_dList.C_List__x58__x58_ (v_boolTrueCtor, (B_dData_dList.C_List__x58__x58_ (v_boolFalseCtor, B_dData_dList.C_List_Nil)))); f_CanonicalFamily_cfRepr = C_FamilyRepr_FamReprBool }, (B_dData_dList.C_List__x58__x58_ ({ f_CanonicalFamily_cfName = v_natTypeName; f_CanonicalFamily_cfCtors = (B_dData_dList.C_List__x58__x58_ (v_natZeroCtor, (B_dData_dList.C_List__x58__x58_ (v_natSuccCtor, B_dData_dList.C_List_Nil)))); f_CanonicalFamily_cfRepr = C_FamilyRepr_FamReprNat }, (B_dData_dList.C_List__x58__x58_ ({ f_CanonicalFamily_cfName = v_finTypeName; f_CanonicalFamily_cfCtors = (B_dData_dList.C_List__x58__x58_ (v_finZeroCtor, (B_dData_dList.C_List__x58__x58_ (v_finSuccCtor, B_dData_dList.C_List_Nil)))); f_CanonicalFamily_cfRepr = C_FamilyRepr_FamReprNat }, (B_dData_dList.C_List__x58__x58_ ({ f_CanonicalFamily_cfName = v_listFamilyName; f_CanonicalFamily_cfCtors = (B_dData_dList.C_List__x58__x58_ (v_listNilCtor, (B_dData_dList.C_List__x58__x58_ (v_listConsCtor, B_dData_dList.C_List_Nil)))); f_CanonicalFamily_cfRepr = C_FamilyRepr_FamReprBoxed }, B_dData_dList.C_List_Nil))))))))

# 960 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_cmpSpecializedTyNames = (B_dData_dList.C_List__x58__x58_ (v_intTypeName, (B_dData_dList.C_List__x58__x58_ (v_strTypeName, (B_dData_dList.C_List__x58__x58_ (v_floatTypeName, (B_dData_dList.C_List__x58__x58_ (v_boolTypeName, B_dData_dList.C_List_Nil))))))))

# 964 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_ffiScalarNames = (B_dData_dList.C_List__x58__x58_ (v_intTypeName, (B_dData_dList.C_List__x58__x58_ (v_strTypeName, (B_dData_dList.C_List__x58__x58_ (v_boolTypeName, B_dData_dList.C_List_Nil))))))

# 968 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_isFfiScalarName = (fun (name : string) -> ((B_dData_dList.v_memName name) v_ffiScalarNames))

# 973 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_interpTypeName = "Base.Class.Template.Interp"

# 977 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_interpMethodName = "Base.Class.Template.interp"

# 982 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_fromStringTypeName = "Base.Class.FromString.FromString"

# 986 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_fromStringMethodName = "Base.Class.FromString.fromString"

# 990 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_fromIntTypeName = "Base.Class.FromInt.FromInt"

# 994 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_fromIntMethodName = "Base.Class.FromInt.fromInt"

# 998 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_fromFloatTypeName = "Base.Data.Float.FromFloat"

# 1002 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_fromFloatMethodName = "Base.Data.Float.fromFloat"

# 1034 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_baseIntrinsics = (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtAdd; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpAdd; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtSub; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpSub; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtMul; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpMul; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtDiv; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpDiv; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtBitAnd; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpBitAnd; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtBitOr; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpBitOr; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtBitXor; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpBitXor; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtBitNot; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpBitNot; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtBitShl; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpBitShl; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtBitShr; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpBitShr; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtConcat; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpConcat; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtAndThen; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IBool, (C_BuiltinTy_IFun (C_BuiltinTy_IBool, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpAnd; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtOrElse; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IBool, (C_BuiltinTy_IFun (C_BuiltinTy_IBool, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpOr; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtStrFromInt; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrFromInt; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtStrUnpack; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IList (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrUnpack; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtStrPack; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun ((C_BuiltinTy_IList (C_BuiltinTy_IInt)), C_BuiltinTy_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrPack; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtStrLength; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrLength; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtStrConcatMany; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun ((C_BuiltinTy_IList (C_BuiltinTy_IStr)), C_BuiltinTy_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrConcatMany; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtStrSubstTemplate; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun ((C_BuiltinTy_IList (C_BuiltinTy_IStr)), C_BuiltinTy_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrSubstTemplate; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtStrHash; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrHash; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtEffectId; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrDispatchId; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtStrAt; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrAt; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtStrSubstring; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IStr)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrSubstring; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtStrShow; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrShow; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtErase; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("a")), (C_BuiltinTy_IVar ("a")))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpIdentity; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtNatAdd; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_INat, (C_BuiltinTy_IFun (C_BuiltinTy_INat, C_BuiltinTy_INat)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNatAdd; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtNatSub; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_INat, (C_BuiltinTy_IFun (C_BuiltinTy_INat, C_BuiltinTy_INat)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNatSub; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtNatMul; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_INat, (C_BuiltinTy_IFun (C_BuiltinTy_INat, C_BuiltinTy_INat)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNatMul; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtNatDiv; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_INat, (C_BuiltinTy_IFun (C_BuiltinTy_INat, C_BuiltinTy_INat)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNatDiv; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtNatToInt; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_INat, C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNatToInt; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtNatFromInt; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_INat)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNatFromInt; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtArrayLength; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))), C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtArrayEmpty; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtArrayGet; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IVar ("a")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtArraySet; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("a")), (C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtArrayInsertAt; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("a")), (C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtArrayRemoveAt; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtArrayMake; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("a")), (C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimVecToArray; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPiNat ("n", (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IVec ((C_BuiltinTy_IVar ("n")), (C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimVecFromArray; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPiNat ("n", (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IVec ((C_BuiltinTy_IVar ("n")), (C_BuiltinTy_IVar ("a")))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimVecGet; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPiNat ("n", (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IVec ((C_BuiltinTy_IVar ("n")), (C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IVar ("a")))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtArrayFromList; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IList ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtArrayToList; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IList ((C_BuiltinTy_IVar ("a")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IPi ("b", (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("a")), (C_BuiltinTy_IVar ("b")))))))))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtEffectHandleId; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("u", (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IPi ("b", (C_BuiltinTy_IPi ("ret", (C_BuiltinTy_IPi ("h", (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("ret")), (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("h")), (C_BuiltinTy_IFun ((C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("u")), (C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("u")), (C_BuiltinTy_IVar ("b")))))))))))))))))))))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IPi ("b", (C_BuiltinTy_IFun ((C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IVar ("b")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtCleanupPush; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun ((C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)), C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtCleanupPop; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtFail; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IVar ("a")))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtAssert; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun (C_BuiltinTy_IBool, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("a")), (C_BuiltinTy_IVar ("a")))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtTodo; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IVar ("a")))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtEqInt; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpEqInt; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtNeqInt; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNeqInt; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtEqStr; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpEqStr; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtNeqStr; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNeqStr; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtLtInt; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpLtInt; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtLeInt; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpLeInt; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtGtInt; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpGtInt; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtGeInt; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpGeInt; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtLtStr; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpLtValue; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtLeStr; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpLeValue; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtGtStr; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpGtValue; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtGeStr; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpGeValue; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtLtBool; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IBool, (C_BuiltinTy_IFun (C_BuiltinTy_IBool, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpLtValue; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtLeBool; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IBool, (C_BuiltinTy_IFun (C_BuiltinTy_IBool, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpLeValue; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtGtBool; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IBool, (C_BuiltinTy_IFun (C_BuiltinTy_IBool, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpGtValue; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtGeBool; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IBool, (C_BuiltinTy_IFun (C_BuiltinTy_IBool, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpGeValue; f_Intrinsic_intrinsicVisible = false }, B_dData_dList.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 1140 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_floatIntrinsics = (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtStrFromFloat; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, C_BuiltinTy_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrFromFloat; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtFloatFromInt; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IFloat)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpFloatFromInt; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtIntFromFloat; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpIntFromFloat; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtFloatAbs; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, C_BuiltinTy_IFloat)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpFloatAbs; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtFloatSqrt; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, C_BuiltinTy_IFloat)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpFloatSqrt; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtAddFloat; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, C_BuiltinTy_IFloat)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpAddF; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtSubFloat; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, C_BuiltinTy_IFloat)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpSubF; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtMulFloat; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, C_BuiltinTy_IFloat)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpMulF; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtDivFloat; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, C_BuiltinTy_IFloat)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpDivF; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtEqFloat; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpEqF; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtNeqFloat; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNeqF; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtLtFloat; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpLtF; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtLeFloat; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpLeF; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtGtFloat; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpGtF; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtGeFloat; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, (C_BuiltinTy_IFun (C_BuiltinTy_IFloat, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpGeF; f_Intrinsic_intrinsicVisible = false }, B_dData_dList.C_List_Nil))))))))))))))))))))))))))))))

# 1175 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effIntrinsics = (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimToObj; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("a")), (C_BuiltinTy_IGlobal ("Base.Effect.Core.Obj")))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimFromObj; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IGlobal ("Base.Effect.Core.Obj")), (C_BuiltinTy_IVar ("a")))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtEffTimeUs; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffSleep; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMrefNew; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("a")), (C_BuiltinTy_ICell ((C_BuiltinTy_IVar ("a")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMrefRead; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_ICell ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IEff ((C_BuiltinTy_IVar ("a")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMrefWrite; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_ICell ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("a")), (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrNew; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("a")), (C_BuiltinTy_IMArray ((C_BuiltinTy_IVar ("a")))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrGet; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IMArray ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEff ((C_BuiltinTy_IVar ("a")))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrSet; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IMArray ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("a")), (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrLen; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IMArray ((C_BuiltinTy_IVar ("a")))), C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrFromList; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IList ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IMArray ((C_BuiltinTy_IVar ("a")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrFromArray; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IMArray ((C_BuiltinTy_IVar ("a")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrToArray; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IMArray ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynNew; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IMDynArray ((C_BuiltinTy_IVar ("a")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynGet; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IMDynArray ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEff ((C_BuiltinTy_IVar ("a")))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynSet; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IMDynArray ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("a")), (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynPush; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IMDynArray ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IFun ((C_BuiltinTy_IVar ("a")), (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynLen; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IMDynArray ((C_BuiltinTy_IVar ("a")))), C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynClear; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IMDynArray ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynToArray; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IMDynArray ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IArray ((C_BuiltinTy_IVar ("a")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMbufNew; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IMBuffer)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMbufAppend; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IMBuffer, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMbufAppendChar; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IMBuffer, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMbufLen; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IMBuffer, C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMbufClear; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IMBuffer, (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimMbufToString; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IMBuffer, C_BuiltinTy_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimRegionAppend; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IMBuffer, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IMBuffer)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimRegionAppendChar; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IMBuffer, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IMBuffer)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimRegionClear; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IMBuffer, C_BuiltinTy_IMBuffer)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimRegionNew; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IMBuffer)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimRegionFinish; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IMBuffer, C_BuiltinTy_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimRegionRelease; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IMBuffer, C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffPrint; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostPrint; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffEprint; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffReadLine; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffReadBytes; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffGetArgs; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEffHost ((C_BuiltinTy_IList (C_BuiltinTy_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryReadFileRange; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostFileExists; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostFileMtime; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostFileSize; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffHostStatus; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryReadFile; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryWriteFile; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryWriteFileAtomic; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryReadDir; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost ((C_BuiltinTy_IList (C_BuiltinTy_IStr)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryIsDirectory; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryMakeDir; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryRemoveFile; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryRemoveTree; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryRename; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTrySymlink; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryMakeDirExclusive; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostIsTty; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEffHost (C_BuiltinTy_IBool)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryRunIn; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun ((C_BuiltinTy_IList (C_BuiltinTy_IStr)), (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffExit; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffRunIn; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun ((C_BuiltinTy_IList (C_BuiltinTy_IStr)), (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtEffTimeUsHost; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostSleep; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostGetenv; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostGetcwd; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostExecPath; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostRealPath; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffGetArgsProcessHost; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEffHost ((C_BuiltinTy_IList (C_BuiltinTy_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffExitProcessHost; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostExitOp; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostReadLine; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostReadBytes; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostGetArgs; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEffHost ((C_BuiltinTy_IList (C_BuiltinTy_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryNetListen; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryNetPort; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryNetAccept; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryNetRecv; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryNetSend; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryNetClose; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryNetConnect; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryNetAcceptWithin; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryNetRecvWithin; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtHostTryNetSendWithin; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffSpawn; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun ((C_BuiltinTy_IList (C_BuiltinTy_IStr)), (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffWait; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEffHost (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffGetenv; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffGetcwd; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffExecPath; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffRealPath; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IEffHost (C_BuiltinTy_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, B_dData_dList.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 1332 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_threadIntrinsics = (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadSpawn; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IEff ((C_BuiltinTy_IThread ((C_BuiltinTy_IVar ("a")))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadJoin; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IThread ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IEff ((C_BuiltinTy_IVar ("a")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadDetach; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun ((C_BuiltinTy_IThread ((C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadYield; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEff (C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadId; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEff (C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadParallelism; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEff (C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexNew; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEff (C_BuiltinTy_IMutex)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexLock; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IMutex, (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexTryLock; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IMutex, (C_BuiltinTy_IEff (C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexUnlock; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IMutex, (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarNew; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IEff (C_BuiltinTy_ICondvar)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarWait; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_ICondvar, (C_BuiltinTy_IFun (C_BuiltinTy_IMutex, (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarSignal; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_ICondvar, (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarBroadcast; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_ICondvar, (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicNew; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEff (C_BuiltinTy_IAtomic)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicLoad; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IAtomic, (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicStore; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IAtomic, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicFetchAdd; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IAtomic, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicExchange; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IAtomic, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicCompareExchange; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IAtomic, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IEff (C_BuiltinTy_IInt)))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, B_dData_dList.C_List_Nil))))))))))))))))))))))))))))))))))))))))

# 1384 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_logIntrinsicNames = (B_dData_dList.C_List__x58__x58_ (v_logOnIntrinsicName, (B_dData_dList.C_List__x58__x58_ (v_logEmitIntrinsicName, B_dData_dList.C_List_Nil))))

# 1390 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_obsIntrinsicNames = (B_dData_dList.C_List__x58__x58_ (v_obsLevelIntrinsicName, (B_dData_dList.C_List__x58__x58_ (v_obsSpanIntrinsicName, (B_dData_dList.C_List__x58__x58_ (v_obsSpanLabIntrinsicName, (B_dData_dList.C_List__x58__x58_ (v_obsCounterIntrinsicName, (B_dData_dList.C_List__x58__x58_ (v_obsMarkIntrinsicName, (B_dData_dList.C_List__x58__x58_ (v_obsSpanBeginIntrinsicName, (B_dData_dList.C_List__x58__x58_ (v_obsSpanEndIntrinsicName, (B_dData_dList.C_List__x58__x58_ (v_obsSampleStartIntrinsicName, (B_dData_dList.C_List__x58__x58_ (v_obsSampleStopIntrinsicName, B_dData_dList.C_List_Nil))))))))))))))))))

# 1417 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_floatIntrinsicNames = (B_dData_dList.C_List__x58__x58_ ("strFromFloat", (B_dData_dList.C_List__x58__x58_ ("floatFromInt", (B_dData_dList.C_List__x58__x58_ ("intFromFloat", (B_dData_dList.C_List__x58__x58_ ("floatAbs", (B_dData_dList.C_List__x58__x58_ ("floatSqrt", (B_dData_dList.C_List__x58__x58_ ("bi_add_float", (B_dData_dList.C_List__x58__x58_ ("bi_sub_float", (B_dData_dList.C_List__x58__x58_ ("bi_mul_float", (B_dData_dList.C_List__x58__x58_ ("bi_div_float", (B_dData_dList.C_List__x58__x58_ ("bi_eq_float", (B_dData_dList.C_List__x58__x58_ ("bi_neq_float", (B_dData_dList.C_List__x58__x58_ ("bi_lt_float", (B_dData_dList.C_List__x58__x58_ ("bi_le_float", (B_dData_dList.C_List__x58__x58_ ("bi_gt_float", (B_dData_dList.C_List__x58__x58_ ("bi_ge_float", B_dData_dList.C_List_Nil))))))))))))))))))))))))))))))

# 1440 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effIntrinsicNames = (B_dData_dList.C_List__x58__x58_ ("prim_effectPerformId", (B_dData_dList.C_List__x58__x58_ ("effectId", (B_dData_dList.C_List__x58__x58_ ("prim_effectHandleId", (B_dData_dList.C_List__x58__x58_ ("prim_effectSelf", (B_dData_dList.C_List__x58__x58_ ("prim_cleanupPush", (B_dData_dList.C_List__x58__x58_ ("prim_cleanupPop", B_dData_dList.C_List_Nil))))))))))))

# 1490 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_dispatchIdIntrinsicName = "effectId"

# 1499 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_dispatchIdChars = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__38, dtb__39) -> ((v_dispatchIdChars dtb__39) (((mc1 lxor dtb__38) * 16777619) land 4294967295))
  | B_dData_dList.C_List_Nil -> (mc1 land 1073741823)
  | _ -> failwith "DT: impossible branch"
))

# 1496 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_dispatchIdOf = (fun (s : string) -> ((v_dispatchIdChars (B_dData_dList.dtp_unpack s)) 2166136261))

# 93 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_typeIntrinsicCtorName = (fun (p : t_TypeIntrinsic) -> (match p with
  | { f_TypeIntrinsic_typeIntrinsicCtorName = dtb__40; f_TypeIntrinsic_typeIntrinsicCtorArity = dtb__41 } -> dtb__40
  | _ -> failwith "DT: impossible branch"
))

# 194 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_typeIntrinsicCtorNames = ((B_dData_dList.v_map v_typeIntrinsicCtorName) v_typeIntrinsicArities)

# 678 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_preludeTypeNames = ((B_dData_dList.v_append v_typeIntrinsicNames) v_typeIntrinsicCtorNames)

# 869 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_isIntrinsicTypeName = (fun (name : string) -> ((B_dData_dList.v_memName name) v_preludeTypeNames))

# 95 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_typeIntrinsicCtorArity = (fun (p : t_TypeIntrinsic) -> (match p with
  | { f_TypeIntrinsic_typeIntrinsicCtorName = dtb__42; f_TypeIntrinsic_typeIntrinsicCtorArity = dtb__43 } -> dtb__43
  | _ -> failwith "DT: impossible branch"
))

# 185 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_typeIntrinsicArityOfRest = (fun (mc0 : string) (mc1 : t_TypeIntrinsic B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__44, dtb__45) -> (if ((v_typeIntrinsicCtorName dtb__44) = mc0) then (v_typeIntrinsicCtorArity dtb__44) else ((v_typeIntrinsicArityOfRest mc0) dtb__45))
  | B_dData_dList.C_List_Nil -> (0 - 1)
  | _ -> failwith "DT: impossible branch"
))

# 181 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_typeIntrinsicArityOf = (fun (name : string) -> ((v_typeIntrinsicArityOfRest name) v_typeIntrinsicArities))

# 199 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_isTypeConstructorName = (fun (name : string) -> (if (if (if (name = v_intTypeName) then true else (name = v_strTypeName)) then true else (name = v_floatTypeName)) then true else ((v_typeIntrinsicArityOf name) >= 0)))

# 211 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_isBuiltinTypeHead = (fun (name : string) -> (if (v_isTypeConstructorName name) then true else ((B_dData_dList.v_memName name) v_builtinFamilyTypeNames)))

# 225 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_beTag = (fun (p : t_BuiltinEffect) -> (match p with
  | { f_BuiltinEffect_beTag = dtb__46; f_BuiltinEffect_beImpl = dtb__47; f_BuiltinEffect_beHost = dtb__48; f_BuiltinEffect_beErrorImpl = dtb__49; f_BuiltinEffect_beErrorHost = dtb__50 } -> dtb__46
  | _ -> failwith "DT: impossible branch"
))

# 227 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_beImpl = (fun (p : t_BuiltinEffect) -> (match p with
  | { f_BuiltinEffect_beTag = dtb__51; f_BuiltinEffect_beImpl = dtb__52; f_BuiltinEffect_beHost = dtb__53; f_BuiltinEffect_beErrorImpl = dtb__54; f_BuiltinEffect_beErrorHost = dtb__55 } -> dtb__52
  | _ -> failwith "DT: impossible branch"
))

# 229 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_beHost = (fun (p : t_BuiltinEffect) -> (match p with
  | { f_BuiltinEffect_beTag = dtb__56; f_BuiltinEffect_beImpl = dtb__57; f_BuiltinEffect_beHost = dtb__58; f_BuiltinEffect_beErrorImpl = dtb__59; f_BuiltinEffect_beErrorHost = dtb__60 } -> dtb__58
  | _ -> failwith "DT: impossible branch"
))

# 231 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_beErrorImpl = (fun (p : t_BuiltinEffect) -> (match p with
  | { f_BuiltinEffect_beTag = dtb__61; f_BuiltinEffect_beImpl = dtb__62; f_BuiltinEffect_beHost = dtb__63; f_BuiltinEffect_beErrorImpl = dtb__64; f_BuiltinEffect_beErrorHost = dtb__65 } -> dtb__64
  | _ -> failwith "DT: impossible branch"
))

# 233 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_beErrorHost = (fun (p : t_BuiltinEffect) -> (match p with
  | { f_BuiltinEffect_beTag = dtb__66; f_BuiltinEffect_beImpl = dtb__67; f_BuiltinEffect_beHost = dtb__68; f_BuiltinEffect_beErrorImpl = dtb__69; f_BuiltinEffect_beErrorHost = dtb__70 } -> dtb__70
  | _ -> failwith "DT: impossible branch"
))

# 430 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hsTag = (fun (p : t_HostSupport) -> (match p with
  | { f_HostSupport_hsTag = dtb__71; f_HostSupport_hsOcaml = dtb__72; f_HostSupport_hsNative = dtb__73; f_HostSupport_hsWasm = dtb__74 } -> dtb__71
  | _ -> failwith "DT: impossible branch"
))

# 431 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hsOcaml = (fun (p : t_HostSupport) -> (match p with
  | { f_HostSupport_hsTag = dtb__75; f_HostSupport_hsOcaml = dtb__76; f_HostSupport_hsNative = dtb__77; f_HostSupport_hsWasm = dtb__78 } -> dtb__76
  | _ -> failwith "DT: impossible branch"
))

# 432 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hsNative = (fun (p : t_HostSupport) -> (match p with
  | { f_HostSupport_hsTag = dtb__79; f_HostSupport_hsOcaml = dtb__80; f_HostSupport_hsNative = dtb__81; f_HostSupport_hsWasm = dtb__82 } -> dtb__81
  | _ -> failwith "DT: impossible branch"
))

# 433 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hsWasm = (fun (p : t_HostSupport) -> (match p with
  | { f_HostSupport_hsTag = dtb__83; f_HostSupport_hsOcaml = dtb__84; f_HostSupport_hsNative = dtb__85; f_HostSupport_hsWasm = dtb__86 } -> dtb__86
  | _ -> failwith "DT: impossible branch"
))

# 766 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_intrinsicSym = (fun (p : t_Intrinsic) -> (match p with
  | { f_Intrinsic_intrinsicSym = dtb__87; f_Intrinsic_intrinsicSignature = dtb__88; f_Intrinsic_intrinsicOp = dtb__89; f_Intrinsic_intrinsicVisible = dtb__90 } -> dtb__87
  | _ -> failwith "DT: impossible branch"
))

# 776 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_intrinsicName = (fun (i : t_Intrinsic) -> (Base_dRuntimeSym.v_irRtContractSymText (v_intrinsicSym i)))

# 1370 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_threadIntrinsicNames = ((B_dData_dList.v_map v_intrinsicName) v_threadIntrinsics)

# 1454 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hostIntrinsicNames = ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ ("effTimeUs", (B_dData_dList.C_List__x58__x58_ ("effTimeUs_host", (B_dData_dList.C_List__x58__x58_ ("@vuna@prim_eff_sleep", (B_dData_dList.C_List__x58__x58_ ("@vuna@prim_eff_spawn", (B_dData_dList.C_List__x58__x58_ ("@vuna@prim_eff_wait", (B_dData_dList.C_List__x58__x58_ ("@vuna@prim_eff_runIn", (B_dData_dList.C_List__x58__x58_ ("@vuna@prim_eff_execPath", (B_dData_dList.C_List__x58__x58_ ("@vuna@prim_eff_realPath", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@sleep", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@fileMtime", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@fileSize", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@execPath", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@realPath", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryRunIn", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryReadFileRange", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryReadFile", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryWriteFile", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryWriteFileAtomic", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryReadDir", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryIsDirectory", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryMakeDir", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryRemoveFile", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryRemoveTree", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryRename", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@trySymlink", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryMakeDirExclusive", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@isTty", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryNetListen", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryNetPort", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryNetAccept", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryNetRecv", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryNetSend", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryNetClose", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryNetConnect", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryNetAcceptWithin", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryNetRecvWithin", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryNetSendWithin", B_dData_dList.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))) v_threadIntrinsicNames)

# 768 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_intrinsicSignature = (fun (p : t_Intrinsic) -> (match p with
  | { f_Intrinsic_intrinsicSym = dtb__91; f_Intrinsic_intrinsicSignature = dtb__92; f_Intrinsic_intrinsicOp = dtb__93; f_Intrinsic_intrinsicVisible = dtb__94 } -> dtb__92
  | _ -> failwith "DT: impossible branch"
))

# 788 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_intrinsicArity = (fun (i : t_Intrinsic) -> (v_arityOfType (v_intrinsicSignature i)))

# 794 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_intrinsicReturnsEff = (fun (i : t_Intrinsic) -> (v_typeReturnsEff (v_intrinsicSignature i)))

# 770 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_intrinsicOp = (fun (p : t_Intrinsic) -> (match p with
  | { f_Intrinsic_intrinsicSym = dtb__95; f_Intrinsic_intrinsicSignature = dtb__96; f_Intrinsic_intrinsicOp = dtb__97; f_Intrinsic_intrinsicVisible = dtb__98 } -> dtb__97
  | _ -> failwith "DT: impossible branch"
))

# 772 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_intrinsicVisible = (fun (p : t_Intrinsic) -> (match p with
  | { f_Intrinsic_intrinsicSym = dtb__99; f_Intrinsic_intrinsicSignature = dtb__100; f_Intrinsic_intrinsicOp = dtb__101; f_Intrinsic_intrinsicVisible = dtb__102 } -> dtb__102
  | _ -> failwith "DT: impossible branch"
))

# 1377 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_internalIntrinsics = ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtLogOn; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtLogEmit; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtObsLevel; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtObsSpan; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun ((C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IVar ("a")))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtObsSpanLab; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IPi ("a", (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun ((C_BuiltinTy_IFun (C_BuiltinTy_IInt, (C_BuiltinTy_IVar ("a")))), (C_BuiltinTy_IVar ("a")))))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtObsCounter; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtObsMark; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtObsSpanBegin; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IStr, C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtObsSpanEnd; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtObsSampleStart; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IStr, (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicSym = Base_dRuntimeSym.C_IrRtContractSym_RtObsSampleStop; f_Intrinsic_intrinsicSignature = (C_BuiltinTy_IFun (C_BuiltinTy_IInt, C_BuiltinTy_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, B_dData_dList.C_List_Nil))))))))))))))))))))))) ((B_dData_dList.v_append ((B_dData_dList.v_filter (fun (i : t_Intrinsic) -> (B_dData_dBool.v_not (v_intrinsicVisible i)))) v_effIntrinsics)) ((B_dData_dList.v_filter (fun (i : t_Intrinsic) -> (B_dData_dBool.v_not (v_intrinsicVisible i)))) v_threadIntrinsics)))

# 1407 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_internalIntrinsicNames = ((B_dData_dList.v_append ((B_dData_dList.v_map v_intrinsicName) v_internalIntrinsics)) (B_dData_dList.C_List__x58__x58_ (v_discardLinFunName, B_dData_dList.C_List_Nil)))

# 1411 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_allIntrinsics = ((B_dData_dList.v_append v_baseIntrinsics) ((B_dData_dList.v_append v_floatIntrinsics) ((B_dData_dList.v_append v_effIntrinsics) v_internalIntrinsics)))

# 1461 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_intrinsicTbl = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) ((B_dData_dList.v_map (fun (i : t_Intrinsic) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_intrinsicName i); B_dData_dTuple.f_Tuple2_t2_u1 = i })) v_allIntrinsics)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil))

# 1466 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_findIntrinsic = (fun (name : string) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) v_intrinsicTbl))

# 1470 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_isIntrinsicName = (fun (name : string) -> (match (v_findIntrinsic name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__103) -> (v_intrinsicVisible dtb__103)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1477 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_userIntrinsics = ((B_dData_dList.v_filter v_intrinsicVisible) v_allIntrinsics)

# 1481 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_preludeValueNames = ((B_dData_dList.v_map v_intrinsicName) v_userIntrinsics)

# 1486 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_preludeIntrinsicNames = ((B_dData_dList.v_append v_preludeTypeNames) v_preludeValueNames)

# 913 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_cfName = (fun (p : t_CanonicalFamily) -> (match p with
  | { f_CanonicalFamily_cfName = dtb__104; f_CanonicalFamily_cfCtors = dtb__105; f_CanonicalFamily_cfRepr = dtb__106 } -> dtb__104
  | _ -> failwith "DT: impossible branch"
))

# 932 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_findCanonicalFamilyGo = (fun (mc0 : string) (mc1 : t_CanonicalFamily B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__107, dtb__108) -> (if ((v_cfName dtb__107) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__107)) else ((v_findCanonicalFamilyGo mc0) dtb__108))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 929 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_findCanonicalFamily = (fun (name : string) -> ((v_findCanonicalFamilyGo name) v_canonicalFamilies))

# 914 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_cfCtors = (fun (p : t_CanonicalFamily) -> (match p with
  | { f_CanonicalFamily_cfName = dtb__109; f_CanonicalFamily_cfCtors = dtb__110; f_CanonicalFamily_cfRepr = dtb__111 } -> dtb__110
  | _ -> failwith "DT: impossible branch"
))

# 781 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_canonicalCtorsFor = (fun (name : string) -> (match (v_findCanonicalFamily name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__112) -> (B_dData_dMaybe.C_Maybe_Just ((v_cfCtors dtb__112)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 915 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_cfRepr = (fun (p : t_CanonicalFamily) -> (match p with
  | { f_CanonicalFamily_cfName = dtb__113; f_CanonicalFamily_cfCtors = dtb__114; f_CanonicalFamily_cfRepr = dtb__115 } -> dtb__115
  | _ -> failwith "DT: impossible branch"
))

# 938 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_canonicalReprOf = (fun (name : string) -> (match (v_findCanonicalFamily name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__116) -> (B_dData_dMaybe.C_Maybe_Just ((v_cfRepr dtb__116)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 945 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_isUnboxedCanonical = (fun (name : string) -> (let nd_uscrut1 = (v_canonicalReprOf name) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__117) -> (match dtb__117 with
  | C_FamilyRepr_FamReprBoxed -> false
  | _ -> true
)
  | _ -> failwith "DT: impossible branch"
)))

# 953 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_isBoolCanonical = (fun (name : string) -> (let nd_uscrut1 = (v_canonicalReprOf name) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__118) -> (match dtb__118 with
  | C_FamilyRepr_FamReprBool -> true
  | _ -> false
)
  | _ -> false
)))
