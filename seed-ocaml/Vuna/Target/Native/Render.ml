open Vuna_runtime
# 25 "app/Vuna/Target/Native/Render.vuna"
let v_indent = (fun (line : string) -> ("  " ^ line))

# 29 "app/Vuna/Target/Native/Render.vuna"
let v_reg32Text = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Reg_R15 -> "r15d"
  | Vuna_dTarget_dNative_dModel.C_Reg_R14 -> "r14d"
  | Vuna_dTarget_dNative_dModel.C_Reg_R13 -> "r13d"
  | Vuna_dTarget_dNative_dModel.C_Reg_R12 -> "r12d"
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbx -> "ebx"
  | Vuna_dTarget_dNative_dModel.C_Reg_R11 -> "r11d"
  | Vuna_dTarget_dNative_dModel.C_Reg_R10 -> "r10d"
  | Vuna_dTarget_dNative_dModel.C_Reg_R9 -> "r9d"
  | Vuna_dTarget_dNative_dModel.C_Reg_R8 -> "r8d"
  | Vuna_dTarget_dNative_dModel.C_Reg_Rsp -> "esp"
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> "ebp"
  | Vuna_dTarget_dNative_dModel.C_Reg_Rdi -> "edi"
  | Vuna_dTarget_dNative_dModel.C_Reg_Rsi -> "esi"
  | Vuna_dTarget_dNative_dModel.C_Reg_Rdx -> "edx"
  | Vuna_dTarget_dNative_dModel.C_Reg_Rcx -> "ecx"
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> "eax"
  | _ -> failwith "DT: impossible branch"
))

# 47 "app/Vuna/Target/Native/Render.vuna"
let v_memText = (fun (base : Vuna_dTarget_dNative_dModel.t_Reg) (off : int) -> (if (off = 0) then (String.concat "" ["["; (Vuna_dTarget_dNative_dModel.v_regText base); "]"]) else (if (off < 0) then (String.concat "" ["["; (Vuna_dTarget_dNative_dModel.v_regText base); "-"; (string_of_int (0 - off)); "]"]) else (String.concat "" ["["; (Vuna_dTarget_dNative_dModel.v_regText base); "+"; (string_of_int off); "]"]))))

# 56 "app/Vuna/Target/Native/Render.vuna"
let v_memXText = (fun (base : Vuna_dTarget_dNative_dModel.t_Reg) (idx : Vuna_dTarget_dNative_dModel.t_Reg) (off : int) -> (if (off = 0) then (String.concat "" ["["; (Vuna_dTarget_dNative_dModel.v_regText base); "+"; (Vuna_dTarget_dNative_dModel.v_regText idx); "]"]) else (if (off < 0) then (String.concat "" ["["; (Vuna_dTarget_dNative_dModel.v_regText base); "+"; (Vuna_dTarget_dNative_dModel.v_regText idx); "-"; (string_of_int (0 - off)); "]"]) else (String.concat "" ["["; (Vuna_dTarget_dNative_dModel.v_regText base); "+"; (Vuna_dTarget_dNative_dModel.v_regText idx); "+"; (string_of_int off); "]"]))))

# 66 "app/Vuna/Target/Native/Render.vuna"
let v_dispText = (fun (off : int) -> (if (off = 0) then "" else (if (off < 0) then ("-" ^ (string_of_int (0 - off))) else ("+" ^ (string_of_int off)))))

# 70 "app/Vuna/Target/Native/Render.vuna"
let v_renderOperand = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Operand) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__0) -> (String.concat "" ["[rip + "; dtb__0; "]"])
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemS (dtb__1, dtb__2, dtb__3) -> (String.concat "" ["["; (Vuna_dTarget_dNative_dModel.v_regText dtb__1); "+"; (Vuna_dTarget_dNative_dModel.v_regText dtb__2); "*"; (string_of_int dtb__3); "]"])
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (dtb__4, dtb__5, dtb__6) -> (((v_memXText dtb__4) dtb__5) dtb__6)
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__7, dtb__8) -> ((v_memText dtb__7) dtb__8)
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__9) -> (string_of_int dtb__9)
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__10) -> (Vuna_dTarget_dNative_dModel.v_regText dtb__10)
  | _ -> failwith "DT: impossible branch"
))

