open Vuna_runtime
type t_IType = C_IType_ITy | C_IType_IInt | C_IType_IStr | C_IType_IBool | C_IType_INat | C_IType_IList of (t_IType) | C_IType_IEff of (t_IType) | C_IType_IEffHost of (t_IType) | C_IType_IFun of (t_IType) * (t_IType) | C_IType_IFun1 of (t_IType) * (t_IType) | C_IType_IVar of (string) | C_IType_IArray of (t_IType) | C_IType_ICell of (t_IType) | C_IType_IMArray of (t_IType) | C_IType_IMDynArray of (t_IType) | C_IType_IMBuffer | C_IType_IThread of (t_IType) | C_IType_IMutex | C_IType_ICondvar | C_IType_IAtomic | C_IType_IPi of (string) * (t_IType) | C_IType_IFloat | C_IType_IGlobal of (string)
and t_TypeIntrinsic = { f_TypeIntrinsic_typeIntrinsicCtorName : string; f_TypeIntrinsic_typeIntrinsicCtorArity : int }
and t_HostClass = C_HostClass_HostHandled | C_HostClass_HostDirect of (string) * (string) | C_HostClass_HostAbort of (string) * (string)
and t_BuiltinEffect = { f_BuiltinEffect_beTag : string; f_BuiltinEffect_beImpl : string; f_BuiltinEffect_beHost : t_HostClass; f_BuiltinEffect_beErrorImpl : string; f_BuiltinEffect_beErrorHost : t_HostClass }
and t_HostSupport = { f_HostSupport_hsTag : string; f_HostSupport_hsOcaml : string; f_HostSupport_hsNative : string; f_HostSupport_hsWasm : string }
and t_IntrinsicOp = C_IntrinsicOp_OpNone | C_IntrinsicOp_OpAdd | C_IntrinsicOp_OpSub | C_IntrinsicOp_OpMul | C_IntrinsicOp_OpDiv | C_IntrinsicOp_OpEqInt | C_IntrinsicOp_OpNeqInt | C_IntrinsicOp_OpLtInt | C_IntrinsicOp_OpLeInt | C_IntrinsicOp_OpGtInt | C_IntrinsicOp_OpGeInt | C_IntrinsicOp_OpEqStr | C_IntrinsicOp_OpNeqStr | C_IntrinsicOp_OpLtValue | C_IntrinsicOp_OpLeValue | C_IntrinsicOp_OpGtValue | C_IntrinsicOp_OpGeValue | C_IntrinsicOp_OpConcat | C_IntrinsicOp_OpAnd | C_IntrinsicOp_OpOr | C_IntrinsicOp_OpStrFromInt | C_IntrinsicOp_OpStrLength | C_IntrinsicOp_OpStrUnpack | C_IntrinsicOp_OpStrPack | C_IntrinsicOp_OpStrConcatMany | C_IntrinsicOp_OpStrSubstTemplate | C_IntrinsicOp_OpStrHash | C_IntrinsicOp_OpStrDispatchId | C_IntrinsicOp_OpStrAt | C_IntrinsicOp_OpStrSubstring | C_IntrinsicOp_OpStrShow | C_IntrinsicOp_OpNatAdd | C_IntrinsicOp_OpNatSub | C_IntrinsicOp_OpNatMul | C_IntrinsicOp_OpNatDiv | C_IntrinsicOp_OpNatToInt | C_IntrinsicOp_OpNatFromInt | C_IntrinsicOp_OpAddF | C_IntrinsicOp_OpSubF | C_IntrinsicOp_OpMulF | C_IntrinsicOp_OpDivF | C_IntrinsicOp_OpEqF | C_IntrinsicOp_OpNeqF | C_IntrinsicOp_OpLtF | C_IntrinsicOp_OpLeF | C_IntrinsicOp_OpGtF | C_IntrinsicOp_OpGeF | C_IntrinsicOp_OpFloatAbs | C_IntrinsicOp_OpFloatSqrt | C_IntrinsicOp_OpStrFromFloat | C_IntrinsicOp_OpFloatFromInt | C_IntrinsicOp_OpIntFromFloat | C_IntrinsicOp_OpIdentity | C_IntrinsicOp_OpBitAnd | C_IntrinsicOp_OpBitOr | C_IntrinsicOp_OpBitXor | C_IntrinsicOp_OpBitNot | C_IntrinsicOp_OpBitShl | C_IntrinsicOp_OpBitShr
and t_IntrinsicTarget = C_IntrinsicTarget_TargetSym of (Base_dRuntimeSym.t_IrRtContractSym) | C_IntrinsicTarget_TargetEffBind
and t_Intrinsic = { f_Intrinsic_intrinsicTarget : t_IntrinsicTarget; f_Intrinsic_intrinsicSignature : t_IType; f_Intrinsic_intrinsicOp : t_IntrinsicOp; f_Intrinsic_intrinsicVisible : bool }
and t_FamilyRepr = C_FamilyRepr_FamReprBool | C_FamilyRepr_FamReprNat | C_FamilyRepr_FamReprBoxed
and t_CanonicalFamily = { f_CanonicalFamily_cfName : string; f_CanonicalFamily_cfCtors : string B_dData_dList.t_List; f_CanonicalFamily_cfRepr : t_FamilyRepr }

# 72 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_arityOfType = (fun (mc0 : t_IType) -> (match mc0 with
  | C_IType_IPi (dtb__0, dtb__1) -> (v_arityOfType dtb__1)
  | C_IType_IFun1 (dtb__2, dtb__3) -> (1 + (v_arityOfType dtb__3))
  | C_IType_IFun (dtb__4, dtb__5) -> (1 + (v_arityOfType dtb__5))
  | _ -> 0
))

# 92 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_arrayTypeName = "Array"

# 96 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_cellTypeName = "@vuna@Cell"

# 100 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_marrayTypeName = "@vuna@MArray"

# 104 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_mdynArrayTypeName = "@vuna@MDynArray"

# 108 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_mbufferTypeName = "@vuna@MBuffer"

# 112 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_threadTypeName = "Thread"

# 116 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_mutexTypeName = "Mutex"

# 120 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_condvarTypeName = "Condvar"

# 124 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_atomicTypeName = "Atomic"

# 128 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_typeIntrinsicArities = (B_dData_dList.C_List__x58__x58_ ({ f_TypeIntrinsic_typeIntrinsicCtorName = v_arrayTypeName; f_TypeIntrinsic_typeIntrinsicCtorArity = 1 }, (B_dData_dList.C_List__x58__x58_ ({ f_TypeIntrinsic_typeIntrinsicCtorName = v_cellTypeName; f_TypeIntrinsic_typeIntrinsicCtorArity = 1 }, (B_dData_dList.C_List__x58__x58_ ({ f_TypeIntrinsic_typeIntrinsicCtorName = v_marrayTypeName; f_TypeIntrinsic_typeIntrinsicCtorArity = 1 }, (B_dData_dList.C_List__x58__x58_ ({ f_TypeIntrinsic_typeIntrinsicCtorName = v_mdynArrayTypeName; f_TypeIntrinsic_typeIntrinsicCtorArity = 1 }, (B_dData_dList.C_List__x58__x58_ ({ f_TypeIntrinsic_typeIntrinsicCtorName = v_mbufferTypeName; f_TypeIntrinsic_typeIntrinsicCtorArity = 0 }, (B_dData_dList.C_List__x58__x58_ ({ f_TypeIntrinsic_typeIntrinsicCtorName = v_threadTypeName; f_TypeIntrinsic_typeIntrinsicCtorArity = 1 }, (B_dData_dList.C_List__x58__x58_ ({ f_TypeIntrinsic_typeIntrinsicCtorName = v_mutexTypeName; f_TypeIntrinsic_typeIntrinsicCtorArity = 0 }, (B_dData_dList.C_List__x58__x58_ ({ f_TypeIntrinsic_typeIntrinsicCtorName = v_condvarTypeName; f_TypeIntrinsic_typeIntrinsicCtorArity = 0 }, (B_dData_dList.C_List__x58__x58_ ({ f_TypeIntrinsic_typeIntrinsicCtorName = v_atomicTypeName; f_TypeIntrinsic_typeIntrinsicCtorArity = 0 }, B_dData_dList.C_List_Nil))))))))))))))))))

# 201 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hostClassRuntimeNames = (fun (mc0 : t_HostClass) -> (match mc0 with
  | C_HostClass_HostAbort (dtb__6, dtb__7) -> (B_dData_dList.C_List__x58__x58_ (dtb__6, (B_dData_dList.C_List__x58__x58_ (dtb__7, B_dData_dList.C_List_Nil))))
  | C_HostClass_HostDirect (dtb__8, dtb__9) -> (B_dData_dList.C_List__x58__x58_ (dtb__8, (B_dData_dList.C_List__x58__x58_ (dtb__9, B_dData_dList.C_List_Nil))))
  | C_HostClass_HostHandled -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 195 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effectRuntimeNames = (fun (e : t_BuiltinEffect) -> ((B_dData_dList.v_append ((B_dData_dList.v_filter (fun (n : string) -> (n <> ""))) (B_dData_dList.C_List__x58__x58_ ((e).f_BuiltinEffect_beImpl, (B_dData_dList.C_List__x58__x58_ ((e).f_BuiltinEffect_beErrorImpl, B_dData_dList.C_List_Nil)))))) ((B_dData_dList.v_append (v_hostClassRuntimeNames (e).f_BuiltinEffect_beHost)) (v_hostClassRuntimeNames (e).f_BuiltinEffect_beErrorHost))))

