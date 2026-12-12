.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 32
  .ascii "Vunac.Core.Conv.sameNeutralAtom\000"
.Llit_1:
  .quad 25
  .ascii "Vunac.Core.Conv.fastSame\000"
.Llit_2:
  .quad 30
  .ascii "Vunac.Core.Conv.sameSpineFast\000"
.Llit_3:
  .quad 29
  .ascii "Vunac.Core.Conv.fastSameSols\000"
.Llit_4:
  .quad 28
  .ascii "Vunac.Core.Conv.sameStuckAt\000"
.Llit_5:
  .quad 33
  .ascii "Vunac.Core.Conv.sameStuckSpineAt\000"
.Llit_6:
  .quad 30
  .ascii "Vunac.Core.Conv.stuckPairFind\000"
.Llit_7:
  .quad 30
  .ascii "Vunac.Core.Conv.stuckPairSeen\000"
.Llit_8:
  .quad 26
  .ascii "vuna.counter.conv.mismatch"
.Llit_9:
  .quad 33
  .ascii "Vunac.Core.Conv.metaCreatedDepth\000"
.Llit_10:
  .quad 12
  .ascii "conv: meta ?"
.Llit_11:
  .quad 50
  .ascii " has no registered creation depth (solve at depth "
.Llit_12:
  .quad 1
  .ascii ")"
.Llit_13:
  .quad 25
  .ascii "Vunac.Core.Conv.memLevel\000"
.Llit_14:
  .quad 29
  .ascii "Vunac.Core.Conv.termScopedTo\000"
.Llit_15:
  .quad 29
  .ascii "Vunac.Core.Conv.argsScopedTo\000"
.Llit_16:
  .quad 29
  .ascii "Vunac.Core.Conv.altsScopedTo\000"
.Llit_17:
  .quad 31
  .ascii "Vunac.Core.Conv.patternSpineOf\000"
.Llit_18:
  .quad 27
  .ascii "Vunac.Core.Conv.levelPosGo\000"
.Llit_19:
  .quad 28
  .ascii "Vunac.Core.Conv.spineLevels\000"
.Llit_20:
  .quad 31
  .ascii "Vunac.Core.Conv.absPatternBody\000"
.Llit_21:
  .quad 32
  .ascii "Vunac.Core.Conv.wrapPatternLams\000"
.Llit_22:
  .quad 1
  .ascii "_"
.Llit_23:
  .quad 32
  .ascii "Vunac.Core.Conv.patternSolution\000"
.Llit_24:
  .quad 36
  .ascii "Vunac.Core.Conv.solveMetaEmptyStore\000"
.Llit_25:
  .quad 31
  .ascii "Vunac.Core.Conv.solveMetaEmpty\000"
.Llit_26:
  .quad 28
  .ascii "Vunac.Core.Conv.splitAtVals\000"
.Llit_27:
  .quad 30
  .ascii "Vunac.Core.Conv.convNatChains\000"
.Llit_28:
  .quad 31
  .ascii "Vunac.Core.Conv.convNatLiteral\000"
.Llit_29:
  .quad 31
  .ascii "Vunac.Core.Conv.convNatNeutral\000"
.Llit_30:
  .quad 4
  .ascii "conv"
.Llit_31:
  .quad 31
  .ascii "Vunac.Core.Conv.convNatApplied\000"
.Llit_32:
  .quad 25
  .ascii "Vunac.Core.Conv.convFuel\000"
.Llit_33:
  .quad 29
  .ascii "Vunac.Core.Conv.convBothFuel\000"
.Llit_34:
  .quad 15
  .ascii "Vunac.Core.Conv"
.Llit_35:
  .quad 6
  .ascii "vapp: "
.Llit_36:
  .quad 4
  .ascii " <> "
.Llit_37:
  .quad 5
  .ascii " | x="
.Llit_38:
  .quad 4
  .ascii " x2="
.Llit_39:
  .quad 28
  .ascii "Vunac.Core.Conv.etaLeftFuel\000"
.Llit_40:
  .quad 29
  .ascii "Vunac.Core.Conv.etaRightFuel\000"
.Llit_41:
  .quad 32
  .ascii "Vunac.Core.Conv.convNeutralFuel\000"
.Llit_42:
  .quad 31
  .ascii "Vunac.Core.Conv.convSpinesFuel\000"
.Llit_43:
  .quad 35
  .ascii "Vunac.Core.Conv.convValueListsFuel\000"
.Llit_44:
  .quad 33
  .ascii "Vunac.Core.Conv.convCaseAltsFuel\000"
.Llit_45:
  .quad 31
  .ascii "Vunac.Core.Conv.convBranchFuel\000"
.Llit_46:
  .quad 38
  .ascii "Vunac.Core.Conv.solveMetaHoLegacyFuel\000"
.Llit_47:
  .quad 40
  .ascii "Vunac.Core.Conv.solveMetaHeadLegacyFuel\000"
.Llit_48:
  .quad 33
  .ascii "Vunac.Core.Conv.solveMetaPattern\000"
.Llit_49:
  .quad 30
  .ascii "Vunac.Core.Conv.solveMetaFuel\000"
.Llit_50:
  .quad 9
  .ascii "conv-in: "
.Llit_51:
  .quad 5
  .ascii " |v: "
.Llit_52:
  .quad 2
  .ascii " @"
.Llit_53:
  .quad 22
  .ascii "vuna.counter.core.conv"
.Llit_54:
  .quad 23
  .ascii "vuna.counter.meta.solve"
.section .text
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convFuelBase
vuna_Vunac_x46_Core_x46_Conv_x46_convFuelBase:
  mov rax, 4096
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_sameNeutralAtom
vuna_Vunac_x46_Core_x46_Conv_x46_sameNeutralAtom:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L1
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L3
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-88]
  call rt_str_eq
  test rax, rax
  je .L5
  mov r11, [rbp-56]
  mov r10, [rbp-96]
  xor rax, rax
  cmp r11, r10
  sete al
  jmp .L6
  .L5:
  mov rax, 0
  .L6:
  test rax, rax
  je .L7
  .L6x:
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L9
  mov rax, 1
  jmp .L10
  .L9:
  mov rax, 0
  .L10:
  jmp .L8
  .L7:
  mov rax, 0
  .L8:
  test rax, rax
  je .L11
  .L8x:
  mov rdx, [rbp-104]
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L13
  mov rax, 1
  jmp .L14
  .L13:
  mov rax, 0
  .L14:
  jmp .L12
  .L11:
  mov rax, 0
  .L12:
  jmp .L4
  .L3:
  mov rax, 0
  .L4:
  jmp .L2
  .L1:
  cmp rbx, 1
  jne .L15
  .L1x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 1
  jne .L17
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-176]
  call rt_str_eq
  test rax, rax
  je .L19
  mov rdx, [rbp-152]
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 0
  jne .L21
  mov rax, 1
  jmp .L22
  .L21:
  mov rax, 0
  .L22:
  jmp .L20
  .L19:
  mov rax, 0
  .L20:
  test rax, rax
  je .L23
  .L20x:
  mov rdx, [rbp-184]
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 0
  jne .L25
  mov rax, 1
  jmp .L26
  .L25:
  mov rax, 0
  .L26:
  jmp .L24
  .L23:
  mov rax, 0
  .L24:
  jmp .L18
  .L17:
  mov rax, 0
  .L18:
  jmp .L16
  .L15:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  call rt_trap_case
  .L16:
  .L2:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_fastSame
vuna_Vunac_x46_Core_x46_Conv_x46_fastSame:
  push rbx
  push r12
  push r13
  push r14
  push r15
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1424
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L27:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L28
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L30
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov r11, [rbp-48]
  mov r10, rax
  xor rax, rax
  cmp r11, r10
  sete al
  jmp .L31
  .L30:
  mov rax, 0
  .L31:
  jmp .L29
  .L28:
  cmp rbx, 9
  jne .L32
  .L28x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 9
  jne .L34
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov r11, [rbp-80]
  mov r10, rax
  xor rax, rax
  cmp r11, r10
  sete al
  jmp .L35
  .L34:
  mov rax, 0
  .L35:
  jmp .L33
  .L32:
  cmp rbx, 14
  jne .L36
  .L32x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 14
  jne .L38
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov r11, [rbp-112]
  mov r10, rax
  xor rax, rax
  cmp r11, r10
  sete al
  jmp .L39
  .L38:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Core_x46_Eval_x46_natValueToInt
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L40
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Core_x46_Eval_x46_natValueToInt
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L42
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov r11, [rbp-160]
  mov r10, rax
  xor rax, rax
  cmp r11, r10
  sete al
  jmp .L43
  .L42:
  cmp qword ptr [rbp-176], 0
  jne .L44
  .L42x:
  mov rax, 0
  jmp .L45
  .L44:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, [rbp-176]
  mov rdx, [rbp-168]
  call rt_trap_case
  .L45:
  .L43:
  jmp .L41
  .L40:
  cmp qword ptr [rbp-152], 0
  jne .L46
  .L40x:
  mov rax, 0
  jmp .L47
  .L46:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, [rbp-152]
  mov rdx, [rbp-144]
  call rt_trap_case
  .L47:
  .L41:
  .L39:
  jmp .L37
  .L36:
  cmp rbx, 10
  jne .L48
  .L36x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 10
  jne .L50
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp rt_str_eq
  .L50:
  mov rax, 0
  .L51:
  jmp .L49
  .L48:
  cmp rbx, 13
  jne .L52
  .L48x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 13
  jne .L54
  mov rdx, [rbp-232]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-224]
  movsd xmm0, qword ptr [rax]
  mov rax, [rbp-248]
  movsd xmm1, qword ptr [rax]
  ucomisd xmm0, xmm1
  setnp al
  movzx rax, al
  sete dl
  and rdx, 1
  and rax, rdx
  jmp .L55
  .L54:
  mov rax, 0
  .L55:
  jmp .L53
  .L52:
  cmp rbx, 11
  jne .L56
  .L52x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 11
  jne .L58
  mov rdx, [rbp-264]
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-256]
  test rax, rax
  je .L60
  mov rax, [rbp-280]
  jmp .L61
  .L60:
  mov rax, [rbp-280]
  xor rax, 1
  .L61:
  jmp .L59
  .L58:
  mov rax, 0
  .L59:
  jmp .L57
  .L56:
  cmp rbx, 3
  jne .L62
  .L56x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  cmp qword ptr [rbp-304], 3
  jne .L64
  mov rdx, [rbp-296]
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r15, rax
  cmp r15, 5
  jne .L66
  mov rdx, [rbp-320]
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rax, [rdx+16]
  mov rax, [rbp-336]
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  cmp qword ptr [rbp-360], 3
  jne .L68
  mov rdx, [rbp-352]
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-384], rax
  cmp qword ptr [rbp-384], 1
  jne .L70
  mov rdx, [rbp-376]
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-392]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  jmp .L71
  .L70:
  mov rax, 0
  .L71:
  jmp .L69
  .L68:
  cmp qword ptr [rbp-360], 6
  jne .L72
  .L68x:
  mov rdx, [rbp-352]
  mov rax, [rdx+8]
  mov qword ptr [rbp-408], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-408]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  jmp .L73
  .L72:
  mov rax, 0
  .L73:
  .L69:
  jmp .L67
  .L66:
  cmp r15, 3
  jne .L74
  .L66x:
  mov rdx, [rbp-320]
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-440], rax
  cmp qword ptr [rbp-440], 1
  jne .L76
  mov rdx, [rbp-432]
  mov rax, [rdx+8]
  mov qword ptr [rbp-448], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-448]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L78
  mov rax, 1
  jmp .L79
  .L78:
  mov rdi, [rbp-448]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  .L79:
  jmp .L77
  .L76:
  mov rax, 0
  .L77:
  jmp .L75
  .L74:
  cmp r15, 6
  jne .L80
  .L74x:
  mov rdx, [rbp-320]
  mov rax, [rdx+8]
  mov qword ptr [rbp-464], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-464]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L82
  mov rax, 1
  jmp .L83
  .L82:
  mov rdi, [rbp-464]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  .L83:
  jmp .L81
  .L80:
  cmp r15, 14
  jne .L84
  .L80x:
  mov rdx, [rbp-320]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L85
  .L84:
  mov rax, 0
  .L85:
  .L81:
  .L75:
  .L67:
  test rax, rax
  je .L86
  .L67x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r14, rax
  cmp r14, 5
  jne .L88
  mov rdx, [rbp-488]
  mov rax, [rdx+8]
  mov qword ptr [rbp-504], rax
  mov rax, [rdx+16]
  mov rax, [rbp-504]
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-528], rax
  cmp qword ptr [rbp-528], 3
  jne .L90
  mov rdx, [rbp-520]
  mov rax, [rdx+8]
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-552], rax
  cmp qword ptr [rbp-552], 1
  jne .L92
  mov rdx, [rbp-544]
  mov rax, [rdx+8]
  mov qword ptr [rbp-560], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-560]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  jmp .L93
  .L92:
  mov rax, 0
  .L93:
  jmp .L91
  .L90:
  cmp qword ptr [rbp-528], 6
  jne .L94
  .L90x:
  mov rdx, [rbp-520]
  mov rax, [rdx+8]
  mov qword ptr [rbp-576], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-576]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  jmp .L95
  .L94:
  mov rax, 0
  .L95:
  .L91:
  jmp .L89
  .L88:
  cmp r14, 3
  jne .L96
  .L88x:
  mov rdx, [rbp-488]
  mov rax, [rdx+8]
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-608], rax
  cmp qword ptr [rbp-608], 1
  jne .L98
  mov rdx, [rbp-600]
  mov rax, [rdx+8]
  mov qword ptr [rbp-616], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-616]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L100
  mov rax, 1
  jmp .L101
  .L100:
  mov rdi, [rbp-616]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  .L101:
  jmp .L99
  .L98:
  mov rax, 0
  .L99:
  jmp .L97
  .L96:
  cmp r14, 6
  jne .L102
  .L96x:
  mov rdx, [rbp-488]
  mov rax, [rdx+8]
  mov qword ptr [rbp-632], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-632]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L104
  mov rax, 1
  jmp .L105
  .L104:
  mov rdi, [rbp-632]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  .L105:
  jmp .L103
  .L102:
  cmp r14, 14
  jne .L106
  .L102x:
  mov rdx, [rbp-488]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L107
  .L106:
  mov rax, 0
  .L107:
  .L103:
  .L97:
  .L89:
  jmp .L87
  .L86:
  mov rax, 0
  .L87:
  test rax, rax
  je .L108
  .L87x:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Core_x46_Eval_x46_natValueToInt
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-664], rax
  cmp qword ptr [rbp-664], 1
  jne .L110
  mov rdx, [rbp-656]
  mov rax, [rdx+8]
  mov qword ptr [rbp-672], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Core_x46_Eval_x46_natValueToInt
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-688], rax
  cmp qword ptr [rbp-688], 1
  jne .L112
  mov rdx, [rbp-680]
  mov rax, [rdx+8]
  mov qword ptr [rbp-696], rax
  mov r11, [rbp-672]
  mov r10, rax
  xor rax, rax
  cmp r11, r10
  sete al
  jmp .L113
  .L112:
  cmp qword ptr [rbp-688], 0
  jne .L114
  .L112x:
  mov rax, 0
  jmp .L115
  .L114:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, [rbp-688]
  mov rdx, [rbp-680]
  call rt_trap_case
  .L115:
  .L113:
  jmp .L111
  .L110:
  cmp qword ptr [rbp-664], 0
  jne .L116
  .L110x:
  mov rax, 0
  jmp .L117
  .L116:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, [rbp-664]
  mov rdx, [rbp-656]
  call rt_trap_case
  .L117:
  .L111:
  jmp .L109
  .L108:
  mov rdi, [rbp-288]
  mov rsi, [rbp-312]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_sameNeutralAtom
  .L109:
  jmp .L65
  .L64:
  mov rax, 0
  .L65:
  jmp .L63
  .L62:
  cmp rbx, 6
  jne .L118
  .L62x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-704], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-728], rax
  cmp qword ptr [rbp-728], 6
  jne .L120
  mov rdx, [rbp-720]
  mov rax, [rdx+8]
  mov qword ptr [rbp-736], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-744], rax
  mov rdi, [rbp-704]
  mov rsi, [rbp-736]
  call rt_str_eq
  test rax, rax
  je .L122
  mov rdx, [rbp-712]
  mov rax, [rdx]
  mov qword ptr [rbp-760], rax
  cmp qword ptr [rbp-760], 0
  jne .L124
  mov rax, 1
  jmp .L125
  .L124:
  mov rax, 0
  .L125:
  jmp .L123
  .L122:
  mov rax, 0
  .L123:
  test rax, rax
  je .L126
  .L123x:
  mov rdx, [rbp-744]
  mov rax, [rdx]
  mov qword ptr [rbp-776], rax
  cmp qword ptr [rbp-776], 0
  jne .L128
  mov rax, 1
  jmp .L129
  .L128:
  mov rax, 0
  .L129:
  jmp .L127
  .L126:
  mov rax, 0
  .L127:
  test rax, rax
  je .L130
  .L127x:
  mov rax, 1
  jmp .L131
  .L130:
  mov rdi, [rbp-704]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L132
  mov rax, 1
  jmp .L133x
  .L132:
  mov rdi, [rbp-704]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  .L133:
  test rax, rax
  je .L134
  .L133x:
  mov rdi, [rbp-736]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L136
  mov rax, 1
  jmp .L137
  .L136:
  mov rdi, [rbp-736]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  .L137:
  jmp .L135
  .L134:
  mov rax, 0
  .L135:
  test rax, rax
  je .L138
  .L135x:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Core_x46_Eval_x46_natValueToInt
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-792], rax
  cmp qword ptr [rbp-792], 1
  jne .L140
  mov rdx, [rbp-784]
  mov rax, [rdx+8]
  mov qword ptr [rbp-800], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Core_x46_Eval_x46_natValueToInt
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-816], rax
  cmp qword ptr [rbp-816], 1
  jne .L142
  mov rdx, [rbp-808]
  mov rax, [rdx+8]
  mov qword ptr [rbp-824], rax
  mov r11, [rbp-800]
  mov r10, rax
  xor rax, rax
  cmp r11, r10
  sete al
  jmp .L143
  .L142:
  cmp qword ptr [rbp-816], 0
  jne .L144
  .L142x:
  mov rax, 0
  jmp .L145
  .L144:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, [rbp-816]
  mov rdx, [rbp-808]
  call rt_trap_case
  .L145:
  .L143:
  jmp .L141
  .L140:
  cmp qword ptr [rbp-792], 0
  jne .L146
  .L140x:
  mov rax, 0
  jmp .L147
  .L146:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, [rbp-792]
  mov rdx, [rbp-784]
  call rt_trap_case
  .L147:
  .L141:
  jmp .L139
  .L138:
  mov rax, 0
  .L139:
  .L131:
  jmp .L121
  .L120:
  mov rax, 0
  .L121:
  jmp .L119
  .L118:
  cmp rbx, 5
  jne .L148
  .L118x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-856], rax
  cmp qword ptr [rbp-856], 5
  jne .L150
  mov rdx, [rbp-848]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r13, rax
  cmp r13, 5
  jne .L152
  mov rdx, [rbp-880]
  mov rax, [rdx+8]
  mov qword ptr [rbp-896], rax
  mov rax, [rdx+16]
  mov rax, [rbp-896]
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-920], rax
  cmp qword ptr [rbp-920], 3
  jne .L154
  mov rdx, [rbp-912]
  mov rax, [rdx+8]
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-944], rax
  cmp qword ptr [rbp-944], 1
  jne .L156
  mov rdx, [rbp-936]
  mov rax, [rdx+8]
  mov qword ptr [rbp-952], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-952]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  jmp .L157
  .L156:
  mov rax, 0
  .L157:
  jmp .L155
  .L154:
  cmp qword ptr [rbp-920], 6
  jne .L158
  .L154x:
  mov rdx, [rbp-912]
  mov rax, [rdx+8]
  mov qword ptr [rbp-968], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-968]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  jmp .L159
  .L158:
  mov rax, 0
  .L159:
  .L155:
  jmp .L153
  .L152:
  cmp r13, 3
  jne .L160
  .L152x:
  mov rdx, [rbp-880]
  mov rax, [rdx+8]
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1000], rax
  cmp qword ptr [rbp-1000], 1
  jne .L162
  mov rdx, [rbp-992]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1008], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-1008]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L164
  mov rax, 1
  jmp .L165
  .L164:
  mov rdi, [rbp-1008]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  .L165:
  jmp .L163
  .L162:
  mov rax, 0
  .L163:
  jmp .L161
  .L160:
  cmp r13, 6
  jne .L166
  .L160x:
  mov rdx, [rbp-880]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1024], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-1024]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L168
  mov rax, 1
  jmp .L169
  .L168:
  mov rdi, [rbp-1024]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  .L169:
  jmp .L167
  .L166:
  cmp r13, 14
  jne .L170
  .L166x:
  mov rdx, [rbp-880]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L171
  .L170:
  mov rax, 0
  .L171:
  .L167:
  .L161:
  .L153:
  test rax, rax
  je .L172
  .L153x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 5
  jne .L174
  mov rdx, [rbp-1048]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1064], rax
  mov rax, [rdx+16]
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1088], rax
  cmp qword ptr [rbp-1088], 3
  jne .L176
  mov rdx, [rbp-1080]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1112], rax
  cmp qword ptr [rbp-1112], 1
  jne .L178
  mov rdx, [rbp-1104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1120], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-1120]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  jmp .L179
  .L178:
  mov rax, 0
  .L179:
  jmp .L177
  .L176:
  cmp qword ptr [rbp-1088], 6
  jne .L180
  .L176x:
  mov rdx, [rbp-1080]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1136], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-1136]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  jmp .L181
  .L180:
  mov rax, 0
  .L181:
  .L177:
  jmp .L175
  .L174:
  cmp r12, 3
  jne .L182
  .L174x:
  mov rdx, [rbp-1048]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1168], rax
  cmp qword ptr [rbp-1168], 1
  jne .L184
  mov rdx, [rbp-1160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1176], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-1176]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L186
  mov rax, 1
  jmp .L187
  .L186:
  mov rdi, [rbp-1176]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  .L187:
  jmp .L185
  .L184:
  mov rax, 0
  .L185:
  jmp .L183
  .L182:
  cmp r12, 6
  jne .L188
  .L182x:
  mov rdx, [rbp-1048]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1192], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-1192]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L190
  mov rax, 1
  jmp .L191
  .L190:
  mov rdi, [rbp-1192]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  .L191:
  jmp .L189
  .L188:
  cmp r12, 14
  jne .L192
  .L188x:
  mov rdx, [rbp-1048]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L193
  .L192:
  mov rax, 0
  .L193:
  .L189:
  .L183:
  .L175:
  jmp .L173
  .L172:
  mov rax, 0
  .L173:
  test rax, rax
  je .L194
  .L173x:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Core_x46_Eval_x46_natValueToInt
  mov qword ptr [rbp-1216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1224], rax
  cmp qword ptr [rbp-1224], 1
  jne .L196
  mov rdx, [rbp-1216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1232], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Core_x46_Eval_x46_natValueToInt
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1248], rax
  cmp qword ptr [rbp-1248], 1
  jne .L198
  mov rdx, [rbp-1240]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1256], rax
  mov r11, [rbp-1232]
  mov r10, rax
  xor rax, rax
  cmp r11, r10
  sete al
  jmp .L199
  .L198:
  cmp qword ptr [rbp-1248], 0
  jne .L200
  .L198x:
  mov rax, 0
  jmp .L201
  .L200:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, [rbp-1248]
  mov rdx, [rbp-1240]
  call rt_trap_case
  .L201:
  .L199:
  jmp .L197
  .L196:
  cmp qword ptr [rbp-1224], 0
  jne .L202
  .L196x:
  mov rax, 0
  jmp .L203
  .L202:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, [rbp-1224]
  mov rdx, [rbp-1216]
  call rt_trap_case
  .L203:
  .L197:
  jmp .L195
  .L194:
  mov rax, 0
  .L195:
  jmp .L151
  .L150:
  mov rax, 0
  .L151:
  jmp .L149
  .L148:
  cmp rbx, 1
  jne .L204
  .L148x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, 0
  jmp .L205
  .L204:
  cmp rbx, 2
  jne .L206
  .L204x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L207
  .L206:
  cmp rbx, 4
  jne .L208
  .L206x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L209
  .L208:
  cmp rbx, 7
  jne .L210
  .L208x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L211
  .L210:
  cmp rbx, 8
  jne .L212
  .L210x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, 0
  jmp .L213
  .L212:
  cmp rbx, 12
  jne .L214
  .L212x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L215
  .L214:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  call rt_trap_case
  .L215:
  .L213:
  .L211:
  .L209:
  .L207:
  .L205:
  .L149:
  .L119:
  .L63:
  .L57:
  .L53:
  .L49:
  .L37:
  .L33:
  .L29:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_sameSpineFast