# 78 "app/Vuna/Target/Native/Render.vuna"
let v_isMemOperand = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Operand) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemS (dtb__11, dtb__12, dtb__13) -> true
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (dtb__14, dtb__15, dtb__16) -> true
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__17, dtb__18) -> true
  | _ -> false
))

# 84 "app/Vuna/Target/Native/Render.vuna"
let v_renderMov = (fun (dst : Vuna_dTarget_dNative_dModel.t_Operand) (src : Vuna_dTarget_dNative_dModel.t_Operand) -> (if (v_isMemOperand dst) then (String.concat "" ["mov qword ptr "; (v_renderOperand dst); ", "; (v_renderOperand src)]) else (String.concat "" ["mov "; (v_renderOperand dst); ", "; (v_renderOperand src)])))

# 91 "app/Vuna/Target/Native/Render.vuna"
let v_isShiftOp = (fun (op : string) -> (if (if (op = "shl") then true else (op = "shr")) then true else (op = "sar")))

# 94 "app/Vuna/Target/Native/Render.vuna"
let v_renderBinReg = (fun (mc0 : string) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) (mc2 : Vuna_dTarget_dNative_dModel.t_Operand) -> (match mc2 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__19) -> (match dtb__19 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rcx -> (if (v_isShiftOp mc0) then (String.concat "" [mc0; " "; (Vuna_dTarget_dNative_dModel.v_regText mc1); ", cl"]) else (String.concat "" [mc0; " "; (Vuna_dTarget_dNative_dModel.v_regText mc1); ", "; (v_renderOperand (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))]))
  | _ -> (String.concat "" [mc0; " "; (Vuna_dTarget_dNative_dModel.v_regText mc1); ", "; (v_renderOperand mc2)])
)
  | _ -> (String.concat "" [mc0; " "; (Vuna_dTarget_dNative_dModel.v_regText mc1); ", "; (v_renderOperand mc2)])
))

# 102 "app/Vuna/Target/Native/Render.vuna"
let v_renderByteOp = (fun (op : Vuna_dTarget_dNative_dModel.t_Operand) -> ("byte ptr " ^ (v_renderOperand op)))