# 208 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_builtinEffects = (B_dData_dList.C_List__x58__x58_ ({ f_BuiltinEffect_beTag = "Base.Effect.Console.ConsoleOp"; f_BuiltinEffect_beImpl = "Base.Effect.Console.runConsoleHost"; f_BuiltinEffect_beHost = (C_HostClass_HostDirect ("console", "Base.Effect.Console.consoleOpHIOHost")); f_BuiltinEffect_beErrorImpl = ""; f_BuiltinEffect_beErrorHost = C_HostClass_HostHandled }, (B_dData_dList.C_List__x58__x58_ ({ f_BuiltinEffect_beTag = "Base.Effect.Fs.FsOp"; f_BuiltinEffect_beImpl = "Base.Effect.Fs.runFsHost"; f_BuiltinEffect_beHost = (C_HostClass_HostDirect ("fs", "Base.Effect.Fs.fsOpHIOHost")); f_BuiltinEffect_beErrorImpl = "Base.Effect.Fs.runFsErrorHost"; f_BuiltinEffect_beErrorHost = (C_HostClass_HostAbort ("fs-error", "Base.Effect.Fs.fsErrorText")) }, (B_dData_dList.C_List__x58__x58_ ({ f_BuiltinEffect_beTag = "Base.Effect.Clock.ClockOp"; f_BuiltinEffect_beImpl = "Base.Effect.Clock.runClockHost"; f_BuiltinEffect_beHost = (C_HostClass_HostDirect ("clock", "Base.Effect.Clock.clockOpHIOHost")); f_BuiltinEffect_beErrorImpl = ""; f_BuiltinEffect_beErrorHost = C_HostClass_HostHandled }, (B_dData_dList.C_List__x58__x58_ ({ f_BuiltinEffect_beTag = "Base.Effect.Env.EnvOp"; f_BuiltinEffect_beImpl = "Base.Effect.Env.runEnvHost"; f_BuiltinEffect_beHost = (C_HostClass_HostDirect ("env", "Base.Effect.Env.envOpHIOHost")); f_BuiltinEffect_beErrorImpl = ""; f_BuiltinEffect_beErrorHost = C_HostClass_HostHandled }, (B_dData_dList.C_List__x58__x58_ ({ f_BuiltinEffect_beTag = "Base.Effect.Process.ProcessOp"; f_BuiltinEffect_beImpl = "Base.Effect.Process.runProcessHost"; f_BuiltinEffect_beHost = C_HostClass_HostHandled; f_BuiltinEffect_beErrorImpl = "Base.Effect.Process.runProcessErrorHost"; f_BuiltinEffect_beErrorHost = C_HostClass_HostHandled }, (B_dData_dList.C_List__x58__x58_ ({ f_BuiltinEffect_beTag = "Base.Effect.Exit.ExitOp"; f_BuiltinEffect_beImpl = "Base.Effect.Exit.runExitHost"; f_BuiltinEffect_beHost = (C_HostClass_HostDirect ("exit", "Base.Effect.Exit.exitOpHIOHost")); f_BuiltinEffect_beErrorImpl = ""; f_BuiltinEffect_beErrorHost = C_HostClass_HostHandled }, (B_dData_dList.C_List__x58__x58_ ({ f_BuiltinEffect_beTag = "Base.Effect.Stdin.StdinOp"; f_BuiltinEffect_beImpl = "Base.Effect.Stdin.runStdinHost"; f_BuiltinEffect_beHost = (C_HostClass_HostDirect ("stdin", "Base.Effect.Stdin.stdinOpHIOHost")); f_BuiltinEffect_beErrorImpl = ""; f_BuiltinEffect_beErrorHost = C_HostClass_HostHandled }, (B_dData_dList.C_List__x58__x58_ ({ f_BuiltinEffect_beTag = "Base.Effect.Args.ArgsOp"; f_BuiltinEffect_beImpl = "Base.Effect.Args.runArgsHost"; f_BuiltinEffect_beHost = (C_HostClass_HostDirect ("args", "Base.Effect.Args.argsOpHIOHost")); f_BuiltinEffect_beErrorImpl = ""; f_BuiltinEffect_beErrorHost = C_HostClass_HostHandled }, (B_dData_dList.C_List__x58__x58_ ({ f_BuiltinEffect_beTag = "Base.Effect.Tty.TtyOp"; f_BuiltinEffect_beImpl = "Base.Effect.Tty.runTtyHost"; f_BuiltinEffect_beHost = C_HostClass_HostHandled; f_BuiltinEffect_beErrorImpl = ""; f_BuiltinEffect_beErrorHost = C_HostClass_HostHandled }, (B_dData_dList.C_List__x58__x58_ ({ f_BuiltinEffect_beTag = "Base.Effect.Net.NetOp"; f_BuiltinEffect_beImpl = "Base.Effect.Net.runNetHost"; f_BuiltinEffect_beHost = C_HostClass_HostHandled; f_BuiltinEffect_beErrorImpl = "Base.Effect.Net.runNetErrorHost"; f_BuiltinEffect_beErrorHost = C_HostClass_HostHandled }, B_dData_dList.C_List_Nil))))))))))))))))))))

# 192 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_runtimeContractNames = (B_dData_dList.C_List__x58__x58_ ("Base.Effect.Core.runMain", ((B_dData_dList.v_concatMap v_effectRuntimeNames) v_builtinEffects)))

# 272 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_builtinEffectImplOfRest = (fun (mc0 : string) (mc1 : t_BuiltinEffect B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__10, dtb__11) -> (if ((dtb__10).f_BuiltinEffect_beTag = mc0) then (dtb__10).f_BuiltinEffect_beImpl else ((v_builtinEffectImplOfRest mc0) dtb__11))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 269 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_builtinEffectImplOf = (fun (tag : string) -> ((v_builtinEffectImplOfRest tag) v_builtinEffects))

# 281 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_builtinEffectErrorRunHostOfRest = (fun (mc0 : string) (mc1 : t_BuiltinEffect B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__12, dtb__13) -> (if ((dtb__12).f_BuiltinEffect_beTag = mc0) then (dtb__12).f_BuiltinEffect_beErrorImpl else ((v_builtinEffectErrorRunHostOfRest mc0) dtb__13))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 278 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_builtinEffectErrorRunHostOf = (fun (tag : string) -> ((v_builtinEffectErrorRunHostOfRest tag) v_builtinEffects))

# 290 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_hostClassOfRest = (fun (mc0 : string) (mc1 : t_BuiltinEffect B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__14, dtb__15) -> (if (if (mc0 = (dtb__14).f_BuiltinEffect_beImpl) then ((dtb__14).f_BuiltinEffect_beImpl <> "") else false) then (B_dData_dMaybe.C_Maybe_Just ((dtb__14).f_BuiltinEffect_beHost)) else (if (if (mc0 = (dtb__14).f_BuiltinEffect_beErrorImpl) then ((dtb__14).f_BuiltinEffect_beErrorImpl <> "") else false) then (B_dData_dMaybe.C_Maybe_Just ((dtb__14).f_BuiltinEffect_beErrorHost)) else ((v_hostClassOfRest mc0) dtb__15)))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 287 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hostClassOf = (fun (name : string) -> ((v_hostClassOfRest name) v_builtinEffects))

# 315 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_directClassForKey = (fun (mc0 : string) (mc1 : t_HostClass) -> (match mc1 with
  | C_HostClass_HostHandled -> B_dData_dMaybe.C_Maybe_Nothing
  | C_HostClass_HostAbort (dtb__16, dtb__17) -> (if (dtb__16 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc1)) else B_dData_dMaybe.C_Maybe_Nothing)
  | C_HostClass_HostDirect (dtb__18, dtb__19) -> (if (dtb__18 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc1)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 305 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_hostClassOfSendKeyRest = (fun (mc0 : string) (mc1 : t_BuiltinEffect B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__20, dtb__21) -> (match ((v_directClassForKey mc0) (dtb__20).f_BuiltinEffect_beHost) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__22) -> (B_dData_dMaybe.C_Maybe_Just (dtb__22))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_directClassForKey mc0) (dtb__20).f_BuiltinEffect_beErrorHost) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__23) -> (B_dData_dMaybe.C_Maybe_Just (dtb__23))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_hostClassOfSendKeyRest mc0) dtb__21)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 302 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hostClassOfSendKey = (fun (key : string) -> ((v_hostClassOfSendKeyRest key) v_builtinEffects))

