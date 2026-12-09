open Vuna_runtime
type t_NativeErr = C_NativeErr_NativeUnsupported of (string) | C_NativeErr_NativeInternal of (string)
and t_Reg = C_Reg_Rax | C_Reg_Rcx | C_Reg_Rdx | C_Reg_Rsi | C_Reg_Rdi | C_Reg_Rbp | C_Reg_Rsp | C_Reg_R8 | C_Reg_R9 | C_Reg_R10 | C_Reg_R11 | C_Reg_Rbx | C_Reg_R12 | C_Reg_R13 | C_Reg_R14 | C_Reg_R15
and t_Operand = C_Operand_OpReg of (t_Reg) | C_Operand_OpImm of (int) | C_Operand_OpMem of (t_Reg) * (int) | C_Operand_OpMemX of (t_Reg) * (t_Reg) * (int) | C_Operand_OpMemS of (t_Reg) * (t_Reg) * (int) | C_Operand_OpRip of (string)
and t_Instr = C_Instr_IMov of (t_Operand) * (t_Operand) | C_Instr_IMov32 of (t_Reg) * (t_Operand) | C_Instr_IMov32Mem of (t_Operand) * (t_Reg) | C_Instr_ICmp32 of (t_Operand) * (int) | C_Instr_ILockCmpxchg32 of (t_Operand) * (t_Reg) | C_Instr_ILockCmpxchg64 of (t_Operand) * (t_Reg) | C_Instr_ILockXadd64 of (t_Operand) * (t_Reg) | C_Instr_IXchg32 of (t_Operand) * (t_Reg) | C_Instr_IXchg64 of (t_Operand) * (t_Reg) | C_Instr_ILockBts of (t_Operand) * (int) | C_Instr_ILockInc32 of (t_Operand) | C_Instr_ILockInc64 of (t_Operand) | C_Instr_ILockDec64 of (t_Operand) | C_Instr_IMovFsLoad of (t_Reg) * (int) | C_Instr_IMovFsStore of (int) * (t_Reg) | C_Instr_IMovByteOp of (t_Operand) * (int) | C_Instr_IMovByteRegOp of (t_Operand) * (t_Reg) | C_Instr_IMovzx of (t_Reg) * (t_Operand) | C_Instr_IMovzxAl | C_Instr_ILea of (t_Reg) * (string) | C_Instr_ILeaMem of (t_Reg) * (t_Reg) * (int) | C_Instr_ILeaScale of (t_Reg) * (t_Reg) * (int) * (int) | C_Instr_IBin of (string) * (t_Operand) | C_Instr_IBinReg of (string) * (t_Reg) * (t_Operand) | C_Instr_ICmp of (t_Operand) * (t_Operand) | C_Instr_ICmov of (string) * (t_Reg) * (t_Operand) | C_Instr_ITest of (t_Reg) * (t_Reg) | C_Instr_ISetcc of (string) * (t_Reg) | C_Instr_INeg of (t_Reg) | C_Instr_ICqo | C_Instr_IDiv of (t_Reg) | C_Instr_IDivUnsigned of (t_Reg) | C_Instr_IMulSigned of (t_Reg) | C_Instr_IRepMovsb | C_Instr_IRepeCmpsb | C_Instr_ILabel of (string) | C_Instr_IJmp of (string) | C_Instr_IJmpReg of (t_Reg) | C_Instr_IJcc of (string) * (string) | C_Instr_ICall of (string) | C_Instr_ICallReg of (t_Reg) | C_Instr_IXmmLoad of (int) * (t_Operand) | C_Instr_IXmmStore of (t_Operand) * (int) | C_Instr_IXmmFromInt of (int) * (t_Reg) | C_Instr_IXmmToInt of (t_Reg) * (int) | C_Instr_IXmmBin of (string) * (int) * (int) | C_Instr_IXmmUnop of (string) * (int) | C_Instr_IXmmCmp of (int) * (int) | C_Instr_IXmmCmpMask of (string) * (int) * (int) | C_Instr_IXmmCmpMaskMem of (string) * (int) * (t_Operand) | C_Instr_IXmmMaskBin of (string) * (int) * (int) | C_Instr_IXmmMov of (int) * (int) | C_Instr_IXmmBinMem of (string) * (int) * (t_Operand) | C_Instr_ITrunc32 of (t_Reg) | C_Instr_IXmmToReg of (t_Reg) * (int) | C_Instr_IXmmFromReg of (int) * (t_Reg) | C_Instr_IRet | C_Instr_ISyscall | C_Instr_IPush of (t_Reg) | C_Instr_IPop of (t_Reg) | C_Instr_INop | C_Instr_IQuadLabel of (string) | C_Instr_IJmpMem of (t_Operand) | C_Instr_IAlign of (int)
and t_NativeFunc = { f_NativeFunc_nfLabel : string; f_NativeFunc_nfFrame : int; f_NativeFunc_nfBody : t_Instr Core.t_List; f_NativeFunc_nfModule : string Core.t_List }
and t_NativeRodata = { f_NativeRodata_nrLabel : string; f_NativeRodata_nrText : string }
and t_NativeStrLit = { f_NativeStrLit_nsLabel : string; f_NativeStrLit_nsText : string }
and t_NativeFloatLit = { f_NativeFloatLit_nflLabel : string; f_NativeFloatLit_nflText : string }
and t_NativeBss = { f_NativeBss_nbLabel : string; f_NativeBss_nbSize : int; f_NativeBss_nbAlign : int }
and t_NativeClosure = { f_NativeClosure_ncLabel : string; f_NativeClosure_ncCode : string; f_NativeClosure_ncArity : int }
and t_NativeProgram = { f_NativeProgram_npRodata : t_NativeRodata Core.t_List; f_NativeProgram_npBss : t_NativeBss Core.t_List; f_NativeProgram_npClosures : t_NativeClosure Core.t_List; f_NativeProgram_npFuncs : t_NativeFunc Core.t_List; f_NativeProgram_npModuleLits : (string Core.t_List, t_NativeStrLit Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List; f_NativeProgram_npModuleFloats : (string Core.t_List, t_NativeFloatLit Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List }
and t_NativeOutcome = C_NativeOutcome_NativeOk of (t_NativeProgram) | C_NativeOutcome_NativeRejected of (t_NativeErr)

# 28 "app/Vuna/Target/Native/Model.vuna"
let v_nativeErrText = (fun (mc0 : t_NativeErr) -> (match mc0 with
  | C_NativeErr_NativeInternal (dtb__0) -> ("internal native backend error: " ^ dtb__0)
  | C_NativeErr_NativeUnsupported (dtb__1) -> dtb__1
  | _ -> failwith "DT: impossible branch"
))

# 55 "app/Vuna/Target/Native/Model.vuna"
let v_regText = (fun (mc0 : t_Reg) -> (match mc0 with
  | C_Reg_R15 -> "r15"
  | C_Reg_R14 -> "r14"
  | C_Reg_R13 -> "r13"
  | C_Reg_R12 -> "r12"
  | C_Reg_Rbx -> "rbx"
  | C_Reg_R11 -> "r11"
  | C_Reg_R10 -> "r10"
  | C_Reg_R9 -> "r9"
  | C_Reg_R8 -> "r8"
  | C_Reg_Rsp -> "rsp"
  | C_Reg_Rbp -> "rbp"
  | C_Reg_Rdi -> "rdi"
  | C_Reg_Rsi -> "rsi"
  | C_Reg_Rdx -> "rdx"
  | C_Reg_Rcx -> "rcx"
  | C_Reg_Rax -> "rax"
  | _ -> failwith "DT: impossible branch"
))

# 74 "app/Vuna/Target/Native/Model.vuna"
let v_reg32Text = (fun (mc0 : t_Reg) -> (match mc0 with
  | C_Reg_R15 -> "r15d"
  | C_Reg_R14 -> "r14d"
  | C_Reg_R13 -> "r13d"
  | C_Reg_R12 -> "r12d"
  | C_Reg_Rbx -> "ebx"
  | C_Reg_R11 -> "r11d"
  | C_Reg_R10 -> "r10d"
  | C_Reg_R9 -> "r9d"
  | C_Reg_R8 -> "r8d"
  | C_Reg_Rsp -> "esp"
  | C_Reg_Rbp -> "ebp"
  | C_Reg_Rdi -> "edi"
  | C_Reg_Rsi -> "esi"
  | C_Reg_Rdx -> "edx"
  | C_Reg_Rcx -> "ecx"
  | C_Reg_Rax -> "eax"
  | _ -> failwith "DT: impossible branch"
))

# 93 "app/Vuna/Target/Native/Model.vuna"
let v_reg8Text = (fun (mc0 : t_Reg) -> (match mc0 with
  | C_Reg_R15 -> "r15b"
  | C_Reg_R14 -> "r14b"
  | C_Reg_R13 -> "r13b"
  | C_Reg_R12 -> "r12b"
  | C_Reg_Rbx -> "bl"
  | C_Reg_R11 -> "r11b"
  | C_Reg_R10 -> "r10b"
  | C_Reg_R9 -> "r9b"
  | C_Reg_R8 -> "r8b"
  | C_Reg_Rsp -> "spl"
  | C_Reg_Rbp -> "bpl"
  | C_Reg_Rdi -> "dil"
  | C_Reg_Rsi -> "sil"
  | C_Reg_Rdx -> "dl"
  | C_Reg_Rcx -> "cl"
  | C_Reg_Rax -> "al"
  | _ -> failwith "DT: impossible branch"
))

# 262 "app/Vuna/Target/Native/Model.vuna"
let v_nfLabel = (fun (p : t_NativeFunc) -> (match p with
  | { f_NativeFunc_nfLabel = dtb__2; f_NativeFunc_nfFrame = dtb__3; f_NativeFunc_nfBody = dtb__4; f_NativeFunc_nfModule = dtb__5 } -> dtb__2
  | _ -> failwith "DT: impossible branch"
))

# 263 "app/Vuna/Target/Native/Model.vuna"
let v_nfFrame = (fun (p : t_NativeFunc) -> (match p with
  | { f_NativeFunc_nfLabel = dtb__6; f_NativeFunc_nfFrame = dtb__7; f_NativeFunc_nfBody = dtb__8; f_NativeFunc_nfModule = dtb__9 } -> dtb__7
  | _ -> failwith "DT: impossible branch"
))

# 264 "app/Vuna/Target/Native/Model.vuna"
let v_nfBody = (fun (p : t_NativeFunc) -> (match p with
  | { f_NativeFunc_nfLabel = dtb__10; f_NativeFunc_nfFrame = dtb__11; f_NativeFunc_nfBody = dtb__12; f_NativeFunc_nfModule = dtb__13 } -> dtb__12
  | _ -> failwith "DT: impossible branch"
))

# 265 "app/Vuna/Target/Native/Model.vuna"
let v_nfModule = (fun (p : t_NativeFunc) -> (match p with
  | { f_NativeFunc_nfLabel = dtb__14; f_NativeFunc_nfFrame = dtb__15; f_NativeFunc_nfBody = dtb__16; f_NativeFunc_nfModule = dtb__17 } -> dtb__17
  | _ -> failwith "DT: impossible branch"
))

# 269 "app/Vuna/Target/Native/Model.vuna"
let v_nrLabel = (fun (p : t_NativeRodata) -> (match p with
  | { f_NativeRodata_nrLabel = dtb__18; f_NativeRodata_nrText = dtb__19 } -> dtb__18
  | _ -> failwith "DT: impossible branch"
))

# 270 "app/Vuna/Target/Native/Model.vuna"
let v_nrText = (fun (p : t_NativeRodata) -> (match p with
  | { f_NativeRodata_nrLabel = dtb__20; f_NativeRodata_nrText = dtb__21 } -> dtb__21
  | _ -> failwith "DT: impossible branch"
))

# 275 "app/Vuna/Target/Native/Model.vuna"
let v_nsLabel = (fun (p : t_NativeStrLit) -> (match p with
  | { f_NativeStrLit_nsLabel = dtb__22; f_NativeStrLit_nsText = dtb__23 } -> dtb__22
  | _ -> failwith "DT: impossible branch"
))

# 276 "app/Vuna/Target/Native/Model.vuna"
let v_nsText = (fun (p : t_NativeStrLit) -> (match p with
  | { f_NativeStrLit_nsLabel = dtb__24; f_NativeStrLit_nsText = dtb__25 } -> dtb__25
  | _ -> failwith "DT: impossible branch"
))

# 282 "app/Vuna/Target/Native/Model.vuna"
let v_nflLabel = (fun (p : t_NativeFloatLit) -> (match p with
  | { f_NativeFloatLit_nflLabel = dtb__26; f_NativeFloatLit_nflText = dtb__27 } -> dtb__26
  | _ -> failwith "DT: impossible branch"
))

# 283 "app/Vuna/Target/Native/Model.vuna"
let v_nflText = (fun (p : t_NativeFloatLit) -> (match p with
  | { f_NativeFloatLit_nflLabel = dtb__28; f_NativeFloatLit_nflText = dtb__29 } -> dtb__29
  | _ -> failwith "DT: impossible branch"
))

# 288 "app/Vuna/Target/Native/Model.vuna"
let v_nbLabel = (fun (p : t_NativeBss) -> (match p with
  | { f_NativeBss_nbLabel = dtb__30; f_NativeBss_nbSize = dtb__31; f_NativeBss_nbAlign = dtb__32 } -> dtb__30
  | _ -> failwith "DT: impossible branch"
))

# 289 "app/Vuna/Target/Native/Model.vuna"
let v_nbSize = (fun (p : t_NativeBss) -> (match p with
  | { f_NativeBss_nbLabel = dtb__33; f_NativeBss_nbSize = dtb__34; f_NativeBss_nbAlign = dtb__35 } -> dtb__34
  | _ -> failwith "DT: impossible branch"
))

# 290 "app/Vuna/Target/Native/Model.vuna"
let v_nbAlign = (fun (p : t_NativeBss) -> (match p with
  | { f_NativeBss_nbLabel = dtb__36; f_NativeBss_nbSize = dtb__37; f_NativeBss_nbAlign = dtb__38 } -> dtb__38
  | _ -> failwith "DT: impossible branch"
))

# 294 "app/Vuna/Target/Native/Model.vuna"
let v_ncLabel = (fun (p : t_NativeClosure) -> (match p with
  | { f_NativeClosure_ncLabel = dtb__39; f_NativeClosure_ncCode = dtb__40; f_NativeClosure_ncArity = dtb__41 } -> dtb__39
  | _ -> failwith "DT: impossible branch"
))

# 295 "app/Vuna/Target/Native/Model.vuna"
let v_ncCode = (fun (p : t_NativeClosure) -> (match p with
  | { f_NativeClosure_ncLabel = dtb__42; f_NativeClosure_ncCode = dtb__43; f_NativeClosure_ncArity = dtb__44 } -> dtb__43
  | _ -> failwith "DT: impossible branch"
))

# 296 "app/Vuna/Target/Native/Model.vuna"
let v_ncArity = (fun (p : t_NativeClosure) -> (match p with
  | { f_NativeClosure_ncLabel = dtb__45; f_NativeClosure_ncCode = dtb__46; f_NativeClosure_ncArity = dtb__47 } -> dtb__47
  | _ -> failwith "DT: impossible branch"
))

# 304 "app/Vuna/Target/Native/Model.vuna"
let v_npRodata = (fun (p : t_NativeProgram) -> (match p with
  | { f_NativeProgram_npRodata = dtb__48; f_NativeProgram_npBss = dtb__49; f_NativeProgram_npClosures = dtb__50; f_NativeProgram_npFuncs = dtb__51; f_NativeProgram_npModuleLits = dtb__52; f_NativeProgram_npModuleFloats = dtb__53 } -> dtb__48
  | _ -> failwith "DT: impossible branch"
))

# 305 "app/Vuna/Target/Native/Model.vuna"
let v_npBss = (fun (p : t_NativeProgram) -> (match p with
  | { f_NativeProgram_npRodata = dtb__54; f_NativeProgram_npBss = dtb__55; f_NativeProgram_npClosures = dtb__56; f_NativeProgram_npFuncs = dtb__57; f_NativeProgram_npModuleLits = dtb__58; f_NativeProgram_npModuleFloats = dtb__59 } -> dtb__55
  | _ -> failwith "DT: impossible branch"
))

# 306 "app/Vuna/Target/Native/Model.vuna"
let v_npClosures = (fun (p : t_NativeProgram) -> (match p with
  | { f_NativeProgram_npRodata = dtb__60; f_NativeProgram_npBss = dtb__61; f_NativeProgram_npClosures = dtb__62; f_NativeProgram_npFuncs = dtb__63; f_NativeProgram_npModuleLits = dtb__64; f_NativeProgram_npModuleFloats = dtb__65 } -> dtb__62
  | _ -> failwith "DT: impossible branch"
))

# 307 "app/Vuna/Target/Native/Model.vuna"
let v_npFuncs = (fun (p : t_NativeProgram) -> (match p with
  | { f_NativeProgram_npRodata = dtb__66; f_NativeProgram_npBss = dtb__67; f_NativeProgram_npClosures = dtb__68; f_NativeProgram_npFuncs = dtb__69; f_NativeProgram_npModuleLits = dtb__70; f_NativeProgram_npModuleFloats = dtb__71 } -> dtb__69
  | _ -> failwith "DT: impossible branch"
))

# 308 "app/Vuna/Target/Native/Model.vuna"
let v_npModuleLits = (fun (p : t_NativeProgram) -> (match p with
  | { f_NativeProgram_npRodata = dtb__72; f_NativeProgram_npBss = dtb__73; f_NativeProgram_npClosures = dtb__74; f_NativeProgram_npFuncs = dtb__75; f_NativeProgram_npModuleLits = dtb__76; f_NativeProgram_npModuleFloats = dtb__77 } -> dtb__76
  | _ -> failwith "DT: impossible branch"
))

# 309 "app/Vuna/Target/Native/Model.vuna"
let v_npModuleFloats = (fun (p : t_NativeProgram) -> (match p with
  | { f_NativeProgram_npRodata = dtb__78; f_NativeProgram_npBss = dtb__79; f_NativeProgram_npClosures = dtb__80; f_NativeProgram_npFuncs = dtb__81; f_NativeProgram_npModuleLits = dtb__82; f_NativeProgram_npModuleFloats = dtb__83 } -> dtb__83
  | _ -> failwith "DT: impossible branch"
))