# 105 "app/Vuna/Target/Native/Render.vuna"
let v_renderInstr = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_INop -> "nop"
  | Vuna_dTarget_dNative_dModel.C_Instr_IPop (dtb__20) -> ("pop " ^ (Vuna_dTarget_dNative_dModel.v_regText dtb__20))
  | Vuna_dTarget_dNative_dModel.C_Instr_ITrunc32 (dtb__21) -> (String.concat "" ["mov "; (v_reg32Text dtb__21); ", "; (v_reg32Text dtb__21)])
  | Vuna_dTarget_dNative_dModel.C_Instr_IPush (dtb__22) -> ("push " ^ (Vuna_dTarget_dNative_dModel.v_regText dtb__22))
  | Vuna_dTarget_dNative_dModel.C_Instr_ISyscall -> "syscall"
  | Vuna_dTarget_dNative_dModel.C_Instr_IRet -> "ret"
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmFromReg (dtb__23, dtb__24) -> (String.concat "" ["movq xmm"; (string_of_int dtb__23); ", "; (Vuna_dTarget_dNative_dModel.v_regText dtb__24)])
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmToReg (dtb__25, dtb__26) -> (String.concat "" ["movq "; (Vuna_dTarget_dNative_dModel.v_regText dtb__25); ", xmm"; (string_of_int dtb__26)])
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmMov (dtb__27, dtb__28) -> (String.concat "" ["movapd xmm"; (string_of_int dtb__27); ", xmm"; (string_of_int dtb__28)])
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmMaskBin (dtb__29, dtb__30, dtb__31) -> (String.concat "" [dtb__29; " xmm"; (string_of_int dtb__30); ", xmm"; (string_of_int dtb__31)])
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmCmpMaskMem (dtb__32, dtb__33, dtb__34) -> (String.concat "" [dtb__32; " xmm"; (string_of_int dtb__33); ", qword ptr "; (v_renderOperand dtb__34)])
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmCmpMask (dtb__35, dtb__36, dtb__37) -> (String.concat "" [dtb__35; " xmm"; (string_of_int dtb__36); ", xmm"; (string_of_int dtb__37)])
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmCmp (dtb__38, dtb__39) -> (String.concat "" ["ucomisd xmm"; (string_of_int dtb__38); ", xmm"; (string_of_int dtb__39)])
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmUnop (dtb__40, dtb__41) -> (String.concat "" [dtb__40; "sd xmm"; (string_of_int dtb__41); ", xmm"; (string_of_int dtb__41)])
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmBinMem (dtb__42, dtb__43, dtb__44) -> (String.concat "" [dtb__42; "sd xmm"; (string_of_int dtb__43); ", qword ptr "; (v_renderOperand dtb__44)])
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmBin (dtb__45, dtb__46, dtb__47) -> (String.concat "" [dtb__45; "sd xmm"; (string_of_int dtb__46); ", xmm"; (string_of_int dtb__47)])
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmToInt (dtb__48, dtb__49) -> (String.concat "" ["cvttsd2si "; (Vuna_dTarget_dNative_dModel.v_regText dtb__48); ", xmm"; (string_of_int dtb__49)])
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmFromInt (dtb__50, dtb__51) -> (String.concat "" ["cvtsi2sd xmm"; (string_of_int dtb__50); ", "; (Vuna_dTarget_dNative_dModel.v_regText dtb__51)])
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore (dtb__52, dtb__53) -> (String.concat "" ["movsd qword ptr "; (v_renderOperand dtb__52); ", xmm"; (string_of_int dtb__53)])
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (dtb__54, dtb__55) -> (String.concat "" ["movsd xmm"; (string_of_int dtb__54); ", qword ptr "; (v_renderOperand dtb__55)])
  | Vuna_dTarget_dNative_dModel.C_Instr_ICallReg (dtb__56) -> ("call " ^ (Vuna_dTarget_dNative_dModel.v_regText dtb__56))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICall (dtb__57) -> ("call " ^ dtb__57)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__58, dtb__59) -> (String.concat "" [dtb__58; " "; dtb__59])
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__60) -> ("jmp " ^ (Vuna_dTarget_dNative_dModel.v_regText dtb__60))
  | Vuna_dTarget_dNative_dModel.C_Instr_IAlign (dtb__61) -> (".p2align " ^ (string_of_int dtb__61))
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpMem (dtb__62) -> ("jmp qword ptr " ^ (v_renderOperand dtb__62))
  | Vuna_dTarget_dNative_dModel.C_Instr_IQuadLabel (dtb__63) -> (".quad " ^ dtb__63)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__64) -> ("jmp " ^ dtb__64)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__65) -> (dtb__65 ^ ":")
  | Vuna_dTarget_dNative_dModel.C_Instr_IRepeCmpsb -> "repe cmpsb"
  | Vuna_dTarget_dNative_dModel.C_Instr_IRepMovsb -> "rep movsb"
  | Vuna_dTarget_dNative_dModel.C_Instr_IMulSigned (dtb__66) -> ("imul " ^ (Vuna_dTarget_dNative_dModel.v_regText dtb__66))
  | Vuna_dTarget_dNative_dModel.C_Instr_IDivUnsigned (dtb__67) -> ("div " ^ (Vuna_dTarget_dNative_dModel.v_regText dtb__67))
  | Vuna_dTarget_dNative_dModel.C_Instr_IDiv (dtb__68) -> ("idiv " ^ (Vuna_dTarget_dNative_dModel.v_regText dtb__68))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICqo -> "cqo"
  | Vuna_dTarget_dNative_dModel.C_Instr_INeg (dtb__69) -> ("neg " ^ (Vuna_dTarget_dNative_dModel.v_regText dtb__69))
  | Vuna_dTarget_dNative_dModel.C_Instr_ISetcc (dtb__70, dtb__71) -> (String.concat "" [dtb__70; " "; (Vuna_dTarget_dNative_dModel.v_reg8Text dtb__71)])
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__72, dtb__73) -> (String.concat "" ["test "; (Vuna_dTarget_dNative_dModel.v_regText dtb__72); ", "; (Vuna_dTarget_dNative_dModel.v_regText dtb__73)])
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__74, dtb__75, dtb__76) -> (String.concat "" [dtb__74; " "; (Vuna_dTarget_dNative_dModel.v_regText dtb__75); ", "; (v_renderOperand dtb__76)])
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__77, dtb__78) -> (if (v_isMemOperand dtb__77) then (String.concat "" ["cmp qword ptr "; (v_renderOperand dtb__77); ", "; (v_renderOperand dtb__78)]) else (String.concat "" ["cmp "; (v_renderOperand dtb__77); ", "; (v_renderOperand dtb__78)]))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__79, dtb__80, dtb__81) -> (((v_renderBinReg dtb__79) dtb__80) dtb__81)
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__82, dtb__83) -> (String.concat "" [dtb__82; " rax, "; (v_renderOperand dtb__83)])
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__84, dtb__85, dtb__86, dtb__87) -> (String.concat "" ["lea "; (Vuna_dTarget_dNative_dModel.v_regText dtb__84); ", ["; (Vuna_dTarget_dNative_dModel.v_regText dtb__85); "+"; (Vuna_dTarget_dNative_dModel.v_regText dtb__85); "*"; (string_of_int dtb__86); (v_dispText dtb__87); "]"])
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (dtb__88, dtb__89, dtb__90) -> (String.concat "" ["lea "; (Vuna_dTarget_dNative_dModel.v_regText dtb__88); ", "; ((v_memText dtb__89) dtb__90)])
  | Vuna_dTarget_dNative_dModel.C_Instr_ILea (dtb__91, dtb__92) -> (String.concat "" ["lea "; (Vuna_dTarget_dNative_dModel.v_regText dtb__91); ", [rip + "; dtb__92; "]"])
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovzxAl -> "movzx rax, al"
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (dtb__93, dtb__94) -> (String.concat "" ["movzx "; (Vuna_dTarget_dNative_dModel.v_regText dtb__93); ", "; (v_renderByteOp dtb__94)])
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovByteRegOp (dtb__95, dtb__96) -> (String.concat "" ["mov "; (v_renderByteOp dtb__95); ", "; (Vuna_dTarget_dNative_dModel.v_reg8Text dtb__96)])
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp (dtb__97, dtb__98) -> (String.concat "" ["mov "; (v_renderByteOp dtb__97); ", "; (string_of_int dtb__98)])
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovFsStore (dtb__99, dtb__100) -> (String.concat "" ["mov qword ptr fs:["; (string_of_int dtb__99); "], "; (Vuna_dTarget_dNative_dModel.v_regText dtb__100)])
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (dtb__101, dtb__102) -> (String.concat "" ["mov "; (Vuna_dTarget_dNative_dModel.v_regText dtb__101); ", qword ptr fs:["; (string_of_int dtb__102); "]"])
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockDec64 (dtb__103) -> ("lock dec qword ptr " ^ (v_renderOperand dtb__103))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockInc64 (dtb__104) -> ("lock inc qword ptr " ^ (v_renderOperand dtb__104))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockInc32 (dtb__105) -> ("lock inc dword ptr " ^ (v_renderOperand dtb__105))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockBts (dtb__106, dtb__107) -> (String.concat "" ["lock bts qword ptr "; (v_renderOperand dtb__106); ", "; (string_of_int dtb__107)])
  | Vuna_dTarget_dNative_dModel.C_Instr_IXchg64 (dtb__108, dtb__109) -> (String.concat "" ["xchg qword ptr "; (v_renderOperand dtb__108); ", "; (Vuna_dTarget_dNative_dModel.v_regText dtb__109)])
  | Vuna_dTarget_dNative_dModel.C_Instr_IXchg32 (dtb__110, dtb__111) -> (String.concat "" ["xchg dword ptr "; (v_renderOperand dtb__110); ", "; (v_reg32Text dtb__111)])
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockXadd64 (dtb__112, dtb__113) -> (String.concat "" ["lock xadd qword ptr "; (v_renderOperand dtb__112); ", "; (Vuna_dTarget_dNative_dModel.v_regText dtb__113)])
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg64 (dtb__114, dtb__115) -> (String.concat "" ["lock cmpxchg qword ptr "; (v_renderOperand dtb__114); ", "; (Vuna_dTarget_dNative_dModel.v_regText dtb__115)])
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg32 (dtb__116, dtb__117) -> (String.concat "" ["lock cmpxchg dword ptr "; (v_renderOperand dtb__116); ", "; (v_reg32Text dtb__117)])
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp32 (dtb__118, dtb__119) -> (String.concat "" ["cmp dword ptr "; (v_renderOperand dtb__118); ", "; (string_of_int dtb__119)])
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov32Mem (dtb__120, dtb__121) -> (String.concat "" ["mov dword ptr "; (v_renderOperand dtb__120); ", "; (v_reg32Text dtb__121)])
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov32 (dtb__122, dtb__123) -> (String.concat "" ["mov "; (v_reg32Text dtb__122); ", dword ptr "; (v_renderOperand dtb__123)])
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__124, dtb__125) -> ((v_renderMov dtb__124) dtb__125)
  | _ -> failwith "DT: impossible branch"
))