# 324 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_builtinEffectExistsRest = (fun (mc0 : string) (mc1 : t_BuiltinEffect B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__24, dtb__25) -> (if ((dtb__24).f_BuiltinEffect_beTag = mc0) then true else ((v_builtinEffectExistsRest mc0) dtb__25))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 321 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_isBuiltinEffectTag = (fun (tag : string) -> ((v_builtinEffectExistsRest tag) v_builtinEffects))

# 333 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hostTargetNames = (B_dData_dList.C_List__x58__x58_ ("ocaml", (B_dData_dList.C_List__x58__x58_ ("native", (B_dData_dList.C_List__x58__x58_ ("wasm", B_dData_dList.C_List_Nil))))))

# 360 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_unknownHostSupport = { f_HostSupport_hsTag = ""; f_HostSupport_hsOcaml = "none"; f_HostSupport_hsNative = "none"; f_HostSupport_hsWasm = "none" }

# 364 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hostSupportTable = (B_dData_dList.C_List__x58__x58_ ({ f_HostSupport_hsTag = "Base.Effect.Console.ConsoleOp"; f_HostSupport_hsOcaml = "full"; f_HostSupport_hsNative = "full"; f_HostSupport_hsWasm = "full" }, (B_dData_dList.C_List__x58__x58_ ({ f_HostSupport_hsTag = "Base.Effect.Fs.FsOp"; f_HostSupport_hsOcaml = "full"; f_HostSupport_hsNative = "full"; f_HostSupport_hsWasm = "partial" }, (B_dData_dList.C_List__x58__x58_ ({ f_HostSupport_hsTag = "Base.Effect.Clock.ClockOp"; f_HostSupport_hsOcaml = "full"; f_HostSupport_hsNative = "full"; f_HostSupport_hsWasm = "partial" }, (B_dData_dList.C_List__x58__x58_ ({ f_HostSupport_hsTag = "Base.Effect.Env.EnvOp"; f_HostSupport_hsOcaml = "full"; f_HostSupport_hsNative = "full"; f_HostSupport_hsWasm = "full" }, (B_dData_dList.C_List__x58__x58_ ({ f_HostSupport_hsTag = "Base.Effect.Process.ProcessOp"; f_HostSupport_hsOcaml = "full"; f_HostSupport_hsNative = "full"; f_HostSupport_hsWasm = "none" }, (B_dData_dList.C_List__x58__x58_ ({ f_HostSupport_hsTag = "Base.Effect.Exit.ExitOp"; f_HostSupport_hsOcaml = "full"; f_HostSupport_hsNative = "full"; f_HostSupport_hsWasm = "full" }, (B_dData_dList.C_List__x58__x58_ ({ f_HostSupport_hsTag = "Base.Effect.Stdin.StdinOp"; f_HostSupport_hsOcaml = "full"; f_HostSupport_hsNative = "none"; f_HostSupport_hsWasm = "none" }, (B_dData_dList.C_List__x58__x58_ ({ f_HostSupport_hsTag = "Base.Effect.Args.ArgsOp"; f_HostSupport_hsOcaml = "full"; f_HostSupport_hsNative = "full"; f_HostSupport_hsWasm = "full" }, (B_dData_dList.C_List__x58__x58_ ({ f_HostSupport_hsTag = "Base.Effect.Net.NetOp"; f_HostSupport_hsOcaml = "full"; f_HostSupport_hsNative = "none"; f_HostSupport_hsWasm = "none" }, (B_dData_dList.C_List__x58__x58_ ({ f_HostSupport_hsTag = "Base.Effect.Tty.TtyOp"; f_HostSupport_hsOcaml = "full"; f_HostSupport_hsNative = "full"; f_HostSupport_hsWasm = "full" }, B_dData_dList.C_List_Nil))))))))))))))))))))

# 379 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_findHostSupport = (fun (mc0 : string) (mc1 : t_HostSupport B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__26, dtb__27) -> (if ((dtb__26).f_HostSupport_hsTag = mc0) then dtb__26 else ((v_findHostSupport mc0) dtb__27))
  | B_dData_dList.C_List_Nil -> v_unknownHostSupport
  | _ -> failwith "DT: impossible branch"
))

# 383 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_pickHostSupport = (fun (mc0 : string) (mc1 : t_HostSupport) -> (if (mc0 = "ocaml") then (mc1).f_HostSupport_hsOcaml else (if (mc0 = "native") then (mc1).f_HostSupport_hsNative else (if (mc0 = "wasm") then (mc1).f_HostSupport_hsWasm else "none"))))

# 347 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hostSupportOf = (fun (target : string) (tag : string) -> ((v_pickHostSupport target) ((v_findHostSupport tag) v_hostSupportTable)))

# 351 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_unsupportedHostTags = (fun (target : string) (tags : string B_dData_dList.t_List) -> ((B_dData_dList.v_filter (fun (t : string) -> (((v_hostSupportOf target) t) <> "full"))) tags))

# 391 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effSendCoreName = "Base.Effect.Core.sendCore"

# 394 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effSendCoreIdName = "Base.Effect.Core.sendCoreId"

# 398 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_isSendCoreName = (fun (name : string) -> (if (name = v_effSendCoreName) then true else (name = v_effSendCoreIdName)))

# 402 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effPerformCoreName = "Base.Effect.Core.performCore"

# 406 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effSigFnName = "Base.Effect.Core.sigFn"

# 410 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effHandleWithName = "Base.Effect.Core.handleWith"

# 414 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effHandleWithAtName = "Base.Effect.Core.handleWithAt"

# 418 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effWeakenName = "Base.Effect.Core.weaken"

# 422 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effRaiseName = "Base.Effect.Core.raise"

# 427 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_primEffBind1Name = "@vuna@prim_eff_bind1"

# 433 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_primEraseName = "prim_erase"

# 439 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_mainShowDefName = "@vuna@main_show"

# 443 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effRunName = "Base.Effect.Core.runPure"

# 448 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effMainRunName = "Base.Effect.Core.runMain"

# 471 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_logOnIntrinsicName = "@vuna@log@on"

# 475 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_logEmitIntrinsicName = "@vuna@log@emit"

# 490 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_obsLevelIntrinsicName = "@vuna@obs@level"

# 494 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_obsSpanIntrinsicName = "@vuna@obs@span"

# 501 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_obsSpanLabIntrinsicName = "@vuna@obs@spanLab"

# 505 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_obsCounterIntrinsicName = "@vuna@obs@counter"

# 509 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_obsMarkIntrinsicName = "@vuna@obs@mark"

# 513 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_obsSpanBeginIntrinsicName = "@vuna@obs@spanBegin"

# 517 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_obsSpanEndIntrinsicName = "@vuna@obs@spanEnd"

# 521 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_obsSampleStartIntrinsicName = "@vuna@obs@sampleStart"

# 525 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_obsSampleStopIntrinsicName = "@vuna@obs@sampleStop"

# 529 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_assertIntrinsicName = "assert"

# 533 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_todoIntrinsicName = "todo"

# 537 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_isDebugOnlyName = (fun (name : string) -> (if (name = v_assertIntrinsicName) then true else (name = v_todoIntrinsicName)))

# 550 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effRowFamilyName = "Base.Effect.Core.Row"

# 554 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effRowNilCtor = "Base.Effect.Core.Row.Nil"

# 558 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effRowConsCtor = "Base.Effect.Core.Row.::"

# 562 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effNamedName = "Base.Effect.Core.Named"

# 566 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effRowRemName = "Base.Effect.Core.rowRem"

# 570 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effRowAppendName = "Base.Effect.Core.rowAppend"

# 574 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effMemberFamilyName = "Base.Effect.Core.Member"

# 578 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effMemberHereCtor = "Base.Effect.Core.Member.Here"

# 582 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effMemberThereCtor = "Base.Effect.Core.Member.There"

# 586 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effTypeName = "Base.Effect.Core.Eff"

# 591 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effHostOpName = "Base.Effect.Host.HostOp"

# 596 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effUnitTypeName = "Base.Effect.Core.EffUnit"

# 600 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effMkCtor = "Base.Effect.Core.Eff.MkEff"

# 605 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effDefaultInstance = "default"

# 703 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_intrinsicTargetText = (fun (mc0 : t_IntrinsicTarget) -> (match mc0 with
  | C_IntrinsicTarget_TargetEffBind -> v_primEffBind1Name
  | C_IntrinsicTarget_TargetSym (dtb__28) -> (Base_dRuntimeSym.v_irRtContractSymText dtb__28)
  | _ -> failwith "DT: impossible branch"
))

# 741 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_typeReturnsEff = (fun (mc0 : t_IType) -> (match mc0 with
  | C_IType_IPi (dtb__29, dtb__30) -> (v_typeReturnsEff dtb__30)
  | C_IType_IFun1 (dtb__31, dtb__32) -> (v_typeReturnsEff dtb__32)
  | C_IType_IFun (dtb__33, dtb__34) -> (v_typeReturnsEff dtb__34)
  | C_IType_IEffHost (dtb__35) -> true
  | C_IType_IEff (dtb__36) -> true
  | _ -> false
))