vuna_Vunac_x46_Core_x46_Conv_x46_sameSpineFast:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L216:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L217
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L219
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 4
  jne .L221
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, [rbp-120]
  mov rdx, [rbp-144]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9416
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L223
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_applySpine
  jmp .L224
  .L223:
  cmp qword ptr [rbp-176], 0
  jne .L225
  .L223x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L226
  .L225:
  lea rdi, [rip + .Llit_2]
  add rdi, 8
  mov rsi, [rbp-176]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  call rt_trap_case
  .L226:
  .L224:
  jmp .L222
  .L221:
  mov rax, [rbp-56]
  .L222:
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 4
  jne .L227
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, [rbp-216]
  mov rdx, [rbp-240]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9416
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 1
  jne .L229
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rdi, rax
  mov rsi, [rbp-224]
  mov qword ptr [rbp-224], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_applySpine
  jmp .L230
  .L229:
  cmp qword ptr [rbp-272], 0
  jne .L231
  .L229x:
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  jmp .L232
  .L231:
  lea rdi, [rip + .Llit_2]
  add rdi, 8
  mov rsi, [rbp-272]
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  call rt_trap_case
  .L232:
  .L230:
  jmp .L228
  .L227:
  mov rax, [rbp-88]
  .L228:
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Conv_x46_fastSame
  test rax, rax
  je .L233
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-32], rax
  jmp .L216
  .L233:
  mov rax, 0
  .L234:
  jmp .L220
  .L219:
  mov rax, 0
  .L220:
  jmp .L218
  .L217:
  cmp qword ptr [rbp-48], 0
  jne .L235
  .L217x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  cmp qword ptr [rbp-304], 0
  jne .L237
  mov rax, 1
  jmp .L238
  .L237:
  mov rax, 0
  .L238:
  jmp .L236
  .L235:
  lea rdi, [rip + .Llit_2]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L236:
  .L218:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_fastSameSols
vuna_Vunac_x46_Core_x46_Conv_x46_fastSameSols:
  push rbx
  push r12
  push r13
  push r14
  push r15
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 640
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L239:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 5
  jne .L240
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 5
  jne .L242
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 4
  jne .L244
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, [rbp-120]
  mov rdx, [rbp-144]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9416
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r15, rax
  cmp r15, 1
  jne .L246
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  mov rsi, [rbp-128]
  call vuna_Vunac_x46_Core_x46_Eval_x46_applySpine
  jmp .L247
  .L246:
  test r15, r15
  jne .L248
  .L246x:
  mov rax, [rbp-56]
  jmp .L249
  .L248:
  lea rdi, [rip + .Llit_3]
  add rdi, 8
  mov rsi, r15
  mov rdx, [rbp-168]
  call rt_trap_case
  .L249:
  .L247:
  jmp .L245
  .L244:
  mov rax, [rbp-56]
  .L245:
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 4
  jne .L250
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, [rbp-216]
  mov rdx, [rbp-240]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9416
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r14, rax
  cmp r14, 1
  jne .L252
  mov rdx, [rbp-264]
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rdi, rax
  mov rsi, [rbp-224]
  call vuna_Vunac_x46_Core_x46_Eval_x46_applySpine
  jmp .L253
  .L252:
  test r14, r14
  jne .L254
  .L252x:
  mov rax, [rbp-88]
  jmp .L255
  .L254:
  lea rdi, [rip + .Llit_3]
  add rdi, 8
  mov rsi, r14
  mov rdx, [rbp-264]
  call rt_trap_case
  .L255:
  .L253:
  jmp .L251
  .L250:
  mov rax, [rbp-88]
  .L251:
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Conv_x46_fastSame
  test rax, rax
  je .L256
  mov rax, [rbp-64]
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  cmp qword ptr [rbp-304], 4
  jne .L258
  mov rdx, [rbp-296]
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, [rbp-312]
  mov rdx, [rbp-336]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9416
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r13, rax
  cmp r13, 1
  jne .L260
  mov rdx, [rbp-360]
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rdi, rax
  mov rsi, [rbp-320]
  call vuna_Vunac_x46_Core_x46_Eval_x46_applySpine
  jmp .L261
  .L260:
  test r13, r13
  jne .L262
  .L260x:
  mov rax, [rbp-64]
  jmp .L263
  .L262:
  lea rdi, [rip + .Llit_3]
  add rdi, 8
  mov rsi, r13
  mov rdx, [rbp-360]
  call rt_trap_case
  .L263:
  .L261:
  jmp .L259
  .L258:
  mov rax, [rbp-64]
  .L259:
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-400], rax
  cmp qword ptr [rbp-400], 4
  jne .L264
  mov rdx, [rbp-392]
  mov rax, [rdx+8]
  mov qword ptr [rbp-408], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-432], rax
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, [rbp-408]
  mov rdx, [rbp-432]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9416
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L266
  mov rdx, [rbp-456]
  mov rax, [rdx+8]
  mov qword ptr [rbp-472], rax
  mov rdi, rax
  mov rsi, [rbp-416]
  call vuna_Vunac_x46_Core_x46_Eval_x46_applySpine
  jmp .L267
  .L266:
  test r12, r12
  jne .L268
  .L266x:
  mov rax, [rbp-96]
  jmp .L269
  .L268:
  lea rdi, [rip + .Llit_3]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-456]
  call rt_trap_case
  .L269:
  .L267:
  jmp .L265
  .L264:
  mov rax, [rbp-96]
  .L265:
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-384]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_fastSame
  .L256:
  mov rax, 0
  .L257:
  jmp .L243
  .L242:
  mov rax, 0
  .L243:
  jmp .L241
  .L240:
  cmp qword ptr [rbp-48], 3
  jne .L270
  .L240x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-504], rax
  cmp qword ptr [rbp-504], 3
  jne .L272
  mov rdx, [rbp-496]
  mov rax, [rdx+8]
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L274
  mov rdx, [rbp-520]
  mov rax, [rdx+8]
  mov qword ptr [rbp-536], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-560], rax
  cmp qword ptr [rbp-560], 1
  jne .L276
  mov rdx, [rbp-552]
  mov rax, [rdx+8]
  mov qword ptr [rbp-568], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-536]
  mov rsi, [rbp-568]
  call rt_str_eq
  test rax, rax
  je .L278
  mov rdi, [rbp-16]
  mov rsi, [rbp-544]
  mov rdx, [rbp-576]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_sameSpineFast
  .L278:
  mov rax, 0
  .L279:
  jmp .L277
  .L276:
  mov rax, 0
  .L277:
  jmp .L275
  .L274:
  test rbx, rbx
  jne .L280
  .L274x:
  mov rdx, [rbp-520]
  mov rax, [rdx+8]
  mov qword ptr [rbp-584], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-592], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-616], rax
  cmp qword ptr [rbp-616], 0
  jne .L282
  mov rdx, [rbp-608]
  mov rax, [rdx+8]
  mov qword ptr [rbp-624], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-632], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-584]
  mov rsi, [rbp-624]
  call rt_str_eq
  test rax, rax
  je .L284
  mov r11, [rbp-592]
  mov r10, [rbp-632]
  xor rax, rax
  cmp r11, r10
  sete al
  jmp .L285
  .L284:
  mov rax, 0
  .L285:
  test rax, rax
  je .L286
  .L285x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-600]
  mov rdx, [rbp-640]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_sameSpineFast
  .L286:
  mov rax, 0
  .L287:
  jmp .L283
  .L282:
  mov rax, 0
  .L283:
  jmp .L281
  .L280:
  lea rdi, [rip + .Llit_3]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-520]
  call rt_trap_case
  .L281:
  .L275:
  jmp .L273
  .L272:
  mov rax, 0
  .L273:
  jmp .L271
  .L270:
  mov rax, 0
  .L271:
  .L241:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_sameStuckAt
vuna_Vunac_x46_Core_x46_Conv_x46_sameStuckAt:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L288:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 6
  jne .L289
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 6
  jne .L291
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_str_eq
  test rax, rax
  je .L293
  mov rdi, r12
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, rbx
  mov rcx, [rbp-104]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_sameStuckSpineAt
  .L293:
  mov rax, 0
  .L294:
  jmp .L292
  .L291:
  mov rax, 0
  .L292:
  jmp .L290
  .L289:
  cmp qword ptr [rbp-56], 5
  jne .L295
  .L289x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 5
  jne .L297
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rdi, r12
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, rbx
  mov rcx, [rbp-144]
  call vuna_Vunac_x46_Core_x46_Conv_x46_sameStuckAt
  test rax, rax
  je .L299
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-40], rax
  jmp .L288
  .L299:
  mov rax, 0
  .L300:
  jmp .L298
  .L297:
  mov rax, 0
  .L298:
  jmp .L296
  .L295:
  cmp qword ptr [rbp-56], 3
  jne .L301
  .L295x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 0
  jne .L303
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 3
  jne .L305
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 0
  jne .L307
  mov rdx, [rbp-232]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-256], rax
  mov qword ptr [rbp-232], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-264], rax
  mov r11, [rbp-192]
  sub r11, r12
  mov r10, [rbp-256]
  mov r8, rbx
  sub r10, r8
  xor rax, rax
  cmp r11, r10
  sete al
  test rax, rax
  je .L309
  mov rdi, r12
  mov rsi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, rbx
  mov rcx, [rbp-264]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_sameStuckSpineAt
  .L309:
  mov rax, 0
  .L310:
  jmp .L308
  .L307:
  mov rax, 0
  .L308:
  jmp .L306
  .L305:
  mov rax, 0
  .L306:
  jmp .L304
  .L303:
  cmp qword ptr [rbp-176], 1
  jne .L311
  .L303x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  cmp qword ptr [rbp-296], 3
  jne .L313
  mov rdx, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  cmp qword ptr [rbp-320], 1
  jne .L315
  mov rdx, [rbp-312]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov qword ptr [rbp-312], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rsi, [rbp-328]
  mov qword ptr [rbp-328], 0
  call rt_str_eq
  test rax, rax
  je .L317
  mov rdi, r12
  mov rsi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, rbx
  mov rcx, [rbp-336]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_sameStuckSpineAt
  .L317:
  mov rax, 0
  .L318:
  jmp .L316
  .L315:
  mov rax, 0
  .L316:
  jmp .L314
  .L313:
  mov rax, 0
  .L314:
  jmp .L312
  .L311:
  lea rdi, [rip + .Llit_4]
  add rdi, 8
  mov rsi, [rbp-176]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  call rt_trap_case
  .L312:
  .L304:
  jmp .L302
  .L301:
  mov rax, 0
  .L302:
  .L296:
  .L290:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_sameStuckSpineAt
vuna_Vunac_x46_Core_x46_Conv_x46_sameStuckSpineAt:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L319:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L320
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L322
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdi, r12
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, rbx
  mov rcx, [rbp-96]
  call vuna_Vunac_x46_Core_x46_Conv_x46_sameStuckAt
  test rax, rax
  je .L324
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-40], rax
  jmp .L319
  .L324:
  mov rax, 0
  .L325:
  jmp .L323
  .L322:
  mov rax, 0
  .L323:
  jmp .L321
  .L320:
  cmp qword ptr [rbp-56], 0
  jne .L326
  .L320x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L328
  mov rax, 1
  jmp .L329
  .L328:
  mov rax, 0
  .L329:
  jmp .L327
  .L326:
  lea rdi, [rip + .Llit_5]
  add rdi, 8
  mov rsi, [rbp-56]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_trap_case
  .L327:
  .L321:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_stuckPairFind
vuna_Vunac_x46_Core_x46_Conv_x46_stuckPairFind:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L330:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L331
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov r11, rbx
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-104]
  mov rdx, r11
  mov rcx, rax
  call vuna_Vunac_x46_Core_x46_Conv_x46_sameStuckAt
  test rax, rax
  je .L333
  mov rax, [rbp-64]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-152], rax
  mov r11, rbx
  mov rax, [rbp-40]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-152]
  mov rdx, r11
  mov rcx, rax
  call vuna_Vunac_x46_Core_x46_Conv_x46_sameStuckAt
  jmp .L334
  .L333:
  mov rax, 0
  .L334:
  test rax, rax
  je .L335
  .L334x:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  jmp .L336
  .L335:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L330
  .L336:
  jmp .L332
  .L331:
  cmp qword ptr [rbp-56], 0
  jne .L337
  .L331x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L338
  .L337:
  lea rdi, [rip + .Llit_6]
  add rdi, 8
  mov rsi, [rbp-56]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_trap_case
  .L338:
  .L332:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_stuckPairSeen
vuna_Vunac_x46_Core_x46_Conv_x46_stuckPairSeen:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L339:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  call vuna_Vunac_x46_Core_x46_Conv_x46_stuckPairFind
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L340
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_size
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_eq_int
  .L340:
  test rbx, rbx
  jne .L342
  .L340x:
  mov rax, 0
  jmp .L343
  .L342:
  lea rdi, [rip + .Llit_7]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-56]
  call rt_trap_case
  .L343:
  .L341:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L344:
  mov rdi, 0
  call rt_obs_level
  mov qword ptr [rbp-40], rax
  mov rax, 3
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L345
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-56], rax
  mov rax, 1
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_obs_counter
  jmp .L346
  .L345:
  mov rax, 0
  .L346:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Core_x46_Eval_x46_showValueAt
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Core_x46_Eval_x46_showValueAt
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcTypeMismatchNoLoc
.globl vuna_Vunac_x46_Core_x46_Conv_x46_metaCreatedDepth
vuna_Vunac_x46_Core_x46_Conv_x46_metaCreatedDepth:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L347:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_depthInRuns
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L348
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L349
  .L348:
  test rbx, rbx
  jne .L350
  .L348x:
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-112]
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_11]
  mov rsi, rax
  mov rdi, [rbp-112]
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-32]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-112]
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_12]
  mov rsi, rax
  mov rdi, [rbp-112]
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icInternal
  .L350:
  lea rdi, [rip + .Llit_9]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-72]
  call rt_trap_case
  .L351:
  .L349:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_memLevel
vuna_Vunac_x46_Core_x46_Conv_x46_memLevel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L352:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L353
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  cmp rax, rbx
  jne .L355
  mov rax, 1
  jmp .L356
  .L355:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L352
  .L356:
  jmp .L354
  .L353:
  cmp qword ptr [rbp-40], 0
  jne .L357
  .L353x:
  mov rax, 0
  jmp .L358
  .L357:
  lea rdi, [rip + .Llit_13]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L358:
  .L354:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_termScopedTo