# 186 "app/Vuna/Target/Native/Render.vuna"
let v_padOct = (fun (c : int) -> (let a = (if 64 = 0 then failwith "division by zero" else c / 64) in (let b = ((if 8 = 0 then failwith "division by zero" else c / 8) - (a * 8)) in (let d = ((c - (a * 64)) - (b * 8)) in (String.concat "" [(string_of_int a); (string_of_int b); (string_of_int d)])))))

# 181 "app/Vuna/Target/Native/Render.vuna"
let v_asmEscapeChar = (fun (mc0 : int) -> (if (mc0 = 34) then "\\\"" else (if (mc0 = 92) then "\\\\" else (if (if (mc0 >= 32) then (mc0 <= 126) else false) then (Core.dtp_pack (Core.C_List__x58__x58_ (mc0, Core.C_List_Nil))) else ("\\" ^ (v_padOct mc0))))))

# 194 "app/Vuna/Target/Native/Render.vuna"
let v_asmString = (fun (s : string) -> (Core.dtp_pack ((B_dData_dList.v_concatMap (fun (c : int) -> (Core.dtp_unpack (v_asmEscapeChar c)))) (Core.dtp_unpack s))))

# 197 "app/Vuna/Target/Native/Render.vuna"
let v_renderRodata = (fun (d : Vuna_dTarget_dNative_dModel.t_NativeRodata) -> (Core.C_List__x58__x58_ ((".globl " ^ (d).Vuna_dTarget_dNative_dModel.f_NativeRodata_nrLabel), (Core.C_List__x58__x58_ (((d).Vuna_dTarget_dNative_dModel.f_NativeRodata_nrLabel ^ ":"), (Core.C_List__x58__x58_ ((v_indent (String.concat "" [".ascii \""; (v_asmString (d).Vuna_dTarget_dNative_dModel.f_NativeRodata_nrText); "\""])), Core.C_List_Nil)))))))