# 754 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_intTypeName = "Int"

# 758 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_strTypeName = "String"

# 762 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_floatTypeName = "Float"

# 750 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_typeIntrinsicNames = (B_dData_dList.C_List__x58__x58_ (v_intTypeName, (B_dData_dList.C_List__x58__x58_ (v_strTypeName, (B_dData_dList.C_List__x58__x58_ (v_floatTypeName, B_dData_dList.C_List_Nil))))))

# 766 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_boolTypeName = "Base.Data.Bool.Bool"

# 770 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_boolTrueCtor = "Base.Data.Bool.Bool.True"

# 774 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_boolFalseCtor = "Base.Data.Bool.Bool.False"

# 779 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_natTypeName = "Base.Data.Nat.Nat"

# 783 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_natZeroCtor = "Base.Data.Nat.Nat.Zero"

# 787 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_natSuccCtor = "Base.Data.Nat.Nat.Succ"

# 792 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_finTypeName = "Base.Data.Fin.Fin"

# 796 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_finZeroCtor = "Base.Data.Fin.Fin.FZero"

# 800 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_finSuccCtor = "Base.Data.Fin.Fin.FSucc"

# 804 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_finToNatName = "Base.Data.Fin.finToNat"

# 812 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_listFamilyName = "Base.Data.List.List"

# 816 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_listNilCtor = "Base.Data.List.List.Nil"

# 820 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_listConsCtor = "Base.Data.List.List.::"

# 824 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hasFieldLabelName = "Base.Trait.Field.Field"

# 828 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hasFieldTraitName = "Base.Trait.Record.HasField"

# 832 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hasFieldGetFieldName = "Base.Trait.Record.getField"

# 836 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hasFieldMethodName = "getField"

# 858 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_canonicalFamilies = (B_dData_dList.C_List__x58__x58_ ({ f_CanonicalFamily_cfName = v_boolTypeName; f_CanonicalFamily_cfCtors = (B_dData_dList.C_List__x58__x58_ (v_boolTrueCtor, (B_dData_dList.C_List__x58__x58_ (v_boolFalseCtor, B_dData_dList.C_List_Nil)))); f_CanonicalFamily_cfRepr = C_FamilyRepr_FamReprBool }, (B_dData_dList.C_List__x58__x58_ ({ f_CanonicalFamily_cfName = v_natTypeName; f_CanonicalFamily_cfCtors = (B_dData_dList.C_List__x58__x58_ (v_natZeroCtor, (B_dData_dList.C_List__x58__x58_ (v_natSuccCtor, B_dData_dList.C_List_Nil)))); f_CanonicalFamily_cfRepr = C_FamilyRepr_FamReprNat }, (B_dData_dList.C_List__x58__x58_ ({ f_CanonicalFamily_cfName = v_finTypeName; f_CanonicalFamily_cfCtors = (B_dData_dList.C_List__x58__x58_ (v_finZeroCtor, (B_dData_dList.C_List__x58__x58_ (v_finSuccCtor, B_dData_dList.C_List_Nil)))); f_CanonicalFamily_cfRepr = C_FamilyRepr_FamReprNat }, (B_dData_dList.C_List__x58__x58_ ({ f_CanonicalFamily_cfName = v_listFamilyName; f_CanonicalFamily_cfCtors = (B_dData_dList.C_List__x58__x58_ (v_listNilCtor, (B_dData_dList.C_List__x58__x58_ (v_listConsCtor, B_dData_dList.C_List_Nil)))); f_CanonicalFamily_cfRepr = C_FamilyRepr_FamReprBoxed }, B_dData_dList.C_List_Nil))))))))

# 899 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_cmpSpecializedTyNames = (B_dData_dList.C_List__x58__x58_ (v_intTypeName, (B_dData_dList.C_List__x58__x58_ (v_strTypeName, (B_dData_dList.C_List__x58__x58_ (v_floatTypeName, (B_dData_dList.C_List__x58__x58_ (v_boolTypeName, B_dData_dList.C_List_Nil))))))))

# 903 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_ffiScalarNames = (B_dData_dList.C_List__x58__x58_ (v_intTypeName, (B_dData_dList.C_List__x58__x58_ (v_strTypeName, (B_dData_dList.C_List__x58__x58_ (v_boolTypeName, B_dData_dList.C_List_Nil))))))

# 907 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_isFfiScalarName = (fun (name : string) -> ((B_dData_dList.v_memName name) v_ffiScalarNames))

# 912 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_interpTypeName = "Base.Trait.Interp.Interp"

# 916 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_interpMethodName = "Base.Trait.Interp.interp"

# 921 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_fromStringTypeName = "Base.Trait.FromString.FromString"

# 925 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_fromStringMethodName = "Base.Trait.FromString.fromString"

# 929 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_fromIntTypeName = "Base.Trait.FromInt.FromInt"

# 933 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_fromIntMethodName = "Base.Trait.FromInt.fromInt"

# 937 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_fromFloatTypeName = "Base.Data.Float.FromFloat"

# 941 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_fromFloatMethodName = "Base.Data.Float.fromFloat"

