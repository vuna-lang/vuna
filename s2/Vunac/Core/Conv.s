.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 26
  .ascii "vuna.counter.conv.mismatch"
.Llit_1:
  .quad 12
  .ascii "conv: meta ?"
.Llit_2:
  .quad 50
  .ascii " has no registered creation depth (solve at depth "
.Llit_3:
  .quad 1
  .ascii ")"
.Llit_4:
  .quad 1
  .ascii "_"
.Llit_5:
  .quad 4
  .ascii "conv"
.Llit_6:
  .quad 15
  .ascii "Vunac.Core.Conv"
.Llit_7:
  .quad 6
  .ascii "vapp: "
.Llit_8:
  .quad 4
  .ascii " <> "
.Llit_9:
  .quad 5
  .ascii " | x="
.Llit_10:
  .quad 4
  .ascii " x2="
.Llit_11:
  .quad 9
  .ascii "conv-in: "
.Llit_12:
  .quad 5
  .ascii " |v: "
.Llit_13:
  .quad 2
  .ascii " @"
.Llit_14:
  .quad 22
  .ascii "vuna.counter.core.conv"
.Llit_15:
  .quad 23
  .ascii "vuna.counter.meta.solve"
.section .text
.globl vuna_Vunac_x46_Core_x46_Conv_x46_isNatCtorName
vuna_Vunac_x46_Core_x46_Conv_x46_isNatCtorName:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L1
  mov rax, 1
  jmp .L2
  .L1:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_sameNatValue
vuna_Vunac_x46_Core_x46_Conv_x46_sameNatValue:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L3:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Core_x46_Eval_x46_asNat
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L4
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Core_x46_Eval_x46_asNat
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L6
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  xor rax, rax
  mov r11, [rbp-48]
  mov r10, [rbp-72]
  cmp r11, r10
  sete al
  jmp .L7
  .L6:
  cmp qword ptr [rbp-64], 0
  jne .L8
  .L6x:
  mov rax, 0
  jmp .L9
  .L8:
  call rt_trap_impossible
  .L9:
  .L7:
  jmp .L5
  .L4:
  cmp qword ptr [rbp-40], 0
  jne .L10
  .L4x:
  mov rax, 0
  jmp .L11
  .L10:
  call rt_trap_impossible
  .L11:
  .L5:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_isNatLikeHead
vuna_Vunac_x46_Core_x46_Conv_x46_isNatLikeHead:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L12:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 3
  jne .L13
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L15
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdi, [rbp-64]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L15:
  mov rax, 0
  .L16:
  jmp .L14
  .L13:
  cmp qword ptr [rbp-32], 6
  jne .L17
  .L13x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdi, [rbp-80]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L17:
  mov rax, 0
  .L18:
  .L14:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_isNatLikeValue
vuna_Vunac_x46_Core_x46_Conv_x46_isNatLikeValue:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L19:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 5
  jne .L20
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdi, [rbp-40]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_isNatLikeHead
  .L20:
  cmp rbx, 3
  jne .L22
  .L20x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L24
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdi, [rbp-80]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_isNatCtorName
  .L24:
  mov rax, 0
  .L25:
  jmp .L23
  .L22:
  cmp rbx, 6
  jne .L26
  .L22x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdi, [rbp-96]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_isNatCtorName
  .L26:
  cmp rbx, 14
  jne .L28
  .L26x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L29
  .L28:
  mov rax, 0
  .L29:
  .L27:
  .L23:
  .L21:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convFuelBase
vuna_Vunac_x46_Core_x46_Conv_x46_convFuelBase:
  mov rax, 4096
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_isNilList
vuna_Vunac_x46_Core_x46_Conv_x46_isNilList:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L30:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L31
  mov rax, 1
  jmp .L32
  .L31:
  mov rax, 0
  .L32:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_sameNeutralAtom
vuna_Vunac_x46_Core_x46_Conv_x46_sameNeutralAtom:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L33:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L34
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L36
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-88]
  call rt_str_eq
  test rax, rax
  je .L38
  xor rax, rax
  mov r11, [rbp-56]
  mov r10, [rbp-96]
  cmp r11, r10
  sete al
  jmp .L39
  .L38:
  mov rax, 0
  .L39:
  test rax, rax
  je .L40
  .L39x:
  mov rdi, [rbp-64]
  call vuna_Vunac_x46_Core_x46_Conv_x46_isNilList
  jmp .L41
  .L40:
  mov rax, 0
  .L41:
  test rax, rax
  je .L42
  .L41x:
  mov rdi, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_isNilList
  .L42:
  mov rax, 0
  .L43:
  jmp .L37
  .L36:
  mov rax, 0
  .L37:
  jmp .L35
  .L34:
  cmp qword ptr [rbp-40], 1
  jne .L44
  .L34x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L46
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-128]
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-144]
  call rt_str_eq
  test rax, rax
  je .L48
  mov rdi, [rbp-120]
  call vuna_Vunac_x46_Core_x46_Conv_x46_isNilList
  jmp .L49
  .L48:
  mov rax, 0
  .L49:
  test rax, rax
  je .L50
  .L49x:
  mov rdi, [rbp-152]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_isNilList
  .L50:
  mov rax, 0
  .L51:
  jmp .L47
  .L46:
  mov rax, 0
  .L47:
  jmp .L45
  .L44:
  call rt_trap_impossible
  .L45:
  .L35:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_fastSame
vuna_Vunac_x46_Core_x46_Conv_x46_fastSame:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 528
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L52:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L53
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L55
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_levelEq
  .L55:
  mov rax, 0
  .L56:
  jmp .L54
  .L53:
  cmp rbx, 9
  jne .L57
  .L53x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 9
  jne .L59
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  xor rax, rax
  mov r11, [rbp-80]
  mov r10, [rbp-104]
  cmp r11, r10
  sete al
  jmp .L60
  .L59:
  mov rax, 0
  .L60:
  jmp .L58
  .L57:
  cmp rbx, 14
  jne .L61
  .L57x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 14
  jne .L63
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  xor rax, rax
  mov r11, [rbp-112]
  mov r10, [rbp-136]
  cmp r11, r10
  sete al
  jmp .L64
  .L63:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_sameNatValue
  .L64:
  jmp .L62
  .L61:
  cmp rbx, 10
  jne .L65
  .L61x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 10
  jne .L67
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_eq
  .L67:
  mov rax, 0
  .L68:
  jmp .L66
  .L65:
  cmp rbx, 13
  jne .L69
  .L65x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 13
  jne .L71
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-176]
  movsd xmm0, qword ptr [rax]
  mov rax, [rbp-200]
  movsd xmm1, qword ptr [rax]
  ucomisd xmm0, xmm1
  setnp al
  movzx rax, al
  sete dl
  and rdx, 1
  and rax, rdx
  jmp .L72
  .L71:
  mov rax, 0
  .L72:
  jmp .L70
  .L69:
  cmp rbx, 11
  jne .L73
  .L69x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 11
  jne .L75
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-208]
  test rax, rax
  je .L77
  mov rax, [rbp-232]
  jmp .L78
  .L77:
  mov rdi, [rbp-232]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Core_x46_not
  .L78:
  jmp .L76
  .L75:
  mov rax, 0
  .L76:
  jmp .L74
  .L73:
  cmp rbx, 3
  jne .L79
  .L73x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 3
  jne .L81
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Core_x46_Conv_x46_isNatLikeValue
  test rax, rax
  je .L83
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Core_x46_Conv_x46_isNatLikeValue
  jmp .L84
  .L83:
  mov rax, 0
  .L84:
  test rax, rax
  je .L85
  .L84x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_sameNatValue
  .L85:
  mov rdi, [rbp-240]
  mov rsi, [rbp-264]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_sameNeutralAtom
  .L81:
  mov rax, 0
  .L82:
  jmp .L80
  .L79:
  cmp rbx, 6
  jne .L87
  .L79x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  cmp qword ptr [rbp-296], 6
  jne .L89
  mov rdx, [rbp-288]
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-288]
  mov rax, [rdx+16]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-272]
  mov rsi, [rbp-304]
  call rt_str_eq
  test rax, rax
  je .L91
  mov rdi, [rbp-280]
  call vuna_Vunac_x46_Core_x46_Conv_x46_isNilList
  jmp .L92
  .L91:
  mov rax, 0
  .L92:
  test rax, rax
  je .L93
  .L92x:
  mov rdi, [rbp-312]
  call vuna_Vunac_x46_Core_x46_Conv_x46_isNilList
  jmp .L94
  .L93:
  mov rax, 0
  .L94:
  test rax, rax
  je .L95
  .L94x:
  mov rax, 1
  jmp .L96
  .L95:
  mov rdi, [rbp-272]
  call vuna_Vunac_x46_Core_x46_Conv_x46_isNatCtorName
  test rax, rax
  je .L97
  mov rdi, [rbp-304]
  call vuna_Vunac_x46_Core_x46_Conv_x46_isNatCtorName
  jmp .L98
  .L97:
  mov rax, 0
  .L98:
  test rax, rax
  je .L99
  .L98x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_sameNatValue
  .L99:
  mov rax, 0
  .L100:
  .L96:
  jmp .L90
  .L89:
  mov rax, 0
  .L90:
  jmp .L88
  .L87:
  cmp rbx, 5
  jne .L101
  .L87x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-344], rax
  cmp qword ptr [rbp-344], 5
  jne .L103
  mov rdx, [rbp-336]
  mov rax, [rdx+8]
  mov rdx, [rbp-336]
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Core_x46_Conv_x46_isNatLikeValue
  test rax, rax
  je .L105
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Core_x46_Conv_x46_isNatLikeValue
  jmp .L106
  .L105:
  mov rax, 0
  .L106:
  test rax, rax
  je .L107
  .L106x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_sameNatValue
  .L107:
  mov rax, 0
  .L108:
  jmp .L104
  .L103:
  mov rax, 0
  .L104:
  jmp .L102
  .L101:
  cmp rbx, 1
  jne .L109
  .L101x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov rax, 0
  jmp .L110
  .L109:
  cmp rbx, 2
  jne .L111
  .L109x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L112
  .L111:
  cmp rbx, 4
  jne .L113
  .L111x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L114
  .L113:
  cmp rbx, 7
  jne .L115
  .L113x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L116
  .L115:
  cmp rbx, 8
  jne .L117
  .L115x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov rax, 0
  jmp .L118
  .L117:
  cmp rbx, 12
  jne .L119
  .L117x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L120
  .L119:
  call rt_trap_impossible
  .L120:
  .L118:
  .L116:
  .L114:
  .L112:
  .L110:
  .L102:
  .L88:
  .L80:
  .L74:
  .L70:
  .L66:
  .L62:
  .L58:
  .L54:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_zonkMetaValue
vuna_Vunac_x46_Core_x46_Conv_x46_zonkMetaValue:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L121:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 4
  jne .L122
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Core_x46_Term_x46_solsLookup
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L124
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_applySpine
  .L124:
  cmp qword ptr [rbp-72], 0
  jne .L126
  .L124x:
  mov rax, [rbp-24]
  jmp .L127
  .L126:
  call rt_trap_impossible
  .L127:
  .L125:
  jmp .L123
  .L122:
  mov rax, [rbp-24]
  .L123:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_sameSpineFast
vuna_Vunac_x46_Core_x46_Conv_x46_sameSpineFast:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L128:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L129
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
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
  jne .L131
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_zonkMetaValue
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-88]
  call vuna_Vunac_x46_Core_x46_Conv_x46_zonkMetaValue
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Conv_x46_fastSame
  test rax, rax
  je .L133
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-32], rax
  jmp .L128
  .L133:
  mov rax, 0
  .L134:
  jmp .L132
  .L131:
  mov rax, 0
  .L132:
  jmp .L130
  .L129:
  cmp qword ptr [rbp-48], 0
  jne .L135
  .L129x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L137
  mov rax, 1
  jmp .L138
  .L137:
  mov rax, 0
  .L138:
  jmp .L136
  .L135:
  call rt_trap_impossible
  .L136:
  .L130:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_fastSameSols
vuna_Vunac_x46_Core_x46_Conv_x46_fastSameSols:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L139:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 5
  jne .L140
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 5
  jne .L142
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  call vuna_Vunac_x46_Core_x46_Conv_x46_zonkMetaValue
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-88]
  call vuna_Vunac_x46_Core_x46_Conv_x46_zonkMetaValue
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Conv_x46_fastSame
  test rax, rax
  je .L144
  mov rdi, [rbp-16]
  mov rsi, [rbp-64]
  call vuna_Vunac_x46_Core_x46_Conv_x46_zonkMetaValue
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-96]
  call vuna_Vunac_x46_Core_x46_Conv_x46_zonkMetaValue
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_fastSame
  .L144:
  mov rax, 0
  .L145:
  jmp .L143
  .L142:
  mov rax, 0
  .L143:
  jmp .L141
  .L140:
  cmp qword ptr [rbp-48], 3
  jne .L146
  .L140x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 3
  jne .L148
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L150
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 1
  jne .L152
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-200]
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-216]
  call rt_str_eq
  test rax, rax
  je .L154
  mov rdi, [rbp-16]
  mov rsi, [rbp-192]
  mov rdx, [rbp-224]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_sameSpineFast
  .L154:
  mov rax, 0
  .L155:
  jmp .L153
  .L152:
  mov rax, 0
  .L153:
  jmp .L151
  .L150:
  cmp qword ptr [rbp-176], 0
  jne .L156
  .L150x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+24]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 0
  jne .L158
  mov rdx, [rbp-256]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-256]
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-256]
  mov rax, [rdx+24]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-232]
  mov rsi, [rbp-272]
  call rt_str_eq
  test rax, rax
  je .L160
  xor rax, rax
  mov r11, [rbp-240]
  mov r10, [rbp-280]
  cmp r11, r10
  sete al
  jmp .L161
  .L160:
  mov rax, 0
  .L161:
  test rax, rax
  je .L162
  .L161x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-248]
  mov rdx, [rbp-288]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_sameSpineFast
  .L162:
  mov rax, 0
  .L163:
  jmp .L159
  .L158:
  mov rax, 0
  .L159:
  jmp .L157
  .L156:
  call rt_trap_impossible
  .L157:
  .L151:
  jmp .L149
  .L148:
  mov rax, 0
  .L149:
  jmp .L147
  .L146:
  mov rax, 0
  .L147:
  .L141:
  mov rsp, rbp
  pop rbp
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
  .L164:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 6
  jne .L165
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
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
  jne .L167
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_str_eq
  test rax, rax
  je .L169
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
  .L169:
  mov rax, 0
  .L170:
  jmp .L168
  .L167:
  mov rax, 0
  .L168:
  jmp .L166
  .L165:
  cmp qword ptr [rbp-56], 5
  jne .L171
  .L165x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-48]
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
  jne .L173
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-128]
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
  je .L175
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-40], rax
  jmp .L164
  .L175:
  mov rax, 0
  .L176:
  jmp .L174
  .L173:
  mov rax, 0
  .L174:
  jmp .L172
  .L171:
  cmp qword ptr [rbp-56], 3
  jne .L177
  .L171x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 0
  jne .L179
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-168]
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
  jne .L181
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 0
  jne .L183
  mov rdx, [rbp-232]
  mov rax, [rdx+8]
  mov rdx, [rbp-232]
  mov rax, [rdx+16]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-264], rax
  xor rax, rax
  mov r11, [rbp-192]
  sub r11, r12
  shl r11, 1
  sar r11, 1
  mov r10, [rbp-256]
  mov r8, rbx
  sub r10, r8
  shl r10, 1
  sar r10, 1
  cmp r11, r10
  sete al
  test rax, rax
  je .L185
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
  .L185:
  mov rax, 0
  .L186:
  jmp .L184
  .L183:
  mov rax, 0
  .L184:
  jmp .L182
  .L181:
  mov rax, 0
  .L182:
  jmp .L180
  .L179:
  cmp qword ptr [rbp-176], 1
  jne .L187
  .L179x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-168]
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
  jne .L189
  mov rdx, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  cmp qword ptr [rbp-320], 1
  jne .L191
  mov rdx, [rbp-312]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rsi, [rbp-328]
  mov qword ptr [rbp-328], 0
  call rt_str_eq
  test rax, rax
  je .L193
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
  .L193:
  mov rax, 0
  .L194:
  jmp .L192
  .L191:
  mov rax, 0
  .L192:
  jmp .L190
  .L189:
  mov rax, 0
  .L190:
  jmp .L188
  .L187:
  call rt_trap_impossible
  .L188:
  .L180:
  jmp .L178
  .L177:
  mov rax, 0
  .L178:
  .L172:
  .L166:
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
  .L195:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L196
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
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
  jne .L198
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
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
  je .L200
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-40], rax
  jmp .L195
  .L200:
  mov rax, 0
  .L201:
  jmp .L199
  .L198:
  mov rax, 0
  .L199:
  jmp .L197
  .L196:
  cmp qword ptr [rbp-56], 0
  jne .L202
  .L196x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L204
  mov rax, 1
  jmp .L205
  .L204:
  mov rax, 0
  .L205:
  jmp .L203
  .L202:
  call rt_trap_impossible
  .L203:
  .L197:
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
  .L206:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L207
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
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
  je .L209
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
  jmp .L210
  .L209:
  mov rax, 0
  .L210:
  test rax, rax
  je .L211
  .L210x:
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
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  jmp .L212
  .L211:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L206
  .L212:
  jmp .L208
  .L207:
  cmp qword ptr [rbp-56], 0
  jne .L213
  .L207x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L214
  .L213:
  call rt_trap_impossible
  .L214:
  .L208:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_stuckPairSeen