vuna_Vunac_x46_Core_x46_Conv_x46_termScopedTo:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 736
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov r12, rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L359:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 15
  jne .L360
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rdi, r13
  mov rsi, r12
  mov rdx, rbx
  mov rcx, [rbp-40]
  mov r8, [rbp-72]
  call vuna_Vunac_x46_Core_x46_Conv_x46_termScopedTo
  test rax, rax
  je .L362
  mov rdi, r13
  mov rsi, r12
  mov rdx, rbx
  mov rcx, [rbp-40]
  mov r8, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_termScopedTo
  jmp .L363
  .L362:
  mov rax, 0
  .L363:
  test rax, rax
  je .L364
  .L363x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-48], rax
  jmp .L359
  .L364:
  mov rax, 0
  .L365:
  jmp .L361
  .L360:
  cmp qword ptr [rbp-64], 14
  jne .L366
  .L360x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L367
  .L366:
  cmp qword ptr [rbp-64], 16
  jne .L368
  .L366x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L369
  .L368:
  cmp qword ptr [rbp-64], 13
  jne .L370
  .L368x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L371
  .L370:
  cmp qword ptr [rbp-64], 18
  jne .L372
  .L370x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L373
  .L372:
  cmp qword ptr [rbp-64], 12
  jne .L374
  .L372x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L375
  .L374:
  cmp qword ptr [rbp-64], 9
  jne .L376
  .L374x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdi, r13
  mov rsi, r12
  mov rdx, rbx
  mov rcx, [rbp-40]
  mov r8, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_termScopedTo
  test rax, rax
  je .L378
  mov rdi, r13
  mov rsi, r12
  mov rdx, rbx
  mov rcx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov r8, [rbp-144]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_altsScopedTo
  .L378:
  mov rax, 0
  .L379:
  jmp .L377
  .L376:
  cmp qword ptr [rbp-64], 11
  jne .L380
  .L376x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-168], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-184], rax
  mov rdi, r13
  mov rsi, r12
  mov rdx, rbx
  mov rcx, [rbp-40]
  mov r8, [rbp-152]
  call vuna_Vunac_x46_Core_x46_Conv_x46_termScopedTo
  test rax, rax
  je .L382
  mov qword ptr [rbp-192], rbx
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-200], rax
  mov rdi, rax
  call rt_nat_from_int
  mov qword ptr [rbp-208], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-216], rax
  mov rdi, rbx
  mov rsi, rax
  call rt_add
  mov rbx, rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-48], rax
  jmp .L359
  .L382:
  mov rax, 0
  .L383:
  jmp .L381
  .L380:
  cmp qword ptr [rbp-64], 10
  jne .L384
  .L380x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-48], rax
  jmp .L359
  .L384:
  cmp qword ptr [rbp-64], 17
  jne .L386
  .L384x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 1
  jne .L388
  mov rdx, [rbp-280]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  mov qword ptr [rbp-312], 0
  mov rax, [rdx+8]
  mov rdi, r13
  mov rsi, r12
  mov rdx, rbx
  mov rcx, [rbp-40]
  mov r8, [rbp-320]
  mov qword ptr [rbp-320], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_termScopedTo
  test rax, rax
  je .L390
  mov rdi, r13
  mov rsi, r12
  mov rdx, rbx
  mov rcx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov r8, [rbp-304]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_argsScopedTo
  .L390:
  mov rax, 0
  .L391:
  jmp .L389
  .L388:
  cmp qword ptr [rbp-288], 0
  jne .L392
  .L388x:
  mov rax, 1
  jmp .L393
  .L392:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-288]
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  call rt_trap_case
  .L393:
  .L389:
  jmp .L387
  .L386:
  cmp qword ptr [rbp-64], 8
  jne .L394
  .L386x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  cmp qword ptr [rbp-360], 1
  jne .L396
  mov rdx, [rbp-352]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov qword ptr [rbp-352], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-392], rax
  mov qword ptr [rbp-384], 0
  mov rax, [rdx+8]
  mov rdi, r13
  mov rsi, r12
  mov rdx, rbx
  mov rcx, [rbp-40]
  mov r8, [rbp-392]
  mov qword ptr [rbp-392], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_termScopedTo
  test rax, rax
  je .L398
  mov rdi, r13
  mov rsi, r12
  mov rdx, rbx
  mov rcx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov r8, [rbp-376]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_argsScopedTo
  .L398:
  mov rax, 0
  .L399:
  jmp .L397
  .L396:
  cmp qword ptr [rbp-360], 0
  jne .L400
  .L396x:
  mov rax, 1
  jmp .L401
  .L400:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-360]
  mov rdx, [rbp-352]
  mov qword ptr [rbp-352], 0
  call rt_trap_case
  .L401:
  .L397:
  jmp .L395
  .L394:
  cmp qword ptr [rbp-64], 7
  jne .L402
  .L394x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-432], rax
  cmp qword ptr [rbp-432], 1
  jne .L404
  mov rdx, [rbp-424]
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
  mov qword ptr [rbp-424], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-464], rax
  mov qword ptr [rbp-456], 0
  mov rax, [rdx+8]
  mov rdi, r13
  mov rsi, r12
  mov rdx, rbx
  mov rcx, [rbp-40]
  mov r8, [rbp-464]
  mov qword ptr [rbp-464], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_termScopedTo
  test rax, rax
  je .L406
  mov rdi, r13
  mov rsi, r12
  mov rdx, rbx
  mov rcx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov r8, [rbp-448]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_argsScopedTo
  .L406:
  mov rax, 0
  .L407:
  jmp .L405
  .L404:
  cmp qword ptr [rbp-432], 0
  jne .L408
  .L404x:
  mov rax, 1
  jmp .L409
  .L408:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-432]
  mov rdx, [rbp-424]
  mov qword ptr [rbp-424], 0
  call rt_trap_case
  .L409:
  .L405:
  jmp .L403
  .L402:
  cmp qword ptr [rbp-64], 6
  jne .L410
  .L402x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-488], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rdi, r13
  mov rsi, r12
  mov rdx, rbx
  mov rcx, [rbp-40]
  mov r8, [rbp-480]
  call vuna_Vunac_x46_Core_x46_Conv_x46_termScopedTo
  test rax, rax
  je .L412
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-48], rax
  jmp .L359
  .L412:
  mov rax, 0
  .L413:
  jmp .L411
  .L410:
  cmp qword ptr [rbp-64], 5
  jne .L414
  .L410x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-528], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-560], rax
  cmp qword ptr [rbp-560], 1
  jne .L416
  mov rdx, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-592], rax
  mov rax, [rdx+16]
  mov rax, [rbp-592]
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-616], rax
  cmp qword ptr [rbp-616], 0
  jne .L418
  mov rax, 1
  jmp .L419
  .L418:
  cmp qword ptr [rbp-616], 1
  jne .L420
  .L418x:
  mov rdx, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-624], rax
  mov rdi, r13
  mov rsi, r12
  mov rdx, rbx
  mov rcx, [rbp-40]
  mov r8, rax
  call vuna_Vunac_x46_Core_x46_Conv_x46_termScopedTo
  jmp .L421
  .L420:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-616]
  mov rdx, [rbp-608]
  mov qword ptr [rbp-608], 0
  call rt_trap_case
  .L421:
  .L419:
  jmp .L417
  .L416:
  cmp qword ptr [rbp-560], 0
  jne .L422
  .L416x:
  mov rax, 1
  jmp .L423
  .L422:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-560]
  mov rdx, [rbp-552]
  mov qword ptr [rbp-552], 0
  call rt_trap_case
  .L423:
  .L417:
  test rax, rax
  je .L424
  .L417x:
  add rbx, 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-48], rax
  jmp .L359
  .L424:
  mov rax, 0
  .L425:
  jmp .L415
  .L414:
  cmp qword ptr [rbp-64], 4
  jne .L426
  .L414x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-664], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-672], rax
  mov rdi, r13
  mov rsi, r12
  mov rdx, rbx
  mov rcx, [rbp-40]
  mov r8, [rbp-664]
  call vuna_Vunac_x46_Core_x46_Conv_x46_termScopedTo
  test rax, rax
  je .L428
  add rbx, 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-48], rax
  jmp .L359
  .L428:
  mov rax, 0
  .L429:
  jmp .L427
  .L426:
  cmp qword ptr [rbp-64], 3
  jne .L430
  .L426x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L431
  .L430:
  cmp qword ptr [rbp-64], 2
  jne .L432
  .L430x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L433
  .L432:
  cmp qword ptr [rbp-64], 1
  jne .L434
  .L432x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L435
  .L434:
  cmp qword ptr [rbp-64], 0
  jne .L436
  .L434x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-712], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov rax, [rbp-712]
  test rax, rax
  jge .L438
  mov rax, 0
  jmp .L439
  .L438:
  mov rax, [rbp-712]
  cmp rax, rbx
  jge .L440
  mov rax, 1
  jmp .L441
  .L440:
  mov rax, r12
  add rax, rbx
  sub rax, 1
  mov r11, [rbp-712]
  sub rax, r11
  mov qword ptr [rbp-728], rax
  test rax, rax
  jl .L442
  cmp rax, r13
  jge .L444
  mov rax, 1
  jmp .L445
  .L444:
  mov rdi, [rbp-728]
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_memLevel
  .L445:
  jmp .L443
  .L442:
  mov rax, 0
  .L443:
  .L441:
  .L439:
  jmp .L437
  .L436:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-64]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_trap_case
  .L437:
  .L435:
  .L433:
  .L431:
  .L427:
  .L415:
  .L411:
  .L403:
  .L395:
  .L387:
  .L385:
  .L381:
  .L377:
  .L375:
  .L373:
  .L371:
  .L369:
  .L367:
  .L361:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_argsScopedTo
vuna_Vunac_x46_Core_x46_Conv_x46_argsScopedTo:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov r12, rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L446:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L447
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rax, [rdx+8]
  mov rdi, r13
  mov rsi, r12
  mov rdx, rbx
  mov rcx, [rbp-40]
  mov r8, [rbp-96]
  call vuna_Vunac_x46_Core_x46_Conv_x46_termScopedTo
  test rax, rax
  je .L449
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-48], rax
  jmp .L446
  .L449:
  mov rax, 0
  .L450:
  jmp .L448
  .L447:
  cmp qword ptr [rbp-64], 0
  jne .L451
  .L447x:
  mov rax, 1
  jmp .L452
  .L451:
  lea rdi, [rip + .Llit_15]
  add rdi, 8
  mov rsi, [rbp-64]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_trap_case
  .L452:
  .L448:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_altsScopedTo
vuna_Vunac_x46_Core_x46_Conv_x46_altsScopedTo:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov r12, rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L453:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L454
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], r13
  mov qword ptr [rbp-96], r12
  mov qword ptr [rbp-104], rbx
  mov rax, [rbp-72]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rdx+16]
  mov rax, [rbp-128]
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  call rt_nat_from_int
  mov qword ptr [rbp-160], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-168], rax
  mov rdi, rbx
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rdi, r13
  mov rsi, r12
  mov rdx, [rbp-176]
  mov rcx, [rbp-184]
  mov r8, rax
  call vuna_Vunac_x46_Core_x46_Conv_x46_termScopedTo
  test rax, rax
  je .L456
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-48], rax
  jmp .L453
  .L456:
  mov rax, 0
  .L457:
  jmp .L455
  .L454:
  cmp qword ptr [rbp-64], 0
  jne .L458
  .L454x:
  mov rax, 1
  jmp .L459
  .L458:
  lea rdi, [rip + .Llit_16]
  add rdi, 8
  mov rsi, [rbp-64]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_trap_case
  .L459:
  .L455:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_patternSpineOf
vuna_Vunac_x46_Core_x46_Conv_x46_patternSpineOf:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L460:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L461
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 3
  jne .L463
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L465
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-80], 0
  mov rdx, [rdx+24]
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L467
  mov rax, 1
  jmp .L468x
  .L467:
  mov rax, 0
  .L468:
  test rax, rax
  je .L469
  .L468x:
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_patternSpineOf
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L471
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Conv_x46_memLevel
  test rax, rax
  je .L473
  lea rax, [rip + rt_zero_ctor]
  jmp .L474
  .L473:
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L474:
  jmp .L472
  .L471:
  test rbx, rbx
  jne .L475
  .L471x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L476
  .L475:
  lea rdi, [rip + .Llit_17]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  call rt_trap_case
  .L476:
  .L472:
  jmp .L470
  .L469:
  lea rax, [rip + rt_zero_ctor]
  .L470:
  jmp .L466
  .L465:
  lea rax, [rip + rt_zero_ctor]
  .L466:
  jmp .L464
  .L463:
  lea rax, [rip + rt_zero_ctor]
  .L464:
  jmp .L462
  .L461:
  test r12, r12
  jne .L477
  .L461x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  jmp .L478
  .L477:
  lea rdi, [rip + .Llit_17]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L478:
  .L462:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_levelPosGo
vuna_Vunac_x46_Core_x46_Conv_x46_levelPosGo:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  .L479:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L480
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  cmp rax, r12
  jne .L482
  mov qword ptr [rbp-72], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rdx+8], rbx
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L483
  .L482:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  add rbx, 1
  jmp .L479
  .L483:
  jmp .L481
  .L480:
  cmp qword ptr [rbp-48], 0
  jne .L484
  .L480x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L485
  .L484:
  lea rdi, [rip + .Llit_18]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L485:
  .L481:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_spineLevels
vuna_Vunac_x46_Core_x46_Conv_x46_spineLevels:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L486:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L487
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_spineLevels
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L488
  .L487:
  test rbx, rbx
  jne .L489
  .L487x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L490
  .L489:
  lea rdi, [rip + .Llit_19]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L490:
  .L488:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody_lam496
vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody_lam496:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+16]
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-208], rax
  mov rdi, rax
  mov qword ptr [rbp-208], 0
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-216], rax
  mov rdi, rax
  mov qword ptr [rbp-216], 0
  call rt_nat_from_int
  mov qword ptr [rbp-224], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov rdx, [rbp-160]
  mov rcx, [rbp-240]
  mov r8, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov r9, rax
  mov qword ptr [rbp-288], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody_lam499
vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody_lam499:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rax, rsi
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, [rbp-88]
  mov r8, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov r9, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  mov qword ptr [rbp-128], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody
vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody:
  push rbx
  push r12
  push r13
  push r14
  push r15
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 976
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov r14, rsi
  mov r13, rdx
  mov rbx, rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L491:
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r15, rax
  cmp r15, 15
  jne .L492
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rdi, r12
  mov rsi, r14
  mov rdx, r13
  mov rcx, rbx
  mov r8, [rbp-48]
  mov r9, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody
  mov qword ptr [rbp-104], rax
  mov rdi, r12
  mov rsi, r14
  mov rdx, r13
  mov rcx, rbx
  mov r8, [rbp-48]
  mov r9, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody
  mov qword ptr [rbp-112], rax
  mov rdi, r12
  mov rsi, r14
  mov rdx, r13
  mov rcx, rbx
  mov r8, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov r9, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody
  mov qword ptr [rbp-120], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L493
  .L492:
  cmp r15, 9
  jne .L494
  .L492x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdi, r12
  mov rsi, r14
  mov rdx, r13
  mov rcx, rbx
  mov r8, [rbp-48]
  mov r9, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody
  mov qword ptr [rbp-152], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody_lam496]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov qword ptr [rdx+16], r12
  mov qword ptr [rdx+24], r14
  mov qword ptr [rdx+32], r13
  mov qword ptr [rdx+40], rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, rax
  mov qword ptr [rbp-176], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L495
  .L494:
  cmp r15, 7
  jne .L497
  .L494x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-216], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-224], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody_lam499]
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov qword ptr [rdx+16], r12
  mov qword ptr [rdx+24], r14
  mov qword ptr [rdx+32], r13
  mov qword ptr [rdx+40], rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rsi, rax
  mov qword ptr [rbp-240], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  jmp .L498
  .L497:
  cmp r15, 6
  jne .L500
  .L497x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-272], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-280], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-288], rax
  mov rdi, r12
  mov rsi, r14
  mov rdx, r13
  mov rcx, rbx
  mov r8, [rbp-48]
  mov r9, [rbp-264]
  mov qword ptr [rbp-264], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody
  mov qword ptr [rbp-296], rax
  mov rdi, r12
  mov rsi, r14
  mov rdx, r13
  mov rcx, rbx
  mov r8, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov r9, [rbp-272]
  mov qword ptr [rbp-272], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-320], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-328], 0
  jmp .L501
  .L500:
  cmp r15, 5
  jne .L502
  .L500x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-344], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-352], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-360], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-384], rax
  cmp qword ptr [rbp-384], 1
  jne .L504
  mov rdx, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-408], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov qword ptr [rbp-400], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-440], rax
  cmp qword ptr [rbp-440], 0
  jne .L506
  lea rax, [rip + rt_zero_ctor]
  jmp .L507
  .L506:
  cmp qword ptr [rbp-440], 1
  jne .L508
  .L506x:
  mov rdx, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-448], rax
  mov rdi, r12
  mov rsi, r14
  mov rdx, r13
  mov rcx, rbx
  mov r8, [rbp-48]
  mov r9, rax
  mov qword ptr [rbp-448], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-464], 0
  jmp .L509
  .L508:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-440]
  mov rdx, [rbp-432]
  mov qword ptr [rbp-432], 0
  call rt_trap_case
  .L509:
  .L507:
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-488], rax
  cmp qword ptr [rbp-488], 0
  jne .L510
  lea rax, [rip + rt_zero_ctor]
  jmp .L511
  .L510:
  cmp qword ptr [rbp-488], 1
  jne .L512
  .L510x:
  mov rdx, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov r11, r12
  mov r10, r14
  mov qword ptr [rbp-520], r13
  mov rax, rbx
  add rax, 1
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-544], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, r13
  mov rcx, [rbp-528]
  mov r8, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov r9, rax
  mov qword ptr [rbp-544], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-560], 0
  jmp .L513
  .L512:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-488]
  mov rdx, [rbp-480]
  mov qword ptr [rbp-480], 0
  call rt_trap_case
  .L513:
  .L511:
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-592], rax
  call rt_alloc32
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdx, [rbp-600]
  mov qword ptr [rdx], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-608], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-616], 0
  jmp .L505
  .L504:
  cmp qword ptr [rbp-384], 0
  jne .L514
  .L504x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L515
  .L514:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-384]
  mov rdx, [rbp-376]
  mov qword ptr [rbp-376], 0
  call rt_trap_case
  .L515:
  .L505:
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-656], rax
  mov r11, r12
  mov r10, r14
  mov qword ptr [rbp-680], r13
  mov rax, rbx
  add rax, 1
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-704], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, r13
  mov rcx, [rbp-688]
  mov r8, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov r9, rax
  mov qword ptr [rbp-704], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody
  mov qword ptr [rbp-712], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-720], 0
  jmp .L503
  .L502:
  cmp r15, 4
  jne .L516
  .L502x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-728], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-736], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-744], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-752], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-784], rax
  mov rdi, r12
  mov rsi, r14
  mov rdx, r13
  mov rcx, rbx
  mov r8, [rbp-48]
  mov r9, [rbp-752]
  mov qword ptr [rbp-752], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody
  mov qword ptr [rbp-792], rax
  mov r11, r12
  mov r10, r14
  mov qword ptr [rbp-816], r13
  mov rax, rbx
  add rax, 1
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-832], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-840], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, r13
  mov rcx, [rbp-824]
  mov r8, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov r9, rax
  mov qword ptr [rbp-840], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody
  mov qword ptr [rbp-848], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-776]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-856], 0
  jmp .L517
  .L516:
  test r15, r15
  jne .L518
  .L516x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-864], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-872], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-872]
  cmp rax, rbx
  jge .L520
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L521
  .L520:
  mov rax, r13
  add rax, rbx
  sub rax, 1
  mov r11, [rbp-872]
  sub rax, r11
  mov qword ptr [rbp-888], rax
  mov rdi, rax
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_levelPosGo
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-904], rax
  cmp qword ptr [rbp-904], 1
  jne .L522
  mov rdx, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov qword ptr [rbp-920], rax
  mov rax, rbx
  add rax, r12
  sub rax, 1
  mov r11, [rbp-912]
  sub rax, r11
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-936], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-928]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-944], 0
  jmp .L523
  .L522:
  cmp qword ptr [rbp-904], 0
  jne .L524
  .L522x:
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-872]
  add rax, r12
  mov qword ptr [rbp-960], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-968], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-960]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-976], 0
  jmp .L525
  .L524:
  lea rdi, [rip + .Llit_20]
  add rdi, 8
  mov rsi, [rbp-904]
  mov rdx, [rbp-896]
  mov qword ptr [rbp-896], 0
  call rt_trap_case
  .L525:
  .L523:
  .L521:
  jmp .L519
  .L518:
  mov rax, [rbp-56]
  .L519:
  .L517:
  .L503:
  .L501:
  .L498:
  .L495:
  .L493:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_wrapPatternLams
vuna_Vunac_x46_Core_x46_Conv_x46_wrapPatternLams:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L526:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L527
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-112], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_wrapPatternLams
  mov qword ptr [rbp-128], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L528
  .L527:
  test rbx, rbx
  jne .L529
  .L527x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L530
  .L529:
  lea rdi, [rip + .Llit_21]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L530:
  .L528:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_patternEnv
vuna_Vunac_x46_Core_x46_Conv_x46_patternEnv:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  .L531:
  test rbx, rbx
  jg .L532
  .L531x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L533
  .L532:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-32], rax
  cmp rax, [rbp-16]
  jge .L534
  jmp .L535
  .L534:
  mov rax, 0
  .L535:
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Conv_x46_patternEnv
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L533:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_patternSolution
vuna_Vunac_x46_Core_x46_Conv_x46_patternSolution:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L536:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L537
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rax, [rdx+8]
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-120], rdx
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Core_x46_Conv_x46_patternEnv
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-40]
  call vuna_Vunac_x46_Core_x46_Conv_x46_wrapPatternLams
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-152], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L538
  .L537:
  test rbx, rbx
  jne .L539
  .L537x:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Core_x46_Conv_x46_patternEnv
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_eval
  .L539:
  lea rdi, [rip + .Llit_23]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-48]
  call rt_trap_case
  .L540:
  .L538:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaEmptyStore
vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaEmptyStore:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov r13, rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L541:
  mov rdi, rbx
  mov rsi, [rbp-16]
  mov rdx, r13
  call vuna_Vunac_x46_Core_x46_Conv_x46_metaCreatedDepth
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L542
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L543
  .L542:
  test r12, r12
  jne .L544
  .L542x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_quote]
  mov qword ptr [rbp-96], rax
  mov r11, r13
  mov rax, [rbp-40]
  mov qword ptr [rbp-112], rax
  mov rsi, r11
  mov rdx, rax
  mov rdi, [rbp-96]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_metaAt_3]
  mov qword ptr [rbp-128], rax
  mov qword ptr [rbp-136], rbx
  mov rax, [rax+8]
  cmp rax, 1
  jne .L546
  mov rsi, rbx
  mov rdi, [rbp-128]
  mov r11, [rdi]
  call r11
  jmp .L547
  .L546:
  sub rsp, 8
  mov rax, [rbp-136]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-128]
  call rt_apply
  add rsp, 16
  .L547:
  mov qword ptr [rbp-144], rax
  mov rax, 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov rdx, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L548
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 45
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-184], rdx
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1NoLoc
  .L548:
  mov rax, [rbp-88]
  mov qword ptr [rbp-200], rax
  mov r11, r13
  mov rax, 0
  mov qword ptr [rbp-216], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-200]
  mov rsi, r11
  mov rdx, [rbp-216]
  mov rcx, [rbp-224]
  mov r8, rax
  call vuna_Vunac_x46_Core_x46_Conv_x46_termScopedTo
  test rax, rax
  je .L550
  mov rdi, rbx
  mov rsi, [rbp-40]
  mov rdx, [rbp-16]
  call vuna_Vunac_x46_Core_x46_Term_x46_solsCons
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L551
  .L550:
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 43
  mov rax, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-272], rdx
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1NoLoc
  .L551:
  .L549:
  jmp .L545
  .L544:
  lea rdi, [rip + .Llit_24]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-48]
  call rt_trap_case
  .L545:
  .L543:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaEmpty
vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaEmpty:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov r12, rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L552:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 4
  jne .L553
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L555
  mov rax, [rbp-64]
  cmp rax, rbx
  jne .L557
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L558
  .L557:
  mov rdi, [rbp-16]
  mov rsi, r12
  mov rdx, rbx
  mov rcx, [rbp-40]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaEmptyStore
  .L558:
  jmp .L556
  .L555:
  mov rdi, [rbp-16]
  mov rsi, r12
  mov rdx, rbx
  mov rcx, [rbp-40]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaEmptyStore
  .L556:
  jmp .L554
  .L553:
  mov rdi, [rbp-16]
  mov rsi, r12
  mov rdx, rbx
  mov rcx, [rbp-40]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaEmptyStore
  .L554:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_splitAtVals
vuna_Vunac_x46_Core_x46_Conv_x46_splitAtVals:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L559:
  mov rax, [rbp-16]
  test rax, rax
  jne .L560
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  jmp .L561
  .L560:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L562
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_splitAtVals
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  jmp .L563
  .L562:
  test rbx, rbx
  jne .L564
  .L562x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-176], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L565
  .L564:
  lea rdi, [rip + .Llit_26]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_trap_case
  .L565:
  .L563:
  .L561:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convNatChains
vuna_Vunac_x46_Core_x46_Conv_x46_convNatChains:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov r13, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+48]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+56]
  mov qword ptr [rbp-72], rax
  .L566:
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Core_x46_Eval_x46_natValueToInt
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L567
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Core_x46_Eval_x46_natValueToInt
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L569
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-96]
  cmp rax, [rbp-120]
  jne .L571
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L572
  .L571:
  mov rdi, r13
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L572:
  jmp .L570
  .L569:
  test rbx, rbx
  jne .L573
  .L569x:
  mov rax, [rbp-72]
  sub rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-160], rax
  mov r11, r13
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rcx, r11
  mov r8, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convValueListsFuel
  .L573:
  lea rdi, [rip + .Llit_27]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  call rt_trap_case
  .L574:
  .L570:
  jmp .L568
  .L567:
  test r12, r12
  jne .L575
  .L567x:
  mov rax, [rbp-72]
  sub rax, 1
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-208], rax
  mov r11, r13
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rcx, r11
  mov r8, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convValueListsFuel
  .L575:
  lea rdi, [rip + .Llit_27]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_trap_case
  .L576:
  .L568:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convNatLiteral
vuna_Vunac_x46_Core_x46_Conv_x46_convNatLiteral:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov r13, rcx
  mov rbx, r8
  mov qword ptr [rbp-56], r9
  .L577:
  mov rdi, [rbp-56]
  call vuna_Vunac_x46_Core_x46_NatView_x46_natView
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov r12, [rdx]
  test r12, r12
  jne .L578
  test rbx, rbx
  jne .L580
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L581
  .L580:
  mov qword ptr [rbp-96], r13
  mov qword ptr [rbp-104], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov qword ptr [rdx+8], rbx
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-128], rax
  mov rdi, r13
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L581:
  jmp .L579
  .L578:
  cmp r12, 1
  jne .L582
  .L578x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  test rbx, rbx
  jg .L584
  mov qword ptr [rbp-144], r13
  mov qword ptr [rbp-152], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov qword ptr [rdx+8], rbx
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-176], rax
  mov rdi, r13
  mov rsi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L584:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-200], rax
  mov qword ptr [rbp-208], r13
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rcx, r13
  mov r8, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
  .L582:
  cmp r12, 2
  jne .L586
  .L582x:
  mov qword ptr [rbp-248], r13
  mov qword ptr [rbp-256], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov qword ptr [rdx+8], rbx
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-280], rax
  mov rdi, r13
  mov rsi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L586:
  lea rdi, [rip + .Llit_28]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_trap_case
  .L587:
  .L583:
  .L579:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convNatNeutral
vuna_Vunac_x46_Core_x46_Conv_x46_convNatNeutral:
  push rbx
  push r12
  push r13
  push r14
  push r15
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 496
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rbx, rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+64]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+72]
  mov qword ptr [rbp-72], rax
  .L588:
  mov rdi, [rbp-64]
  call vuna_Vunac_x46_Core_x46_Eval_x46_natValueToInt
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r15, rax
  cmp r15, 1
  jne .L589
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  call vuna_Vunac_x46_Core_x46_Eval_x46_natValueToInt
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r14, rax
  cmp r14, 1
  jne .L591
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-96]
  cmp rax, [rbp-120]
  jne .L593
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L594
  .L593:
  mov rdi, rbx
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L594:
  jmp .L592
  .L591:
  test r14, r14
  jne .L595
  .L591x:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-160], rax
  mov r11, rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp+64], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp+72], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rcx, r11
  mov r8, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov r9, [rbp-184]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convNeutralFuel
  .L595:
  lea rdi, [rip + .Llit_29]
  add rdi, 8
  mov rsi, r14
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  call rt_trap_case
  .L596:
  .L592:
  jmp .L590
  .L589:
  test r15, r15
  jne .L597
  .L589x:
  mov r11, r12
  sub r11, 1
  mov r10, 0
  xor rax, rax
  cmp r11, r10
  setle al
  test rax, rax
  je .L599
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, rax
  mov qword ptr [rbp-216], 0
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuelDiag
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  jmp .L600
  .L599:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r13, rax
  test r13, r13
  jne .L601
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-264], rax
  mov qword ptr [rbp-240], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 0
  jne .L603
  mov rdx, [rbp-280]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-304], rax
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-264]
  cmp rax, [rbp-304]
  jne .L605
  mov rax, r12
  sub rax, 2
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-336], rax
  mov r11, rbx
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp+64], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp+72], rax
  mov rdi, [rbp-320]
  mov rsi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rcx, r11
  mov r8, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov r9, [rbp-360]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convSpinesFuel
  .L605:
  mov rdi, rbx
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L603:
  mov rdi, rbx
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L604:
  jmp .L602
  .L601:
  cmp r13, 1
  jne .L607
  .L601x:
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov qword ptr [rbp-240], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-408], rax
  cmp qword ptr [rbp-408], 1
  jne .L609
  mov rdx, [rbp-400]
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov qword ptr [rbp-400], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rsi, [rbp-416]
  mov qword ptr [rbp-416], 0
  call rt_str_eq
  test rax, rax
  je .L611
  mov rax, r12
  sub rax, 2
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-448], rax
  mov r11, rbx
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp+64], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp+72], rax
  mov rdi, [rbp-432]
  mov rsi, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rcx, r11
  mov r8, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov r9, [rbp-472]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convSpinesFuel
  .L611:
  mov rdi, rbx
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L609:
  mov rdi, rbx
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L610:
  jmp .L608
  .L607:
  lea rdi, [rip + .Llit_29]
  add rdi, 8
  mov rsi, r13
  mov rdx, [rbp-240]
  mov qword ptr [rbp-240], 0
  call rt_trap_case
  .L608:
  .L602:
  .L600:
  jmp .L598
  .L597:
  lea rdi, [rip + .Llit_29]
  add rdi, 8
  mov rsi, r15
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_trap_case
  .L598:
  .L590:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convNatApplied_lam622
vuna_Vunac_x46_Core_x46_Conv_x46_convNatApplied_lam622:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rsi
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  mov rax, rsi
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rcx, [rbp-88]
  mov r8, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convNatApplied_lam625
vuna_Vunac_x46_Core_x46_Conv_x46_convNatApplied_lam625:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rsi
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  mov rax, rsi
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rcx, [rbp-88]
  mov r8, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convNatApplied
vuna_Vunac_x46_Core_x46_Conv_x46_convNatApplied:
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rbx, rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+48]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+56]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp+64]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp+72]
  mov qword ptr [rbp-88], rax
  .L613:
  mov rdi, [rbp-80]
  call vuna_Vunac_x46_Core_x46_Eval_x46_natValueToInt
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r14, rax
  cmp r14, 1
  jne .L614
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  call vuna_Vunac_x46_Core_x46_Eval_x46_natValueToInt
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r13, rax
  cmp r13, 1
  jne .L616
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-112]
  cmp rax, [rbp-136]
  jne .L618
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  jmp .L619
  .L618:
  mov rdi, rbx
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L619:
  jmp .L617
  .L616:
  test r13, r13
  jne .L620
  .L616x:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-176], rax
  mov r11, rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rcx, r11
  mov r8, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov r9, rax
  mov qword ptr [rbp-200], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
  mov qword ptr [rbp-208], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-216], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Conv_x46_convNatApplied_lam622]
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov qword ptr [rdx+16], r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rdx+24], rax
  mov qword ptr [rdx+32], rbx
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L620:
  lea rdi, [rip + .Llit_31]
  add rdi, 8
  mov rsi, r13
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  call rt_trap_case
  .L621:
  .L617:
  jmp .L615
  .L614:
  test r14, r14
  jne .L623
  .L614x:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-248], rax
  mov r11, rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-232]
  mov rsi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rcx, r11
  mov r8, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov r9, rax
  mov qword ptr [rbp-272], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
  mov qword ptr [rbp-280], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-288], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Conv_x46_convNatApplied_lam625]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov qword ptr [rdx+16], r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rdx+24], rax
  mov qword ptr [rdx+32], rbx
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L623:
  lea rdi, [rip + .Llit_31]
  add rdi, 8
  mov rsi, r14
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_trap_case
  .L624:
  .L615:
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
vuna_Vunac_x46_Core_x46_Conv_x46_convFuel:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov r12, rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L626:
  test rbx, rbx
  jg .L627
  .L626x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuelDiag
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L628
  .L627:
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  call vuna_Vunac_x46_Core_x46_Conv_x46_fastSame
  test rax, rax
  je .L629
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L630
  .L629:
  mov rdi, [rbp-32]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  call vuna_Vunac_x46_Core_x46_Conv_x46_fastSameSols
  test rax, rax
  je .L631
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L632
  .L631:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_defaultFuel]
  mov rcx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_force
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_defaultFuel]
  mov rcx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_force
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 4
  jne .L633
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-192], rax
  mov r11, r12
  mov rax, [rbp-160]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-224], rax
  sub rsp, 8
  mov qword ptr [rbp-224], 0
  push rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rcx, r11
  mov r8, [rbp-208]
  mov r9, [rbp-216]
  mov qword ptr [rbp-216], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  add rsp, 16
  jmp .L634
  .L633:
  mov rax, [rbp-136]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 4
  jne .L635
  mov rdx, [rbp-232]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov qword ptr [rbp-232], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-256], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-280], rax
  mov r11, r12
  mov rax, [rbp-248]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-312], rax
  sub rsp, 8
  mov qword ptr [rbp-312], 0
  push rax
  mov rdi, [rbp-264]
  mov rsi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rcx, r11
  mov r8, [rbp-296]
  mov r9, [rbp-304]
  mov qword ptr [rbp-304], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  add rsp, 16
  jmp .L636
  .L635:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-336], rax
  mov r11, r12
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-320]
  mov rsi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rcx, r11
  mov r8, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel
  .L636:
  .L634:
  .L632:
  .L630:
  .L628:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel_lam654
vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel_lam654:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-304], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-64], rsi
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-88], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  add rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, rax
  mov qword ptr [rbp-216], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  mov qword ptr [rbp-232], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rsi, rax
  mov qword ptr [rbp-288], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rcx, [rbp-152]
  mov r8, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel_lam859
vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel_lam859:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rsi
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  mov rax, rsi
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rcx, [rbp-88]
  mov r8, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov r9, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel_lam869
vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel_lam869:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rsi
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  mov rax, rsi
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rcx, [rbp-88]
  mov r8, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel_lam868
vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel_lam868:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rsi
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, rsi
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, rax
  mov qword ptr [rbp-160], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rcx, [rbp-104]
  mov r8, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r9, rax
  mov qword ptr [rbp-168], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
  mov qword ptr [rbp-176], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-184], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel_lam869]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel
vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel:
  push rbx
  push r12
  push r13
  push r14
  push r15
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 3072
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-3072], 0
  mov qword ptr [rbp-3064], 0
  mov qword ptr [rbp-3056], 0
  mov qword ptr [rbp-3008], 0
  mov qword ptr [rbp-2880], 0
  mov qword ptr [rbp-2848], 0
  mov qword ptr [rbp-2752], 0
  mov qword ptr [rbp-2720], 0
  mov qword ptr [rbp-2664], 0
  mov qword ptr [rbp-2616], 0
  mov qword ptr [rbp-2592], 0
  mov qword ptr [rbp-2584], 0
  mov qword ptr [rbp-2576], 0
  mov qword ptr [rbp-2560], 0
  mov qword ptr [rbp-2528], 0
  mov qword ptr [rbp-2520], 0
  mov qword ptr [rbp-2504], 0
  mov qword ptr [rbp-2472], 0
  mov qword ptr [rbp-2448], 0
  mov qword ptr [rbp-2416], 0
  mov qword ptr [rbp-2408], 0
  mov qword ptr [rbp-2392], 0
  mov qword ptr [rbp-2360], 0
  mov qword ptr [rbp-2352], 0
  mov qword ptr [rbp-2336], 0
  mov qword ptr [rbp-2304], 0
  mov qword ptr [rbp-2280], 0
  mov qword ptr [rbp-2184], 0
  mov qword ptr [rbp-2152], 0
  mov qword ptr [rbp-2136], 0
  mov qword ptr [rbp-2096], 0
  mov qword ptr [rbp-2080], 0
  mov qword ptr [rbp-2056], 0
  mov qword ptr [rbp-2048], 0
  mov qword ptr [rbp-2040], 0
  mov qword ptr [rbp-2032], 0
  mov qword ptr [rbp-2024], 0
  mov qword ptr [rbp-2016], 0
  mov qword ptr [rbp-2008], 0
  mov qword ptr [rbp-2000], 0
  mov qword ptr [rbp-1992], 0
  mov qword ptr [rbp-1984], 0
  mov qword ptr [rbp-1976], 0
  mov qword ptr [rbp-1968], 0
  mov qword ptr [rbp-1960], 0
  mov qword ptr [rbp-1952], 0
  mov qword ptr [rbp-1944], 0
  mov qword ptr [rbp-1936], 0
  mov qword ptr [rbp-1928], 0
  mov qword ptr [rbp-1920], 0
  mov qword ptr [rbp-1912], 0
  mov qword ptr [rbp-1904], 0
  mov qword ptr [rbp-1896], 0
  mov qword ptr [rbp-1888], 0
  mov qword ptr [rbp-1880], 0
  mov qword ptr [rbp-1872], 0
  mov qword ptr [rbp-1864], 0
  mov qword ptr [rbp-1856], 0
  mov qword ptr [rbp-1848], 0
  mov qword ptr [rbp-1840], 0
  mov qword ptr [rbp-1808], 0
  mov qword ptr [rbp-1776], 0
  mov qword ptr [rbp-1736], 0
  mov qword ptr [rbp-1696], 0
  mov qword ptr [rbp-1464], 0
  mov qword ptr [rbp-1456], 0
  mov qword ptr [rbp-1448], 0
  mov qword ptr [rbp-1440], 0
  mov qword ptr [rbp-1432], 0
  mov qword ptr [rbp-1424], 0
  mov qword ptr [rbp-1416], 0
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rbp-1400], 0
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rbp-1384], 0
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rbp-1368], 0
  mov qword ptr [rbp-1360], 0
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rbp-1344], 0
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rbp-1320], 0
  mov qword ptr [rbp-1312], 0
  mov qword ptr [rbp-1304], 0
  mov qword ptr [rbp-1296], 0
  mov qword ptr [rbp-1288], 0
  mov qword ptr [rbp-1280], 0
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-984], 0
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-864], 0
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rbx, rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L637:
  test r12, r12
  jg .L638
  .L637x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuelDiag
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L639
  .L638:
  mov rax, [rbp-48]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r15, rax
  test r15, r15
  jne .L640
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L642
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-112]
  cmp rax, [rbp-136]
  jne .L644
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  jmp .L645
  .L644:
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L645:
  jmp .L643
  .L642:
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L643:
  jmp .L641
  .L640:
  cmp r15, 1
  jne .L646
  .L640x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-184], rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 1
  jne .L648
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-240], rax
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-168]
  test rax, rax
  je .L650
  mov rax, [rbp-224]
  jmp .L651
  .L650:
  mov rax, [rbp-224]
  xor rax, 1
  .L651:
  test rax, rax
  je .L652
  .L651x:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-272], rax
  mov r11, rbx
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-256]
  mov rsi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rcx, r11
  mov r8, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov r9, rax
  mov qword ptr [rbp-296], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
  mov qword ptr [rbp-304], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-312], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel_lam654]
  mov rdx, [rbp-312]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov qword ptr [rdx+16], r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rdx+24], rax
  mov qword ptr [rdx+32], rbx
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L652:
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L648:
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L649:
  jmp .L647
  .L646:
  cmp r15, 2
  jne .L655
  .L646x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  cmp qword ptr [rbp-360], 2
  jne .L657
  mov rdx, [rbp-352]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-352], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-392], rax
  mov qword ptr [rbp-400], rbx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-408], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rdx+8], rax
  mov qword ptr [rdx+16], rbx
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-440], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-464], rax
  mov rax, rbx
  add rax, 1
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-488], rax
  mov qword ptr [rbp-480], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rsi, rax
  mov qword ptr [rbp-536], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-560], rax
  mov qword ptr [rbp-552], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-584], rax
  call rt_alloc32
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rsi, rax
  mov qword ptr [rbp-608], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-448]
  mov rsi, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rcx, [rbp-472]
  mov r8, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
  .L657:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-640], rax
  mov r11, rbx
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-672], rax
  sub rsp, 8
  mov qword ptr [rbp-672], 0
  push rax
  mov rdi, [rbp-624]
  mov rsi, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rdx, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rcx, r11
  mov r8, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov r9, [rbp-664]
  mov qword ptr [rbp-664], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_etaRightFuel
  add rsp, 16
  .L658:
  jmp .L656
  .L655:
  cmp r15, 3
  jne .L659
  .L655x:
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r14, rax
  cmp r14, 3
  jne .L661
  mov rdx, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-720], rax
  cmp qword ptr [rbp-720], 5
  jne .L663
  mov rdx, [rbp-712]
  mov rax, [rdx+8]
  mov qword ptr [rbp-728], rax
  mov qword ptr [rbp-712], 0
  mov rax, [rdx+16]
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-752], rax
  cmp qword ptr [rbp-752], 3
  jne .L665
  mov rdx, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-776], rax
  cmp qword ptr [rbp-776], 1
  jne .L667
  mov rdx, [rbp-768]
  mov rax, [rdx+8]
  mov qword ptr [rbp-784], rax
  mov qword ptr [rbp-768], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  jmp .L668
  .L667:
  mov rax, 0
  .L668:
  jmp .L666
  .L665:
  cmp qword ptr [rbp-752], 6
  jne .L669
  .L665x:
  mov rdx, [rbp-744]
  mov rax, [rdx+8]
  mov qword ptr [rbp-800], rax
  mov qword ptr [rbp-744], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  jmp .L670
  .L669:
  mov rax, 0
  .L670:
  .L666:
  jmp .L664
  .L663:
  cmp qword ptr [rbp-720], 3
  jne .L671
  .L663x:
  mov rdx, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-832], rax
  cmp qword ptr [rbp-832], 1
  jne .L673
  mov rdx, [rbp-824]
  mov rax, [rdx+8]
  mov qword ptr [rbp-840], rax
  mov qword ptr [rbp-824], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-840]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L675
  mov rax, 1
  jmp .L676
  .L675:
  mov rdi, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  .L676:
  jmp .L674
  .L673:
  mov rax, 0
  .L674:
  jmp .L672
  .L671:
  cmp qword ptr [rbp-720], 6
  jne .L677
  .L671x:
  mov rdx, [rbp-712]
  mov rax, [rdx+8]
  mov qword ptr [rbp-856], rax
  mov qword ptr [rbp-712], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-856]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L679
  mov rax, 1
  jmp .L680
  .L679:
  mov rdi, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  .L680:
  jmp .L678
  .L677:
  cmp qword ptr [rbp-720], 14
  jne .L681
  .L677x:
  mov rdx, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L682
  .L681:
  mov rax, 0
  .L682:
  .L678:
  .L672:
  .L664:
  test rax, rax
  je .L683
  .L664x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-888], rax
  cmp qword ptr [rbp-888], 5
  jne .L685
  mov rdx, [rbp-880]
  mov rax, [rdx+8]
  mov qword ptr [rbp-896], rax
  mov qword ptr [rbp-880], 0
  mov rax, [rdx+16]
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-920], rax
  cmp qword ptr [rbp-920], 3
  jne .L687
  mov rdx, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-944], rax
  cmp qword ptr [rbp-944], 1
  jne .L689
  mov rdx, [rbp-936]
  mov rax, [rdx+8]
  mov qword ptr [rbp-952], rax
  mov qword ptr [rbp-936], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  jmp .L690
  .L689:
  mov rax, 0
  .L690:
  jmp .L688
  .L687:
  cmp qword ptr [rbp-920], 6
  jne .L691
  .L687x:
  mov rdx, [rbp-912]
  mov rax, [rdx+8]
  mov qword ptr [rbp-968], rax
  mov qword ptr [rbp-912], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  jmp .L692
  .L691:
  mov rax, 0
  .L692:
  .L688:
  jmp .L686
  .L685:
  cmp qword ptr [rbp-888], 3
  jne .L693
  .L685x:
  mov rdx, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1000], rax
  cmp qword ptr [rbp-1000], 1
  jne .L695
  mov rdx, [rbp-992]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1008], rax
  mov qword ptr [rbp-992], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-1008]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L697
  mov rax, 1
  jmp .L698
  .L697:
  mov rdi, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  .L698:
  jmp .L696
  .L695:
  mov rax, 0
  .L696:
  jmp .L694
  .L693:
  cmp qword ptr [rbp-888], 6
  jne .L699
  .L693x:
  mov rdx, [rbp-880]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1024], rax
  mov qword ptr [rbp-880], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-1024]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L701
  mov rax, 1
  jmp .L702
  .L701:
  mov rdi, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  .L702:
  jmp .L700
  .L699:
  cmp qword ptr [rbp-888], 14
  jne .L703
  .L699x:
  mov rdx, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L704
  .L703:
  mov rax, 0
  .L704:
  .L700:
  .L694:
  .L686:
  jmp .L684
  .L683:
  mov rax, 0
  .L684:
  test rax, rax
  je .L705
  .L684x:
  mov r11, r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1064], rax
  mov r10, rbx
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  push rax
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  push rax
  mov rdi, r11
  mov rsi, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov rdx, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rcx, r10
  mov r8, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov r9, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convNatNeutral
  add rsp, 16
  jmp .L706
  .L705:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1128], rax
  mov r11, rbx
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-1144], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  push rax
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  push rax
  mov rdi, [rbp-1112]
  mov rsi, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov rdx, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov rcx, r11
  mov r8, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov r9, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convNeutralFuel
  add rsp, 16
  .L706:
  jmp .L662
  .L661:
  cmp r14, 14
  jne .L707
  .L661x:
  mov rdx, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1176], rax
  mov rdi, r12
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, rbx
  mov r8, rax
  mov r9, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convNatLiteral
  .L707:
  cmp r14, 2
  jne .L709
  .L707x:
  mov rdx, [rbp-688]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1184], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-688], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1200], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1216], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1224], rax
  mov r11, rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1240], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1248], rax
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1256], rax
  sub rsp, 8
  mov qword ptr [rbp-1256], 0
  push rax
  mov rdi, [rbp-1208]
  mov rsi, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov rdx, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov rcx, r11
  mov r8, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov r9, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_etaLeftFuel
  add rsp, 16
  jmp .L710
  .L709:
  test r14, r14
  jne .L711
  .L709x:
  mov rdx, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L711:
  cmp r14, 1
  jne .L713
  .L711x:
  mov rdx, [rbp-688]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-688], 0
  mov rax, [rdx+40]
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L713:
  cmp r14, 4
  jne .L715
  .L713x:
  mov rdx, [rbp-688]
  mov rax, [rdx+8]
  mov qword ptr [rbp-688], 0
  mov rax, [rdx+16]
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L715:
  cmp r14, 5
  jne .L717
  .L715x:
  mov rdx, [rbp-688]
  mov rax, [rdx+8]
  mov qword ptr [rbp-688], 0
  mov rax, [rdx+16]
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L717:
  cmp r14, 6
  jne .L719
  .L717x:
  mov rdx, [rbp-688]
  mov rax, [rdx+8]
  mov qword ptr [rbp-688], 0
  mov rax, [rdx+16]
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L719:
  cmp r14, 7
  jne .L721
  .L719x:
  mov rdx, [rbp-688]
  mov rax, [rdx+8]
  mov qword ptr [rbp-688], 0
  mov rax, [rdx+16]
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L721:
  cmp r14, 8
  jne .L723
  .L721x:
  mov rdx, [rbp-688]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-688], 0
  mov rax, [rdx+40]
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L723:
  cmp r14, 9
  jne .L725
  .L723x:
  mov rdx, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L725:
  cmp r14, 10
  jne .L727
  .L725x:
  mov rdx, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L727:
  cmp r14, 11
  jne .L729
  .L727x:
  mov rdx, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L729:
  cmp r14, 12
  jne .L731
  .L729x:
  mov rdx, [rbp-688]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-688], 0
  mov rax, [rdx+24]
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L731:
  cmp r14, 13
  jne .L733
  .L731x:
  mov rdx, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L733:
  lea rdi, [rip + .Llit_33]
  add rdi, 8
  mov rsi, r14
  mov rdx, [rbp-688]
  mov qword ptr [rbp-688], 0
  call rt_trap_case
  .L734:
  .L732:
  .L730:
  .L728:
  .L726:
  .L724:
  .L722:
  .L720:
  .L718:
  .L716:
  .L714:
  .L712:
  .L710:
  .L708:
  .L662:
  jmp .L660
  .L659:
  cmp r15, 9
  jne .L735
  .L659x:
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1472], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-1480], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1488], rax
  cmp qword ptr [rbp-1488], 9
  jne .L737
  mov rdx, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1496], rax
  mov rax, [rbp-1472]
  cmp rax, [rbp-1496]
  jne .L739
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1512], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1512], 0
  jmp .L740
  .L739:
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L740:
  jmp .L738
  .L737:
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L738:
  jmp .L736
  .L735:
  cmp r15, 14
  jne .L741
  .L735x:
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1520], rax
  mov rdi, r12
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, rbx
  mov r8, rax
  mov r9, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convNatLiteral
  .L741:
  cmp r15, 10
  jne .L743
  .L741x:
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1528], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-1536], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1544], rax
  cmp qword ptr [rbp-1544], 10
  jne .L745
  mov rdx, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1552], rax
  mov rdi, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  mov rsi, rax
  mov qword ptr [rbp-1552], 0
  call rt_str_eq
  test rax, rax
  je .L747
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1560], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1568], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1568], 0
  jmp .L748
  .L747:
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L748:
  jmp .L746
  .L745:
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L746:
  jmp .L744
  .L743:
  cmp r15, 13
  jne .L749
  .L743x:
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1576], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-1584], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1592], rax
  cmp qword ptr [rbp-1592], 13
  jne .L751
  mov rdx, [rbp-1584]
  mov qword ptr [rbp-1584], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1600], rax
  mov rax, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  movsd xmm0, qword ptr [rax]
  mov rax, [rbp-1600]
  mov qword ptr [rbp-1600], 0
  movsd xmm1, qword ptr [rax]
  ucomisd xmm0, xmm1
  setnp al
  movzx rax, al
  sete dl
  and rdx, 1
  and rax, rdx
  je .L753
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1608], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1616], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1616], 0
  jmp .L754
  .L753:
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L754:
  jmp .L752
  .L751:
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L752:
  jmp .L750
  .L749:
  cmp r15, 11
  jne .L755
  .L749x:
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1624], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-1632], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1640], rax
  cmp qword ptr [rbp-1640], 11
  jne .L757
  mov rdx, [rbp-1632]
  mov qword ptr [rbp-1632], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1648], rax
  mov rax, [rbp-1624]
  test rax, rax
  je .L759
  mov rax, [rbp-1648]
  jmp .L760
  .L759:
  mov rax, [rbp-1648]
  xor rax, 1
  .L760:
  test rax, rax
  je .L761
  .L760x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1656], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1664], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1664], 0
  jmp .L762
  .L761:
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L762:
  jmp .L758
  .L757:
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L758:
  jmp .L756
  .L755:
  cmp r15, 6
  jne .L763
  .L755x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1672], rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1680], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-1688], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r13, rax
  cmp r13, 6
  jne .L765
  mov rdx, [rbp-1688]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1704], rax
  mov qword ptr [rbp-1688], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1712], rax
  mov rdi, [rbp-1672]
  mov rsi, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  call rt_str_eq
  test rax, rax
  je .L767
  mov rdi, [rbp-1672]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L769
  mov rax, 1
  jmp .L770x
  .L769:
  mov rdi, [rbp-1672]
  mov qword ptr [rbp-1672], 0
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  .L770:
  test rax, rax
  je .L771
  .L770x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1720], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1728], rax
  mov r11, rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1744], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1752], rax
  mov rax, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov qword ptr [rbp-1760], rax
  mov rax, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  mov qword ptr [rbp-1768], rax
  push r12
  mov qword ptr [rbp-1768], 0
  push rax
  mov rdi, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  mov rsi, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  mov rdx, r11
  mov rcx, [rbp-1744]
  mov qword ptr [rbp-1744], 0
  mov r8, [rbp-1752]
  mov qword ptr [rbp-1752], 0
  mov r9, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convNatChains
  add rsp, 16
  jmp .L772
  .L771:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1784], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1792], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1800], rax
  mov r11, rbx
  mov rax, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov qword ptr [rbp-1816], rax
  mov rax, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  mov qword ptr [rbp-1824], rax
  mov rdi, [rbp-1784]
  mov rsi, [rbp-1792]
  mov qword ptr [rbp-1792], 0
  mov rdx, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov rcx, r11
  mov r8, [rbp-1816]
  mov qword ptr [rbp-1816], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convValueListsFuel
  .L772:
  jmp .L768
  .L767:
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L768:
  jmp .L766
  .L765:
  cmp r13, 14
  jne .L773
  .L765x:
  mov rdx, [rbp-1688]
  mov qword ptr [rbp-1688], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1832], rax
  mov rdi, r12
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, rbx
  mov r8, rax
  mov r9, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convNatLiteral
  .L773:
  test r13, r13
  jne .L775
  .L773x:
  mov rdx, [rbp-1688]
  mov qword ptr [rbp-1688], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L775:
  cmp r13, 1
  jne .L777
  .L775x:
  mov rdx, [rbp-1688]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1688], 0
  mov rax, [rdx+40]
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L777:
  cmp r13, 2
  jne .L779
  .L777x:
  mov rdx, [rbp-1688]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1688], 0
  mov rax, [rdx+24]
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L779:
  cmp r13, 3
  jne .L781
  .L779x:
  mov rdx, [rbp-1688]
  mov qword ptr [rbp-1688], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L781:
  cmp r13, 4
  jne .L783
  .L781x:
  mov rdx, [rbp-1688]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1688], 0
  mov rax, [rdx+16]
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L783:
  cmp r13, 5
  jne .L785
  .L783x:
  mov rdx, [rbp-1688]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1688], 0
  mov rax, [rdx+16]
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L785:
  cmp r13, 7
  jne .L787
  .L785x:
  mov rdx, [rbp-1688]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1688], 0
  mov rax, [rdx+16]
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L787:
  cmp r13, 8
  jne .L789
  .L787x:
  mov rdx, [rbp-1688]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1688], 0
  mov rax, [rdx+40]
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L789:
  cmp r13, 9
  jne .L791
  .L789x:
  mov rdx, [rbp-1688]
  mov qword ptr [rbp-1688], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L791:
  cmp r13, 10
  jne .L793
  .L791x:
  mov rdx, [rbp-1688]
  mov qword ptr [rbp-1688], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L793:
  cmp r13, 11
  jne .L795
  .L793x:
  mov rdx, [rbp-1688]
  mov qword ptr [rbp-1688], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L795:
  cmp r13, 12
  jne .L797
  .L795x:
  mov rdx, [rbp-1688]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1688], 0
  mov rax, [rdx+24]
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L797:
  cmp r13, 13
  jne .L799
  .L797x:
  mov rdx, [rbp-1688]
  mov qword ptr [rbp-1688], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L799:
  lea rdi, [rip + .Llit_33]
  add rdi, 8
  mov rsi, r13
  mov rdx, [rbp-1688]
  mov qword ptr [rbp-1688], 0
  call rt_trap_case
  .L800:
  .L798:
  .L796:
  .L794:
  .L792:
  .L790:
  .L788:
  .L786:
  .L784:
  .L782:
  .L780:
  .L778:
  .L776:
  .L774:
  .L766:
  jmp .L764
  .L763:
  cmp r15, 8
  jne .L801
  .L763x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2064], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-2072], rax
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-2088], rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+40]
  mov rax, [rbp-56]
  mov qword ptr [rbp-2104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2112], rax
  cmp qword ptr [rbp-2112], 8
  jne .L803
  mov rdx, [rbp-2104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2120], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-2128], rax
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-2144], rax
  mov qword ptr [rbp-2104], 0
  mov rax, [rdx+40]
  mov rdi, [rbp-2072]
  mov qword ptr [rbp-2072], 0
  mov rsi, [rbp-2128]
  mov qword ptr [rbp-2128], 0
  call rt_str_eq
  test rax, rax
  je .L805
  mov r11, [rbp-2088]
  mov r10, [rbp-2144]
  xor rax, rax
  cmp r11, r10
  sete al
  jmp .L806
  .L805:
  mov rax, 0
  .L806:
  test rax, rax
  je .L807
  .L806x:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2176], rax
  mov r11, rbx
  mov rax, [rbp-2064]
  mov qword ptr [rbp-2064], 0
  mov qword ptr [rbp-2192], rax
  mov rax, [rbp-2120]
  mov qword ptr [rbp-2120], 0
  mov qword ptr [rbp-2200], rax
  mov rdi, [rbp-2160]
  mov rsi, [rbp-2168]
  mov qword ptr [rbp-2168], 0
  mov rdx, [rbp-2176]
  mov qword ptr [rbp-2176], 0
  mov rcx, r11
  mov r8, [rbp-2192]
  mov qword ptr [rbp-2192], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
  .L807:
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L803:
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L804:
  jmp .L802
  .L801:
  cmp r15, 5
  jne .L809
  .L801x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2208], rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2216], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-2224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2232], rax
  cmp qword ptr [rbp-2232], 5
  jne .L811
  mov rdx, [rbp-2224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2240], rax
  mov qword ptr [rbp-2224], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2248], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-2256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2264], rax
  cmp qword ptr [rbp-2264], 5
  jne .L813
  mov rdx, [rbp-2256]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2272], rax
  mov qword ptr [rbp-2256], 0
  mov rax, [rdx+16]
  mov rax, [rbp-2272]
  mov qword ptr [rbp-2272], 0
  mov qword ptr [rbp-2288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2296], rax
  cmp qword ptr [rbp-2296], 3
  jne .L815
  mov rdx, [rbp-2288]
  mov qword ptr [rbp-2288], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2320], rax
  cmp qword ptr [rbp-2320], 1
  jne .L817
  mov rdx, [rbp-2312]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2328], rax
  mov qword ptr [rbp-2312], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-2328]
  mov qword ptr [rbp-2328], 0
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  jmp .L818
  .L817:
  mov rax, 0
  .L818:
  jmp .L816
  .L815:
  cmp qword ptr [rbp-2296], 6
  jne .L819
  .L815x:
  mov rdx, [rbp-2288]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2344], rax
  mov qword ptr [rbp-2288], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-2344]
  mov qword ptr [rbp-2344], 0
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  jmp .L820
  .L819:
  mov rax, 0
  .L820:
  .L816:
  jmp .L814
  .L813:
  cmp qword ptr [rbp-2264], 3
  jne .L821
  .L813x:
  mov rdx, [rbp-2256]
  mov qword ptr [rbp-2256], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2368], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2376], rax
  cmp qword ptr [rbp-2376], 1
  jne .L823
  mov rdx, [rbp-2368]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2384], rax
  mov qword ptr [rbp-2368], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-2384]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L825
  mov rax, 1
  jmp .L826
  .L825:
  mov rdi, [rbp-2384]
  mov qword ptr [rbp-2384], 0
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  .L826:
  jmp .L824
  .L823:
  mov rax, 0
  .L824:
  jmp .L822
  .L821:
  cmp qword ptr [rbp-2264], 6
  jne .L827
  .L821x:
  mov rdx, [rbp-2256]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2400], rax
  mov qword ptr [rbp-2256], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-2400]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L829
  mov rax, 1
  jmp .L830
  .L829:
  mov rdi, [rbp-2400]
  mov qword ptr [rbp-2400], 0
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  .L830:
  jmp .L828
  .L827:
  cmp qword ptr [rbp-2264], 14
  jne .L831
  .L827x:
  mov rdx, [rbp-2256]
  mov qword ptr [rbp-2256], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L832
  .L831:
  mov rax, 0
  .L832:
  .L828:
  .L822:
  .L814:
  test rax, rax
  je .L833
  .L814x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-2424], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2432], rax
  cmp qword ptr [rbp-2432], 5
  jne .L835
  mov rdx, [rbp-2424]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2440], rax
  mov qword ptr [rbp-2424], 0
  mov rax, [rdx+16]
  mov rax, [rbp-2440]
  mov qword ptr [rbp-2440], 0
  mov qword ptr [rbp-2456], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2464], rax
  cmp qword ptr [rbp-2464], 3
  jne .L837
  mov rdx, [rbp-2456]
  mov qword ptr [rbp-2456], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2480], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2488], rax
  cmp qword ptr [rbp-2488], 1
  jne .L839
  mov rdx, [rbp-2480]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2496], rax
  mov qword ptr [rbp-2480], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-2496]
  mov qword ptr [rbp-2496], 0
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  jmp .L840
  .L839:
  mov rax, 0
  .L840:
  jmp .L838
  .L837:
  cmp qword ptr [rbp-2464], 6
  jne .L841
  .L837x:
  mov rdx, [rbp-2456]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2512], rax
  mov qword ptr [rbp-2456], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-2512]
  mov qword ptr [rbp-2512], 0
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  jmp .L842
  .L841:
  mov rax, 0
  .L842:
  .L838:
  jmp .L836
  .L835:
  cmp qword ptr [rbp-2432], 3
  jne .L843
  .L835x:
  mov rdx, [rbp-2424]
  mov qword ptr [rbp-2424], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2536], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2544], rax
  cmp qword ptr [rbp-2544], 1
  jne .L845
  mov rdx, [rbp-2536]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2552], rax
  mov qword ptr [rbp-2536], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-2552]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L847
  mov rax, 1
  jmp .L848
  .L847:
  mov rdi, [rbp-2552]
  mov qword ptr [rbp-2552], 0
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  .L848:
  jmp .L846
  .L845:
  mov rax, 0
  .L846:
  jmp .L844
  .L843:
  cmp qword ptr [rbp-2432], 6
  jne .L849
  .L843x:
  mov rdx, [rbp-2424]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2568], rax
  mov qword ptr [rbp-2424], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-2568]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L851
  mov rax, 1
  jmp .L852
  .L851:
  mov rdi, [rbp-2568]
  mov qword ptr [rbp-2568], 0
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  .L852:
  jmp .L850
  .L849:
  cmp qword ptr [rbp-2432], 14
  jne .L853
  .L849x:
  mov rdx, [rbp-2424]
  mov qword ptr [rbp-2424], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L854
  .L853:
  mov rax, 0
  .L854:
  .L850:
  .L844:
  .L836:
  jmp .L834
  .L833:
  mov rax, 0
  .L834:
  test rax, rax
  je .L855
  .L834x:
  mov r11, r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2600], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2608], rax
  mov r10, rbx
  mov rax, [rbp-2208]
  mov qword ptr [rbp-2208], 0
  mov qword ptr [rbp-2624], rax
  mov rax, [rbp-2216]
  mov qword ptr [rbp-2216], 0
  mov qword ptr [rbp-2632], rax
  mov rax, [rbp-2240]
  mov qword ptr [rbp-2240], 0
  mov qword ptr [rbp-2640], rax
  mov rax, [rbp-2248]
  mov qword ptr [rbp-2248], 0
  mov qword ptr [rbp-2648], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-2656], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  push rax
  mov rax, [rbp-2656]
  mov qword ptr [rbp-2656], 0
  push rax
  mov rax, [rbp-2648]
  mov qword ptr [rbp-2648], 0
  push rax
  mov rax, [rbp-2640]
  mov qword ptr [rbp-2640], 0
  push rax
  mov rdi, r11
  mov rsi, [rbp-2600]
  mov qword ptr [rbp-2600], 0
  mov rdx, [rbp-2608]
  mov qword ptr [rbp-2608], 0
  mov rcx, r10
  mov r8, [rbp-2624]
  mov qword ptr [rbp-2624], 0
  mov r9, [rbp-2632]
  mov qword ptr [rbp-2632], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convNatApplied
  add rsp, 32
  jmp .L856
  .L855:
  mov rax, 3
  mov qword ptr [rbp-2672], rax
  lea rax, [rip + .Llit_34]
  mov qword ptr [rbp-2680], rax
  mov rdi, [rbp-2672]
  mov rsi, rax
  mov qword ptr [rbp-2680], 0
  call rt_log_on
  test rax, rax
  je .L857
  mov rax, 3
  mov qword ptr [rbp-2688], rax
  lea rax, [rip + .Llit_34]
  mov qword ptr [rbp-2696], rax
  lea rax, [rip + .Llit_35]
  mov qword ptr [rbp-2704], rax
  mov rdi, 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_showValueAt
  mov rsi, rax
  mov rdi, [rbp-2704]
  mov qword ptr [rbp-2704], 0
  call rt_str_concat
  mov qword ptr [rbp-2704], rax
  lea rax, [rip + .Llit_36]
  mov rsi, rax
  mov rdi, [rbp-2704]
  mov qword ptr [rbp-2704], 0
  call rt_str_concat
  mov qword ptr [rbp-2704], rax
  mov rdi, 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_showValueAt
  mov rsi, rax
  mov rdi, [rbp-2704]
  mov qword ptr [rbp-2704], 0
  call rt_str_concat
  mov qword ptr [rbp-2704], rax
  lea rax, [rip + .Llit_37]
  mov rsi, rax
  mov rdi, [rbp-2704]
  mov qword ptr [rbp-2704], 0
  call rt_str_concat
  mov qword ptr [rbp-2704], rax
  mov rdi, 0
  mov rsi, [rbp-2216]
  call vuna_Vunac_x46_Core_x46_Eval_x46_showValueAt
  mov rsi, rax
  mov rdi, [rbp-2704]
  mov qword ptr [rbp-2704], 0
  call rt_str_concat
  mov qword ptr [rbp-2704], rax
  lea rax, [rip + .Llit_38]
  mov rsi, rax
  mov rdi, [rbp-2704]
  mov qword ptr [rbp-2704], 0
  call rt_str_concat
  mov qword ptr [rbp-2704], rax
  mov rdi, 0
  mov rsi, [rbp-2248]
  call vuna_Vunac_x46_Core_x46_Eval_x46_showValueAt
  mov rsi, rax
  mov rdi, [rbp-2704]
  mov qword ptr [rbp-2704], 0
  call rt_str_concat
  mov qword ptr [rbp-2704], rax
  mov qword ptr [rbp-2712], rax
  mov rdi, [rbp-2688]
  mov rsi, [rbp-2696]
  mov qword ptr [rbp-2696], 0
  mov rdx, rax
  mov qword ptr [rbp-2712], 0
  call rt_log_emit
  jmp .L858
  .L857:
  mov rax, 0
  .L858:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2728], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2736], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2744], rax
  mov r11, rbx
  mov rax, [rbp-2208]
  mov qword ptr [rbp-2208], 0
  mov qword ptr [rbp-2760], rax
  mov rax, [rbp-2240]
  mov qword ptr [rbp-2240], 0
  mov qword ptr [rbp-2768], rax
  mov rdi, [rbp-2728]
  mov rsi, [rbp-2736]
  mov qword ptr [rbp-2736], 0
  mov rdx, [rbp-2744]
  mov qword ptr [rbp-2744], 0
  mov rcx, r11
  mov r8, [rbp-2760]
  mov qword ptr [rbp-2760], 0
  mov r9, rax
  mov qword ptr [rbp-2768], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
  mov qword ptr [rbp-2776], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-2784], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel_lam859]
  mov rdx, [rbp-2784]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov qword ptr [rdx+16], r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rdx+24], rax
  mov qword ptr [rdx+32], rbx
  mov rax, [rbp-2216]
  mov qword ptr [rbp-2216], 0
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-2248]
  mov qword ptr [rbp-2248], 0
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-2784], 0
  mov qword ptr [rbp-2792], rax
  mov rdi, [rbp-2776]
  mov qword ptr [rbp-2776], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L856:
  jmp .L812
  .L811:
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L812:
  jmp .L810
  .L809:
  cmp r15, 7
  jne .L860
  .L809x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2800], rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2808], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-2816], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2824], rax
  cmp qword ptr [rbp-2824], 7
  jne .L862
  mov rdx, [rbp-2816]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2832], rax
  mov qword ptr [rbp-2816], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2840], rax
  mov r11, r12
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2856], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2864], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2872], rax
  mov r10, rbx
  mov rax, [rbp-2800]
  mov qword ptr [rbp-2800], 0
  mov qword ptr [rbp-2888], rax
  mov rax, [rbp-2808]
  mov qword ptr [rbp-2808], 0
  mov qword ptr [rbp-2896], rax
  mov rax, [rbp-2832]
  mov qword ptr [rbp-2832], 0
  mov qword ptr [rbp-2904], rax
  mov rax, [rbp-2840]
  mov qword ptr [rbp-2840], 0
  mov qword ptr [rbp-2912], rax
  sub rsp, 8
  mov qword ptr [rbp-2912], 0
  push rax
  mov rax, [rbp-2904]
  mov qword ptr [rbp-2904], 0
  push rax
  mov rax, [rbp-2896]
  mov qword ptr [rbp-2896], 0
  push rax
  mov rdi, r11
  mov rsi, [rbp-2856]
  mov qword ptr [rbp-2856], 0
  mov rdx, [rbp-2864]
  mov qword ptr [rbp-2864], 0
  mov rcx, [rbp-2872]
  mov qword ptr [rbp-2872], 0
  mov r8, r10
  mov r9, [rbp-2888]
  mov qword ptr [rbp-2888], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convCasePairFuel
  add rsp, 32
  jmp .L863
  .L862:
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L863:
  jmp .L861
  .L860:
  cmp r15, 12
  jne .L864
  .L860x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2920], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-2928], rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2936], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-2944], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2952], rax
  cmp qword ptr [rbp-2952], 12
  jne .L866
  mov rdx, [rbp-2944]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2960], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-2968], rax
  mov qword ptr [rbp-2944], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2976], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2984], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2992], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-3000], rax
  mov r11, rbx
  mov rax, [rbp-2920]
  mov qword ptr [rbp-2920], 0
  mov qword ptr [rbp-3016], rax
  mov rax, [rbp-2960]
  mov qword ptr [rbp-2960], 0
  mov qword ptr [rbp-3024], rax
  mov rdi, [rbp-2984]
  mov rsi, [rbp-2992]
  mov qword ptr [rbp-2992], 0
  mov rdx, [rbp-3000]
  mov qword ptr [rbp-3000], 0
  mov rcx, r11
  mov r8, [rbp-3016]
  mov qword ptr [rbp-3016], 0
  mov r9, rax
  mov qword ptr [rbp-3024], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
  mov qword ptr [rbp-3032], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-3040], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel_lam868]
  mov rdx, [rbp-3040]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov qword ptr [rdx+16], r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rdx+24], rax
  mov qword ptr [rdx+32], rbx
  mov rax, [rbp-2928]
  mov qword ptr [rbp-2928], 0
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-2936]
  mov qword ptr [rbp-2936], 0
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-2968]
  mov qword ptr [rbp-2968], 0
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-2976]
  mov qword ptr [rbp-2976], 0
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-3040], 0
  mov qword ptr [rbp-3048], rax
  mov rdi, [rbp-3032]
  mov qword ptr [rbp-3032], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L866:
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L864:
  cmp r15, 4
  jne .L870
  .L864x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov rdi, rbx
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L870:
  lea rdi, [rip + .Llit_33]
  add rdi, 8
  mov rsi, r15
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_trap_case
  .L871:
  .L865:
  .L861:
  .L810:
  .L802:
  .L764:
  .L756:
  .L750:
  .L744:
  .L742:
  .L736:
  .L660:
  .L656:
  .L647:
  .L641:
  .L639:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_etaLeftFuel