# 974 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_baseIntrinsics = (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtAdd)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IFun (C_IType_IInt, C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpAdd; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtSub)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IFun (C_IType_IInt, C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpSub; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtMul)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IFun (C_IType_IInt, C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpMul; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtDiv)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IFun (C_IType_IInt, C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpDiv; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtBitAnd)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IFun (C_IType_IInt, C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpBitAnd; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtBitOr)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IFun (C_IType_IInt, C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpBitOr; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtBitXor)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IFun (C_IType_IInt, C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpBitXor; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtBitNot)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, C_IType_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpBitNot; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtBitShl)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IFun (C_IType_IInt, C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpBitShl; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtBitShr)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IFun (C_IType_IInt, C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpBitShr; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtConcat)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IFun (C_IType_IStr, C_IType_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpConcat; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtAndThen)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IBool, (C_IType_IFun (C_IType_IBool, C_IType_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpAnd; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtOrElse)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IBool, (C_IType_IFun (C_IType_IBool, C_IType_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpOr; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtStrFromInt)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, C_IType_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrFromInt; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtStrUnpack)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IList (C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrUnpack; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtStrPack)); f_Intrinsic_intrinsicSignature = (C_IType_IFun ((C_IType_IList (C_IType_IInt)), C_IType_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrPack; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtStrLength)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, C_IType_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrLength; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtStrConcatMany)); f_Intrinsic_intrinsicSignature = (C_IType_IFun ((C_IType_IList (C_IType_IStr)), C_IType_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrConcatMany; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtStrSubstTemplate)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IFun ((C_IType_IList (C_IType_IStr)), C_IType_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrSubstTemplate; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtStrHash)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, C_IType_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrHash; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtEffectId)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, C_IType_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrDispatchId; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtStrAt)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IFun (C_IType_IInt, C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrAt; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtStrSubstring)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IFun (C_IType_IInt, (C_IType_IFun (C_IType_IStr, C_IType_IStr)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrSubstring; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtStrShow)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, C_IType_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrShow; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtErase)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun ((C_IType_IVar ("a")), (C_IType_IVar ("a")))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpIdentity; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtNatAdd)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_INat, (C_IType_IFun (C_IType_INat, C_IType_INat)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNatAdd; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtNatSub)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_INat, (C_IType_IFun (C_IType_INat, C_IType_INat)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNatSub; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtNatMul)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_INat, (C_IType_IFun (C_IType_INat, C_IType_INat)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNatMul; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtNatDiv)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_INat, (C_IType_IFun (C_IType_INat, C_IType_INat)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNatDiv; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtNatToInt)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_INat, C_IType_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNatToInt; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtNatFromInt)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, C_IType_INat)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNatFromInt; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtArrayLength)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun ((C_IType_IArray ((C_IType_IVar ("a")))), C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtArrayEmpty)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IArray ((C_IType_IVar ("a")))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtArrayGet)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun ((C_IType_IArray ((C_IType_IVar ("a")))), (C_IType_IFun (C_IType_IInt, (C_IType_IVar ("a")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtArraySet)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun ((C_IType_IArray ((C_IType_IVar ("a")))), (C_IType_IFun (C_IType_IInt, (C_IType_IFun ((C_IType_IVar ("a")), (C_IType_IArray ((C_IType_IVar ("a")))))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtArrayMake)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun (C_IType_IInt, (C_IType_IFun ((C_IType_IVar ("a")), (C_IType_IArray ((C_IType_IVar ("a")))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtArrayFromList)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun ((C_IType_IList ((C_IType_IVar ("a")))), (C_IType_IArray ((C_IType_IVar ("a")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtArrayToList)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun ((C_IType_IArray ((C_IType_IVar ("a")))), (C_IType_IList ((C_IType_IVar ("a")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IPi ("b", (C_IType_IFun (C_IType_IStr, (C_IType_IFun (C_IType_IStr, (C_IType_IFun (C_IType_IInt, (C_IType_IFun (C_IType_IInt, (C_IType_IFun ((C_IType_IVar ("a")), (C_IType_IVar ("b")))))))))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtEffectHandleId)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("u", (C_IType_IPi ("a", (C_IType_IPi ("b", (C_IType_IPi ("ret", (C_IType_IPi ("h", (C_IType_IFun (C_IType_IStr, (C_IType_IFun (C_IType_IStr, (C_IType_IFun (C_IType_IInt, (C_IType_IFun (C_IType_IInt, (C_IType_IFun ((C_IType_IVar ("ret")), (C_IType_IFun ((C_IType_IVar ("h")), (C_IType_IFun ((C_IType_IFun ((C_IType_IVar ("u")), (C_IType_IVar ("a")))), (C_IType_IFun ((C_IType_IVar ("u")), (C_IType_IVar ("b")))))))))))))))))))))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IPi ("b", (C_IType_IFun ((C_IType_IFun (C_IType_IInt, (C_IType_IVar ("a")))), (C_IType_IVar ("b")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtCleanupPush)); f_Intrinsic_intrinsicSignature = (C_IType_IFun ((C_IType_IFun (C_IType_IInt, C_IType_IInt)), C_IType_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtCleanupPop)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, C_IType_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtSchedNewScope)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, C_IType_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtSchedFork)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun (C_IType_IInt, (C_IType_IFun ((C_IType_IFun (C_IType_IInt, (C_IType_IVar ("a")))), C_IType_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtSchedYield)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, C_IType_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtSchedIsCancelled)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, C_IType_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtSchedAwait)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, C_IType_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtSchedTaskResult)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun (C_IType_IInt, (C_IType_IVar ("a")))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtSchedTaskError)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, C_IType_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtSchedCancelTask)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, C_IType_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtSchedCancelScope)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, C_IType_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtSchedScopeWait)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, C_IType_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtSchedScopeWaitTimeout)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IFun (C_IType_IInt, C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtSchedScopeError)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, C_IType_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtSchedScopeCount)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, C_IType_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtFail)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun (C_IType_IStr, (C_IType_IVar ("a")))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtAssert)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun (C_IType_IBool, (C_IType_IFun (C_IType_IStr, (C_IType_IFun ((C_IType_IVar ("a")), (C_IType_IVar ("a")))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtTodo)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun (C_IType_IStr, (C_IType_IVar ("a")))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtEqInt)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IFun (C_IType_IInt, C_IType_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpEqInt; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtNeqInt)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IFun (C_IType_IInt, C_IType_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNeqInt; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtEqStr)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IFun (C_IType_IStr, C_IType_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpEqStr; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtNeqStr)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IFun (C_IType_IStr, C_IType_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNeqStr; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtLtInt)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IFun (C_IType_IInt, C_IType_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpLtInt; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtLeInt)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IFun (C_IType_IInt, C_IType_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpLeInt; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtGtInt)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IFun (C_IType_IInt, C_IType_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpGtInt; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtGeInt)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IFun (C_IType_IInt, C_IType_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpGeInt; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtLtStr)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IFun (C_IType_IStr, C_IType_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpLtValue; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtLeStr)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IFun (C_IType_IStr, C_IType_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpLeValue; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtGtStr)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IFun (C_IType_IStr, C_IType_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpGtValue; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtGeStr)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IFun (C_IType_IStr, C_IType_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpGeValue; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtLtBool)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IBool, (C_IType_IFun (C_IType_IBool, C_IType_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpLtValue; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtLeBool)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IBool, (C_IType_IFun (C_IType_IBool, C_IType_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpLeValue; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtGtBool)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IBool, (C_IType_IFun (C_IType_IBool, C_IType_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpGtValue; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtGeBool)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IBool, (C_IType_IFun (C_IType_IBool, C_IType_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpGeValue; f_Intrinsic_intrinsicVisible = false }, B_dData_dList.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 1104 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_floatIntrinsics = (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtStrFromFloat)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IFloat, C_IType_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpStrFromFloat; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtFloatFromInt)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, C_IType_IFloat)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpFloatFromInt; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtIntFromFloat)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IFloat, C_IType_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpIntFromFloat; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtFloatAbs)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IFloat, C_IType_IFloat)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpFloatAbs; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtFloatSqrt)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IFloat, C_IType_IFloat)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpFloatSqrt; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtAddFloat)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IFloat, (C_IType_IFun (C_IType_IFloat, C_IType_IFloat)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpAddF; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtSubFloat)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IFloat, (C_IType_IFun (C_IType_IFloat, C_IType_IFloat)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpSubF; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtMulFloat)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IFloat, (C_IType_IFun (C_IType_IFloat, C_IType_IFloat)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpMulF; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtDivFloat)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IFloat, (C_IType_IFun (C_IType_IFloat, C_IType_IFloat)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpDivF; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtEqFloat)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IFloat, (C_IType_IFun (C_IType_IFloat, C_IType_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpEqF; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtNeqFloat)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IFloat, (C_IType_IFun (C_IType_IFloat, C_IType_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNeqF; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtLtFloat)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IFloat, (C_IType_IFun (C_IType_IFloat, C_IType_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpLtF; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtLeFloat)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IFloat, (C_IType_IFun (C_IType_IFloat, C_IType_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpLeF; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtGtFloat)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IFloat, (C_IType_IFun (C_IType_IFloat, C_IType_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpGtF; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtGeFloat)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IFloat, (C_IType_IFun (C_IType_IFloat, C_IType_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpGeF; f_Intrinsic_intrinsicVisible = false }, B_dData_dList.C_List_Nil))))))))))))))))))))))))))))))