vuna_Vunac_x46_Core_x46_Conv_x46_stuckPairSeen:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L215:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  call vuna_Vunac_x46_Core_x46_Conv_x46_stuckPairFind
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L216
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
  jmp rt_eq_int
  .L216:
  cmp qword ptr [rbp-64], 0
  jne .L218
  .L216x:
  mov rax, 0
  jmp .L219
  .L218:
  call rt_trap_impossible
  .L219:
  .L217:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_stuckPairCons
vuna_Vunac_x46_Core_x46_Conv_x46_stuckPairCons:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L220:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_size
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-112], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L221:
  mov rax, 3
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-48], rax
  mov rax, 1
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, rax
  call vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCountAt
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Core_x46_Eval_x46_showValueAt
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Core_x46_Eval_x46_showValueAt
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcTypeMismatchNoLoc
.globl vuna_Vunac_x46_Core_x46_Conv_x46_metaCreatedDepth
vuna_Vunac_x46_Core_x46_Conv_x46_metaCreatedDepth:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L222:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Core_x46_Term_x46_solsDepthAt
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L223
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L224
  .L223:
  cmp qword ptr [rbp-48], 0
  jne .L225
  .L223x:
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-80]
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_2]
  mov rsi, rax
  mov rdi, [rbp-80]
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-32]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-80]
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_3]
  mov rsi, rax
  mov rdi, [rbp-80]
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icInternal
  .L225:
  call rt_trap_impossible
  .L226:
  .L224:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_isNilSpine
vuna_Vunac_x46_Core_x46_Conv_x46_isNilSpine:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L227:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L228
  mov rax, 1
  jmp .L229
  .L228:
  mov rax, 0
  .L229:
  mov rsp, rbp
  pop rbp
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
  .L230:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L231
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  cmp rax, rbx
  jne .L233
  mov rax, 1
  jmp .L234
  .L233:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L230
  .L234:
  jmp .L232
  .L231:
  cmp qword ptr [rbp-40], 0
  jne .L235
  .L231x:
  mov rax, 0
  jmp .L236
  .L235:
  call rt_trap_impossible
  .L236:
  .L232:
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
  sub rsp, 1280
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rbp-1256], 0
  mov qword ptr [rbp-1248], 0
  mov qword ptr [rbp-1240], 0
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rbp-1160], 0
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rbp-1112], 0
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-984], 0
  mov qword ptr [rbp-952], 0
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-936], 0
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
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
  .L237:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 15
  jne .L238
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov r11, r13
  mov r10, r12
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-128], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, [rbp-112]
  mov rcx, [rbp-120]
  mov r8, rax
  call vuna_Vunac_x46_Core_x46_Conv_x46_termScopedTo
  test rax, rax
  je .L240
  mov r11, r13
  mov r10, r12
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-168], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, [rbp-152]
  mov rcx, [rbp-160]
  mov r8, rax
  call vuna_Vunac_x46_Core_x46_Conv_x46_termScopedTo
  jmp .L241
  .L240:
  mov rax, 0
  .L241:
  test rax, rax
  je .L242
  .L241x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-48], rax
  jmp .L237
  .L242:
  mov rax, 0
  .L243:
  jmp .L239
  .L238:
  cmp qword ptr [rbp-64], 14
  jne .L244
  .L238x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L245
  .L244:
  cmp qword ptr [rbp-64], 16
  jne .L246
  .L244x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L247
  .L246:
  cmp qword ptr [rbp-64], 13
  jne .L248
  .L246x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L249
  .L248:
  cmp qword ptr [rbp-64], 18
  jne .L250
  .L248x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L251
  .L250:
  cmp qword ptr [rbp-64], 12
  jne .L252
  .L250x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L253
  .L252:
  cmp qword ptr [rbp-64], 9
  jne .L254
  .L252x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov r11, r13
  mov r10, r12
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-264], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, [rbp-248]
  mov rcx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov r8, rax
  mov qword ptr [rbp-264], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_termScopedTo
  test rax, rax
  je .L256
  mov r11, r13
  mov r10, r12
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-304], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, [rbp-288]
  mov rcx, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_altsScopedTo
  .L256:
  mov rax, 0
  .L257:
  jmp .L255
  .L254:
  cmp qword ptr [rbp-64], 11
  jne .L258
  .L254x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-344], rax
  mov r11, r13
  mov r10, r12
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-384], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, [rbp-368]
  mov rcx, [rbp-376]
  mov r8, rax
  call vuna_Vunac_x46_Core_x46_Conv_x46_termScopedTo
  test rax, rax
  je .L260
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-328]
  mov qword ptr [rbp-328], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-400], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-392]
  mov rsi, rax
  call rt_add
  mov rbx, rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-48], rax
  jmp .L237
  .L260:
  mov rax, 0
  .L261:
  jmp .L259
  .L258:
  cmp qword ptr [rbp-64], 10
  jne .L262
  .L258x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-48], rax
  jmp .L237
  .L262:
  cmp qword ptr [rbp-64], 17
  jne .L264
  .L262x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-480], rax
  cmp qword ptr [rbp-480], 1
  jne .L266
  mov rdx, [rbp-472]
  mov rax, [rdx+8]
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-512], rax
  mov rdx, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rax, [rdx+8]
  mov r11, r13
  mov r10, r12
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-560], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, [rbp-544]
  mov rcx, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov r8, rax
  mov qword ptr [rbp-560], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_termScopedTo
  test rax, rax
  je .L268
  mov r11, r13
  mov r10, r12
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-600], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, [rbp-584]
  mov rcx, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_argsScopedTo
  .L268:
  mov rax, 0
  .L269:
  jmp .L267
  .L266:
  cmp qword ptr [rbp-480], 0
  jne .L270
  .L266x:
  mov rax, 1
  jmp .L271
  .L270:
  call rt_trap_impossible
  .L271:
  .L267:
  jmp .L265
  .L264:
  cmp qword ptr [rbp-64], 8
  jne .L272
  .L264x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-632], rax
  cmp qword ptr [rbp-632], 1
  jne .L274
  mov rdx, [rbp-624]
  mov rax, [rdx+8]
  mov qword ptr [rbp-640], rax
  mov rdx, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-664], rax
  mov rdx, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rax, [rdx+8]
  mov r11, r13
  mov r10, r12
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-712], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, [rbp-696]
  mov rcx, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov r8, rax
  mov qword ptr [rbp-712], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_termScopedTo
  test rax, rax
  je .L276
  mov r11, r13
  mov r10, r12
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-752], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, [rbp-736]
  mov rcx, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_argsScopedTo
  .L276:
  mov rax, 0
  .L277:
  jmp .L275
  .L274:
  cmp qword ptr [rbp-632], 0
  jne .L278
  .L274x:
  mov rax, 1
  jmp .L279
  .L278:
  call rt_trap_impossible
  .L279:
  .L275:
  jmp .L273
  .L272:
  cmp qword ptr [rbp-64], 7
  jne .L280
  .L272x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-784], rax
  cmp qword ptr [rbp-784], 1
  jne .L282
  mov rdx, [rbp-776]
  mov rax, [rdx+8]
  mov qword ptr [rbp-792], rax
  mov rdx, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-816], rax
  mov rdx, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov rax, [rdx+8]
  mov r11, r13
  mov r10, r12
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-864], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, [rbp-848]
  mov rcx, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov r8, rax
  mov qword ptr [rbp-864], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_termScopedTo
  test rax, rax
  je .L284
  mov r11, r13
  mov r10, r12
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-904], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, [rbp-888]
  mov rcx, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_argsScopedTo
  .L284:
  mov rax, 0
  .L285:
  jmp .L283
  .L282:
  cmp qword ptr [rbp-784], 0
  jne .L286
  .L282x:
  mov rax, 1
  jmp .L287
  .L286:
  call rt_trap_impossible
  .L287:
  .L283:
  jmp .L281
  .L280:
  cmp qword ptr [rbp-64], 6
  jne .L288
  .L280x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-912], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-920], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov r11, r13
  mov r10, r12
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-960], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-976], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, [rbp-960]
  mov rcx, [rbp-968]
  mov r8, rax
  call vuna_Vunac_x46_Core_x46_Conv_x46_termScopedTo
  test rax, rax
  je .L290
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-48], rax
  jmp .L237
  .L290:
  mov rax, 0
  .L291:
  jmp .L289
  .L288:
  cmp qword ptr [rbp-64], 5
  jne .L292
  .L288x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1000], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1016], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1032], rax
  cmp qword ptr [rbp-1032], 1
  jne .L294
  mov rdx, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-1048]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1064], rax
  mov rdx, [rbp-1048]
  mov rax, [rdx+16]
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1088], rax
  cmp qword ptr [rbp-1088], 0
  jne .L296
  mov rax, 1
  jmp .L297
  .L296:
  cmp qword ptr [rbp-1088], 1
  jne .L298
  .L296x:
  mov rdx, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1096], rax
  mov r11, r13
  mov r10, r12
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-1128], rax
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1136], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, [rbp-1120]
  mov rcx, [rbp-1128]
  mov r8, rax
  call vuna_Vunac_x46_Core_x46_Conv_x46_termScopedTo
  jmp .L299
  .L298:
  call rt_trap_impossible
  .L299:
  .L297:
  jmp .L295
  .L294:
  cmp qword ptr [rbp-1032], 0
  jne .L300
  .L294x:
  mov rax, 1
  jmp .L301
  .L300:
  call rt_trap_impossible
  .L301:
  .L295:
  test rax, rax
  je .L302
  .L295x:
  add rbx, 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-48], rax
  jmp .L237
  .L302:
  mov rax, 0
  .L303:
  jmp .L293
  .L292:
  cmp qword ptr [rbp-64], 4
  jne .L304
  .L292x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1176], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1184], rax
  mov r11, r13
  mov r10, r12
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-1216], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1224], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, [rbp-1208]
  mov rcx, [rbp-1216]
  mov r8, rax
  call vuna_Vunac_x46_Core_x46_Conv_x46_termScopedTo
  test rax, rax
  je .L306
  add rbx, 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-48], rax
  jmp .L237
  .L306:
  mov rax, 0
  .L307:
  jmp .L305
  .L304:
  cmp qword ptr [rbp-64], 3
  jne .L308
  .L304x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L309
  .L308:
  cmp qword ptr [rbp-64], 2
  jne .L310
  .L308x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L311
  .L310:
  cmp qword ptr [rbp-64], 1
  jne .L312
  .L310x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L313
  .L312:
  cmp qword ptr [rbp-64], 0
  jne .L314
  .L312x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1264], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov rax, [rbp-1264]
  test rax, rax
  jge .L316
  mov rax, 0
  jmp .L317
  .L316:
  mov rax, [rbp-1264]
  cmp rax, rbx
  jge .L318
  mov rax, 1
  jmp .L319
  .L318:
  mov rax, r12
  add rax, rbx
  sub rax, 1
  mov r11, [rbp-1264]
  sub rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1280], rax
  test rax, rax
  jl .L320
  mov rax, [rbp-1280]
  cmp rax, r13
  jge .L322
  mov rax, 1
  jmp .L323
  .L322:
  mov rdi, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_memLevel
  .L323:
  jmp .L321
  .L320:
  mov rax, 0
  .L321:
  .L319:
  .L317:
  jmp .L315
  .L314:
  call rt_trap_impossible
  .L315:
  .L313:
  .L311:
  .L309:
  .L305:
  .L293:
  .L289:
  .L281:
  .L273:
  .L265:
  .L263:
  .L259:
  .L255:
  .L253:
  .L251:
  .L249:
  .L247:
  .L245:
  .L239:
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
  .L324:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L325
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdi, r13
  mov rsi, r12
  mov rdx, rbx
  mov rcx, [rbp-40]
  mov r8, [rbp-96]
  call vuna_Vunac_x46_Core_x46_Conv_x46_termScopedTo
  test rax, rax
  je .L327
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-48], rax
  jmp .L324
  .L327:
  mov rax, 0
  .L328:
  jmp .L326
  .L325:
  cmp qword ptr [rbp-64], 0
  jne .L329
  .L325x:
  mov rax, 1
  jmp .L330
  .L329:
  call rt_trap_impossible
  .L330:
  .L326:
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
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov r12, rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L331:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L332
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], r13
  mov qword ptr [rbp-96], r12
  mov qword ptr [rbp-104], rbx
  mov rdi, [rbp-72]
  call vuna_Vunac_x46_Core_x46_Term_x46_caseAltBinders
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-128], rax
  mov rdi, rbx
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-72]
  call vuna_Vunac_x46_Core_x46_Term_x46_caseAltBody
  mov qword ptr [rbp-152], rax
  mov rdi, r13
  mov rsi, r12
  mov rdx, [rbp-136]
  mov rcx, [rbp-144]
  mov r8, rax
  call vuna_Vunac_x46_Core_x46_Conv_x46_termScopedTo
  test rax, rax
  je .L334
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-48], rax
  jmp .L331
  .L334:
  mov rax, 0
  .L335:
  jmp .L333
  .L332:
  cmp qword ptr [rbp-64], 0
  jne .L336
  .L332x:
  mov rax, 1
  jmp .L337
  .L336:
  call rt_trap_impossible
  .L337:
  .L333:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_patternSpineOf