vuna_Vunac_x46_Core_x46_Conv_x46_etaLeftFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L872:
  mov rax, [rbp-16]
  test rax, rax
  jg .L873
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuelDiag
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L874
  .L873:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-120], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-40]
  add rax, 1
  mov qword ptr [rbp-184], rax
  mov rdi, 128
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-152]
  call vuna_Vunac_x46_Core_x46_Eval_x46_applyValueFuel
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rsi, rax
  mov qword ptr [rbp-256], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rcx, [rbp-184]
  mov r8, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
  .L874:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_etaRightFuel
vuna_Vunac_x46_Core_x46_Conv_x46_etaRightFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L875:
  mov rax, [rbp-16]
  test rax, rax
  jg .L876
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuelDiag
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L877
  .L876:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-120], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-40]
  add rax, 1
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rsi, rax
  mov qword ptr [rbp-248], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-256], rax
  mov rdi, 128
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_applyValueFuel
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rcx, [rbp-184]
  mov r8, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
  .L877:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convNeutralFuel
vuna_Vunac_x46_Core_x46_Conv_x46_convNeutralFuel:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rbx, rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+48]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+56]
  mov qword ptr [rbp-72], rax
  .L878:
  test r13, r13
  jg .L879
  .L878x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuelDiag
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L880
  .L879:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  test r12, r12
  jne .L881
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 0
  jne .L883
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-136]
  cmp rax, [rbp-176]
  jne .L885
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-208], rax
  mov r11, rbx
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp+48], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp+56], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rcx, r11
  mov r8, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov r9, [rbp-232]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convSpinesFuel
  .L885:
  mov rdi, rbx
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L883:
  mov rdi, rbx
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L884:
  jmp .L882
  .L881:
  cmp r12, 1
  jne .L887
  .L881x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  cmp qword ptr [rbp-280], 1
  jne .L889
  mov rdx, [rbp-272]
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rsi, [rbp-288]
  mov qword ptr [rbp-288], 0
  call rt_str_eq
  test rax, rax
  je .L891
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-320], rax
  mov r11, rbx
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp+48], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp+56], rax
  mov rdi, [rbp-304]
  mov rsi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rcx, r11
  mov r8, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov r9, [rbp-344]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convSpinesFuel
  .L891:
  mov rdi, rbx
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L889:
  mov rdi, rbx
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L890:
  jmp .L888
  .L887:
  lea rdi, [rip + .Llit_41]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  call rt_trap_case
  .L888:
  .L882:
  .L880:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convSpinesFuel_lam900
vuna_Vunac_x46_Core_x46_Conv_x46_convSpinesFuel_lam900:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rsi
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  mov rax, rsi
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  push rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  push rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rcx, [rbp-104]
  mov r8, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov r9, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convSpinesFuel
  add rsp, 16
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convSpinesFuel
vuna_Vunac_x46_Core_x46_Conv_x46_convSpinesFuel:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov r12, rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+48]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+56]
  mov qword ptr [rbp-72], rax
  .L893:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r13, rax
  cmp r13, 1
  jne .L894
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L896
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  test rbx, rbx
  jg .L898
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuelDiag
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  jmp .L899
  .L898:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-192], rax
  mov r11, r12
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rcx, r11
  mov r8, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov r9, rax
  mov qword ptr [rbp-216], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
  mov qword ptr [rbp-224], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-232], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Conv_x46_convSpinesFuel_lam900]
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov qword ptr [rdx+16], rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rdx+24], rax
  mov qword ptr [rdx+32], r12
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L899:
  jmp .L897
  .L896:
  test rbx, rbx
  jg .L901
  .L896x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-248], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rsi, rax
  mov qword ptr [rbp-256], 0
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuelDiag
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  jmp .L902
  .L901:
  mov rdi, r12
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L902:
  .L897:
  jmp .L895
  .L894:
  test r13, r13
  jne .L903
  .L894x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 0
  jne .L905
  test rbx, rbx
  jg .L907
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-296], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rsi, rax
  mov qword ptr [rbp-304], 0
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuelDiag
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  jmp .L908
  .L907:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L908:
  jmp .L906
  .L905:
  test rbx, rbx
  jg .L909
  .L905x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-344], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rsi, rax
  mov qword ptr [rbp-352], 0
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuelDiag
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-368], 0
  jmp .L910
  .L909:
  mov rdi, r12
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L910:
  .L906:
  jmp .L904
  .L903:
  lea rdi, [rip + .Llit_42]
  add rdi, 8
  mov rsi, r13
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_trap_case
  .L904:
  .L895:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convValueListsFuel_lam918
vuna_Vunac_x46_Core_x46_Conv_x46_convValueListsFuel_lam918:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rsi
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  mov rax, rsi
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rcx, [rbp-88]
  mov r8, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convValueListsFuel
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convValueListsFuel
vuna_Vunac_x46_Core_x46_Conv_x46_convValueListsFuel:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 432
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L911:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L912
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L914
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  test rbx, rbx
  jg .L916
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuelDiag
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  jmp .L917
  .L916:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rcx, [rbp-184]
  mov r8, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov r9, rax
  mov qword ptr [rbp-200], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
  mov qword ptr [rbp-208], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-216], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Conv_x46_convValueListsFuel_lam918]
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov qword ptr [rdx+16], rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L917:
  jmp .L915
  .L914:
  test rbx, rbx
  jg .L919
  .L914x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-232], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rsi, rax
  mov qword ptr [rbp-240], 0
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuelDiag
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  jmp .L920
  .L919:
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 36
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-272], rax
  call rt_array_empty
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcMsg
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L920:
  .L915:
  jmp .L913
  .L912:
  test r12, r12
  jne .L921
  .L912x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  cmp qword ptr [rbp-312], 0
  jne .L923
  test rbx, rbx
  jg .L925
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-320], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, rax
  mov qword ptr [rbp-328], 0
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuelDiag
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-344], 0
  jmp .L926
  .L925:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L926:
  jmp .L924
  .L923:
  test rbx, rbx
  jg .L927
  .L923x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-368], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rsi, rax
  mov qword ptr [rbp-376], 0
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuelDiag
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-392], 0
  jmp .L928
  .L927:
  call rt_alloc16
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 36
  mov rax, rdx
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-408], rax
  call rt_array_empty
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcMsg
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L928:
  .L924:
  jmp .L922
  .L921:
  lea rdi, [rip + .Llit_43]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_trap_case
  .L922:
  .L913:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convCaseAltsFuel
vuna_Vunac_x46_Core_x46_Conv_x46_convCaseAltsFuel:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 704
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov r12, r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  .L929:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L930
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L932
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  test rbx, rbx
  jg .L934
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuelDiag
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L935
  .L934:
  mov rax, [rbp-88]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L936
  mov rax, [rbp-88]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-216], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-248], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L938
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-288], rax
  mov r11, r12
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-312], rax
  sub rsp, 8
  push rax
  mov rdi, [rbp-264]
  mov rsi, [rbp-272]
  mov rdx, [rbp-280]
  mov rcx, [rbp-288]
  mov r8, r11
  mov r9, [rbp-304]
  call vuna_Vunac_x46_Core_x46_Conv_x46_convOneAltFuel
  add rsp, 16
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-328], rax
  cmp qword ptr [rbp-328], 1
  jne .L940
  mov rdx, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  jmp .L941
  .L940:
  cmp qword ptr [rbp-328], 0
  jne .L942
  .L940x:
  mov rdx, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-64], rax
  jmp .L929
  .L942:
  lea rdi, [rip + .Llit_44]
  add rdi, 8
  mov rsi, [rbp-328]
  mov rdx, [rbp-320]
  mov qword ptr [rbp-320], 0
  call rt_trap_case
  .L943:
  .L941:
  jmp .L939
  .L938:
  mov rax, [rbp-88]
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rbp-368], 0
  mov rax, [rdx]
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 46
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rbp-400], 0
  mov rax, [rdx]
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1NoLoc
  .L939:
  jmp .L937
  .L936:
  mov rax, [rbp-88]
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rbp-416], 0
  mov rax, [rdx]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rbp-432], 0
  mov rax, [rdx]
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 100
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rbp-464], 0
  mov rax, [rdx]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rbp-480], 0
  mov rax, [rdx]
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rsi, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr2NoLoc
  .L937:
  .L935:
  jmp .L933
  .L932:
  test rbx, rbx
  jg .L944
  .L932x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-496], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rsi, rax
  mov qword ptr [rbp-504], 0
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuelDiag
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-520], 0
  jmp .L945
  .L944:
  call rt_alloc16
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, rdx
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-536], rax
  call rt_array_empty
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcMsg
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L945:
  .L933:
  jmp .L931
  .L930:
  cmp qword ptr [rbp-80], 0
  jne .L946
  .L930x:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-576], rax
  cmp qword ptr [rbp-576], 0
  jne .L948
  test rbx, rbx
  jg .L950
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-584], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rsi, rax
  mov qword ptr [rbp-592], 0
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuelDiag
  mov qword ptr [rbp-600], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-608], 0
  jmp .L951
  .L950:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-616], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L951:
  jmp .L949
  .L948:
  test rbx, rbx
  jg .L952
  .L948x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-632], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rsi, rax
  mov qword ptr [rbp-640], 0
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuelDiag
  mov qword ptr [rbp-648], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-656], 0
  jmp .L953
  .L952:
  call rt_alloc16
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, rdx
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-672], rax
  call rt_array_empty
  mov qword ptr [rbp-680], rax
  mov rdi, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcMsg
  mov qword ptr [rbp-688], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L953:
  .L949:
  jmp .L947
  .L946:
  lea rdi, [rip + .Llit_44]
  add rdi, 8
  mov rsi, [rbp-80]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_trap_case
  .L947:
  .L931:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convCasePairFuel_lam957
vuna_Vunac_x46_Core_x46_Conv_x46_convCasePairFuel_lam957:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-64], rsi
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-88], rax
  mov rax, rsi
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-120], rax
  sub rsp, 8
  mov qword ptr [rbp-120], 0
  push rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rcx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov r8, [rbp-104]
  mov r9, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convCaseAltsFuel
  add rsp, 16
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convCasePairFuel
vuna_Vunac_x46_Core_x46_Conv_x46_convCasePairFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+40]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp+48]
  mov qword ptr [rbp-80], rax
  .L954:
  test rbx, rbx
  jg .L955
  .L954x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuelDiag
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L956
  .L955:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rcx, [rbp-144]
  mov r8, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov r9, rax
  mov qword ptr [rbp-160], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
  mov qword ptr [rbp-168], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Conv_x46_convCasePairFuel_lam957]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov qword ptr [rdx+16], rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L956:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convOneAltFuel