# 1138 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effIntrinsics = (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimToObj)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun ((C_IType_IVar ("a")), (C_IType_IGlobal ("Base.Effect.Core.Obj")))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimFromObj)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun ((C_IType_IGlobal ("Base.Effect.Core.Obj")), (C_IType_IVar ("a")))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = C_IntrinsicTarget_TargetEffBind; f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IPi ("b", (C_IType_IFun1 ((C_IType_IEff ((C_IType_IVar ("a")))), (C_IType_IFun1 ((C_IType_IFun1 ((C_IType_IVar ("a")), (C_IType_IEff ((C_IType_IVar ("b")))))), (C_IType_IEff ((C_IType_IVar ("b")))))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtEffTimeUs)); f_Intrinsic_intrinsicSignature = (C_IType_IEffHost (C_IType_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffSleep)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IEffHost (C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimMrefNew)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun ((C_IType_IVar ("a")), (C_IType_ICell ((C_IType_IVar ("a")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimMrefRead)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun ((C_IType_ICell ((C_IType_IVar ("a")))), (C_IType_IEff ((C_IType_IVar ("a")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimMrefWrite)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun ((C_IType_ICell ((C_IType_IVar ("a")))), (C_IType_IFun ((C_IType_IVar ("a")), (C_IType_IEff (C_IType_IInt)))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrNew)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun (C_IType_IInt, (C_IType_IFun ((C_IType_IVar ("a")), (C_IType_IMArray ((C_IType_IVar ("a")))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrGet)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun ((C_IType_IMArray ((C_IType_IVar ("a")))), (C_IType_IFun (C_IType_IInt, (C_IType_IEff ((C_IType_IVar ("a")))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrSet)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun ((C_IType_IMArray ((C_IType_IVar ("a")))), (C_IType_IFun (C_IType_IInt, (C_IType_IFun ((C_IType_IVar ("a")), (C_IType_IEff (C_IType_IInt)))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrLen)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun ((C_IType_IMArray ((C_IType_IVar ("a")))), C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimMarrFromList)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun ((C_IType_IList ((C_IType_IVar ("a")))), (C_IType_IMArray ((C_IType_IVar ("a")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynNew)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun (C_IType_IInt, (C_IType_IMDynArray ((C_IType_IVar ("a")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynGet)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun ((C_IType_IMDynArray ((C_IType_IVar ("a")))), (C_IType_IFun (C_IType_IInt, (C_IType_IEff ((C_IType_IVar ("a")))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynSet)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun ((C_IType_IMDynArray ((C_IType_IVar ("a")))), (C_IType_IFun (C_IType_IInt, (C_IType_IFun ((C_IType_IVar ("a")), (C_IType_IEff (C_IType_IInt)))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynPush)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun ((C_IType_IMDynArray ((C_IType_IVar ("a")))), (C_IType_IFun ((C_IType_IVar ("a")), (C_IType_IEff (C_IType_IInt)))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynLen)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun ((C_IType_IMDynArray ((C_IType_IVar ("a")))), C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimDynClear)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun ((C_IType_IMDynArray ((C_IType_IVar ("a")))), (C_IType_IEff (C_IType_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimMbufNew)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, C_IType_IMBuffer)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimMbufAppend)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IMBuffer, (C_IType_IFun (C_IType_IStr, (C_IType_IEff (C_IType_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimMbufAppendChar)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IMBuffer, (C_IType_IFun (C_IType_IInt, (C_IType_IEff (C_IType_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimMbufLen)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IMBuffer, C_IType_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimMbufClear)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IMBuffer, (C_IType_IEff (C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimMbufToString)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IMBuffer, C_IType_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffPrint)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IEffHost (C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostPrint)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IEffHost (C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffEprint)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IEffHost (C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffReadLine)); f_Intrinsic_intrinsicSignature = (C_IType_IEffHost (C_IType_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffReadBytes)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IEffHost (C_IType_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffGetArgs)); f_Intrinsic_intrinsicSignature = (C_IType_IEffHost ((C_IType_IList (C_IType_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostTryReadFileRange)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IFun (C_IType_IInt, (C_IType_IFun (C_IType_IInt, (C_IType_IEffHost (C_IType_IStr)))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostFileExists)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IEffHost (C_IType_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostFileMtime)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IEffHost (C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostFileSize)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IEffHost (C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffHostStatus)); f_Intrinsic_intrinsicSignature = (C_IType_IEffHost (C_IType_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostTryReadFile)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IEffHost (C_IType_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostTryWriteFile)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IFun (C_IType_IStr, (C_IType_IEffHost (C_IType_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostTryWriteFileAtomic)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IFun (C_IType_IStr, (C_IType_IEffHost (C_IType_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostTryReadDir)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IEffHost ((C_IType_IList (C_IType_IStr)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostTryIsDirectory)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IEffHost (C_IType_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostTryMakeDir)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IEffHost (C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostTryRemoveFile)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IEffHost (C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostTryRemoveTree)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IEffHost (C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostTryRename)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IFun (C_IType_IStr, (C_IType_IEffHost (C_IType_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostTrySymlink)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IFun (C_IType_IStr, (C_IType_IEffHost (C_IType_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostTryMakeDirExclusive)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IEffHost (C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostIsTty)); f_Intrinsic_intrinsicSignature = (C_IType_IEffHost (C_IType_IBool)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostTryRunIn)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IFun ((C_IType_IList (C_IType_IStr)), (C_IType_IEffHost (C_IType_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffExit)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IEffHost (C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffRunIn)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IFun ((C_IType_IList (C_IType_IStr)), (C_IType_IEffHost (C_IType_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtEffTimeUsHost)); f_Intrinsic_intrinsicSignature = (C_IType_IEffHost (C_IType_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = true }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostSleep)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IEffHost (C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostGetenv)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IEffHost (C_IType_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostGetcwd)); f_Intrinsic_intrinsicSignature = (C_IType_IEffHost (C_IType_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostExecPath)); f_Intrinsic_intrinsicSignature = (C_IType_IEffHost (C_IType_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostRealPath)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IEffHost (C_IType_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffGetArgsProcessHost)); f_Intrinsic_intrinsicSignature = (C_IType_IEffHost ((C_IType_IList (C_IType_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffExitProcessHost)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IEffHost (C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostExitOp)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IEffHost (C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostReadLine)); f_Intrinsic_intrinsicSignature = (C_IType_IEffHost (C_IType_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostReadBytes)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IEffHost (C_IType_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostGetArgs)); f_Intrinsic_intrinsicSignature = (C_IType_IEffHost ((C_IType_IList (C_IType_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostTryNetListen)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IEffHost (C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostTryNetPort)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IEffHost (C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostTryNetAccept)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IEffHost (C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostTryNetRecv)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IFun (C_IType_IInt, (C_IType_IEffHost (C_IType_IStr)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostTryNetSend)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IFun (C_IType_IStr, (C_IType_IEffHost (C_IType_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostTryNetClose)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IEffHost (C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostTryNetConnect)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IEffHost (C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostTryNetAcceptWithin)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IFun (C_IType_IInt, (C_IType_IEffHost (C_IType_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostTryNetRecvWithin)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IFun (C_IType_IInt, (C_IType_IFun (C_IType_IInt, (C_IType_IEffHost (C_IType_IStr)))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtHostTryNetSendWithin)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IFun (C_IType_IStr, (C_IType_IFun (C_IType_IInt, (C_IType_IEffHost (C_IType_IInt)))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffSpawn)); f_Intrinsic_intrinsicSignature = (C_IType_IFun ((C_IType_IList (C_IType_IStr)), (C_IType_IEffHost (C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffWait)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IEffHost (C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffGetenv)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IEffHost (C_IType_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffGetcwd)); f_Intrinsic_intrinsicSignature = (C_IType_IEffHost (C_IType_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffExecPath)); f_Intrinsic_intrinsicSignature = (C_IType_IEffHost (C_IType_IStr)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffRealPath)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IEffHost (C_IType_IStr)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, B_dData_dList.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 1307 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_threadIntrinsics = (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadSpawn)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun ((C_IType_IFun (C_IType_IInt, (C_IType_IVar ("a")))), (C_IType_IEff ((C_IType_IThread ((C_IType_IVar ("a")))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadJoin)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun ((C_IType_IThread ((C_IType_IVar ("a")))), (C_IType_IEff ((C_IType_IVar ("a")))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadYield)); f_Intrinsic_intrinsicSignature = (C_IType_IEff (C_IType_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadId)); f_Intrinsic_intrinsicSignature = (C_IType_IEff (C_IType_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffThreadParallelism)); f_Intrinsic_intrinsicSignature = (C_IType_IEff (C_IType_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexNew)); f_Intrinsic_intrinsicSignature = (C_IType_IEff (C_IType_IMutex)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexLock)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IMutex, (C_IType_IEff (C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexTryLock)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IMutex, (C_IType_IEff (C_IType_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffMutexUnlock)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IMutex, (C_IType_IEff (C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarNew)); f_Intrinsic_intrinsicSignature = (C_IType_IEff (C_IType_ICondvar)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarWait)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_ICondvar, (C_IType_IFun (C_IType_IMutex, (C_IType_IEff (C_IType_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarSignal)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_ICondvar, (C_IType_IEff (C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffCondvarBroadcast)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_ICondvar, (C_IType_IEff (C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicNew)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IEff (C_IType_IAtomic)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicLoad)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IAtomic, (C_IType_IEff (C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicStore)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IAtomic, (C_IType_IFun (C_IType_IInt, (C_IType_IEff (C_IType_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicFetchAdd)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IAtomic, (C_IType_IFun (C_IType_IInt, (C_IType_IEff (C_IType_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicExchange)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IAtomic, (C_IType_IFun (C_IType_IInt, (C_IType_IEff (C_IType_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtPrimEffAtomicCompareExchange)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IAtomic, (C_IType_IFun (C_IType_IInt, (C_IType_IFun (C_IType_IInt, (C_IType_IEff (C_IType_IInt)))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, B_dData_dList.C_List_Nil))))))))))))))))))))))))))))))))))))))

# 1370 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_logIntrinsicNames = (B_dData_dList.C_List__x58__x58_ (v_logOnIntrinsicName, (B_dData_dList.C_List__x58__x58_ (v_logEmitIntrinsicName, B_dData_dList.C_List_Nil))))

# 1376 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_obsIntrinsicNames = (B_dData_dList.C_List__x58__x58_ (v_obsLevelIntrinsicName, (B_dData_dList.C_List__x58__x58_ (v_obsSpanIntrinsicName, (B_dData_dList.C_List__x58__x58_ (v_obsSpanLabIntrinsicName, (B_dData_dList.C_List__x58__x58_ (v_obsCounterIntrinsicName, (B_dData_dList.C_List__x58__x58_ (v_obsMarkIntrinsicName, (B_dData_dList.C_List__x58__x58_ (v_obsSpanBeginIntrinsicName, (B_dData_dList.C_List__x58__x58_ (v_obsSpanEndIntrinsicName, (B_dData_dList.C_List__x58__x58_ (v_obsSampleStartIntrinsicName, (B_dData_dList.C_List__x58__x58_ (v_obsSampleStopIntrinsicName, B_dData_dList.C_List_Nil))))))))))))))))))

# 1401 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_floatIntrinsicNames = (B_dData_dList.C_List__x58__x58_ ("strFromFloat", (B_dData_dList.C_List__x58__x58_ ("floatFromInt", (B_dData_dList.C_List__x58__x58_ ("intFromFloat", (B_dData_dList.C_List__x58__x58_ ("floatAbs", (B_dData_dList.C_List__x58__x58_ ("floatSqrt", (B_dData_dList.C_List__x58__x58_ ("bi_add_float", (B_dData_dList.C_List__x58__x58_ ("bi_sub_float", (B_dData_dList.C_List__x58__x58_ ("bi_mul_float", (B_dData_dList.C_List__x58__x58_ ("bi_div_float", (B_dData_dList.C_List__x58__x58_ ("bi_eq_float", (B_dData_dList.C_List__x58__x58_ ("bi_neq_float", (B_dData_dList.C_List__x58__x58_ ("bi_lt_float", (B_dData_dList.C_List__x58__x58_ ("bi_le_float", (B_dData_dList.C_List__x58__x58_ ("bi_gt_float", (B_dData_dList.C_List__x58__x58_ ("bi_ge_float", B_dData_dList.C_List_Nil))))))))))))))))))))))))))))))