vuna_Vunac_x46_Core_x46_Conv_x46_patternSpineOf:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L338:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L339
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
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
  jne .L341
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L343
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_isNilSpine
  test rax, rax
  je .L345
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_patternSpineOf
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L347
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Conv_x46_memLevel
  test rax, rax
  je .L349
  lea rax, [rip + rt_zero_ctor]
  jmp .L350
  .L349:
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L350:
  jmp .L348
  .L347:
  cmp qword ptr [rbp-128], 0
  jne .L351
  .L347x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L352
  .L351:
  call rt_trap_impossible
  .L352:
  .L348:
  jmp .L346
  .L345:
  lea rax, [rip + rt_zero_ctor]
  .L346:
  jmp .L344
  .L343:
  lea rax, [rip + rt_zero_ctor]
  .L344:
  jmp .L342
  .L341:
  lea rax, [rip + rt_zero_ctor]
  .L342:
  jmp .L340
  .L339:
  cmp qword ptr [rbp-32], 0
  jne .L353
  .L339x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  jmp .L354
  .L353:
  call rt_trap_impossible
  .L354:
  .L340:
  mov rsp, rbp
  pop rbp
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
  .L355:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L356
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  cmp rax, r12
  jne .L358
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L359
  .L358:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  add rbx, 1
  jmp .L355
  .L359:
  jmp .L357
  .L356:
  cmp qword ptr [rbp-48], 0
  jne .L360
  .L356x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L361
  .L360:
  call rt_trap_impossible
  .L361:
  .L357:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_levelPos
vuna_Vunac_x46_Core_x46_Conv_x46_levelPos:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L362:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, 0
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_levelPosGo
.globl vuna_Vunac_x46_Core_x46_Conv_x46_spineLevels
vuna_Vunac_x46_Core_x46_Conv_x46_spineLevels:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  .L363:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L364
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_spineLevels
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L365
  .L364:
  cmp qword ptr [rbp-32], 0
  jne .L366
  .L364x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L367
  .L366:
  call rt_trap_impossible
  .L367:
  .L365:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody_lam373
vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody_lam373:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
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
  mov rdi, rsi
  call vuna_Vunac_x46_Core_x46_Term_x46_caseAltName
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  call vuna_Vunac_x46_Core_x46_Term_x46_caseAltBinders
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-56]
  call vuna_Vunac_x46_Core_x46_Term_x46_caseAltBinders
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov qword ptr [rbp-120], 0
  call rt_nat_to_int
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_caseAltBody
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rcx, [rbp-136]
  mov r8, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov r9, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody_lam376
vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody_lam376:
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
  mov rdx, [rbp-144]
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
  sub rsp, 1360
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rbp-1128], 0
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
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
  .L368:
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r15, rax
  cmp r15, 15
  jne .L369
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov r11, r12
  mov r10, r14
  mov qword ptr [rbp-120], r13
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-144], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, r13
  mov rcx, [rbp-128]
  mov r8, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r9, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody
  mov qword ptr [rbp-152], rax
  mov r11, r12
  mov r10, r14
  mov qword ptr [rbp-176], r13
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-200], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, r13
  mov rcx, [rbp-184]
  mov r8, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov r9, rax
  mov qword ptr [rbp-200], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody
  mov qword ptr [rbp-208], rax
  mov r11, r12
  mov r10, r14
  mov qword ptr [rbp-232], r13
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-256], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, r13
  mov rcx, [rbp-240]
  mov r8, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov r9, rax
  mov qword ptr [rbp-256], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody
  mov qword ptr [rbp-264], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  jmp .L370
  .L369:
  cmp r15, 9
  jne .L371
  .L369x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-288], rax
  mov r11, r12
  mov r10, r14
  mov qword ptr [rbp-312], r13
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-336], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, r13
  mov rcx, [rbp-320]
  mov r8, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov r9, rax
  mov qword ptr [rbp-336], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody
  mov qword ptr [rbp-344], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-352], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody_lam373]
  mov rdx, [rbp-352]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], 1
  mov rax, r12
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, r14
  mov rdx, [rbp-352]
  mov qword ptr [rdx+24], rax
  mov rax, r13
  mov rdx, [rbp-352]
  mov qword ptr [rdx+32], rax
  mov rax, rbx
  mov rdx, [rbp-352]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rsi, rax
  mov qword ptr [rbp-368], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-384], 0
  jmp .L372
  .L371:
  cmp r15, 7
  jne .L374
  .L371x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-408], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-416], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody_lam376]
  mov rdx, [rbp-416]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], 1
  mov rax, r12
  mov rdx, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov rax, r14
  mov rdx, [rbp-416]
  mov qword ptr [rdx+24], rax
  mov rax, r13
  mov rdx, [rbp-416]
  mov qword ptr [rdx+32], rax
  mov rax, rbx
  mov rdx, [rbp-416]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rsi, rax
  mov qword ptr [rbp-432], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-448], 0
  jmp .L375
  .L374:
  cmp r15, 6
  jne .L377
  .L374x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-480], rax
  mov r11, r12
  mov r10, r14
  mov qword ptr [rbp-504], r13
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-528], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, r13
  mov rcx, [rbp-512]
  mov r8, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov r9, rax
  mov qword ptr [rbp-528], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody
  mov qword ptr [rbp-536], rax
  mov r11, r12
  mov r10, r14
  mov qword ptr [rbp-560], r13
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-584], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, r13
  mov rcx, [rbp-568]
  mov r8, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov r9, rax
  mov qword ptr [rbp-584], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-608], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, [rbp-616]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-616]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rdx, [rbp-616]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-616], 0
  jmp .L378
  .L377:
  cmp r15, 5
  jne .L379
  .L377x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-624], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-632], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-640], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov qword ptr [rbp-648], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-672], rax
  cmp qword ptr [rbp-672], 1
  jne .L381
  mov rdx, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-696], rax
  mov rdx, [rbp-688]
  mov rax, [rdx+8]
  mov qword ptr [rbp-704], rax
  mov rdx, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-728], rax
  cmp qword ptr [rbp-728], 0
  jne .L383
  lea rax, [rip + rt_zero_ctor]
  jmp .L384
  .L383:
  cmp qword ptr [rbp-728], 1
  jne .L385
  .L383x:
  mov rdx, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-736], rax
  mov r11, r12
  mov r10, r14
  mov qword ptr [rbp-760], r13
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-784], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, r13
  mov rcx, [rbp-768]
  mov r8, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov r9, rax
  mov qword ptr [rbp-784], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody
  mov qword ptr [rbp-792], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rdx, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-800], 0
  jmp .L386
  .L385:
  call rt_trap_impossible
  .L386:
  .L384:
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-824], rax
  cmp qword ptr [rbp-824], 0
  jne .L387
  lea rax, [rip + rt_zero_ctor]
  jmp .L388
  .L387:
  cmp qword ptr [rbp-824], 1
  jne .L389
  .L387x:
  mov rdx, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-832], rax
  mov r11, r12
  mov r10, r14
  mov qword ptr [rbp-856], r13
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-880], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, r13
  mov rcx, [rbp-864]
  mov r8, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov r9, rax
  mov qword ptr [rbp-880], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody
  mov qword ptr [rbp-888], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov rdx, [rbp-896]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-896], 0
  jmp .L390
  .L389:
  call rt_trap_impossible
  .L390:
  .L388:
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-928], rax
  call rt_alloc32
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov rdx, [rbp-936]
  mov qword ptr [rdx], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rdx, [rbp-936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rdx, [rbp-936]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-936], 0
  mov qword ptr [rbp-944], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rdx, [rbp-952]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-952], 0
  jmp .L382
  .L381:
  cmp qword ptr [rbp-672], 0
  jne .L391
  .L381x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L392
  .L391:
  call rt_trap_impossible
  .L392:
  .L382:
  mov qword ptr [rbp-960], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-976], rax
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-984], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-992], rax
  mov r11, r12
  mov r10, r14
  mov qword ptr [rbp-1016], r13
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-1040], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, r13
  mov rcx, [rbp-1024]
  mov r8, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov r9, rax
  mov qword ptr [rbp-1040], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody
  mov qword ptr [rbp-1048], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1056], 0
  jmp .L380
  .L379:
  cmp r15, 4
  jne .L393
  .L379x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1064], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1072], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1080], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1088], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-1120], rax
  mov r11, r12
  mov r10, r14
  mov qword ptr [rbp-1144], r13
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1168], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, r13
  mov rcx, [rbp-1152]
  mov r8, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov r9, rax
  mov qword ptr [rbp-1168], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody
  mov qword ptr [rbp-1176], rax
  mov r11, r12
  mov r10, r14
  mov qword ptr [rbp-1200], r13
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1216], rax
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-1224], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, r13
  mov rcx, [rbp-1208]
  mov r8, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov r9, rax
  mov qword ptr [rbp-1224], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody
  mov qword ptr [rbp-1232], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov rdx, [rbp-1240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1112]
  mov rdx, [rbp-1240]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov rdx, [rbp-1240]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov rdx, [rbp-1240]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rdx, [rbp-1240]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1240], 0
  jmp .L394
  .L393:
  test r15, r15
  jne .L395
  .L393x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1248], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1256], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-1256]
  cmp rax, rbx
  jge .L397
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L398
  .L397:
  mov rax, r13
  add rax, rbx
  sub rax, 1
  mov r11, [rbp-1256]
  sub rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1272], rax
  mov rdi, rax
  mov qword ptr [rbp-1272], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_levelPos
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1288], rax
  cmp qword ptr [rbp-1288], 1
  jne .L399
  mov rdx, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1296], rax
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov qword ptr [rbp-1304], rax
  mov rax, rbx
  add rax, r12
  sub rax, 1
  mov r11, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  sub rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1312], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rbp-1320], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1312]
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1328], 0
  jmp .L400
  .L399:
  cmp qword ptr [rbp-1288], 0
  jne .L401
  .L399x:
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov qword ptr [rbp-1336], rax
  mov rax, [rbp-1256]
  add rax, r12
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1344], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rbp-1352], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1360], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov rdx, [rbp-1360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1344]
  mov rdx, [rbp-1360]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov rdx, [rbp-1360]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1360], 0
  jmp .L402
  .L401:
  call rt_trap_impossible
  .L402:
  .L400:
  .L398:
  jmp .L396
  .L395:
  mov rax, [rbp-56]
  .L396:
  .L394:
  .L380:
  .L378:
  .L375:
  .L372:
  .L370:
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
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L403:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L404
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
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
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L405
  .L404:
  cmp qword ptr [rbp-40], 0
  jne .L406
  .L404x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L407
  .L406:
  call rt_trap_impossible
  .L407:
  .L405:
  mov rsp, rbp
  pop rbp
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
  .L408:
  test rbx, rbx
  jg .L409
  .L408x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L410
  .L409:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-32], rax
  cmp rax, [rbp-16]
  jge .L411
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L412
  .L411:
  mov rax, 0
  .L412:
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_4]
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
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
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
  mov rdx, [rbp-88]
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
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L410:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_patternSolution
vuna_Vunac_x46_Core_x46_Conv_x46_patternSolution:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L413:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L414
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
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
  mov rdx, [rbp-144]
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
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L415
  .L414:
  cmp qword ptr [rbp-56], 0
  jne .L416
  .L414x:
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
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_eval
  .L416:
  call rt_trap_impossible
  .L417:
  .L415:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaEmptyStore
vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaEmptyStore:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov r12, rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L418:
  mov rdi, rbx
  mov rsi, [rbp-16]
  mov rdx, r12
  call vuna_Vunac_x46_Core_x46_Conv_x46_metaCreatedDepth
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L419
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L420
  .L419:
  cmp qword ptr [rbp-56], 0
  jne .L421
  .L419x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_quote]
  mov qword ptr [rbp-96], rax
  mov r11, r12
  mov rax, [rbp-40]
  mov qword ptr [rbp-112], rax
  mov rsi, r11
  mov rdx, rax
  mov rdi, [rbp-96]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-120], rax
  mov rdi, rbx
  mov rsi, 0
  mov rdx, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_hasMeta
  test rax, rax
  je .L423
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 45
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-144], rdx
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1NoLoc
  .L423:
  mov rax, [rbp-88]
  mov qword ptr [rbp-160], rax
  mov r11, r12
  mov rax, 0
  mov qword ptr [rbp-176], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-160]
  mov rsi, r11
  mov rdx, [rbp-176]
  mov rcx, [rbp-184]
  mov r8, rax
  call vuna_Vunac_x46_Core_x46_Conv_x46_termScopedTo
  test rax, rax
  je .L425
  mov rdi, rbx
  mov rsi, [rbp-40]
  mov rdx, [rbp-16]
  call vuna_Vunac_x46_Core_x46_Term_x46_solsCons
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L426
  .L425:
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 43
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-232], rdx
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1NoLoc
  .L426:
  .L424:
  jmp .L422
  .L421:
  call rt_trap_impossible
  .L422:
  .L420:
  mov rsp, rbp
  pop rbp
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
  .L427:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 4
  jne .L428
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L430
  mov rax, [rbp-64]
  cmp rax, rbx
  jne .L432
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L433
  .L432:
  mov rdi, [rbp-16]
  mov rsi, r12
  mov rdx, rbx
  mov rcx, [rbp-40]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaEmptyStore
  .L433:
  jmp .L431
  .L430:
  mov rdi, [rbp-16]
  mov rsi, r12
  mov rdx, rbx
  mov rcx, [rbp-40]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaEmptyStore
  .L431:
  jmp .L429
  .L428:
  mov rdi, [rbp-16]
  mov rsi, r12
  mov rdx, rbx
  mov rcx, [rbp-40]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaEmptyStore
  .L429:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_splitAtVals
vuna_Vunac_x46_Core_x46_Conv_x46_splitAtVals:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L434:
  mov rax, [rbp-16]
  test rax, rax
  jne .L435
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
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  jmp .L436
  .L435:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L437
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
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
  mov rdx, [rbp-104]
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
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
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
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  jmp .L438
  .L437:
  cmp qword ptr [rbp-64], 0
  jne .L439
  .L437x:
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
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L440
  .L439:
  call rt_trap_impossible
  .L440:
  .L438:
  .L436:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convNatChains