# 201 "app/Vuna/Target/Native/Render.vuna"
let v_renderStrLit = (fun (l : Vuna_dTarget_dNative_dModel.t_NativeStrLit) -> (Core.C_List__x58__x58_ (((l).Vuna_dTarget_dNative_dModel.f_NativeStrLit_nsLabel ^ ":"), (Core.C_List__x58__x58_ ((v_indent (".quad " ^ (string_of_int (String.length (l).Vuna_dTarget_dNative_dModel.f_NativeStrLit_nsText)))), (Core.C_List__x58__x58_ ((v_indent (String.concat "" [".ascii \""; (v_asmString (l).Vuna_dTarget_dNative_dModel.f_NativeStrLit_nsText); "\""])), Core.C_List_Nil)))))))

# 210 "app/Vuna/Target/Native/Render.vuna"
let v_renderFloatLit = (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFloatLit) -> (Core.C_List__x58__x58_ (".align 8", (Core.C_List__x58__x58_ (((f).Vuna_dTarget_dNative_dModel.f_NativeFloatLit_nflLabel ^ ":"), (Core.C_List__x58__x58_ ((v_indent (".double " ^ (f).Vuna_dTarget_dNative_dModel.f_NativeFloatLit_nflText)), Core.C_List_Nil)))))))

# 213 "app/Vuna/Target/Native/Render.vuna"
let v_renderBss = (fun (b : Vuna_dTarget_dNative_dModel.t_NativeBss) -> (let alignLine = (if ((b).Vuna_dTarget_dNative_dModel.f_NativeBss_nbAlign > 0) then (Core.C_List__x58__x58_ ((".align " ^ (string_of_int (b).Vuna_dTarget_dNative_dModel.f_NativeBss_nbAlign)), Core.C_List_Nil)) else Core.C_List_Nil) in (let dataLine = (if ((b).Vuna_dTarget_dNative_dModel.f_NativeBss_nbSize > 0) then (Core.C_List__x58__x58_ ((v_indent (".zero " ^ (string_of_int (b).Vuna_dTarget_dNative_dModel.f_NativeBss_nbSize))), Core.C_List_Nil)) else Core.C_List_Nil) in ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((".globl " ^ (b).Vuna_dTarget_dNative_dModel.f_NativeBss_nbLabel), Core.C_List_Nil))) ((B_dData_dList.v_append alignLine) ((B_dData_dList.v_append (Core.C_List__x58__x58_ (((b).Vuna_dTarget_dNative_dModel.f_NativeBss_nbLabel ^ ":"), Core.C_List_Nil))) dataLine))))))

