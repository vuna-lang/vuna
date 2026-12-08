.intel_syntax noprefix
.section .text
.globl vuna_Vuna_x46_Ir_x46_Alias_x46_irFindDef
vuna_Vuna_x46_Ir_x46_Alias_x46_irFindDef:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L0:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefName
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L3
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L4
  .L3:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L0
  .L4:
  jmp .L2
  .L1:
  cmp qword ptr [rbp-40], 0
  jne .L5
  .L1x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L6
  .L5:
  call rt_trap_impossible
  .L6:
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Alias_x46_irDefAliasStep
vuna_Vuna_x46_Ir_x46_Alias_x46_irDefAliasStep:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 560
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L7:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefArity
  mov qword ptr [rbp-24], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_neq_int
  test rax, rax
  je .L8
  lea rax, [rip + rt_zero_ctor]
  jmp .L9
  .L8:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefBody
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L10
  lea rax, [rip + rt_zero_ctor]
  jmp .L11
  .L10:
  cmp qword ptr [rbp-48], 1
  jne .L12
  .L10x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_stripTail
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 5
  jne .L14
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L15
  .L14:
  cmp rbx, 1
  jne .L16
  .L14x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-144], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L17
  .L16:
  test rbx, rbx
  jne .L18
  .L16x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L19
  .L18:
  cmp rbx, 2
  jne .L20
  .L18x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  lea rax, [rip + rt_zero_ctor]
  jmp .L21
  .L20:
  cmp rbx, 3
  jne .L22
  .L20x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  lea rax, [rip + rt_zero_ctor]
  jmp .L23
  .L22:
  cmp rbx, 4
  jne .L24
  .L22x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  lea rax, [rip + rt_zero_ctor]
  jmp .L25
  .L24:
  cmp rbx, 6
  jne .L26
  .L24x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  lea rax, [rip + rt_zero_ctor]
  jmp .L27
  .L26:
  cmp rbx, 7
  jne .L28
  .L26x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  lea rax, [rip + rt_zero_ctor]
  jmp .L29
  .L28:
  cmp rbx, 8
  jne .L30
  .L28x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L31
  .L30:
  cmp rbx, 9
  jne .L32
  .L30x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L33
  .L32:
  cmp rbx, 10
  jne .L34
  .L32x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L35
  .L34:
  cmp rbx, 11
  jne .L36
  .L34x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L37
  .L36:
  cmp rbx, 12
  jne .L38
  .L36x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  lea rax, [rip + rt_zero_ctor]
  jmp .L39
  .L38:
  cmp rbx, 13
  jne .L40
  .L38x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  lea rax, [rip + rt_zero_ctor]
  jmp .L41
  .L40:
  cmp rbx, 14
  jne .L42
  .L40x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  lea rax, [rip + rt_zero_ctor]
  jmp .L43
  .L42:
  cmp rbx, 15
  jne .L44
  .L42x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L45
  .L44:
  cmp rbx, 16
  jne .L46
  .L44x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  lea rax, [rip + rt_zero_ctor]
  jmp .L47
  .L46:
  cmp rbx, 17
  jne .L48
  .L46x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  lea rax, [rip + rt_zero_ctor]
  jmp .L49
  .L48:
  cmp rbx, 18
  jne .L50
  .L48x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov rdx, [rbp-64]
  mov rax, [rdx+40]
  lea rax, [rip + rt_zero_ctor]
  jmp .L51
  .L50:
  cmp rbx, 19
  jne .L52
  .L50x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L53
  .L52:
  cmp rbx, 20
  jne .L54
  .L52x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov rdx, [rbp-64]
  mov rax, [rdx+40]
  lea rax, [rip + rt_zero_ctor]
  jmp .L55
  .L54:
  call rt_trap_impossible
  .L55:
  .L53:
  .L51:
  .L49:
  .L47:
  .L45:
  .L43:
  .L41:
  .L39:
  .L37:
  .L35:
  .L33:
  .L31:
  .L29:
  .L27:
  .L25:
  .L23:
  .L21:
  .L19:
  .L17:
  .L15:
  jmp .L13
  .L12:
  call rt_trap_impossible
  .L13:
  .L11:
  .L9:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Alias_x46_irAliasGo
vuna_Vuna_x46_Ir_x46_Alias_x46_irAliasGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L56:
  test rbx, rbx
  jg .L57
  .L56x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L58
  .L57:
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Alias_x46_irFindDef
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L59
  lea rax, [rip + rt_zero_ctor]
  jmp .L60
  .L59:
  cmp qword ptr [rbp-56], 1
  jne .L61
  .L59x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Alias_x46_irDefAliasStep
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L63
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L65
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-40]
  call rt_str_eq
  test rax, rax
  je .L67
  lea rax, [rip + rt_zero_ctor]
  jmp .L68
  .L67:
  mov rdi, [rbp-120]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Alias_x46_irFindDef
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L69
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefArity
  mov qword ptr [rbp-152], rax
  mov rax, 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_neq_int
  test rax, rax
  je .L71
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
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
  jmp .L72
  .L71:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L56
  .L72:
  jmp .L70
  .L69:
  cmp qword ptr [rbp-136], 0
  jne .L73
  .L69x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L74
  .L73:
  call rt_trap_impossible
  .L74:
  .L70:
  .L68:
  jmp .L66
  .L65:
  cmp qword ptr [rbp-112], 0
  jne .L75
  .L65x:
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  jmp .L76
  .L75:
  call rt_trap_impossible
  .L76:
  .L66:
  jmp .L64
  .L63:
  cmp qword ptr [rbp-88], 0
  jne .L77
  .L63x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L78
  .L77:
  call rt_trap_impossible
  .L78:
  .L64:
  jmp .L62
  .L61:
  call rt_trap_impossible
  .L62:
  .L60:
  .L58:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Alias_x46_irAliasTargetOf
vuna_Vuna_x46_Ir_x46_Alias_x46_irAliasTargetOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L79:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, rdx
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Alias_x46_irAliasGo
.globl vuna_gv_Vuna_x46_Ir_x46_Alias_x46_irFindDef
vuna_gv_Vuna_x46_Ir_x46_Alias_x46_irFindDef:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Ir_x46_Alias_x46_irFindDef
.section .note.GNU-stack,"",@progbits