vuna_Vunac_x46_Core_x46_Conv_x46_convNatChains:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+40]
  mov qword ptr [rbp-72], rax
  .L441:
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Core_x46_Eval_x46_asNat
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L442
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Core_x46_Eval_x46_asNat
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L444
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  cmp rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  jne .L446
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
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L447
  .L446:
  mov rdi, rbx
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L447:
  jmp .L445
  .L444:
  cmp qword ptr [rbp-112], 0
  jne .L448
  .L444x:
  mov rax, [rbp-72]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-160], rax
  mov r11, rbx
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
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convValueListsFuel
  .L448:
  call rt_trap_impossible
  .L449:
  .L445:
  jmp .L443
  .L442:
  cmp qword ptr [rbp-88], 0
  jne .L450
  .L442x:
  mov rax, [rbp-72]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-208], rax
  mov r11, rbx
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
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convValueListsFuel
  .L450:
  call rt_trap_impossible
  .L451:
  .L443:
  mov rsp, rbp
  pop rbp
  add rsp, 8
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
  mov r12, rcx
  mov rbx, r8
  mov qword ptr [rbp-56], r9
  .L452:
  mov rdi, [rbp-56]
  call vuna_Vunac_x46_Core_x46_NatView_x46_natView
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov r13, [rdx]
  test r13, r13
  jne .L453
  test rbx, rbx
  jne .L455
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
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L456
  .L455:
  mov qword ptr [rbp-96], r12
  mov qword ptr [rbp-104], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, rbx
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-128], rax
  mov rdi, r12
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
  .L456:
  jmp .L454
  .L453:
  cmp r13, 1
  jne .L457
  .L453x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  test rbx, rbx
  jg .L459
  mov qword ptr [rbp-144], r12
  mov qword ptr [rbp-152], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, rbx
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-176], rax
  mov rdi, r12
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
  .L459:
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-200], rax
  mov qword ptr [rbp-208], r12
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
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
  mov rcx, r12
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
  .L457:
  cmp r13, 2
  jne .L461
  .L457x:
  mov qword ptr [rbp-248], r12
  mov qword ptr [rbp-256], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, rbx
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-280], rax
  mov rdi, r12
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
  .L461:
  call rt_trap_impossible
  .L462:
  .L458:
  .L454:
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
  push rbp
  mov rbp, rsp
  sub rsp, 464
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rbx, rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+40]
  mov qword ptr [rbp-72], rax
  .L463:
  mov rdi, [rbp-64]
  call vuna_Vunac_x46_Core_x46_Eval_x46_asNat
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L464
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  call vuna_Vunac_x46_Core_x46_Eval_x46_asNat
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L466
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  cmp rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  jne .L468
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
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L469
  .L468:
  mov rdi, rbx
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L469:
  jmp .L467
  .L466:
  cmp qword ptr [rbp-112], 0
  jne .L470
  .L466x:
  mov rax, r12
  sub rax, 1
  shl rax, 1
  sar rax, 1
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
  mov qword ptr [rbp+32], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp+40], rax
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
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convNeutralFuel
  .L470:
  call rt_trap_impossible
  .L471:
  .L467:
  jmp .L465
  .L464:
  cmp qword ptr [rbp-88], 0
  jne .L472
  .L464x:
  xor rax, rax
  mov r11, r12
  sub r11, 1
  shl r11, 1
  sar r11, 1
  test r11, r11
  setle al
  test rax, rax
  je .L474
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-208], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L474:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 0
  jne .L476
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov rdx, [rbp-216]
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 0
  jne .L478
  mov rdx, [rbp-256]
  mov rax, [rdx+8]
  mov rdx, [rbp-256]
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-240]
  cmp rax, [rbp-280]
  jne .L480
  mov rax, r12
  sub rax, 2
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-312], rax
  mov r11, rbx
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp+32], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp+40], rax
  mov rdi, [rbp-296]
  mov rsi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rcx, r11
  mov r8, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov r9, [rbp-336]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convSpinesFuel
  .L480:
  mov rdi, rbx
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L478:
  mov rdi, rbx
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L479:
  jmp .L477
  .L476:
  cmp qword ptr [rbp-224], 1
  jne .L482
  .L476x:
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-384], rax
  cmp qword ptr [rbp-384], 1
  jne .L484
  mov rdx, [rbp-376]
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rsi, [rbp-392]
  mov qword ptr [rbp-392], 0
  call rt_str_eq
  test rax, rax
  je .L486
  mov rax, r12
  sub rax, 2
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-424], rax
  mov r11, rbx
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp+32], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp+40], rax
  mov rdi, [rbp-408]
  mov rsi, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rcx, r11
  mov r8, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov r9, [rbp-448]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convSpinesFuel
  .L486:
  mov rdi, rbx
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L484:
  mov rdi, rbx
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L485:
  jmp .L483
  .L482:
  call rt_trap_impossible
  .L483:
  .L477:
  .L475:
  jmp .L473
  .L472:
  call rt_trap_impossible
  .L473:
  .L465:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convNatApplied_lam497
vuna_Vunac_x46_Core_x46_Conv_x46_convNatApplied_lam497:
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
  shl rax, 1
  sar rax, 1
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
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convNatApplied_lam500
vuna_Vunac_x46_Core_x46_Conv_x46_convNatApplied_lam500:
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
  shl rax, 1
  sar rax, 1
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
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rbx, rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+40]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp+48]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp+56]
  mov qword ptr [rbp-88], rax
  .L488:
  mov rdi, [rbp-80]
  call vuna_Vunac_x46_Core_x46_Eval_x46_asNat
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L489
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  call vuna_Vunac_x46_Core_x46_Eval_x46_asNat
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L491
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  cmp rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  jne .L493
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
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  jmp .L494
  .L493:
  mov rdi, rbx
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L494:
  jmp .L492
  .L491:
  cmp qword ptr [rbp-128], 0
  jne .L495
  .L491x:
  mov rax, r12
  sub rax, 1
  shl rax, 1
  sar rax, 1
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
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Conv_x46_convNatApplied_lam497]
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], 1
  mov rax, r12
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-216]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-216]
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
  .L495:
  call rt_trap_impossible
  .L496:
  .L492:
  jmp .L490
  .L489:
  cmp qword ptr [rbp-104], 0
  jne .L498
  .L489x:
  mov rax, r12
  sub rax, 1
  shl rax, 1
  sar rax, 1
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
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Conv_x46_convNatApplied_lam500]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], 1
  mov rax, r12
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-288]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L498:
  call rt_trap_impossible
  .L499:
  .L490:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
vuna_Vunac_x46_Core_x46_Conv_x46_convFuel:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov r12, rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L501:
  test rbx, rbx
  jg .L502
  .L501x:
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L502:
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  call vuna_Vunac_x46_Core_x46_Conv_x46_fastSame
  test rax, rax
  je .L504
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L505
  .L504:
  mov rdi, [rbp-32]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  call vuna_Vunac_x46_Core_x46_Conv_x46_fastSameSols
  test rax, rax
  je .L506
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L507
  .L506:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_defaultFuel]
  mov rcx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_force
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_defaultFuel]
  mov rcx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_force
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 4
  jne .L508
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-168], rax
  mov r11, r12
  mov rax, [rbp-136]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-200], rax
  sub rsp, 8
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  push rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rcx, r11
  mov r8, [rbp-184]
  mov r9, [rbp-192]
  mov qword ptr [rbp-192], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  add rsp, 16
  jmp .L509
  .L508:
  mov rax, [rbp-112]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 4
  jne .L510
  mov rdx, [rbp-208]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-232], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-256], rax
  mov r11, r12
  mov rax, [rbp-224]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-288], rax
  sub rsp, 8
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  push rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rcx, r11
  mov r8, [rbp-272]
  mov r9, [rbp-280]
  mov qword ptr [rbp-280], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  add rsp, 16
  jmp .L511
  .L510:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-312], rax
  mov r11, r12
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-296]
  mov rsi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rcx, r11
  mov r8, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel
  .L511:
  .L509:
  .L507:
  .L505:
  .L503:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel_lam527
vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel_lam527:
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
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Core_x46_Eval_x46_freshVar
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-72]
  call vuna_Vunac_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rcx, [rbp-104]
  mov r8, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel_lam648
vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel_lam648:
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
  shl rax, 1
  sar rax, 1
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
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel_lam658
vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel_lam658:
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
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  mov rax, rsi
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_evalClosure
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_evalClosure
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
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel_lam657
vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel_lam657:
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
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rsi
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, rsi
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_evalClosure
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_evalClosure
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rcx, [rbp-104]
  mov r8, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov r9, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
  mov qword ptr [rbp-128], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel_lam658]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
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
  sub rsp, 2192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-2192], 0
  mov qword ptr [rbp-2184], 0
  mov qword ptr [rbp-2136], 0
  mov qword ptr [rbp-2008], 0
  mov qword ptr [rbp-1976], 0
  mov qword ptr [rbp-1880], 0
  mov qword ptr [rbp-1848], 0
  mov qword ptr [rbp-1792], 0
  mov qword ptr [rbp-1744], 0
  mov qword ptr [rbp-1720], 0
  mov qword ptr [rbp-1648], 0
  mov qword ptr [rbp-1616], 0
  mov qword ptr [rbp-1600], 0
  mov qword ptr [rbp-1560], 0
  mov qword ptr [rbp-1544], 0
  mov qword ptr [rbp-1520], 0
  mov qword ptr [rbp-1512], 0
  mov qword ptr [rbp-1504], 0
  mov qword ptr [rbp-1496], 0
  mov qword ptr [rbp-1488], 0
  mov qword ptr [rbp-1480], 0
  mov qword ptr [rbp-1472], 0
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
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rbp-1240], 0
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1160], 0
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-864], 0
  mov qword ptr [rbp-856], 0
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rbx, rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L512:
  test r12, r12
  jg .L513
  .L512x:
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L513:
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r15, rax
  test r15, r15
  jne .L515
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L517
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_levelEq
  test rax, rax
  je .L519
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L520
  .L519:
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
  .L520:
  jmp .L518
  .L517:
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
  .L518:
  jmp .L516
  .L515:
  cmp r15, 1
  jne .L521
  .L515x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov rdx, [rbp-72]
  mov rax, [rdx+32]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 1
  jne .L523
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov rdx, [rbp-176]
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-176]
  mov rax, [rdx+24]
  mov rdx, [rbp-176]
  mov rax, [rdx+32]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-224], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Bool]
  mov rsi, [rbp-144]
  mov rdx, [rbp-200]
  call vuna_Core_x46__x61__x61_
  test rax, rax
  je .L525
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-248], rax
  mov r11, rbx
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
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
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-288], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel_lam527]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], 1
  mov rax, r12
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-288]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-280]
  mov qword ptr [rbp-280], 0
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
  .L525:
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
  .L523:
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
  .L524:
  jmp .L522
  .L521:
  cmp r15, 2
  jne .L528
  .L521x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  cmp qword ptr [rbp-336], 2
  jne .L530
  mov rdx, [rbp-328]
  mov rax, [rdx+8]
  mov rdx, [rbp-328]
  mov rax, [rdx+16]
  mov rdx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rsi, rbx
  call vuna_Vunac_x46_Core_x46_Eval_x46_freshVar
  mov qword ptr [rbp-368], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-392], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-368]
  call vuna_Vunac_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rsi, [rbp-368]
  mov qword ptr [rbp-368], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-376]
  mov rsi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rcx, [rbp-400]
  mov r8, [rbp-408]
  mov qword ptr [rbp-408], 0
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
  .L530:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-440], rax
  mov r11, rbx
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-472], rax
  sub rsp, 8
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  push rax
  mov rdi, [rbp-424]
  mov rsi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rcx, r11
  mov r8, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov r9, [rbp-464]
  mov qword ptr [rbp-464], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_etaRightFuel
  add rsp, 16
  .L531:
  jmp .L529
  .L528:
  cmp r15, 3
  jne .L532
  .L528x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r14, rax
  cmp r14, 3
  jne .L534
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Core_x46_Conv_x46_isNatLikeValue
  test rax, rax
  je .L536
  mov rdi, [rbp-56]
  call vuna_Vunac_x46_Core_x46_Conv_x46_isNatLikeValue
  jmp .L537
  .L536:
  mov rax, 0
  .L537:
  test rax, rax
  je .L538
  .L537x:
  mov r11, r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-528], rax
  mov r10, rbx
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  push rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  push rax
  mov rdi, r11
  mov rsi, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rcx, r10
  mov r8, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov r9, [rbp-552]
  mov qword ptr [rbp-552], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convNatNeutral
  add rsp, 16
  jmp .L539
  .L538:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-592], rax
  mov r11, rbx
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  push rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  push rax
  mov rdi, [rbp-576]
  mov rsi, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rcx, r11
  mov r8, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov r9, [rbp-616]
  mov qword ptr [rbp-616], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convNeutralFuel
  add rsp, 16
  .L539:
  jmp .L535
  .L534:
  cmp r14, 14
  jne .L540
  .L534x:
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-640], rax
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
  .L540:
  cmp r14, 2
  jne .L542
  .L540x:
  mov rdx, [rbp-488]
  mov rax, [rdx+8]
  mov qword ptr [rbp-648], rax
  mov rdx, [rbp-488]
  mov rax, [rdx+16]
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-664], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-688], rax
  mov r11, rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-720], rax
  sub rsp, 8
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  push rax
  mov rdi, [rbp-672]
  mov rsi, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rdx, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rcx, r11
  mov r8, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov r9, [rbp-712]
  mov qword ptr [rbp-712], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_etaLeftFuel
  add rsp, 16
  jmp .L543
  .L542:
  test r14, r14
  jne .L544
  .L542x:
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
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
  .L544:
  cmp r14, 1
  jne .L546
  .L544x:
  mov rdx, [rbp-488]
  mov rax, [rdx+8]
  mov rdx, [rbp-488]
  mov rax, [rdx+16]
  mov rdx, [rbp-488]
  mov rax, [rdx+24]
  mov rdx, [rbp-488]
  mov rax, [rdx+32]
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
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
  .L546:
  cmp r14, 4
  jne .L548
  .L546x:
  mov rdx, [rbp-488]
  mov rax, [rdx+8]
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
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
  .L548:
  cmp r14, 5
  jne .L550
  .L548x:
  mov rdx, [rbp-488]
  mov rax, [rdx+8]
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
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
  .L550:
  cmp r14, 6
  jne .L552
  .L550x:
  mov rdx, [rbp-488]
  mov rax, [rdx+8]
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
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
  .L552:
  cmp r14, 7
  jne .L554
  .L552x:
  mov rdx, [rbp-488]
  mov rax, [rdx+8]
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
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
  .L554:
  cmp r14, 8
  jne .L556
  .L554x:
  mov rdx, [rbp-488]
  mov rax, [rdx+8]
  mov rdx, [rbp-488]
  mov rax, [rdx+16]
  mov rdx, [rbp-488]
  mov rax, [rdx+24]
  mov rdx, [rbp-488]
  mov rax, [rdx+32]
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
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
  .L556:
  cmp r14, 9
  jne .L558
  .L556x:
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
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
  .L558:
  cmp r14, 10
  jne .L560
  .L558x:
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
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
  .L560:
  cmp r14, 11
  jne .L562
  .L560x:
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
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
  .L562:
  cmp r14, 12
  jne .L564
  .L562x:
  mov rdx, [rbp-488]
  mov rax, [rdx+8]
  mov rdx, [rbp-488]
  mov rax, [rdx+16]
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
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
  .L564:
  cmp r14, 13
  jne .L566
  .L564x:
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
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
  .L566:
  call rt_trap_impossible
  .L567:
  .L565:
  .L563:
  .L561:
  .L559:
  .L557:
  .L555:
  .L553:
  .L551:
  .L549:
  .L547:
  .L545:
  .L543:
  .L541:
  .L535:
  jmp .L533
  .L532:
  cmp r15, 9
  jne .L568
  .L532x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-952], rax
  cmp qword ptr [rbp-952], 9
  jne .L570
  mov rdx, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-960], rax
  mov rax, [rbp-936]
  cmp rax, [rbp-960]
  jne .L572
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-968], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rdx, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-976], 0
  jmp .L573
  .L572:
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
  .L573:
  jmp .L571
  .L570:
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
  .L571:
  jmp .L569
  .L568:
  cmp r15, 14
  jne .L574
  .L568x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-984], rax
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
  .L574:
  cmp r15, 10
  jne .L576
  .L574x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-992], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1008], rax
  cmp qword ptr [rbp-1008], 10
  jne .L578
  mov rdx, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1016], rax
  mov rdi, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rsi, rax
  mov qword ptr [rbp-1016], 0
  call rt_str_eq
  test rax, rax
  je .L580
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1024], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov rdx, [rbp-1032]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1032], 0
  jmp .L581
  .L580:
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
  .L581:
  jmp .L579
  .L578:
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
  .L579:
  jmp .L577
  .L576:
  cmp r15, 13
  jne .L582
  .L576x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1056], rax
  cmp qword ptr [rbp-1056], 13
  jne .L584
  mov rdx, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1064], rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  movsd xmm0, qword ptr [rax]
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  movsd xmm1, qword ptr [rax]
  ucomisd xmm0, xmm1
  setnp al
  movzx rax, al
  sete dl
  and rdx, 1
  and rax, rdx
  je .L586
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1072], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1080], 0
  jmp .L587
  .L586:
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
  .L587:
  jmp .L585
  .L584:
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
  .L585:
  jmp .L583
  .L582:
  cmp r15, 11
  jne .L588
  .L582x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1104], rax
  cmp qword ptr [rbp-1104], 11
  jne .L590
  mov rdx, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1112], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Bool]
  mov rsi, [rbp-1088]
  mov rdx, rax
  call vuna_Core_x46__x61__x61_
  test rax, rax
  je .L592
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1128], 0
  jmp .L593
  .L592:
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
  .L593:
  jmp .L591
  .L590:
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
  .L591:
  jmp .L589
  .L588:
  cmp r15, 6
  jne .L594
  .L588x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1136], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r13, rax
  cmp r13, 6
  jne .L596
  mov rdx, [rbp-1152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1168], rax
  mov rdx, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1176], rax
  mov rdi, [rbp-1136]
  mov rsi, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  call rt_str_eq
  test rax, rax
  je .L598
  mov rdi, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_isNatCtorName
  test rax, rax
  je .L600
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1184], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1192], rax
  mov r11, rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1216], rax
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rbp-1224], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rbp-1232], rax
  push r12
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  push rax
  mov rdi, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov rsi, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov rdx, r11
  mov rcx, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov r8, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov r9, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convNatChains
  add rsp, 16
  jmp .L601
  .L600:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1256], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1264], rax
  mov r11, rbx
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rbp-1280], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rbp-1288], rax
  mov rdi, [rbp-1248]
  mov rsi, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov rdx, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov rcx, r11
  mov r8, [rbp-1280]
  mov qword ptr [rbp-1280], 0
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
  .L601:
  jmp .L599
  .L598:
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
  .L599:
  jmp .L597
  .L596:
  cmp r13, 14
  jne .L602
  .L596x:
  mov rdx, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1296], rax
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
  .L602:
  test r13, r13
  jne .L604
  .L602x:
  mov rdx, [rbp-1152]
  mov qword ptr [rbp-1152], 0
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
  .L604:
  cmp r13, 1
  jne .L606
  .L604x:
  mov rdx, [rbp-1152]
  mov rax, [rdx+8]
  mov rdx, [rbp-1152]
  mov rax, [rdx+16]
  mov rdx, [rbp-1152]
  mov rax, [rdx+24]
  mov rdx, [rbp-1152]
  mov rax, [rdx+32]
  mov rdx, [rbp-1152]
  mov qword ptr [rbp-1152], 0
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
  .L606:
  cmp r13, 2
  jne .L608
  .L606x:
  mov rdx, [rbp-1152]
  mov rax, [rdx+8]
  mov rdx, [rbp-1152]
  mov rax, [rdx+16]
  mov rdx, [rbp-1152]
  mov qword ptr [rbp-1152], 0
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
  .L608:
  cmp r13, 3
  jne .L610
  .L608x:
  mov rdx, [rbp-1152]
  mov qword ptr [rbp-1152], 0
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
  .L610:
  cmp r13, 4
  jne .L612
  .L610x:
  mov rdx, [rbp-1152]
  mov rax, [rdx+8]
  mov rdx, [rbp-1152]
  mov qword ptr [rbp-1152], 0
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
  .L612:
  cmp r13, 5
  jne .L614
  .L612x:
  mov rdx, [rbp-1152]
  mov rax, [rdx+8]
  mov rdx, [rbp-1152]
  mov qword ptr [rbp-1152], 0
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
  .L614:
  cmp r13, 7
  jne .L616
  .L614x:
  mov rdx, [rbp-1152]
  mov rax, [rdx+8]
  mov rdx, [rbp-1152]
  mov qword ptr [rbp-1152], 0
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
  .L616:
  cmp r13, 8
  jne .L618
  .L616x:
  mov rdx, [rbp-1152]
  mov rax, [rdx+8]
  mov rdx, [rbp-1152]
  mov rax, [rdx+16]
  mov rdx, [rbp-1152]
  mov rax, [rdx+24]
  mov rdx, [rbp-1152]
  mov rax, [rdx+32]
  mov rdx, [rbp-1152]
  mov qword ptr [rbp-1152], 0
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
  .L618:
  cmp r13, 9
  jne .L620
  .L618x:
  mov rdx, [rbp-1152]
  mov qword ptr [rbp-1152], 0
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
  .L620:
  cmp r13, 10
  jne .L622
  .L620x:
  mov rdx, [rbp-1152]
  mov qword ptr [rbp-1152], 0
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
  .L622:
  cmp r13, 11
  jne .L624
  .L622x:
  mov rdx, [rbp-1152]
  mov qword ptr [rbp-1152], 0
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
  .L624:
  cmp r13, 12
  jne .L626
  .L624x:
  mov rdx, [rbp-1152]
  mov rax, [rdx+8]
  mov rdx, [rbp-1152]
  mov rax, [rdx+16]
  mov rdx, [rbp-1152]
  mov qword ptr [rbp-1152], 0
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
  .L626:
  cmp r13, 13
  jne .L628
  .L626x:
  mov rdx, [rbp-1152]
  mov qword ptr [rbp-1152], 0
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
  .L628:
  call rt_trap_impossible
  .L629:
  .L627:
  .L625:
  .L623:
  .L621:
  .L619:
  .L617:
  .L615:
  .L613:
  .L611:
  .L609:
  .L607:
  .L605:
  .L603:
  .L597:
  jmp .L595
  .L594:
  cmp r15, 8
  jne .L630
  .L594x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1528], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1536], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov rdx, [rbp-72]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1552], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+40]
  mov rax, [rbp-56]
  mov qword ptr [rbp-1568], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1576], rax
  cmp qword ptr [rbp-1576], 8
  jne .L632
  mov rdx, [rbp-1568]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1584], rax
  mov rdx, [rbp-1568]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1592], rax
  mov rdx, [rbp-1568]
  mov rax, [rdx+24]
  mov rdx, [rbp-1568]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1608], rax
  mov rdx, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  mov rax, [rdx+40]
  mov rdi, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov rsi, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  call rt_str_eq
  test rax, rax
  je .L634
  xor rax, rax
  mov r11, [rbp-1552]
  mov r10, [rbp-1608]
  cmp r11, r10
  sete al
  jmp .L635
  .L634:
  mov rax, 0
  .L635:
  test rax, rax
  je .L636
  .L635x:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1624], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1632], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1640], rax
  mov r11, rbx
  mov rax, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  mov qword ptr [rbp-1656], rax
  mov rax, [rbp-1584]
  mov qword ptr [rbp-1584], 0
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
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
  .L636:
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
  .L632:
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
  .L633:
  jmp .L631
  .L630:
  cmp r15, 5
  jne .L638
  .L630x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1672], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1680], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-1688], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1696], rax
  cmp qword ptr [rbp-1696], 5
  jne .L640
  mov rdx, [rbp-1688]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1704], rax
  mov rdx, [rbp-1688]
  mov qword ptr [rbp-1688], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1712], rax
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Core_x46_Conv_x46_isNatLikeValue
  test rax, rax
  je .L642
  mov rdi, [rbp-56]
  call vuna_Vunac_x46_Core_x46_Conv_x46_isNatLikeValue
  jmp .L643
  .L642:
  mov rax, 0
  .L643:
  test rax, rax
  je .L644
  .L643x:
  mov r11, r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1728], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1736], rax
  mov r10, rbx
  mov rax, [rbp-1672]
  mov qword ptr [rbp-1672], 0
  mov qword ptr [rbp-1752], rax
  mov rax, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov qword ptr [rbp-1760], rax
  mov rax, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov qword ptr [rbp-1768], rax
  mov rax, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  mov qword ptr [rbp-1776], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1784], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  push rax
  mov rax, [rbp-1784]
  mov qword ptr [rbp-1784], 0
  push rax
  mov rax, [rbp-1776]
  mov qword ptr [rbp-1776], 0
  push rax
  mov rax, [rbp-1768]
  mov qword ptr [rbp-1768], 0
  push rax
  mov rdi, r11
  mov rsi, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  mov rdx, [rbp-1736]
  mov qword ptr [rbp-1736], 0
  mov rcx, r10
  mov r8, [rbp-1752]
  mov qword ptr [rbp-1752], 0
  mov r9, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convNatApplied
  add rsp, 32
  jmp .L645
  .L644:
  mov rax, 3
  mov qword ptr [rbp-1800], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-1808], rax
  mov rdi, [rbp-1800]
  mov rsi, rax
  mov qword ptr [rbp-1808], 0
  call rt_log_on
  test rax, rax
  je .L646
  mov rax, 3
  mov qword ptr [rbp-1816], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-1824], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-1832], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_showValue
  mov rsi, rax
  mov rdi, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  call rt_str_concat
  mov qword ptr [rbp-1832], rax
  lea rax, [rip + .Llit_8]
  mov rsi, rax
  mov rdi, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  call rt_str_concat
  mov qword ptr [rbp-1832], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_showValue
  mov rsi, rax
  mov rdi, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  call rt_str_concat
  mov qword ptr [rbp-1832], rax
  lea rax, [rip + .Llit_9]
  mov rsi, rax
  mov rdi, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  call rt_str_concat
  mov qword ptr [rbp-1832], rax
  mov rdi, [rbp-1680]
  call vuna_Vunac_x46_Core_x46_Eval_x46_showValue
  mov rsi, rax
  mov rdi, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  call rt_str_concat
  mov qword ptr [rbp-1832], rax
  lea rax, [rip + .Llit_10]
  mov rsi, rax
  mov rdi, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  call rt_str_concat
  mov qword ptr [rbp-1832], rax
  mov rdi, [rbp-1712]
  call vuna_Vunac_x46_Core_x46_Eval_x46_showValue
  mov rsi, rax
  mov rdi, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  call rt_str_concat
  mov qword ptr [rbp-1832], rax
  mov qword ptr [rbp-1840], rax
  mov rdi, [rbp-1816]
  mov rsi, [rbp-1824]
  mov qword ptr [rbp-1824], 0
  mov rdx, rax
  mov qword ptr [rbp-1840], 0
  call rt_log_emit
  jmp .L647
  .L646:
  mov rax, 0
  .L647:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1856], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1864], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1872], rax
  mov r11, rbx
  mov rax, [rbp-1672]
  mov qword ptr [rbp-1672], 0
  mov qword ptr [rbp-1888], rax
  mov rax, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov qword ptr [rbp-1896], rax
  mov rdi, [rbp-1856]
  mov rsi, [rbp-1864]
  mov qword ptr [rbp-1864], 0
  mov rdx, [rbp-1872]
  mov qword ptr [rbp-1872], 0
  mov rcx, r11
  mov r8, [rbp-1888]
  mov qword ptr [rbp-1888], 0
  mov r9, rax
  mov qword ptr [rbp-1896], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
  mov qword ptr [rbp-1904], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-1912], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel_lam648]
  mov rdx, [rbp-1912]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1912]
  mov qword ptr [rdx+8], 1
  mov rax, r12
  mov rdx, [rbp-1912]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-1912]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-1912]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rdx, [rbp-1912]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  mov rdx, [rbp-1912]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-1912], 0
  mov qword ptr [rbp-1920], rax
  mov rdi, [rbp-1904]
  mov qword ptr [rbp-1904], 0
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
  .L645:
  jmp .L641
  .L640:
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
  .L641:
  jmp .L639
  .L638:
  cmp r15, 7
  jne .L649
  .L638x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1928], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1936], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-1944], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1952], rax
  cmp qword ptr [rbp-1952], 7
  jne .L651
  mov rdx, [rbp-1944]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1960], rax
  mov rdx, [rbp-1944]
  mov qword ptr [rbp-1944], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1968], rax
  mov r11, r12
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1984], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1992], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2000], rax
  mov r10, rbx
  mov rax, [rbp-1928]
  mov qword ptr [rbp-1928], 0
  mov qword ptr [rbp-2016], rax
  mov rax, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  mov qword ptr [rbp-2024], rax
  mov rax, [rbp-1960]
  mov qword ptr [rbp-1960], 0
  mov qword ptr [rbp-2032], rax
  mov rax, [rbp-1968]
  mov qword ptr [rbp-1968], 0
  mov qword ptr [rbp-2040], rax
  sub rsp, 8
  mov rax, [rbp-2040]
  mov qword ptr [rbp-2040], 0
  push rax
  mov rax, [rbp-2032]
  mov qword ptr [rbp-2032], 0
  push rax
  mov rax, [rbp-2024]
  mov qword ptr [rbp-2024], 0
  push rax
  mov rdi, r11
  mov rsi, [rbp-1984]
  mov qword ptr [rbp-1984], 0
  mov rdx, [rbp-1992]
  mov qword ptr [rbp-1992], 0
  mov rcx, [rbp-2000]
  mov qword ptr [rbp-2000], 0
  mov r8, r10
  mov r9, [rbp-2016]
  mov qword ptr [rbp-2016], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convCasePairFuel
  add rsp, 32
  jmp .L652
  .L651:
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
  .L652:
  jmp .L650
  .L649:
  cmp r15, 12
  jne .L653
  .L649x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2048], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2056], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2064], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-2072], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2080], rax
  cmp qword ptr [rbp-2080], 12
  jne .L655
  mov rdx, [rbp-2072]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2088], rax
  mov rdx, [rbp-2072]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2096], rax
  mov rdx, [rbp-2072]
  mov qword ptr [rbp-2072], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2104], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2128], rax
  mov r11, rbx
  mov rax, [rbp-2048]
  mov qword ptr [rbp-2048], 0
  mov qword ptr [rbp-2144], rax
  mov rax, [rbp-2088]
  mov qword ptr [rbp-2088], 0
  mov qword ptr [rbp-2152], rax
  mov rdi, [rbp-2112]
  mov rsi, [rbp-2120]
  mov qword ptr [rbp-2120], 0
  mov rdx, [rbp-2128]
  mov qword ptr [rbp-2128], 0
  mov rcx, r11
  mov r8, [rbp-2144]
  mov qword ptr [rbp-2144], 0
  mov r9, rax
  mov qword ptr [rbp-2152], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
  mov qword ptr [rbp-2160], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-2168], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel_lam657]
  mov rdx, [rbp-2168]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+8], 1
  mov rax, r12
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2056]
  mov qword ptr [rbp-2056], 0
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-2064]
  mov qword ptr [rbp-2064], 0
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-2096]
  mov qword ptr [rbp-2096], 0
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-2104]
  mov qword ptr [rbp-2104], 0
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-2168], 0
  mov qword ptr [rbp-2176], rax
  mov rdi, [rbp-2160]
  mov qword ptr [rbp-2160], 0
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
  .L655:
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
  .L653:
  cmp r15, 4
  jne .L659
  .L653x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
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
  .L659:
  call rt_trap_impossible
  .L660:
  .L654:
  .L650:
  .L639:
  .L631:
  .L595:
  .L589:
  .L583:
  .L577:
  .L575:
  .L569:
  .L533:
  .L529:
  .L522:
  .L516:
  .L514:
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
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L661:
  mov rax, [rbp-16]
  test rax, rax
  jg .L662
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L662:
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-40]
  call vuna_Vunac_x46_Core_x46_Eval_x46_freshVar
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-80]
  call vuna_Vunac_x46_Core_x46_Eval_x46_applyValue
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rcx, [rbp-112]
  mov r8, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