# 1423 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_schedIntrinsicNames = (B_dData_dList.C_List__x58__x58_ ("prim_schedNewScope", (B_dData_dList.C_List__x58__x58_ ("prim_schedFork", (B_dData_dList.C_List__x58__x58_ ("prim_schedYield", (B_dData_dList.C_List__x58__x58_ ("prim_schedIsCancelled", (B_dData_dList.C_List__x58__x58_ ("prim_schedAwait", (B_dData_dList.C_List__x58__x58_ ("prim_schedTaskResult", (B_dData_dList.C_List__x58__x58_ ("prim_schedTaskError", (B_dData_dList.C_List__x58__x58_ ("prim_schedCancelTask", (B_dData_dList.C_List__x58__x58_ ("prim_schedCancelScope", (B_dData_dList.C_List__x58__x58_ ("prim_schedScopeWait", (B_dData_dList.C_List__x58__x58_ ("prim_schedScopeWaitTimeout", (B_dData_dList.C_List__x58__x58_ ("prim_schedScopeError", (B_dData_dList.C_List__x58__x58_ ("prim_schedScopeCount", B_dData_dList.C_List_Nil))))))))))))))))))))))))))

# 1444 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_effIntrinsicNames = (B_dData_dList.C_List__x58__x58_ ("prim_effectPerformId", (B_dData_dList.C_List__x58__x58_ ("effectId", (B_dData_dList.C_List__x58__x58_ ("prim_effectHandleId", (B_dData_dList.C_List__x58__x58_ ("prim_effectSelf", (B_dData_dList.C_List__x58__x58_ ("prim_cleanupPush", (B_dData_dList.C_List__x58__x58_ ("prim_cleanupPop", B_dData_dList.C_List_Nil))))))))))))

# 1490 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_dispatchIdIntrinsicName = "effectId"

# 1499 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_dispatchIdChars = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__37, dtb__38) -> ((v_dispatchIdChars dtb__38) (((mc1 lxor dtb__37) * 16777619) land 4294967295))
  | B_dData_dList.C_List_Nil -> (mc1 land 1073741823)
  | _ -> failwith "DT: impossible branch"
))

# 1496 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_dispatchIdOf = (fun (s : string) -> ((v_dispatchIdChars (B_dData_dList.dtp_unpack s)) 2166136261))

# 86 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_typeIntrinsicCtorName = (fun (p : t_TypeIntrinsic) -> (match p with
  | { f_TypeIntrinsic_typeIntrinsicCtorName = dtb__39; f_TypeIntrinsic_typeIntrinsicCtorArity = dtb__40 } -> dtb__39
  | _ -> failwith "DT: impossible branch"
))

# 156 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_typeIntrinsicCtorNames = ((B_dData_dList.v_map v_typeIntrinsicCtorName) v_typeIntrinsicArities)

# 609 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_preludeTypeNames = ((B_dData_dList.v_append v_typeIntrinsicNames) v_typeIntrinsicCtorNames)

# 808 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_isIntrinsicTypeName = (fun (name : string) -> ((B_dData_dList.v_memName name) v_preludeTypeNames))

# 88 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_typeIntrinsicCtorArity = (fun (p : t_TypeIntrinsic) -> (match p with
  | { f_TypeIntrinsic_typeIntrinsicCtorName = dtb__41; f_TypeIntrinsic_typeIntrinsicCtorArity = dtb__42 } -> dtb__42
  | _ -> failwith "DT: impossible branch"
))

# 147 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_typeIntrinsicArityOfRest = (fun (mc0 : string) (mc1 : t_TypeIntrinsic B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__43, dtb__44) -> (if ((v_typeIntrinsicCtorName dtb__43) = mc0) then (v_typeIntrinsicCtorArity dtb__43) else ((v_typeIntrinsicArityOfRest mc0) dtb__44))
  | B_dData_dList.C_List_Nil -> (0 - 1)
  | _ -> failwith "DT: impossible branch"
))

# 143 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_typeIntrinsicArityOf = (fun (name : string) -> ((v_typeIntrinsicArityOfRest name) v_typeIntrinsicArities))

# 161 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_isTypeConstructorName = (fun (name : string) -> (if (if (if (name = v_intTypeName) then true else (name = v_strTypeName)) then true else (name = v_floatTypeName)) then true else ((v_typeIntrinsicArityOf name) >= 0)))

# 177 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_beTag = (fun (p : t_BuiltinEffect) -> (match p with
  | { f_BuiltinEffect_beTag = dtb__45; f_BuiltinEffect_beImpl = dtb__46; f_BuiltinEffect_beHost = dtb__47; f_BuiltinEffect_beErrorImpl = dtb__48; f_BuiltinEffect_beErrorHost = dtb__49 } -> dtb__45
  | _ -> failwith "DT: impossible branch"
))

# 179 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_beImpl = (fun (p : t_BuiltinEffect) -> (match p with
  | { f_BuiltinEffect_beTag = dtb__50; f_BuiltinEffect_beImpl = dtb__51; f_BuiltinEffect_beHost = dtb__52; f_BuiltinEffect_beErrorImpl = dtb__53; f_BuiltinEffect_beErrorHost = dtb__54 } -> dtb__51
  | _ -> failwith "DT: impossible branch"
))

# 181 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_beHost = (fun (p : t_BuiltinEffect) -> (match p with
  | { f_BuiltinEffect_beTag = dtb__55; f_BuiltinEffect_beImpl = dtb__56; f_BuiltinEffect_beHost = dtb__57; f_BuiltinEffect_beErrorImpl = dtb__58; f_BuiltinEffect_beErrorHost = dtb__59 } -> dtb__57
  | _ -> failwith "DT: impossible branch"
))

# 183 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_beErrorImpl = (fun (p : t_BuiltinEffect) -> (match p with
  | { f_BuiltinEffect_beTag = dtb__60; f_BuiltinEffect_beImpl = dtb__61; f_BuiltinEffect_beHost = dtb__62; f_BuiltinEffect_beErrorImpl = dtb__63; f_BuiltinEffect_beErrorHost = dtb__64 } -> dtb__63
  | _ -> failwith "DT: impossible branch"
))

# 185 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_beErrorHost = (fun (p : t_BuiltinEffect) -> (match p with
  | { f_BuiltinEffect_beTag = dtb__65; f_BuiltinEffect_beImpl = dtb__66; f_BuiltinEffect_beHost = dtb__67; f_BuiltinEffect_beErrorImpl = dtb__68; f_BuiltinEffect_beErrorHost = dtb__69 } -> dtb__69
  | _ -> failwith "DT: impossible branch"
))

# 354 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hsTag = (fun (p : t_HostSupport) -> (match p with
  | { f_HostSupport_hsTag = dtb__70; f_HostSupport_hsOcaml = dtb__71; f_HostSupport_hsNative = dtb__72; f_HostSupport_hsWasm = dtb__73 } -> dtb__70
  | _ -> failwith "DT: impossible branch"
))

# 355 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hsOcaml = (fun (p : t_HostSupport) -> (match p with
  | { f_HostSupport_hsTag = dtb__74; f_HostSupport_hsOcaml = dtb__75; f_HostSupport_hsNative = dtb__76; f_HostSupport_hsWasm = dtb__77 } -> dtb__75
  | _ -> failwith "DT: impossible branch"
))

# 356 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hsNative = (fun (p : t_HostSupport) -> (match p with
  | { f_HostSupport_hsTag = dtb__78; f_HostSupport_hsOcaml = dtb__79; f_HostSupport_hsNative = dtb__80; f_HostSupport_hsWasm = dtb__81 } -> dtb__80
  | _ -> failwith "DT: impossible branch"
))

# 357 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hsWasm = (fun (p : t_HostSupport) -> (match p with
  | { f_HostSupport_hsTag = dtb__82; f_HostSupport_hsOcaml = dtb__83; f_HostSupport_hsNative = dtb__84; f_HostSupport_hsWasm = dtb__85 } -> dtb__85
  | _ -> failwith "DT: impossible branch"
))

# 709 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_intrinsicTarget = (fun (p : t_Intrinsic) -> (match p with
  | { f_Intrinsic_intrinsicTarget = dtb__86; f_Intrinsic_intrinsicSignature = dtb__87; f_Intrinsic_intrinsicOp = dtb__88; f_Intrinsic_intrinsicVisible = dtb__89 } -> dtb__86
  | _ -> failwith "DT: impossible branch"
))

# 719 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_intrinsicName = (fun (i : t_Intrinsic) -> (v_intrinsicTargetText (v_intrinsicTarget i)))