vuna_Vunac_x46_Core_x46_Conv_x46_convOneAltFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L958:
  mov rax, [rbp-16]
  test rax, rax
  jg .L959
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuelDiag
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L960
  .L959:
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov qword ptr [rbp-120], 0
  call rt_nat_from_int
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, [rbp-48]
  mov rdx, 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_argValsAt
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-48]
  mov r11, [rbp-128]
  add rax, r11
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rsi, rax
  mov qword ptr [rbp-200], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_applyClosureBinder
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rbp-216], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, rax
  mov qword ptr [rbp-232], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_applyClosureBinder
  mov qword ptr [rbp+16], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rcx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov r8, [rbp-176]
  mov r9, [rbp-208]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convBranchFuel
  .L960:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convBranchFuel
vuna_Vunac_x46_Core_x46_Conv_x46_convBranchFuel:
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 2720
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-2704], 0
  mov qword ptr [rbp-2672], 0
  mov qword ptr [rbp-2648], 0
  mov qword ptr [rbp-2584], 0
  mov qword ptr [rbp-2560], 0
  mov qword ptr [rbp-2528], 0
  mov qword ptr [rbp-2504], 0
  mov qword ptr [rbp-2440], 0
  mov qword ptr [rbp-2416], 0
  mov qword ptr [rbp-2384], 0
  mov qword ptr [rbp-2360], 0
  mov qword ptr [rbp-2296], 0
  mov qword ptr [rbp-2288], 0
  mov qword ptr [rbp-2280], 0
  mov qword ptr [rbp-2256], 0
  mov qword ptr [rbp-2224], 0
  mov qword ptr [rbp-2200], 0
  mov qword ptr [rbp-2136], 0
  mov qword ptr [rbp-2112], 0
  mov qword ptr [rbp-2080], 0
  mov qword ptr [rbp-2056], 0
  mov qword ptr [rbp-1992], 0
  mov qword ptr [rbp-1968], 0
  mov qword ptr [rbp-1936], 0
  mov qword ptr [rbp-1912], 0
  mov qword ptr [rbp-1848], 0
  mov qword ptr [rbp-1824], 0
  mov qword ptr [rbp-1792], 0
  mov qword ptr [rbp-1768], 0
  mov qword ptr [rbp-1704], 0
  mov qword ptr [rbp-1696], 0
  mov qword ptr [rbp-1688], 0
  mov qword ptr [rbp-1680], 0
  mov qword ptr [rbp-1672], 0
  mov qword ptr [rbp-1648], 0
  mov qword ptr [rbp-1616], 0
  mov qword ptr [rbp-1592], 0
  mov qword ptr [rbp-1528], 0
  mov qword ptr [rbp-1520], 0
  mov qword ptr [rbp-1496], 0
  mov qword ptr [rbp-1464], 0
  mov qword ptr [rbp-1440], 0
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rbp-1368], 0
  mov qword ptr [rbp-1344], 0
  mov qword ptr [rbp-1312], 0
  mov qword ptr [rbp-1288], 0
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rbp-984], 0
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-864], 0
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov rbx, r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+48]
  mov qword ptr [rbp-64], rax
  .L961:
  test r12, r12
  jg .L962
  .L961x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuelDiag
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L963
  .L962:
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  call vuna_Vunac_x46_Core_x46_Conv_x46_fastSame
  test rax, rax
  je .L964
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L965
  .L964:
  mov rdi, [rbp-40]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  call vuna_Vunac_x46_Core_x46_Conv_x46_fastSameSols
  test rax, rax
  je .L966
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L967
  .L966:
  mov rdi, [rbp-24]
  mov rsi, [rbp-40]
  mov rdx, rbx
  mov rcx, [rbp-56]
  mov r8, [rbp-64]
  call vuna_Vunac_x46_Core_x46_Conv_x46_stuckPairSeen
  test rax, rax
  je .L968
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L969
  .L968:
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_defaultFuel]
  mov rcx, [rbp-56]
  call vuna_Vunac_x46_Core_x46_Eval_x46_force
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_defaultFuel]
  mov rcx, [rbp-64]
  call vuna_Vunac_x46_Core_x46_Eval_x46_force
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r14, rax
  cmp r14, 4
  jne .L970
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-216], rax
  mov r11, rbx
  mov rax, [rbp-184]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rcx, r11
  mov r8, [rbp-232]
  mov r9, [rbp-240]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  .L970:
  cmp r14, 7
  jne .L972
  .L970x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r13, rax
  cmp r13, 4
  jne .L974
  mov rdx, [rbp-272]
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-296], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-320], rax
  mov r11, rbx
  mov rax, [rbp-288]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-304]
  mov rsi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rcx, r11
  mov r8, [rbp-336]
  mov r9, [rbp-344]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  .L974:
  cmp r13, 7
  jne .L976
  .L974x:
  mov rdx, [rbp-272]
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-368], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-376], rax
  mov qword ptr [rbp-384], rbx
  mov rax, [rbp-40]
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rbp-392], 0
  mov rax, [rdx]
  mov qword ptr [rbp-400], rax
  mov rdi, rax
  mov qword ptr [rbp-400], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_size
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-424], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-432], rax
  mov rax, rbx
  mov rdx, [rbp-432]
  mov qword ptr [rdx], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-480], rax
  mov r11, rbx
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-520], rax
  sub rsp, 8
  mov qword ptr [rbp-520], 0
  push rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  push rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  push rax
  mov rdi, [rbp-376]
  mov rsi, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rcx, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov r8, r11
  mov r9, [rbp-496]
  mov qword ptr [rbp-496], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convCasePairFuel
  add rsp, 32
  jmp .L977
  .L976:
  test r13, r13
  jne .L978
  .L976x:
  mov rdx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L978:
  cmp r13, 1
  jne .L980
  .L978x:
  mov rdx, [rbp-272]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+40]
  mov rdi, rbx
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L980:
  cmp r13, 2
  jne .L982
  .L980x:
  mov rdx, [rbp-272]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+24]
  mov rdi, rbx
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L982:
  cmp r13, 3
  jne .L984
  .L982x:
  mov rdx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L984:
  cmp r13, 5
  jne .L986
  .L984x:
  mov rdx, [rbp-272]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+16]
  mov rdi, rbx
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L986:
  cmp r13, 6
  jne .L988
  .L986x:
  mov rdx, [rbp-272]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+16]
  mov rdi, rbx
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L988:
  cmp r13, 8
  jne .L990
  .L988x:
  mov rdx, [rbp-272]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+40]
  mov rdi, rbx
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L990:
  cmp r13, 9
  jne .L992
  .L990x:
  mov rdx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L992:
  cmp r13, 14
  jne .L994
  .L992x:
  mov rdx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L994:
  cmp r13, 10
  jne .L996
  .L994x:
  mov rdx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L996:
  cmp r13, 11
  jne .L998
  .L996x:
  mov rdx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L998:
  cmp r13, 12
  jne .L1000
  .L998x:
  mov rdx, [rbp-272]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+24]
  mov rdi, rbx
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L1000:
  cmp r13, 13
  jne .L1002
  .L1000x:
  mov rdx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L1002:
  lea rdi, [rip + .Llit_45]
  add rdi, 8
  mov rsi, r13
  mov rdx, [rbp-272]
  mov qword ptr [rbp-272], 0
  call rt_trap_case
  .L1003:
  .L1001:
  .L999:
  .L997:
  .L995:
  .L993:
  .L991:
  .L989:
  .L987:
  .L985:
  .L983:
  .L981:
  .L979:
  .L977:
  .L975:
  jmp .L973
  .L972:
  test r14, r14
  jne .L1004
  .L972x:
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov rax, [rbp-160]
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-760], rax
  cmp qword ptr [rbp-760], 4
  jne .L1006
  mov rdx, [rbp-752]
  mov rax, [rdx+8]
  mov qword ptr [rbp-768], rax
  mov qword ptr [rbp-752], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-776], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-800], rax
  mov r11, rbx
  mov rax, [rbp-768]
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-784]
  mov rsi, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rdx, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rcx, r11
  mov r8, [rbp-816]
  mov r9, [rbp-824]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  .L1006:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-840], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-856], rax
  mov r11, rbx
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-880], rax
  mov rdi, [rbp-840]
  mov rsi, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov rdx, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rcx, r11
  mov r8, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel
  .L1004:
  cmp r14, 1
  jne .L1008
  .L1004x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+40]
  mov rax, [rbp-160]
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-936], rax
  cmp qword ptr [rbp-936], 4
  jne .L1010
  mov rdx, [rbp-928]
  mov rax, [rdx+8]
  mov qword ptr [rbp-944], rax
  mov qword ptr [rbp-928], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-952], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-960], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-976], rax
  mov r11, rbx
  mov rax, [rbp-944]
  mov qword ptr [rbp-992], rax
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-960]
  mov rsi, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rdx, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rcx, r11
  mov r8, [rbp-992]
  mov r9, [rbp-1000]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  .L1010:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1016], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1032], rax
  mov r11, rbx
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-1056], rax
  mov rdi, [rbp-1016]
  mov rsi, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov rdx, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov rcx, r11
  mov r8, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel
  .L1008:
  cmp r14, 2
  jne .L1012
  .L1008x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+24]
  mov rax, [rbp-160]
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1096], rax
  cmp qword ptr [rbp-1096], 4
  jne .L1014
  mov rdx, [rbp-1088]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1104], rax
  mov qword ptr [rbp-1088], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1112], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1136], rax
  mov r11, rbx
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-1120]
  mov rsi, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov rdx, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov rcx, r11
  mov r8, [rbp-1152]
  mov r9, [rbp-1160]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  .L1014:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1176], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1184], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1192], rax
  mov r11, rbx
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-1216], rax
  mov rdi, [rbp-1176]
  mov rsi, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov rdx, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov rcx, r11
  mov r8, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel
  .L1012:
  cmp r14, 3
  jne .L1016
  .L1012x:
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov rax, [rbp-160]
  mov qword ptr [rbp-1232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1240], rax
  cmp qword ptr [rbp-1240], 4
  jne .L1018
  mov rdx, [rbp-1232]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1248], rax
  mov qword ptr [rbp-1232], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1256], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1272], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1280], rax
  mov r11, rbx
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1296], rax
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-1264]
  mov rsi, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov rdx, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov rcx, r11
  mov r8, [rbp-1296]
  mov r9, [rbp-1304]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  .L1018:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1320], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1328], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1336], rax
  mov r11, rbx
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-1352], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-1360], rax
  mov rdi, [rbp-1320]
  mov rsi, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov rdx, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov rcx, r11
  mov r8, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel
  .L1016:
  cmp r14, 5
  jne .L1020
  .L1016x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+16]
  mov rax, [rbp-160]
  mov qword ptr [rbp-1384], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1392], rax
  cmp qword ptr [rbp-1392], 4
  jne .L1022
  mov rdx, [rbp-1384]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1400], rax
  mov qword ptr [rbp-1384], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1408], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1416], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1424], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1432], rax
  mov r11, rbx
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1448], rax
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rbp-1456], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-1416]
  mov rsi, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov rdx, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov rcx, r11
  mov r8, [rbp-1448]
  mov r9, [rbp-1456]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  .L1022:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1472], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1480], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1488], rax
  mov r11, rbx
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-1504], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-1512], rax
  mov rdi, [rbp-1472]
  mov rsi, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov rdx, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  mov rcx, r11
  mov r8, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel
  .L1020:
  cmp r14, 6
  jne .L1024
  .L1020x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+16]
  mov rax, [rbp-160]
  mov qword ptr [rbp-1536], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1544], rax
  cmp qword ptr [rbp-1544], 4
  jne .L1026
  mov rdx, [rbp-1536]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1552], rax
  mov qword ptr [rbp-1536], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1560], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1568], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1576], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1584], rax
  mov r11, rbx
  mov rax, [rbp-1552]
  mov qword ptr [rbp-1600], rax
  mov rax, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov qword ptr [rbp-1608], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-1568]
  mov rsi, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov rdx, [rbp-1584]
  mov qword ptr [rbp-1584], 0
  mov rcx, r11
  mov r8, [rbp-1600]
  mov r9, [rbp-1608]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  .L1026:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1624], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1632], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1640], rax
  mov r11, rbx
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-1656], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-1664], rax
  mov rdi, [rbp-1624]
  mov rsi, [rbp-1632]
  mov qword ptr [rbp-1632], 0
  mov rdx, [rbp-1640]
  mov qword ptr [rbp-1640], 0
  mov rcx, r11
  mov r8, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel
  .L1024:
  cmp r14, 8
  jne .L1028
  .L1024x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+40]
  mov rax, [rbp-160]
  mov qword ptr [rbp-1712], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1720], rax
  cmp qword ptr [rbp-1720], 4
  jne .L1030
  mov rdx, [rbp-1712]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1728], rax
  mov qword ptr [rbp-1712], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1736], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1744], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1752], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1760], rax
  mov r11, rbx
  mov rax, [rbp-1728]
  mov qword ptr [rbp-1776], rax
  mov rax, [rbp-1736]
  mov qword ptr [rbp-1736], 0
  mov qword ptr [rbp-1784], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-1744]
  mov rsi, [rbp-1752]
  mov qword ptr [rbp-1752], 0
  mov rdx, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  mov rcx, r11
  mov r8, [rbp-1776]
  mov r9, [rbp-1784]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  .L1030:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1800], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1808], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1816], rax
  mov r11, rbx
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-1832], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-1840], rax
  mov rdi, [rbp-1800]
  mov rsi, [rbp-1808]
  mov qword ptr [rbp-1808], 0
  mov rdx, [rbp-1816]
  mov qword ptr [rbp-1816], 0
  mov rcx, r11
  mov r8, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel
  .L1028:
  cmp r14, 9
  jne .L1032
  .L1028x:
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov rax, [rbp-160]
  mov qword ptr [rbp-1856], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1864], rax
  cmp qword ptr [rbp-1864], 4
  jne .L1034
  mov rdx, [rbp-1856]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1872], rax
  mov qword ptr [rbp-1856], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1880], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1888], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1896], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1904], rax
  mov r11, rbx
  mov rax, [rbp-1872]
  mov qword ptr [rbp-1920], rax
  mov rax, [rbp-1880]
  mov qword ptr [rbp-1880], 0
  mov qword ptr [rbp-1928], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-1888]
  mov rsi, [rbp-1896]
  mov qword ptr [rbp-1896], 0
  mov rdx, [rbp-1904]
  mov qword ptr [rbp-1904], 0
  mov rcx, r11
  mov r8, [rbp-1920]
  mov r9, [rbp-1928]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  .L1034:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1944], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1952], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1960], rax
  mov r11, rbx
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-1976], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-1984], rax
  mov rdi, [rbp-1944]
  mov rsi, [rbp-1952]
  mov qword ptr [rbp-1952], 0
  mov rdx, [rbp-1960]
  mov qword ptr [rbp-1960], 0
  mov rcx, r11
  mov r8, [rbp-1976]
  mov qword ptr [rbp-1976], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel
  .L1032:
  cmp r14, 10
  jne .L1036
  .L1032x:
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov rax, [rbp-160]
  mov qword ptr [rbp-2000], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2008], rax
  cmp qword ptr [rbp-2008], 4
  jne .L1038
  mov rdx, [rbp-2000]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2016], rax
  mov qword ptr [rbp-2000], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2024], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2032], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2040], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2048], rax
  mov r11, rbx
  mov rax, [rbp-2016]
  mov qword ptr [rbp-2064], rax
  mov rax, [rbp-2024]
  mov qword ptr [rbp-2024], 0
  mov qword ptr [rbp-2072], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-2032]
  mov rsi, [rbp-2040]
  mov qword ptr [rbp-2040], 0
  mov rdx, [rbp-2048]
  mov qword ptr [rbp-2048], 0
  mov rcx, r11
  mov r8, [rbp-2064]
  mov r9, [rbp-2072]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  .L1038:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2088], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2096], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2104], rax
  mov r11, rbx
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-2120], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-2128], rax
  mov rdi, [rbp-2088]
  mov rsi, [rbp-2096]
  mov qword ptr [rbp-2096], 0
  mov rdx, [rbp-2104]
  mov qword ptr [rbp-2104], 0
  mov rcx, r11
  mov r8, [rbp-2120]
  mov qword ptr [rbp-2120], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel
  .L1036:
  cmp r14, 11
  jne .L1040
  .L1036x:
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov rax, [rbp-160]
  mov qword ptr [rbp-2144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2152], rax
  cmp qword ptr [rbp-2152], 4
  jne .L1042
  mov rdx, [rbp-2144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2160], rax
  mov qword ptr [rbp-2144], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2168], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2176], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2184], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2192], rax
  mov r11, rbx
  mov rax, [rbp-2160]
  mov qword ptr [rbp-2208], rax
  mov rax, [rbp-2168]
  mov qword ptr [rbp-2168], 0
  mov qword ptr [rbp-2216], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-2176]
  mov rsi, [rbp-2184]
  mov qword ptr [rbp-2184], 0
  mov rdx, [rbp-2192]
  mov qword ptr [rbp-2192], 0
  mov rcx, r11
  mov r8, [rbp-2208]
  mov r9, [rbp-2216]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  .L1042:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2232], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2240], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2248], rax
  mov r11, rbx
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-2264], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-2272], rax
  mov rdi, [rbp-2232]
  mov rsi, [rbp-2240]
  mov qword ptr [rbp-2240], 0
  mov rdx, [rbp-2248]
  mov qword ptr [rbp-2248], 0
  mov rcx, r11
  mov r8, [rbp-2264]
  mov qword ptr [rbp-2264], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel
  .L1040:
  cmp r14, 12
  jne .L1044
  .L1040x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+24]
  mov rax, [rbp-160]
  mov qword ptr [rbp-2304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2312], rax
  cmp qword ptr [rbp-2312], 4
  jne .L1046
  mov rdx, [rbp-2304]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2320], rax
  mov qword ptr [rbp-2304], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2328], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2336], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2344], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2352], rax
  mov r11, rbx
  mov rax, [rbp-2320]
  mov qword ptr [rbp-2368], rax
  mov rax, [rbp-2328]
  mov qword ptr [rbp-2328], 0
  mov qword ptr [rbp-2376], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-2336]
  mov rsi, [rbp-2344]
  mov qword ptr [rbp-2344], 0
  mov rdx, [rbp-2352]
  mov qword ptr [rbp-2352], 0
  mov rcx, r11
  mov r8, [rbp-2368]
  mov r9, [rbp-2376]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  .L1046:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2392], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2400], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2408], rax
  mov r11, rbx
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-2424], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-2432], rax
  mov rdi, [rbp-2392]
  mov rsi, [rbp-2400]
  mov qword ptr [rbp-2400], 0
  mov rdx, [rbp-2408]
  mov qword ptr [rbp-2408], 0
  mov rcx, r11
  mov r8, [rbp-2424]
  mov qword ptr [rbp-2424], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel
  .L1044:
  cmp r14, 13
  jne .L1048
  .L1044x:
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov rax, [rbp-160]
  mov qword ptr [rbp-2448], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2456], rax
  cmp qword ptr [rbp-2456], 4
  jne .L1050
  mov rdx, [rbp-2448]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2464], rax
  mov qword ptr [rbp-2448], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2472], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2480], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2488], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2496], rax
  mov r11, rbx
  mov rax, [rbp-2464]
  mov qword ptr [rbp-2512], rax
  mov rax, [rbp-2472]
  mov qword ptr [rbp-2472], 0
  mov qword ptr [rbp-2520], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-2480]
  mov rsi, [rbp-2488]
  mov qword ptr [rbp-2488], 0
  mov rdx, [rbp-2496]
  mov qword ptr [rbp-2496], 0
  mov rcx, r11
  mov r8, [rbp-2512]
  mov r9, [rbp-2520]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  .L1050:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2536], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2544], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2552], rax
  mov r11, rbx
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-2568], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-2576], rax
  mov rdi, [rbp-2536]
  mov rsi, [rbp-2544]
  mov qword ptr [rbp-2544], 0
  mov rdx, [rbp-2552]
  mov qword ptr [rbp-2552], 0
  mov rcx, r11
  mov r8, [rbp-2568]
  mov qword ptr [rbp-2568], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel
  .L1048:
  cmp r14, 14
  jne .L1052
  .L1048x:
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov rax, [rbp-160]
  mov qword ptr [rbp-2592], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2600], rax
  cmp qword ptr [rbp-2600], 4
  jne .L1054
  mov rdx, [rbp-2592]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2608], rax
  mov qword ptr [rbp-2592], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2616], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2624], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2632], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2640], rax
  mov r11, rbx
  mov rax, [rbp-2608]
  mov qword ptr [rbp-2656], rax
  mov rax, [rbp-2616]
  mov qword ptr [rbp-2616], 0
  mov qword ptr [rbp-2664], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-2624]
  mov rsi, [rbp-2632]
  mov qword ptr [rbp-2632], 0
  mov rdx, [rbp-2640]
  mov qword ptr [rbp-2640], 0
  mov rcx, r11
  mov r8, [rbp-2656]
  mov r9, [rbp-2664]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  .L1054:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2680], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2688], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2696], rax
  mov r11, rbx
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-2712], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-2720], rax
  mov rdi, [rbp-2680]
  mov rsi, [rbp-2688]
  mov qword ptr [rbp-2688], 0
  mov rdx, [rbp-2696]
  mov qword ptr [rbp-2696], 0
  mov rcx, r11
  mov r8, [rbp-2712]
  mov qword ptr [rbp-2712], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel
  .L1052:
  lea rdi, [rip + .Llit_45]
  add rdi, 8
  mov rsi, r14
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  call rt_trap_case
  .L1053:
  .L1049:
  .L1045:
  .L1041:
  .L1037:
  .L1033:
  .L1029:
  .L1025:
  .L1021:
  .L1017:
  .L1013:
  .L1009:
  .L1005:
  .L973:
  .L971:
  .L969:
  .L967:
  .L965:
  .L963:
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaHoLegacyFuel_lam1067
vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaHoLegacyFuel_lam1067:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rsi
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  mov rax, rsi
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  push rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  push rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rcx, [rbp-104]
  mov r8, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov r9, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convSpinesFuel
  add rsp, 16
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaHoLegacyFuel
vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaHoLegacyFuel:
  push rbx
  push r12
  push r13
  push r14
  push r15
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1472
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1472], 0
  mov qword ptr [rbp-1432], 0
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rbp-1384], 0
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rbp-1296], 0
  mov qword ptr [rbp-1256], 0
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rbp-1160], 0
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-952], 0
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov r14, rcx
  mov rbx, r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+64]
  mov qword ptr [rbp-64], rax
  .L1056:
  test r13, r13
  jg .L1057
  .L1056x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuelDiag
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L1058
  .L1057:
  mov rax, [rbp-64]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 4
  jne .L1059
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+16]
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, [rbp-120]
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9416
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r15, rax
  cmp r15, 1
  jne .L1061
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-208], rax
  mov qword ptr [rbp-216], r14
  mov qword ptr [rbp-224], rbx
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rdx+8], rbx
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-248], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rsi, rax
  mov qword ptr [rbp-256], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_applySpine
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_applySpine
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rcx, r14
  mov r8, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
  .L1061:
  test r15, r15
  jne .L1063
  .L1061x:
  cmp rbx, [rbp-120]
  jne .L1065
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-296], rax
  mov qword ptr [rbp-304], r14
  mov rax, [rbp-56]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-320], rax
  mov qword ptr [rbp-328], rbx
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rdx+8], rbx
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp+64], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp+72], rax
  mov rdi, [rbp-280]
  mov rsi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rcx, r14
  mov r8, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov r9, [rbp-320]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convSpinesFuel
  .L1065:
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-384], rax
  mov qword ptr [rbp-392], r14
  mov qword ptr [rbp-400], rbx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-416], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-440], rax
  sub rsp, 8
  mov qword ptr [rbp-440], 0
  push rax
  mov rdi, [rbp-368]
  mov rsi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rcx, r14
  mov r8, rbx
  mov r9, [rbp-408]
  mov qword ptr [rbp-408], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  add rsp, 16
  mov qword ptr [rbp-448], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-456], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaHoLegacyFuel_lam1067]
  mov rdx, [rbp-456]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov qword ptr [rdx+16], r13
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rdx+24], rax
  mov qword ptr [rdx+32], r14
  mov qword ptr [rdx+40], rbx
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L1063:
  lea rdi, [rip + .Llit_46]
  add rdi, 8
  mov rsi, r15
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  call rt_trap_case
  .L1064:
  .L1062:
  jmp .L1060
  .L1059:
  cmp r12, 3
  jne .L1068
  .L1059x:
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-472], rax
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-488], rax
  cmp qword ptr [rbp-488], 1
  jne .L1070
  mov rdx, [rbp-480]
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov qword ptr [rbp-480], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-504], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-528], rax
  mov qword ptr [rbp-536], r14
  mov qword ptr [rbp-544], rbx
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-560], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-584], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-592], rax
  call rt_alloc32
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-608], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-632], rax
  sub rsp, 8
  mov qword ptr [rbp-632], 0
  push rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  push rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  push rax
  mov rdi, [rbp-512]
  mov rsi, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rcx, r14
  mov r8, rbx
  mov r9, [rbp-552]
  mov qword ptr [rbp-552], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaHeadLegacyFuel
  add rsp, 32
  jmp .L1071
  .L1070:
  cmp qword ptr [rbp-488], 0
  jne .L1072
  .L1070x:
  mov rdx, [rbp-480]
  mov rax, [rdx+8]
  mov qword ptr [rbp-640], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-648], rax
  mov qword ptr [rbp-480], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-656], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-680], rax
  mov qword ptr [rbp-688], r14
  mov qword ptr [rbp-696], rbx
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-712], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-744], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-752], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-744]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-768], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-792], rax
  sub rsp, 8
  mov qword ptr [rbp-792], 0
  push rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  push rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  push rax
  mov rdi, [rbp-664]
  mov rsi, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rcx, r14
  mov r8, rbx
  mov r9, [rbp-704]
  mov qword ptr [rbp-704], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaHeadLegacyFuel
  add rsp, 32
  jmp .L1073
  .L1072:
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-800], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-816], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-824], rax
  mov rdi, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1NoLoc
  .L1073:
  .L1071:
  jmp .L1069
  .L1068:
  test r12, r12
  jne .L1074
  .L1068x:
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-840], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-856], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-864], rax
  mov rdi, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1NoLoc
  .L1074:
  cmp r12, 1
  jne .L1076
  .L1074x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+40]
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-912], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-928], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-936], rax
  mov rdi, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1NoLoc
  .L1076:
  cmp r12, 2
  jne .L1078
  .L1076x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+24]
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-968], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-984], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-992], rax
  mov rdi, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1NoLoc
  .L1078:
  cmp r12, 5
  jne .L1080
  .L1078x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1016], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rbp-1032], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1040], rax
  mov rdi, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1NoLoc
  .L1080:
  cmp r12, 6
  jne .L1082
  .L1080x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1064], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rbp-1080], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1088], rax
  mov rdi, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1NoLoc
  .L1082:
  cmp r12, 7
  jne .L1084
  .L1082x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1120], 0
  mov qword ptr [rbp-1128], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1136], rax
  mov rdi, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1NoLoc
  .L1084:
  cmp r12, 8
  jne .L1086
  .L1084x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+40]
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1200], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1208], rax
  mov rdi, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1NoLoc
  .L1086:
  cmp r12, 9
  jne .L1088
  .L1086x:
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1232], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-1240], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1248], rax
  mov rdi, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1NoLoc
  .L1088:
  cmp r12, 14
  jne .L1090
  .L1088x:
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1272], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rbp-1280], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1288], rax
  mov rdi, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1NoLoc
  .L1090:
  cmp r12, 10
  jne .L1092
  .L1090x:
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1312], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1312], 0
  mov qword ptr [rbp-1320], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1328], rax
  mov rdi, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1NoLoc
  .L1092:
  cmp r12, 11
  jne .L1094
  .L1092x:
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1352], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rbp-1360], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1368], rax
  mov rdi, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1NoLoc
  .L1094:
  cmp r12, 12
  jne .L1096
  .L1094x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+24]
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1408], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rbp-1416], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1424], rax
  mov rdi, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1NoLoc
  .L1096:
  cmp r12, 13
  jne .L1098
  .L1096x:
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1448], 0
  mov qword ptr [rbp-1456], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1464], rax
  mov rdi, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1NoLoc
  .L1098:
  lea rdi, [rip + .Llit_46]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  call rt_trap_case
  .L1099:
  .L1097:
  .L1095:
  .L1093:
  .L1091:
  .L1089:
  .L1087:
  .L1085:
  .L1083:
  .L1081:
  .L1079:
  .L1077:
  .L1075:
  .L1069:
  .L1060:
  .L1058:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaHeadLegacyFuel_lam1105
vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaHeadLegacyFuel_lam1105:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rsi
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  mov rax, rsi
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  push rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  push rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rcx, [rbp-104]
  mov r8, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov r9, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convSpinesFuel
  add rsp, 16
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaHeadLegacyFuel
vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaHeadLegacyFuel:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov rbx, r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+40]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp+48]
  mov qword ptr [rbp-80], rax
  .L1100:
  test r12, r12
  jg .L1101
  .L1100x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuelDiag
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L1102
  .L1101:
  mov rdi, [rbp-80]
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov qword ptr [rbp-120], 0
  call rt_nat_from_int
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  mov qword ptr [rbp-144], 0
  call rt_nat_from_int
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L1103
  mov rdi, [rbp-80]
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  mov qword ptr [rbp-168], 0
  call rt_nat_from_int
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  mov qword ptr [rbp-184], 0
  call rt_nat_from_int
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call rt_nat_sub
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  mov qword ptr [rbp-216], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_splitAtVals
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-272], rax
  mov qword ptr [rbp-280], rbx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-232]
  mov qword ptr [rbp-232], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_applySpine
  mov qword ptr [rbp-296], rax
  sub rsp, 8
  mov qword ptr [rbp-296], 0
  push rax
  mov rdi, [rbp-248]
  mov rsi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rcx, [rbp-272]
  mov r8, rbx
  mov r9, [rbp-288]
  mov qword ptr [rbp-288], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  add rsp, 16
  mov qword ptr [rbp-304], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-312], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaHeadLegacyFuel_lam1105]
  mov rdx, [rbp-312]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov qword ptr [rdx+16], r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rdx+40], rbx
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L1103:
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-344], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1NoLoc
  .L1102:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaPattern
vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaPattern:
  push rbx
  push r12
  push r13
  push r14
  push r15
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 512
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov r12, rcx
  mov rbx, r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+64]
  mov qword ptr [rbp-64], rax
  .L1106:
  mov rax, [rbp-16]
  test rax, rax
  jg .L1107
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuelDiag
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L1108
  .L1107:
  mov rdi, [rbp-56]
  call vuna_Vunac_x46_Core_x46_Conv_x46_patternSpineOf
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov r15, [rdx]
  test r15, r15
  jne .L1109
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-136], rax
  mov r11, r12
  mov r10, rbx
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp+64], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rcx, r11
  mov r8, r10
  mov r9, [rbp-160]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaHoLegacyFuel
  .L1109:
  cmp r15, 1
  jne .L1111
  .L1109x:
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov r13, [rdx+8]
  mov rdi, rbx
  mov rsi, [rbp-32]
  mov rdx, r12
  call vuna_Vunac_x46_Core_x46_Conv_x46_metaCreatedDepth
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r14, rax
  cmp r14, 1
  jne .L1113
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  jmp .L1114
  .L1113:
  test r14, r14
  jne .L1115
  .L1113x:
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_quote]
  mov qword ptr [rbp-232], rax
  mov r11, r12
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-248], rax
  mov rsi, r11
  mov rdx, rax
  mov qword ptr [rbp-248], 0
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-256], rax
  mov rdi, r13
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-264], rax
  mov rdi, rax
  mov qword ptr [rbp-264], 0
  call rt_nat_from_int
  mov qword ptr [rbp-272], rax
  mov rdi, r13
  call vuna_Vunac_x46_Core_x46_Conv_x46_spineLevels
  mov qword ptr [rbp-280], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_metaAt_3]
  mov qword ptr [rbp-288], rax
  mov qword ptr [rbp-296], rbx
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1117
  mov rsi, rbx
  mov rdi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov r11, [rdi]
  call r11
  jmp .L1118
  .L1117:
  sub rsp, 8
  mov rax, [rbp-296]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-288]
  call rt_apply
  add rsp, 16
  .L1118:
  mov qword ptr [rbp-304], rax
  mov rax, 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rsi, [rbp-312]
  mov rdx, rax
  mov qword ptr [rbp-320], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L1119
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 45
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-344], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1NoLoc
  .L1119:
  mov rdi, [rbp-224]
  mov rsi, r12
  mov rdx, 0
  mov rcx, r13
  mov r8, [rbp-256]
  call vuna_Vunac_x46_Core_x46_Conv_x46_termScopedTo
  test rax, rax
  je .L1121
  mov qword ptr [rbp-360], rbx
  mov qword ptr [rbp-368], r13
  mov rax, [rbp-224]
  mov qword ptr [rbp-376], rax
  mov qword ptr [rbp-384], r12
  mov rax, [rbp-272]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-400], rax
  mov r11, r12
  mov rax, 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-392]
  mov rsi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, r11
  mov rcx, [rbp-416]
  mov r8, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov r9, rax
  mov qword ptr [rbp-432], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody
  mov qword ptr [rbp-440], rax
  mov rdi, r13
  mov qword ptr [rbp-368], 0
  mov rsi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, r12
  mov rcx, rax
  mov qword ptr [rbp-440], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_patternSolution
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-456], rax
  mov rdi, rbx
  mov rsi, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, rax
  mov qword ptr [rbp-456], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_solsCons
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-472], 0
  jmp .L1122
  .L1121:
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 43
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-496], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1NoLoc
  .L1122:
  .L1120:
  jmp .L1116
  .L1115:
  lea rdi, [rip + .Llit_48]
  add rdi, 8
  mov rsi, r14
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  call rt_trap_case
  .L1116:
  .L1114:
  jmp .L1112
  .L1111:
  lea rdi, [rip + .Llit_48]
  add rdi, 8
  mov rsi, r15
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  call rt_trap_case
  .L1112:
  .L1110:
  .L1108:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel_lam1140
vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel_lam1140:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rsi
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  mov rax, rsi
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  push rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  push rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rcx, [rbp-104]
  mov r8, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov r9, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convSpinesFuel
  add rsp, 16
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 560
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov r12, rcx
  mov rbx, r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+48]
  mov qword ptr [rbp-64], rax
  .L1123:
  test r13, r13
  jg .L1124
  .L1123x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuelDiag
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L1125
  .L1124:
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, rbx
  mov rdx, [rbp-112]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9416
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L1126
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-176], rax
  mov qword ptr [rbp-184], r12
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_applySpine
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rcx, r12
  mov r8, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
  .L1126:
  cmp qword ptr [rbp-144], 0
  jne .L1128
  .L1126x:
  mov rdx, [rbp-56]
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 0
  jne .L1130
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, r12
  mov rdx, rbx
  mov rcx, [rbp-64]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaEmpty
  .L1130:
  mov rax, [rbp-64]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 4
  jne .L1132
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-240]
  cmp rax, rbx
  jne .L1134
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-272], rax
  mov qword ptr [rbp-280], r12
  mov rax, [rbp-56]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-296], rax
  mov qword ptr [rbp-304], rbx
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rdx+8], rbx
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp+48], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp+56], rax
  mov rdi, [rbp-256]
  mov rsi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rcx, r12
  mov r8, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov r9, [rbp-296]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convSpinesFuel
  .L1134:
  mov rax, [rbp-32]
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rsi, [rbp-240]
  mov rdx, [rbp-352]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9416
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-384], rax
  cmp qword ptr [rbp-384], 1
  jne .L1136
  mov rdx, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  sub r13, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-392]
  mov rsi, [rbp-248]
  mov qword ptr [rbp-248], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_applySpine
  mov qword ptr [rbp-64], rax
  jmp .L1123
  .L1136:
  cmp qword ptr [rbp-384], 0
  jne .L1138
  .L1136x:
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-416], rax
  mov qword ptr [rbp-424], r12
  mov qword ptr [rbp-432], rbx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-448], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-472], rax
  sub rsp, 8
  mov qword ptr [rbp-472], 0
  push rax
  mov rdi, [rbp-400]
  mov rsi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rcx, r12
  mov r8, rbx
  mov r9, [rbp-440]
  mov qword ptr [rbp-440], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  add rsp, 16
  mov qword ptr [rbp-480], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-488], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel_lam1140]
  mov rdx, [rbp-488]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov qword ptr [rdx+16], r13
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rdx+24], rax
  mov qword ptr [rdx+32], r12
  mov qword ptr [rdx+40], rbx
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L1138:
  lea rdi, [rip + .Llit_49]
  add rdi, 8
  mov rsi, [rbp-384]
  mov rdx, [rbp-376]
  mov qword ptr [rbp-376], 0
  call rt_trap_case
  .L1139:
  .L1137:
  .L1135:
  jmp .L1133
  .L1132:
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-520], rax
  mov r11, r12
  mov r10, rbx
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-504]
  mov rsi, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rcx, r11
  mov r8, r10
  mov r9, [rbp-544]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaPattern
  .L1133:
  .L1131:
  jmp .L1129
  .L1128:
  lea rdi, [rip + .Llit_49]
  add rdi, 8
  mov rsi, [rbp-144]
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  call rt_trap_case
  .L1129:
  .L1127:
  .L1125:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_conv
vuna_Vunac_x46_Core_x46_Conv_x46_conv:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L1141:
  mov rdi, 0
  call rt_obs_level
  mov qword ptr [rbp-56], rax
  mov rax, 3
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L1142
  lea rax, [rip + .Llit_53]
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_obs_counter
  jmp .L1143
  .L1142:
  mov rax, 0
  .L1143:
  mov rax, 3
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_34]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_log_on
  test rax, rax
  je .L1144
  mov rax, 3
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_34]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_50]
  mov qword ptr [rbp-128], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_quote]
  mov qword ptr [rbp-136], rax
  mov r11, rbx
  mov rax, [rbp-40]
  mov qword ptr [rbp-152], rax
  mov rsi, r11
  mov rdx, rax
  mov rdi, [rbp-136]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-160], rax
  mov rdi, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-128]
  call rt_str_concat
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_36]
  mov rsi, rax
  mov rdi, [rbp-128]
  call rt_str_concat
  mov qword ptr [rbp-128], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_quote]
  mov qword ptr [rbp-168], rax
  mov r11, rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-184], rax
  mov rsi, r11
  mov rdx, rax
  mov rdi, [rbp-168]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-128]
  call rt_str_concat
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_51]
  mov rsi, rax
  mov rdi, [rbp-128]
  call rt_str_concat
  mov qword ptr [rbp-128], rax
  mov rdi, rbx
  mov rsi, [rbp-40]
  call vuna_Vunac_x46_Core_x46_Eval_x46_showValueAt
  mov rsi, rax
  mov rdi, [rbp-128]
  call rt_str_concat
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_36]
  mov rsi, rax
  mov rdi, [rbp-128]
  call rt_str_concat
  mov qword ptr [rbp-128], rax
  mov rdi, rbx
  mov rsi, [rbp-48]
  call vuna_Vunac_x46_Core_x46_Eval_x46_showValueAt
  mov rsi, rax
  mov rdi, [rbp-128]
  call rt_str_concat
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_52]
  mov rsi, rax
  mov rdi, [rbp-128]
  call rt_str_concat
  mov qword ptr [rbp-128], rax
  mov rdi, rbx
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-128]
  call rt_str_concat
  mov qword ptr [rbp-128], rax
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, rax
  call rt_log_emit
  jmp .L1145
  .L1144:
  mov rax, 0
  .L1145:
  mov rdi, [rip + rt_caf_Vunac_x46_Core_x46_Conv_x46_convFuelBase]
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rcx, rbx
  mov r8, [rbp-40]
  mov r9, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
.globl vuna_Vunac_x46_Core_x46_Conv_x46_solveMeta
vuna_Vunac_x46_Core_x46_Conv_x46_solveMeta:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L1146:
  mov rdi, 0
  call rt_obs_level
  mov qword ptr [rbp-64], rax
  mov rax, 2
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L1147
  lea rax, [rip + .Llit_54]
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_obs_counter
  jmp .L1148
  .L1147:
  mov rax, 0
  .L1148:
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Conv_x46_convFuelBase]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-152], rax
  sub rsp, 8
  push rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov rdx, [rbp-120]
  mov rcx, [rbp-128]
  mov r8, [rbp-136]
  mov r9, [rbp-144]
  call vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  add rsp, 16
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