.globl vuna_Vunac_x46_Core_x46_Conv_x46_etaRightFuel
vuna_Vunac_x46_Core_x46_Conv_x46_etaRightFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L664:
  mov rax, [rbp-16]
  test rax, rax
  jg .L665
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L665:
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-40]
  call vuna_Vunac_x46_Core_x46_Eval_x46_freshVar
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-80]
  call vuna_Vunac_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_applyValue
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rcx, [rbp-112]
  mov r8, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convNeutralFuel
vuna_Vunac_x46_Core_x46_Conv_x46_convNeutralFuel:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rbx, rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+40]
  mov qword ptr [rbp-72], rax
  .L667:
  test r12, r12
  jg .L668
  .L667x:
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L668:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L670
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L672
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov rdx, [rbp-128]
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-112]
  cmp rax, [rbp-152]
  jne .L674
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-184], rax
  mov r11, rbx
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp+32], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp+40], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rcx, r11
  mov r8, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov r9, [rbp-208]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convSpinesFuel
  .L674:
  mov rdi, rbx
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L672:
  mov rdi, rbx
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L673:
  jmp .L671
  .L670:
  cmp qword ptr [rbp-96], 1
  jne .L676
  .L670x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 1
  jne .L678
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rsi, [rbp-264]
  mov qword ptr [rbp-264], 0
  call rt_str_eq
  test rax, rax
  je .L680
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-296], rax
  mov r11, rbx
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp+32], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp+40], rax
  mov rdi, [rbp-280]
  mov rsi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rcx, r11
  mov r8, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov r9, [rbp-320]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convSpinesFuel
  .L680:
  mov rdi, rbx
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L678:
  mov rdi, rbx
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L679:
  jmp .L677
  .L676:
  call rt_trap_impossible
  .L677:
  .L671:
  .L669:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convSpinesFuel_lam689
vuna_Vunac_x46_Core_x46_Conv_x46_convSpinesFuel_lam689:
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
  shl rax, 1
  sar rax, 1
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
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov r12, rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+40]
  mov qword ptr [rbp-72], rax
  .L682:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L683
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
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
  jne .L685
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  test rbx, rbx
  jg .L687
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L687:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-168], rax
  mov r11, r12
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rcx, r11
  mov r8, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov r9, rax
  mov qword ptr [rbp-192], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
  mov qword ptr [rbp-200], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-208], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Conv_x46_convSpinesFuel_lam689]
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+24], rax
  mov rax, r12
  mov rdx, [rbp-208]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L685:
  test rbx, rbx
  jg .L690
  .L685x:
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-224], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L690:
  mov rdi, r12
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L686:
  jmp .L684
  .L683:
  cmp qword ptr [rbp-88], 0
  jne .L692
  .L683x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 0
  jne .L694
  test rbx, rbx
  jg .L696
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-248], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L696:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L697:
  jmp .L695
  .L694:
  test rbx, rbx
  jg .L698
  .L694x:
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-272], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L698:
  mov rdi, r12
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L695:
  jmp .L693
  .L692:
  call rt_trap_impossible
  .L693:
  .L684:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convValueListsFuel_lam707
vuna_Vunac_x46_Core_x46_Conv_x46_convValueListsFuel_lam707:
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
  shl rax, 1
  sar rax, 1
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
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L700:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L701
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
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
  jne .L703
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  test rbx, rbx
  jg .L705
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L705:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rcx, [rbp-160]
  mov r8, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov r9, rax
  mov qword ptr [rbp-176], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
  mov qword ptr [rbp-184], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-192], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Conv_x46_convValueListsFuel_lam707]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L703:
  test rbx, rbx
  jg .L708
  .L703x:
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-208], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L708:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 36
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr0NoLoc
  .L704:
  jmp .L702
  .L701:
  cmp qword ptr [rbp-72], 0
  jne .L710
  .L701x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 0
  jne .L712
  test rbx, rbx
  jg .L714
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-248], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L714:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L715:
  jmp .L713
  .L712:
  test rbx, rbx
  jg .L716
  .L712x:
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-272], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L716:
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 36
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr0NoLoc
  .L713:
  jmp .L711
  .L710:
  call rt_trap_impossible
  .L711:
  .L702:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convCaseAltsFuel
vuna_Vunac_x46_Core_x46_Conv_x46_convCaseAltsFuel:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 560
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-272], 0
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
  .L718:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L719
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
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
  jne .L721
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  test rbx, rbx
  jg .L723
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L723:
  mov rax, [rbp-88]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L725
  mov rax, [rbp-88]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-224], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L727
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-264], rax
  mov r11, r12
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-288], rax
  sub rsp, 8
  mov rax, [rbp-288]
  push rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-248]
  mov rdx, [rbp-256]
  mov rcx, [rbp-264]
  mov r8, r11
  mov r9, [rbp-280]
  call vuna_Vunac_x46_Core_x46_Conv_x46_convOneAltFuel
  add rsp, 16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  cmp qword ptr [rbp-304], 1
  jne .L729
  mov rdx, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-328], 0
  jmp .L730
  .L729:
  cmp qword ptr [rbp-304], 0
  jne .L731
  .L729x:
  mov rdx, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-64], rax
  jmp .L718
  .L731:
  call rt_trap_impossible
  .L732:
  .L730:
  jmp .L728
  .L727:
  mov rax, [rbp-88]
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rbp-344], 0
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 46
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rbp-376], 0
  mov rax, [rdx]
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1NoLoc
  .L728:
  jmp .L726
  .L725:
  mov rax, [rbp-88]
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rbp-392], 0
  mov rax, [rdx]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rbp-408], 0
  mov rax, [rdx]
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 98
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rbp-440], 0
  mov rax, [rdx]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rbp-456], 0
  mov rax, [rdx]
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rsi, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr2NoLoc
  .L726:
  .L724:
  jmp .L722
  .L721:
  test rbx, rbx
  jg .L733
  .L721x:
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-472], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L733:
  call rt_alloc16
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, rdx
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-488], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr0NoLoc
  .L722:
  jmp .L720
  .L719:
  cmp qword ptr [rbp-80], 0
  jne .L735
  .L719x:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-504], rax
  cmp qword ptr [rbp-504], 0
  jne .L737
  test rbx, rbx
  jg .L739
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-512], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L739:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L740:
  jmp .L738
  .L737:
  test rbx, rbx
  jg .L741
  .L737x:
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-536], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L741:
  call rt_alloc16
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, rdx
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-552], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr0NoLoc
  .L738:
  jmp .L736
  .L735:
  call rt_trap_impossible
  .L736:
  .L720:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convCasePairFuel_lam746
vuna_Vunac_x46_Core_x46_Conv_x46_convCasePairFuel_lam746:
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
  shl rax, 1
  sar rax, 1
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
  mov rax, [rbp-120]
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
  sub rsp, 160
  mov qword ptr [rbp-8], 0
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
  .L743:
  test rbx, rbx
  jg .L744
  .L743x:
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L744:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rcx, [rbp-120]
  mov r8, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov r9, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
  mov qword ptr [rbp-144], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Conv_x46_convCasePairFuel_lam746]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convOneAltFuel
vuna_Vunac_x46_Core_x46_Conv_x46_convOneAltFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L747:
  mov rax, [rbp-16]
  test rax, rax
  jg .L748
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L748:
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-48]
  mov rdx, 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_argValsAt
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov r11, [rbp-96]
  mov qword ptr [rbp-96], 0
  add rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, rax
  mov qword ptr [rbp-168], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_applyClosureBinder
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rsi, rax
  mov qword ptr [rbp-200], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_applyClosureBinder
  mov qword ptr [rbp+16], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rcx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r8, [rbp-144]
  mov r9, [rbp-176]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convBranchFuel