# 1356 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_threadIntrinsicNames = ((B_dData_dList.v_map v_intrinsicName) v_threadIntrinsics)

# 1459 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_hostIntrinsicNames = ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ ("effTimeUs", (B_dData_dList.C_List__x58__x58_ ("effTimeUs_host", (B_dData_dList.C_List__x58__x58_ ("@vuna@prim_eff_sleep", (B_dData_dList.C_List__x58__x58_ ("@vuna@prim_eff_spawn", (B_dData_dList.C_List__x58__x58_ ("@vuna@prim_eff_wait", (B_dData_dList.C_List__x58__x58_ ("@vuna@prim_eff_runIn", (B_dData_dList.C_List__x58__x58_ ("@vuna@prim_eff_execPath", (B_dData_dList.C_List__x58__x58_ ("@vuna@prim_eff_realPath", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@sleep", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@fileMtime", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@fileSize", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@execPath", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@realPath", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryRunIn", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryReadFileRange", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryReadFile", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryWriteFile", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryWriteFileAtomic", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryReadDir", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryIsDirectory", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryMakeDir", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryRemoveFile", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryRemoveTree", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryRename", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@trySymlink", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryMakeDirExclusive", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@isTty", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryNetListen", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryNetPort", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryNetAccept", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryNetRecv", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryNetSend", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryNetClose", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryNetConnect", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryNetAcceptWithin", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryNetRecvWithin", (B_dData_dList.C_List__x58__x58_ ("@vuna@host@tryNetSendWithin", B_dData_dList.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))) v_threadIntrinsicNames)

# 711 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_intrinsicSignature = (fun (p : t_Intrinsic) -> (match p with
  | { f_Intrinsic_intrinsicTarget = dtb__90; f_Intrinsic_intrinsicSignature = dtb__91; f_Intrinsic_intrinsicOp = dtb__92; f_Intrinsic_intrinsicVisible = dtb__93 } -> dtb__91
  | _ -> failwith "DT: impossible branch"
))

# 731 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_intrinsicArity = (fun (i : t_Intrinsic) -> (v_arityOfType (v_intrinsicSignature i)))

# 737 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_intrinsicReturnsEff = (fun (i : t_Intrinsic) -> (v_typeReturnsEff (v_intrinsicSignature i)))

# 713 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_intrinsicOp = (fun (p : t_Intrinsic) -> (match p with
  | { f_Intrinsic_intrinsicTarget = dtb__94; f_Intrinsic_intrinsicSignature = dtb__95; f_Intrinsic_intrinsicOp = dtb__96; f_Intrinsic_intrinsicVisible = dtb__97 } -> dtb__96
  | _ -> failwith "DT: impossible branch"
))

# 715 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_intrinsicVisible = (fun (p : t_Intrinsic) -> (match p with
  | { f_Intrinsic_intrinsicTarget = dtb__98; f_Intrinsic_intrinsicSignature = dtb__99; f_Intrinsic_intrinsicOp = dtb__100; f_Intrinsic_intrinsicVisible = dtb__101 } -> dtb__101
  | _ -> failwith "DT: impossible branch"
))

# 1363 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_internalIntrinsics = ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtLogOn)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IFun (C_IType_IStr, C_IType_IBool)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtLogEmit)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, (C_IType_IFun (C_IType_IStr, (C_IType_IFun (C_IType_IStr, C_IType_IInt)))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtObsLevel)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, C_IType_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtObsSpan)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun (C_IType_IStr, (C_IType_IFun (C_IType_IStr, (C_IType_IFun ((C_IType_IFun (C_IType_IInt, (C_IType_IVar ("a")))), (C_IType_IVar ("a")))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtObsSpanLab)); f_Intrinsic_intrinsicSignature = (C_IType_IPi ("a", (C_IType_IFun (C_IType_IStr, (C_IType_IFun (C_IType_IStr, (C_IType_IFun (C_IType_IStr, (C_IType_IFun ((C_IType_IFun (C_IType_IInt, (C_IType_IVar ("a")))), (C_IType_IVar ("a")))))))))))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtObsCounter)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IFun (C_IType_IInt, C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtObsMark)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, C_IType_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtObsSpanBegin)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IFun (C_IType_IStr, C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtObsSpanEnd)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, C_IType_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtObsSampleStart)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IStr, (C_IType_IFun (C_IType_IInt, C_IType_IInt)))); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, (B_dData_dList.C_List__x58__x58_ ({ f_Intrinsic_intrinsicTarget = (C_IntrinsicTarget_TargetSym (Base_dRuntimeSym.C_IrRtContractSym_RtObsSampleStop)); f_Intrinsic_intrinsicSignature = (C_IType_IFun (C_IType_IInt, C_IType_IInt)); f_Intrinsic_intrinsicOp = C_IntrinsicOp_OpNone; f_Intrinsic_intrinsicVisible = false }, B_dData_dList.C_List_Nil))))))))))))))))))))))) ((B_dData_dList.v_append ((B_dData_dList.v_filter (fun (i : t_Intrinsic) -> (B_dData_dBool.v_not (v_intrinsicVisible i)))) v_effIntrinsics)) ((B_dData_dList.v_filter (fun (i : t_Intrinsic) -> (B_dData_dBool.v_not (v_intrinsicVisible i)))) v_threadIntrinsics)))

# 1391 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_internalIntrinsicNames = ((B_dData_dList.v_map v_intrinsicName) v_internalIntrinsics)

# 1395 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_allIntrinsics = ((B_dData_dList.v_append v_baseIntrinsics) ((B_dData_dList.v_append v_floatIntrinsics) ((B_dData_dList.v_append v_effIntrinsics) v_internalIntrinsics)))

# 1466 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_intrinsicTbl = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) ((B_dData_dList.v_map (fun (i : t_Intrinsic) -> { B_dData_dPair.f_Pair_first = (v_intrinsicName i); B_dData_dPair.f_Pair_second = i })) v_allIntrinsics)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil))

# 1471 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_findIntrinsic = (fun (name : string) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) name) v_intrinsicTbl))

# 1475 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_isIntrinsicName = (fun (name : string) -> (match (v_findIntrinsic name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__102) -> (v_intrinsicVisible dtb__102)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1482 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_userIntrinsics = ((B_dData_dList.v_filter v_intrinsicVisible) v_allIntrinsics)

# 1486 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_preludeValueNames = ((B_dData_dList.v_map v_intrinsicName) v_userIntrinsics)

# 852 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_cfName = (fun (p : t_CanonicalFamily) -> (match p with
  | { f_CanonicalFamily_cfName = dtb__103; f_CanonicalFamily_cfCtors = dtb__104; f_CanonicalFamily_cfRepr = dtb__105 } -> dtb__103
  | _ -> failwith "DT: impossible branch"
))

# 871 "Vuna/Compiler/Base/Intrinsics.vuna"
let rec v_findCanonicalFamilyGo = (fun (mc0 : string) (mc1 : t_CanonicalFamily B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__106, dtb__107) -> (if ((v_cfName dtb__106) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__106)) else ((v_findCanonicalFamilyGo mc0) dtb__107))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 868 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_findCanonicalFamily = (fun (name : string) -> ((v_findCanonicalFamilyGo name) v_canonicalFamilies))

# 853 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_cfCtors = (fun (p : t_CanonicalFamily) -> (match p with
  | { f_CanonicalFamily_cfName = dtb__108; f_CanonicalFamily_cfCtors = dtb__109; f_CanonicalFamily_cfRepr = dtb__110 } -> dtb__109
  | _ -> failwith "DT: impossible branch"
))

# 724 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_canonicalCtorsFor = (fun (name : string) -> (match (v_findCanonicalFamily name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__111) -> (B_dData_dMaybe.C_Maybe_Just ((v_cfCtors dtb__111)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 854 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_cfRepr = (fun (p : t_CanonicalFamily) -> (match p with
  | { f_CanonicalFamily_cfName = dtb__112; f_CanonicalFamily_cfCtors = dtb__113; f_CanonicalFamily_cfRepr = dtb__114 } -> dtb__114
  | _ -> failwith "DT: impossible branch"
))

# 877 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_canonicalReprOf = (fun (name : string) -> (match (v_findCanonicalFamily name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__115) -> (B_dData_dMaybe.C_Maybe_Just ((v_cfRepr dtb__115)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 884 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_isUnboxedCanonical = (fun (name : string) -> (let nd_uscrut1 = (v_canonicalReprOf name) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__116) -> (match dtb__116 with
  | C_FamilyRepr_FamReprBoxed -> false
  | _ -> true
)
  | _ -> failwith "DT: impossible branch"
)))

# 892 "Vuna/Compiler/Base/Intrinsics.vuna"
let v_isBoolCanonical = (fun (name : string) -> (let nd_uscrut1 = (v_canonicalReprOf name) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__117) -> (match dtb__117 with
  | C_FamilyRepr_FamReprBool -> true
  | _ -> false
)
  | _ -> false
)))