# 220 "app/Vuna/Target/Native/Render.vuna"
let v_renderClosure = (fun (c : Vuna_dTarget_dNative_dModel.t_NativeClosure) -> (Core.C_List__x58__x58_ ((".globl " ^ (c).Vuna_dTarget_dNative_dModel.f_NativeClosure_ncLabel), (Core.C_List__x58__x58_ (((c).Vuna_dTarget_dNative_dModel.f_NativeClosure_ncLabel ^ ":"), (Core.C_List__x58__x58_ ((v_indent (".quad " ^ (c).Vuna_dTarget_dNative_dModel.f_NativeClosure_ncCode)), (Core.C_List__x58__x58_ ((v_indent (".quad " ^ (string_of_int (c).Vuna_dTarget_dNative_dModel.f_NativeClosure_ncArity))), Core.C_List_Nil)))))))))

# 230 "app/Vuna/Target/Native/Render.vuna"
let v_renderFunc = (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((".globl " ^ (f).Vuna_dTarget_dNative_dModel.f_NativeFunc_nfLabel), (Core.C_List__x58__x58_ (((f).Vuna_dTarget_dNative_dModel.f_NativeFunc_nfLabel ^ ":"), Core.C_List_Nil))))) ((B_dData_dList.v_map (fun (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (v_indent (v_renderInstr i)))) (f).Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody)))

# 238 "app/Vuna/Target/Native/Render.vuna"
let v_isEmpty = (fun mc0 -> (match mc0 with
  | Core.C_List_Nil -> true
  | _ -> false
))

# 242 "app/Vuna/Target/Native/Render.vuna"
let rec v_memString = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__126, dtb__127) -> (if (mc0 = dtb__126) then true else ((v_memString mc0) dtb__127))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 246 "app/Vuna/Target/Native/Render.vuna"
let v_moduleKeyOfFunc = (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> ((B_dData_dString.v_join ".") (f).Vuna_dTarget_dNative_dModel.f_NativeFunc_nfModule))

# 249 "app/Vuna/Target/Native/Render.vuna"
let v_pushModuleKey = (fun (keys : string Core.t_List) (k : string) -> (if ((v_memString k) keys) then keys else ((B_dData_dList.v_append keys) (Core.C_List__x58__x58_ (k, Core.C_List_Nil)))))

# 254 "app/Vuna/Target/Native/Render.vuna"
let v_moduleKeysOf = (fun (p : Vuna_dTarget_dNative_dModel.t_NativeProgram) -> (let withFuncs = (((B_dData_dList.v_foldl v_pushModuleKey) Core.C_List_Nil) ((B_dData_dList.v_map v_moduleKeyOfFunc) (p).Vuna_dTarget_dNative_dModel.f_NativeProgram_npFuncs)) in (let withLits = (((B_dData_dList.v_foldl v_pushModuleKey) withFuncs) ((B_dData_dList.v_map (fun (q : (string Core.t_List, Vuna_dTarget_dNative_dModel.t_NativeStrLit Core.t_List) B_dData_dTuple.t_Tuple2) -> ((B_dData_dString.v_join ".") (B_dData_dTuple_dOps.v_firstOf (Obj.magic q))))) (p).Vuna_dTarget_dNative_dModel.f_NativeProgram_npModuleLits)) in (((B_dData_dList.v_foldl v_pushModuleKey) withLits) ((B_dData_dList.v_map (fun (q : (string Core.t_List, Vuna_dTarget_dNative_dModel.t_NativeFloatLit Core.t_List) B_dData_dTuple.t_Tuple2) -> ((B_dData_dString.v_join ".") (B_dData_dTuple_dOps.v_firstOf (Obj.magic q))))) (p).Vuna_dTarget_dNative_dModel.f_NativeProgram_npModuleFloats)))))