.globl vuna_Vunac_x46_Core_x46_Conv_x46_convBranchFuel
vuna_Vunac_x46_Core_x46_Conv_x46_convBranchFuel:
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 2624
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-2624], 0
  mov qword ptr [rbp-2600], 0
  mov qword ptr [rbp-2568], 0
  mov qword ptr [rbp-2544], 0
  mov qword ptr [rbp-2480], 0
  mov qword ptr [rbp-2456], 0
  mov qword ptr [rbp-2424], 0
  mov qword ptr [rbp-2400], 0
  mov qword ptr [rbp-2336], 0
  mov qword ptr [rbp-2312], 0
  mov qword ptr [rbp-2280], 0
  mov qword ptr [rbp-2256], 0
  mov qword ptr [rbp-2192], 0
  mov qword ptr [rbp-2184], 0
  mov qword ptr [rbp-2176], 0
  mov qword ptr [rbp-2152], 0
  mov qword ptr [rbp-2120], 0
  mov qword ptr [rbp-2096], 0
  mov qword ptr [rbp-2032], 0
  mov qword ptr [rbp-2008], 0
  mov qword ptr [rbp-1976], 0
  mov qword ptr [rbp-1952], 0
  mov qword ptr [rbp-1888], 0
  mov qword ptr [rbp-1864], 0
  mov qword ptr [rbp-1832], 0
  mov qword ptr [rbp-1808], 0
  mov qword ptr [rbp-1744], 0
  mov qword ptr [rbp-1720], 0
  mov qword ptr [rbp-1688], 0
  mov qword ptr [rbp-1664], 0
  mov qword ptr [rbp-1600], 0
  mov qword ptr [rbp-1592], 0
  mov qword ptr [rbp-1584], 0
  mov qword ptr [rbp-1576], 0
  mov qword ptr [rbp-1568], 0
  mov qword ptr [rbp-1544], 0
  mov qword ptr [rbp-1512], 0
  mov qword ptr [rbp-1488], 0
  mov qword ptr [rbp-1424], 0
  mov qword ptr [rbp-1416], 0
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rbp-1360], 0
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rbp-1240], 0
  mov qword ptr [rbp-1208], 0
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1120], 0
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-936], 0
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-704], 0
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
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-152], 0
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
  .L750:
  test r12, r12
  jg .L751
  .L750x:
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L751:
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  call vuna_Vunac_x46_Core_x46_Conv_x46_fastSame
  test rax, rax
  je .L753
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L754
  .L753:
  mov rdi, [rbp-40]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  call vuna_Vunac_x46_Core_x46_Conv_x46_fastSameSols
  test rax, rax
  je .L755
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L756
  .L755:
  mov rdi, [rbp-24]
  mov rsi, [rbp-40]
  mov rdx, rbx
  mov rcx, [rbp-56]
  mov r8, [rbp-64]
  call vuna_Vunac_x46_Core_x46_Conv_x46_stuckPairSeen
  test rax, rax
  je .L757
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L758
  .L757:
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_defaultFuel]
  mov rcx, [rbp-56]
  call vuna_Vunac_x46_Core_x46_Eval_x46_force
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_defaultFuel]
  mov rcx, [rbp-64]
  call vuna_Vunac_x46_Core_x46_Eval_x46_force
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r14, rax
  cmp r14, 4
  jne .L759
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-192], rax
  mov r11, rbx
  mov rax, [rbp-160]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rcx, r11
  mov r8, [rbp-208]
  mov r9, [rbp-216]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  .L759:
  cmp r14, 7
  jne .L761
  .L759x:
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r13, rax
  cmp r13, 4
  jne .L763
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-272], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-296], rax
  mov r11, rbx
  mov rax, [rbp-264]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-280]
  mov rsi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rcx, r11
  mov r8, [rbp-312]
  mov r9, [rbp-320]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  .L763:
  cmp r13, 7
  jne .L765
  .L763x:
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-344], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-352], rax
  mov rdi, rbx
  mov rsi, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rcx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov r8, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_stuckPairCons
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-376], rax
  mov r11, rbx
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-416], rax
  sub rsp, 8
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  push rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  push rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  push rax
  mov rdi, [rbp-352]
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rcx, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov r8, r11
  mov r9, [rbp-392]
  mov qword ptr [rbp-392], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_convCasePairFuel
  add rsp, 32
  jmp .L766
  .L765:
  test r13, r13
  jne .L767
  .L765x:
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L767:
  cmp r13, 1
  jne .L769
  .L767x:
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov rdx, [rbp-248]
  mov rax, [rdx+16]
  mov rdx, [rbp-248]
  mov rax, [rdx+24]
  mov rdx, [rbp-248]
  mov rax, [rdx+32]
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+40]
  mov rdi, rbx
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L769:
  cmp r13, 2
  jne .L771
  .L769x:
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov rdx, [rbp-248]
  mov rax, [rdx+16]
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+24]
  mov rdi, rbx
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L771:
  cmp r13, 3
  jne .L773
  .L771x:
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L773:
  cmp r13, 5
  jne .L775
  .L773x:
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+16]
  mov rdi, rbx
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L775:
  cmp r13, 6
  jne .L777
  .L775x:
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+16]
  mov rdi, rbx
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L777:
  cmp r13, 8
  jne .L779
  .L777x:
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov rdx, [rbp-248]
  mov rax, [rdx+16]
  mov rdx, [rbp-248]
  mov rax, [rdx+24]
  mov rdx, [rbp-248]
  mov rax, [rdx+32]
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+40]
  mov rdi, rbx
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L779:
  cmp r13, 9
  jne .L781
  .L779x:
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L781:
  cmp r13, 14
  jne .L783
  .L781x:
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L783:
  cmp r13, 10
  jne .L785
  .L783x:
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L785:
  cmp r13, 11
  jne .L787
  .L785x:
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L787:
  cmp r13, 12
  jne .L789
  .L787x:
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov rdx, [rbp-248]
  mov rax, [rdx+16]
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+24]
  mov rdi, rbx
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L789:
  cmp r13, 13
  jne .L791
  .L789x:
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_mismatchAt
  .L791:
  call rt_trap_impossible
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
  .L772:
  .L770:
  .L768:
  .L766:
  .L764:
  jmp .L762
  .L761:
  test r14, r14
  jne .L793
  .L761x:
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov rax, [rbp-136]
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-656], rax
  cmp qword ptr [rbp-656], 4
  jne .L795
  mov rdx, [rbp-648]
  mov rax, [rdx+8]
  mov qword ptr [rbp-664], rax
  mov rdx, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-672], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-696], rax
  mov r11, rbx
  mov rax, [rbp-664]
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-680]
  mov rsi, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rdx, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rcx, r11
  mov r8, [rbp-712]
  mov r9, [rbp-720]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  .L795:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-752], rax
  mov r11, rbx
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-776], rax
  mov rdi, [rbp-736]
  mov rsi, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rdx, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rcx, r11
  mov r8, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel
  .L793:
  cmp r14, 1
  jne .L797
  .L793x:
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov rdx, [rbp-144]
  mov rax, [rdx+16]
  mov rdx, [rbp-144]
  mov rax, [rdx+24]
  mov rdx, [rbp-144]
  mov rax, [rdx+32]
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+40]
  mov rax, [rbp-136]
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-832], rax
  cmp qword ptr [rbp-832], 4
  jne .L799
  mov rdx, [rbp-824]
  mov rax, [rdx+8]
  mov qword ptr [rbp-840], rax
  mov rdx, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-848], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-872], rax
  mov r11, rbx
  mov rax, [rbp-840]
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-856]
  mov rsi, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rdx, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rcx, r11
  mov r8, [rbp-888]
  mov r9, [rbp-896]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  .L799:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-928], rax
  mov r11, rbx
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-952], rax
  mov rdi, [rbp-912]
  mov rsi, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rdx, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rcx, r11
  mov r8, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel
  .L797:
  cmp r14, 2
  jne .L801
  .L797x:
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov rdx, [rbp-144]
  mov rax, [rdx+16]
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+24]
  mov rax, [rbp-136]
  mov qword ptr [rbp-984], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-992], rax
  cmp qword ptr [rbp-992], 4
  jne .L803
  mov rdx, [rbp-984]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1000], rax
  mov rdx, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1008], rax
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
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-1016]
  mov rsi, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov rdx, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov rcx, r11
  mov r8, [rbp-1048]
  mov r9, [rbp-1056]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  .L803:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1072], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1088], rax
  mov r11, rbx
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-1112], rax
  mov rdi, [rbp-1072]
  mov rsi, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov rdx, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov rcx, r11
  mov r8, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel
  .L801:
  cmp r14, 3
  jne .L805
  .L801x:
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov rax, [rbp-136]
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1136], rax
  cmp qword ptr [rbp-1136], 4
  jne .L807
  mov rdx, [rbp-1128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1144], rax
  mov rdx, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1152], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1168], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1176], rax
  mov r11, rbx
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1192], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rbp-1200], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-1160]
  mov rsi, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov rdx, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov rcx, r11
  mov r8, [rbp-1192]
  mov r9, [rbp-1200]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  .L807:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1216], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1224], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1232], rax
  mov r11, rbx
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-1248], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-1256], rax
  mov rdi, [rbp-1216]
  mov rsi, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov rdx, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rcx, r11
  mov r8, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel
  .L805:
  cmp r14, 5
  jne .L809
  .L805x:
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+16]
  mov rax, [rbp-136]
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1288], rax
  cmp qword ptr [rbp-1288], 4
  jne .L811
  mov rdx, [rbp-1280]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1296], rax
  mov rdx, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1304], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1312], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1320], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1328], rax
  mov r11, rbx
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1344], rax
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov qword ptr [rbp-1352], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-1312]
  mov rsi, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov rdx, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov rcx, r11
  mov r8, [rbp-1344]
  mov r9, [rbp-1352]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  .L811:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1368], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1376], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1384], rax
  mov r11, rbx
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-1400], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-1408], rax
  mov rdi, [rbp-1368]
  mov rsi, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov rdx, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov rcx, r11
  mov r8, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel
  .L809:
  cmp r14, 6
  jne .L813
  .L809x:
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+16]
  mov rax, [rbp-136]
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1440], rax
  cmp qword ptr [rbp-1440], 4
  jne .L815
  mov rdx, [rbp-1432]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1448], rax
  mov rdx, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1456], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1464], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1472], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1480], rax
  mov r11, rbx
  mov rax, [rbp-1448]
  mov qword ptr [rbp-1496], rax
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov qword ptr [rbp-1504], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-1464]
  mov rsi, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov rdx, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov rcx, r11
  mov r8, [rbp-1496]
  mov r9, [rbp-1504]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  .L815:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1520], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1528], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1536], rax
  mov r11, rbx
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-1552], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-1560], rax
  mov rdi, [rbp-1520]
  mov rsi, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  mov rdx, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov rcx, r11
  mov r8, [rbp-1552]
  mov qword ptr [rbp-1552], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel
  .L813:
  cmp r14, 8
  jne .L817
  .L813x:
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov rdx, [rbp-144]
  mov rax, [rdx+16]
  mov rdx, [rbp-144]
  mov rax, [rdx+24]
  mov rdx, [rbp-144]
  mov rax, [rdx+32]
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+40]
  mov rax, [rbp-136]
  mov qword ptr [rbp-1608], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1616], rax
  cmp qword ptr [rbp-1616], 4
  jne .L819
  mov rdx, [rbp-1608]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1624], rax
  mov rdx, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1632], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1640], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1648], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1656], rax
  mov r11, rbx
  mov rax, [rbp-1624]
  mov qword ptr [rbp-1672], rax
  mov rax, [rbp-1632]
  mov qword ptr [rbp-1632], 0
  mov qword ptr [rbp-1680], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-1640]
  mov rsi, [rbp-1648]
  mov qword ptr [rbp-1648], 0
  mov rdx, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov rcx, r11
  mov r8, [rbp-1672]
  mov r9, [rbp-1680]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  .L819:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1696], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1704], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1712], rax
  mov r11, rbx
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-1728], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-1736], rax
  mov rdi, [rbp-1696]
  mov rsi, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov rdx, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  mov rcx, r11
  mov r8, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel
  .L817:
  cmp r14, 9
  jne .L821
  .L817x:
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov rax, [rbp-136]
  mov qword ptr [rbp-1752], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1760], rax
  cmp qword ptr [rbp-1760], 4
  jne .L823
  mov rdx, [rbp-1752]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1768], rax
  mov rdx, [rbp-1752]
  mov qword ptr [rbp-1752], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1776], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1784], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1792], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1800], rax
  mov r11, rbx
  mov rax, [rbp-1768]
  mov qword ptr [rbp-1816], rax
  mov rax, [rbp-1776]
  mov qword ptr [rbp-1776], 0
  mov qword ptr [rbp-1824], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-1784]
  mov rsi, [rbp-1792]
  mov qword ptr [rbp-1792], 0
  mov rdx, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov rcx, r11
  mov r8, [rbp-1816]
  mov r9, [rbp-1824]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  .L823:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1840], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1848], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1856], rax
  mov r11, rbx
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-1872], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-1880], rax
  mov rdi, [rbp-1840]
  mov rsi, [rbp-1848]
  mov qword ptr [rbp-1848], 0
  mov rdx, [rbp-1856]
  mov qword ptr [rbp-1856], 0
  mov rcx, r11
  mov r8, [rbp-1872]
  mov qword ptr [rbp-1872], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel
  .L821:
  cmp r14, 10
  jne .L825
  .L821x:
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov rax, [rbp-136]
  mov qword ptr [rbp-1896], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1904], rax
  cmp qword ptr [rbp-1904], 4
  jne .L827
  mov rdx, [rbp-1896]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1912], rax
  mov rdx, [rbp-1896]
  mov qword ptr [rbp-1896], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1920], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1928], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1936], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1944], rax
  mov r11, rbx
  mov rax, [rbp-1912]
  mov qword ptr [rbp-1960], rax
  mov rax, [rbp-1920]
  mov qword ptr [rbp-1920], 0
  mov qword ptr [rbp-1968], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-1928]
  mov rsi, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  mov rdx, [rbp-1944]
  mov qword ptr [rbp-1944], 0
  mov rcx, r11
  mov r8, [rbp-1960]
  mov r9, [rbp-1968]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  .L827:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1984], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1992], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2000], rax
  mov r11, rbx
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-2016], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-2024], rax
  mov rdi, [rbp-1984]
  mov rsi, [rbp-1992]
  mov qword ptr [rbp-1992], 0
  mov rdx, [rbp-2000]
  mov qword ptr [rbp-2000], 0
  mov rcx, r11
  mov r8, [rbp-2016]
  mov qword ptr [rbp-2016], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel
  .L825:
  cmp r14, 11
  jne .L829
  .L825x:
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov rax, [rbp-136]
  mov qword ptr [rbp-2040], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2048], rax
  cmp qword ptr [rbp-2048], 4
  jne .L831
  mov rdx, [rbp-2040]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2056], rax
  mov rdx, [rbp-2040]
  mov qword ptr [rbp-2040], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2064], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2072], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2080], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2088], rax
  mov r11, rbx
  mov rax, [rbp-2056]
  mov qword ptr [rbp-2104], rax
  mov rax, [rbp-2064]
  mov qword ptr [rbp-2064], 0
  mov qword ptr [rbp-2112], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-2072]
  mov rsi, [rbp-2080]
  mov qword ptr [rbp-2080], 0
  mov rdx, [rbp-2088]
  mov qword ptr [rbp-2088], 0
  mov rcx, r11
  mov r8, [rbp-2104]
  mov r9, [rbp-2112]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  .L831:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2144], rax
  mov r11, rbx
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-2160], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-2168], rax
  mov rdi, [rbp-2128]
  mov rsi, [rbp-2136]
  mov qword ptr [rbp-2136], 0
  mov rdx, [rbp-2144]
  mov qword ptr [rbp-2144], 0
  mov rcx, r11
  mov r8, [rbp-2160]
  mov qword ptr [rbp-2160], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel
  .L829:
  cmp r14, 12
  jne .L833
  .L829x:
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov rdx, [rbp-144]
  mov rax, [rdx+16]
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+24]
  mov rax, [rbp-136]
  mov qword ptr [rbp-2200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2208], rax
  cmp qword ptr [rbp-2208], 4
  jne .L835
  mov rdx, [rbp-2200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2216], rax
  mov rdx, [rbp-2200]
  mov qword ptr [rbp-2200], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2224], rax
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
  mov rax, [rbp-2216]
  mov qword ptr [rbp-2264], rax
  mov rax, [rbp-2224]
  mov qword ptr [rbp-2224], 0
  mov qword ptr [rbp-2272], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-2232]
  mov rsi, [rbp-2240]
  mov qword ptr [rbp-2240], 0
  mov rdx, [rbp-2248]
  mov qword ptr [rbp-2248], 0
  mov rcx, r11
  mov r8, [rbp-2264]
  mov r9, [rbp-2272]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  .L835:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2288], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2296], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2304], rax
  mov r11, rbx
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-2320], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-2328], rax
  mov rdi, [rbp-2288]
  mov rsi, [rbp-2296]
  mov qword ptr [rbp-2296], 0
  mov rdx, [rbp-2304]
  mov qword ptr [rbp-2304], 0
  mov rcx, r11
  mov r8, [rbp-2320]
  mov qword ptr [rbp-2320], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel
  .L833:
  cmp r14, 13
  jne .L837
  .L833x:
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov rax, [rbp-136]
  mov qword ptr [rbp-2344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2352], rax
  cmp qword ptr [rbp-2352], 4
  jne .L839
  mov rdx, [rbp-2344]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2360], rax
  mov rdx, [rbp-2344]
  mov qword ptr [rbp-2344], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2368], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2376], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2384], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2392], rax
  mov r11, rbx
  mov rax, [rbp-2360]
  mov qword ptr [rbp-2408], rax
  mov rax, [rbp-2368]
  mov qword ptr [rbp-2368], 0
  mov qword ptr [rbp-2416], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-2376]
  mov rsi, [rbp-2384]
  mov qword ptr [rbp-2384], 0
  mov rdx, [rbp-2392]
  mov qword ptr [rbp-2392], 0
  mov rcx, r11
  mov r8, [rbp-2408]
  mov r9, [rbp-2416]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  .L839:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2432], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2440], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2448], rax
  mov r11, rbx
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-2464], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-2472], rax
  mov rdi, [rbp-2432]
  mov rsi, [rbp-2440]
  mov qword ptr [rbp-2440], 0
  mov rdx, [rbp-2448]
  mov qword ptr [rbp-2448], 0
  mov rcx, r11
  mov r8, [rbp-2464]
  mov qword ptr [rbp-2464], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel
  .L837:
  cmp r14, 14
  jne .L841
  .L837x:
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov rax, [rbp-136]
  mov qword ptr [rbp-2488], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2496], rax
  cmp qword ptr [rbp-2496], 4
  jne .L843
  mov rdx, [rbp-2488]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2504], rax
  mov rdx, [rbp-2488]
  mov qword ptr [rbp-2488], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2512], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2520], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2528], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2536], rax
  mov r11, rbx
  mov rax, [rbp-2504]
  mov qword ptr [rbp-2552], rax
  mov rax, [rbp-2512]
  mov qword ptr [rbp-2512], 0
  mov qword ptr [rbp-2560], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-2520]
  mov rsi, [rbp-2528]
  mov qword ptr [rbp-2528], 0
  mov rdx, [rbp-2536]
  mov qword ptr [rbp-2536], 0
  mov rcx, r11
  mov r8, [rbp-2552]
  mov r9, [rbp-2560]
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  .L843:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-2576], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2584], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2592], rax
  mov r11, rbx
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-2608], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-2616], rax
  mov rdi, [rbp-2576]
  mov rsi, [rbp-2584]
  mov qword ptr [rbp-2584], 0
  mov rdx, [rbp-2592]
  mov qword ptr [rbp-2592], 0
  mov rcx, r11
  mov r8, [rbp-2608]
  mov qword ptr [rbp-2608], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convBothFuel
  .L841:
  call rt_trap_impossible
  .L842:
  .L838:
  .L834:
  .L830:
  .L826:
  .L822:
  .L818:
  .L814:
  .L810:
  .L806:
  .L802:
  .L798:
  .L794:
  .L762:
  .L760:
  .L758:
  .L756:
  .L754:
  .L752:
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaHoLegacyFuel_lam856
vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaHoLegacyFuel_lam856:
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
  shl rax, 1
  sar rax, 1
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
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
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
  sub rsp, 1408
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rbp-1320], 0
  mov qword ptr [rbp-1280], 0
  mov qword ptr [rbp-1240], 0
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1160], 0
  mov qword ptr [rbp-1120], 0
  mov qword ptr [rbp-1112], 0
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-952], 0
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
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
  .L845:
  test r13, r13
  jg .L846
  .L845x:
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L846:
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 4
  jne .L848
  mov rdx, [rbp-80]
  mov r15, [rdx+8]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdi, r15
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Core_x46_Term_x46_solsLookup
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L850
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-152], rax
  mov qword ptr [rbp-160], r14
  mov qword ptr [rbp-168], rbx
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rbx
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rsi, rax
  mov qword ptr [rbp-200], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_applySpine
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_applySpine
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rcx, r14
  mov r8, [rbp-208]
  mov qword ptr [rbp-208], 0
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
  .L850:
  cmp qword ptr [rbp-120], 0
  jne .L852
  .L850x:
  cmp rbx, r15
  jne .L854
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-240], rax
  mov qword ptr [rbp-248], r14
  mov rax, [rbp-56]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-264], rax
  mov qword ptr [rbp-272], rbx
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rbx
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp+64], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp+72], rax
  mov rdi, [rbp-224]
  mov rsi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rcx, r14
  mov r8, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov r9, [rbp-264]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convSpinesFuel
  .L854:
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-328], rax
  mov qword ptr [rbp-336], r14
  mov qword ptr [rbp-344], rbx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-352], rax
  mov qword ptr [rbp-360], r15
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, r15
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-384], rax
  sub rsp, 8
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  push rax
  mov rdi, [rbp-312]
  mov rsi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rcx, r14
  mov r8, rbx
  mov r9, [rbp-352]
  mov qword ptr [rbp-352], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  add rsp, 16
  mov qword ptr [rbp-392], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-400], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaHoLegacyFuel_lam856]
  mov rdx, [rbp-400]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], 1
  mov rax, r13
  mov rdx, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+24], rax
  mov rax, r14
  mov rdx, [rbp-400]
  mov qword ptr [rdx+32], rax
  mov rax, rbx
  mov rdx, [rbp-400]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-392]
  mov qword ptr [rbp-392], 0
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
  .L852:
  call rt_trap_impossible
  .L853:
  .L851:
  jmp .L849
  .L848:
  cmp r12, 3
  jne .L857
  .L848x:
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-432], rax
  cmp qword ptr [rbp-432], 1
  jne .L859
  mov rdx, [rbp-424]
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-448], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-472], rax
  mov qword ptr [rbp-480], r14
  mov qword ptr [rbp-488], rbx
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-528], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-536], rax
  call rt_alloc32
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-544]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-576], rax
  sub rsp, 8
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  push rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  push rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  push rax
  mov rdi, [rbp-456]
  mov rsi, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rcx, r14
  mov r8, rbx
  mov r9, [rbp-496]
  mov qword ptr [rbp-496], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaHeadLegacyFuel
  add rsp, 32
  jmp .L860
  .L859:
  cmp qword ptr [rbp-432], 0
  jne .L861
  .L859x:
  mov rdx, [rbp-424]
  mov rax, [rdx+8]
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-424]
  mov rax, [rdx+16]
  mov qword ptr [rbp-592], rax
  mov rdx, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-600], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-624], rax
  mov qword ptr [rbp-632], r14
  mov qword ptr [rbp-640], rbx
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-656], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rdx, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-688], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-696], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rdx, [rbp-704]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-712], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-736], rax
  sub rsp, 8
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  push rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  push rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  push rax
  mov rdi, [rbp-608]
  mov rsi, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rcx, r14
  mov r8, rbx
  mov r9, [rbp-648]
  mov qword ptr [rbp-648], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaHeadLegacyFuel
  add rsp, 32
  jmp .L862
  .L861:
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-744], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rdx, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-760], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-768], rax
  mov rdi, [rbp-760]
  mov qword ptr [rbp-760], 0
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
  .L862:
  .L860:
  jmp .L858
  .L857:
  test r12, r12
  jne .L863
  .L857x:
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-784], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rdx, [rbp-792]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-800], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-808], rax
  mov rdi, [rbp-800]
  mov qword ptr [rbp-800], 0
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
  .L863:
  cmp r12, 1
  jne .L865
  .L863x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov rdx, [rbp-80]
  mov rax, [rdx+24]
  mov rdx, [rbp-80]
  mov rax, [rdx+32]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+40]
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-856], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rdx, [rbp-864]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-864], 0
  mov qword ptr [rbp-872], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-880], rax
  mov rdi, [rbp-872]
  mov qword ptr [rbp-872], 0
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
  .L865:
  cmp r12, 2
  jne .L867
  .L865x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+24]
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
  mov rdx, [rbp-920]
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
  .L867:
  cmp r12, 5
  jne .L869
  .L867x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-960], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov rdx, [rbp-968]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-976], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-984], rax
  mov rdi, [rbp-976]
  mov qword ptr [rbp-976], 0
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
  .L869:
  cmp r12, 6
  jne .L871
  .L869x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1008], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1024], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1032], rax
  mov rdi, [rbp-1024]
  mov qword ptr [rbp-1024], 0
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
  .L871:
  cmp r12, 7
  jne .L873
  .L871x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1056], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov rdx, [rbp-1064]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rbp-1072], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1080], rax
  mov rdi, [rbp-1072]
  mov qword ptr [rbp-1072], 0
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
  .L873:
  cmp r12, 8
  jne .L875
  .L873x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov rdx, [rbp-80]
  mov rax, [rdx+24]
  mov rdx, [rbp-80]
  mov rax, [rdx+32]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+40]
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rbp-1144], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1152], rax
  mov rdi, [rbp-1144]
  mov qword ptr [rbp-1144], 0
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
  .L875:
  cmp r12, 9
  jne .L877
  .L875x:
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rbp-1184], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1192], rax
  mov rdi, [rbp-1184]
  mov qword ptr [rbp-1184], 0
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
  .L877:
  cmp r12, 14
  jne .L879
  .L877x:
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1216], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rbp-1224], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1232], rax
  mov rdi, [rbp-1224]
  mov qword ptr [rbp-1224], 0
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
  .L879:
  cmp r12, 10
  jne .L881
  .L879x:
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1256], 0
  mov qword ptr [rbp-1264], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1272], rax
  mov rdi, [rbp-1264]
  mov qword ptr [rbp-1264], 0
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
  .L881:
  cmp r12, 11
  jne .L883
  .L881x:
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov rdx, [rbp-1296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1296], 0
  mov qword ptr [rbp-1304], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1312], rax
  mov rdi, [rbp-1304]
  mov qword ptr [rbp-1304], 0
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
  .L883:
  cmp r12, 12
  jne .L885
  .L883x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+24]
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
  mov rdx, [rbp-1352]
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
  .L885:
  cmp r12, 13
  jne .L887
  .L885x:
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rbp-1400], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-1408], rax
  mov rdi, [rbp-1400]
  mov qword ptr [rbp-1400], 0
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
  .L887:
  call rt_trap_impossible
  .L888:
  .L886:
  .L884:
  .L882:
  .L880:
  .L878:
  .L876:
  .L874:
  .L872:
  .L870:
  .L868:
  .L866:
  .L864:
  .L858:
  .L849:
  .L847:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaHeadLegacyFuel_lam894
vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaHeadLegacyFuel_lam894:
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
  shl rax, 1
  sar rax, 1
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
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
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
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-144], 0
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
  .L889:
  test r12, r12
  jg .L890
  .L889x:
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L890:
  mov rdi, [rbp-80]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov qword ptr [rbp-96], 0
  call rt_nat_to_int
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  mov qword ptr [rbp-112], 0
  call rt_nat_to_int
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L892
  mov rdi, [rbp-80]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, rax
  mov qword ptr [rbp-136], 0
  call rt_nat_sub
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  mov qword ptr [rbp-160], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_splitAtVals
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-216], rax
  mov qword ptr [rbp-224], rbx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_applySpine
  mov qword ptr [rbp-240], rax
  sub rsp, 8
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  push rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rcx, [rbp-216]
  mov r8, rbx
  mov r9, [rbp-232]
  mov qword ptr [rbp-232], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  add rsp, 16
  mov qword ptr [rbp-248], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-256], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaHeadLegacyFuel_lam894]
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], 1
  mov rax, r12
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+32], rax
  mov rax, rbx
  mov rdx, [rbp-256]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L892:
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1NoLoc
.globl vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaPattern
vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaPattern:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 432
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov r12, rcx
  mov rbx, r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  .L895:
  mov rax, [rbp-16]
  test rax, rax
  jg .L896
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L896:
  mov rdi, [rbp-56]
  call vuna_Vunac_x46_Core_x46_Conv_x46_patternSpineOf
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L898
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-112], rax
  mov r11, r12
  mov r10, rbx
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp+32], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rcx, r11
  mov r8, r10
  mov r9, [rbp-136]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaHoLegacyFuel
  .L898:
  cmp qword ptr [rbp-88], 1
  jne .L900
  .L898x:
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdi, rbx
  mov rsi, [rbp-32]
  mov rdx, r12
  call vuna_Vunac_x46_Core_x46_Conv_x46_metaCreatedDepth
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 1
  jne .L902
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L903
  .L902:
  cmp qword ptr [rbp-168], 0
  jne .L904
  .L902x:
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_quote]
  mov qword ptr [rbp-208], rax
  mov r11, r12
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-224], rax
  mov rsi, r11
  mov rdx, rax
  mov qword ptr [rbp-224], 0
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-152]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-152]
  call vuna_Vunac_x46_Core_x46_Conv_x46_spineLevels
  mov qword ptr [rbp-248], rax
  mov rdi, rbx
  mov rsi, 0
  mov rdx, [rbp-232]
  call vuna_Vunac_x46_Core_x46_Term_x46_hasMeta
  test rax, rax
  je .L906
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 45
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-272], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1NoLoc
  .L906:
  mov rdi, [rbp-200]
  mov rsi, r12
  mov rdx, 0
  mov rcx, [rbp-152]
  mov r8, [rbp-232]
  call vuna_Vunac_x46_Core_x46_Conv_x46_termScopedTo
  test rax, rax
  je .L908
  mov qword ptr [rbp-288], rbx
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-304], rax
  mov qword ptr [rbp-312], r12
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-328], rax
  mov r11, r12
  mov rax, 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-320]
  mov rsi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, r11
  mov rcx, [rbp-344]
  mov r8, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov r9, rax
  mov qword ptr [rbp-360], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_absPatternBody
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rsi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, r12
  mov rcx, rax
  mov qword ptr [rbp-368], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_patternSolution
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-384], rax
  mov rdi, rbx
  mov rsi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, rax
  mov qword ptr [rbp-384], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_solsCons
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-400], 0
  jmp .L909
  .L908:
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-408], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 43
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-424], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1NoLoc
  .L909:
  .L907:
  jmp .L905
  .L904:
  call rt_trap_impossible
  .L905:
  .L903:
  jmp .L901
  .L900:
  call rt_trap_impossible
  .L901:
  .L899:
  .L897:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel_lam927
vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel_lam927:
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
  shl rax, 1
  sar rax, 1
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
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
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
  sub rsp, 464
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-152], 0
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
  .L910:
  test r13, r13
  jg .L911
  .L910x:
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L911:
  mov rdi, rbx
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Core_x46_Term_x46_solsLookup
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L913
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-120], rax
  mov qword ptr [rbp-128], r12
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_applySpine
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rcx, r12
  mov r8, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convFuel
  .L913:
  cmp qword ptr [rbp-88], 0
  jne .L915
  .L913x:
  mov rdx, [rbp-56]
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 0
  jne .L917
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
  .L917:
  mov rax, [rbp-64]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 4
  jne .L919
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-184]
  cmp rax, rbx
  jne .L921
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-216], rax
  mov qword ptr [rbp-224], r12
  mov rax, [rbp-56]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-240], rax
  mov qword ptr [rbp-248], rbx
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rbx
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp+48], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp+56], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rcx, r12
  mov r8, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov r9, [rbp-240]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_convSpinesFuel
  .L921:
  mov rdi, [rbp-184]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Core_x46_Term_x46_solsLookup
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  cmp qword ptr [rbp-296], 1
  jne .L923
  mov rdx, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  sub r13, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-304]
  mov rsi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_applySpine
  mov qword ptr [rbp-64], rax
  jmp .L910
  .L923:
  cmp qword ptr [rbp-296], 0
  jne .L925
  .L923x:
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-328], rax
  mov qword ptr [rbp-336], r12
  mov qword ptr [rbp-344], rbx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-360], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-360]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-384], rax
  sub rsp, 8
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  push rax
  mov rdi, [rbp-312]
  mov rsi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rcx, r12
  mov r8, rbx
  mov r9, [rbp-352]
  mov qword ptr [rbp-352], 0
  call vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  add rsp, 16
  mov qword ptr [rbp-392], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-400], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel_lam927]
  mov rdx, [rbp-400]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], 1
  mov rax, r13
  mov rdx, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+24], rax
  mov rax, r12
  mov rdx, [rbp-400]
  mov qword ptr [rdx+32], rax
  mov rax, rbx
  mov rdx, [rbp-400]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L925:
  call rt_trap_impossible
  .L926:
  .L924:
  .L922:
  jmp .L920
  .L919:
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-432], rax
  mov r11, r12
  mov r10, rbx
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp+48], rax
  mov rdi, [rbp-416]
  mov rsi, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rcx, r11
  mov r8, r10
  mov r9, [rbp-456]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaPattern
  .L920:
  .L918:
  jmp .L916
  .L915:
  call rt_trap_impossible
  .L916:
  .L914:
  .L912:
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
  .L928:
  mov rax, 3
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-64], rax
  mov rax, 1
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, rax
  call vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCountAt
  mov rax, 3
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_log_on
  test rax, rax
  je .L929
  mov rax, 3
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-120], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_quote]
  mov qword ptr [rbp-128], rax
  mov r11, rbx
  mov rax, [rbp-40]
  mov qword ptr [rbp-144], rax
  mov rsi, r11
  mov rdx, rax
  mov rdi, [rbp-128]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-120]
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_8]
  mov rsi, rax
  mov rdi, [rbp-120]
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_quote]
  mov qword ptr [rbp-160], rax
  mov r11, rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-176], rax
  mov rsi, r11
  mov rdx, rax
  mov rdi, [rbp-160]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-120]
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_12]
  mov rsi, rax
  mov rdi, [rbp-120]
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  mov rdi, rbx
  mov rsi, [rbp-40]
  call vuna_Vunac_x46_Core_x46_Eval_x46_showValueAt
  mov rsi, rax
  mov rdi, [rbp-120]
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_8]
  mov rsi, rax
  mov rdi, [rbp-120]
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  mov rdi, rbx
  mov rsi, [rbp-48]
  call vuna_Vunac_x46_Core_x46_Eval_x46_showValueAt
  mov rsi, rax
  mov rdi, [rbp-120]
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_13]
  mov rsi, rax
  mov rdi, [rbp-120]
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  mov rdi, rbx
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-120]
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov rdx, rax
  call rt_log_emit
  jmp .L930
  .L929:
  mov rax, 0
  .L930:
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
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L931:
  mov rax, 2
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, rax
  call vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCountAt
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Conv_x46_convFuelBase]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-144], rax
  sub rsp, 8
  mov rax, [rbp-144]
  push rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov rdx, [rbp-112]
  mov rcx, [rbp-120]
  mov r8, [rbp-128]
  mov r9, [rbp-136]
  call vuna_Vunac_x46_Core_x46_Conv_x46_solveMetaFuel
  add rsp, 16
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