# 261 "app/Vuna/Target/Native/Render.vuna"
let v_funcsOfKey = (fun key -> (B_dData_dList.v_filter (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> ((v_moduleKeyOfFunc f) = key))))

# 264 "app/Vuna/Target/Native/Render.vuna"
let rec v_litsOfKey = (fun (mc0 : string) (mc1 : (string Core.t_List, Vuna_dTarget_dNative_dModel.t_NativeStrLit Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__128, dtb__129) -> (if (((B_dData_dString.v_join ".") (B_dData_dTuple_dOps.v_firstOf dtb__128)) = mc0) then (B_dData_dTuple_dOps.v_secondOf dtb__128) else ((v_litsOfKey mc0) dtb__129))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 268 "app/Vuna/Target/Native/Render.vuna"
let rec v_floatsOfKey = (fun (mc0 : string) (mc1 : (string Core.t_List, Vuna_dTarget_dNative_dModel.t_NativeFloatLit Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__130, dtb__131) -> (if (((B_dData_dString.v_join ".") (B_dData_dTuple_dOps.v_firstOf dtb__130)) = mc0) then (B_dData_dTuple_dOps.v_secondOf dtb__130) else ((v_floatsOfKey mc0) dtb__131))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 274 "app/Vuna/Target/Native/Render.vuna"
let v_fileOfKey = (fun (key : string) -> (((B_dData_dString.v_join "/") ((B_dData_dString.v_split ".") key)) ^ ".s"))

# 277 "app/Vuna/Target/Native/Render.vuna"
let v_renderProgramFile = (fun (p : Vuna_dTarget_dNative_dModel.t_NativeProgram) (key : string) -> (let isRuntime = (key = "runtime") in (let funcs = ((v_funcsOfKey key) (p).Vuna_dTarget_dNative_dModel.f_NativeProgram_npFuncs) in (let rodataLits = ((B_dData_dList.v_concatMap v_renderStrLit) ((v_litsOfKey key) (p).Vuna_dTarget_dNative_dModel.f_NativeProgram_npModuleLits)) in (let rodataFloats = ((B_dData_dList.v_concatMap v_renderFloatLit) ((v_floatsOfKey key) (p).Vuna_dTarget_dNative_dModel.f_NativeProgram_npModuleFloats)) in (let rodataConsts = (if isRuntime then ((B_dData_dList.v_concatMap v_renderRodata) (p).Vuna_dTarget_dNative_dModel.f_NativeProgram_npRodata) else Core.C_List_Nil) in (let rodataClosures = (if isRuntime then ((B_dData_dList.v_concatMap v_renderClosure) (p).Vuna_dTarget_dNative_dModel.f_NativeProgram_npClosures) else Core.C_List_Nil) in (let rodataPart = ((B_dData_dList.v_append rodataConsts) ((B_dData_dList.v_append rodataClosures) ((B_dData_dList.v_append rodataLits) rodataFloats))) in (let rodataSection = (if (v_isEmpty rodataPart) then Core.C_List_Nil else (Core.C_List__x58__x58_ (".section .rodata", rodataPart))) in (let bssPart = (if isRuntime then ((B_dData_dList.v_concatMap v_renderBss) (p).Vuna_dTarget_dNative_dModel.f_NativeProgram_npBss) else Core.C_List_Nil) in (let bssSection = (if (v_isEmpty bssPart) then Core.C_List_Nil else (Core.C_List__x58__x58_ (".section .bss", bssPart))) in (let textSection = (Core.C_List__x58__x58_ (".section .text", ((B_dData_dList.v_concatMap v_renderFunc) funcs))) in (let body = ((B_dData_dList.v_append (Core.C_List__x58__x58_ (".intel_syntax noprefix", Core.C_List_Nil))) ((B_dData_dList.v_append rodataSection) ((B_dData_dList.v_append bssSection) textSection))) in (((B_dData_dString.v_join "\n") ((B_dData_dList.v_append body) (Core.C_List__x58__x58_ (".section .note.GNU-stack,\"\",@progbits", Core.C_List_Nil)))) ^ "\n"))))))))))))))

# 296 "app/Vuna/Target/Native/Render.vuna"
let v_renderFiles = (fun (p : Vuna_dTarget_dNative_dModel.t_NativeProgram) -> ((B_dData_dList.v_map (fun (k : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_fileOfKey k); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_renderProgramFile p) k) })) (v_moduleKeysOf p)))
