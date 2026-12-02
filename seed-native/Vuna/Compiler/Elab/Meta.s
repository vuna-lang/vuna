.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 0
  .ascii ""
.Llit_1:
  .quad 5
  .ascii "_over"
.Llit_2:
  .quad 2
  .ascii ", "
.Llit_3:
  .quad 22
  .ascii "vuna.counter.meta.zonk"
.Llit_4:
  .quad 4
  .ascii "Type"
.Llit_5:
  .quad 5
  .ascii "Dict_"
.Llit_6:
  .quad 7
  .ascii "MkDict_"
.Llit_7:
  .quad 1
  .ascii "x"
.Llit_8:
  .quad 2
  .ascii "_f"
.Llit_9:
  .quad 9
  .ascii "bi_eq_str"
.Llit_10:
  .quad 9
  .ascii "bi_eq_int"
.Llit_11:
  .quad 2
  .ascii "ty"
.Llit_12:
  .quad 4
  .ascii "kind"
.Llit_13:
  .quad 1
  .ascii "_"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_hasNoExplicitPiFuel
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_hasNoExplicitPiFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L0:
  test rbx, rbx
  jg .L1
  .L0x:
  mov rax, 1
  jmp .L2
  .L1:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L3
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  test rax, rax
  je .L5
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-24], rax
  jmp .L0
  .L5:
  mov rax, 0
  .L6:
  jmp .L4
  .L3:
  mov rax, 1
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_hasNoExplicitPi
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_hasNoExplicitPi:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L7:
  mov rdi, 128
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_hasNoExplicitPiFuel
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_zipTeleRigs
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_zipTeleRigs:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L8:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L9
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L11
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_zipTeleRigs
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  jmp .L12
  .L11:
  cmp qword ptr [rbp-72], 0
  jne .L13
  .L11x:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  jmp .L14
  .L13:
  call rt_trap_impossible
  .L14:
  .L12:
  jmp .L10
  .L9:
  cmp qword ptr [rbp-40], 0
  jne .L15
  .L9x:
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  jmp .L16
  .L15:
  call rt_trap_impossible
  .L16:
  .L10:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_nullaryCtorTerm
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_nullaryCtorTerm:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L17:
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-32]
  call rt_nat_to_int
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorTelescope
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  call rt_nat_to_int
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-64]
  call rt_eq_int
  test rax, rax
  je .L18
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorName
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorTelescope
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_zipTeleRigs
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 7
  mov rax, [rbp-72]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  jmp .L19
  .L18:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorName
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 2
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  .L19:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_boolCtorValue
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_boolCtorValue:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L20:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_boolTrueCtor]
  call rt_str_eq
  test rax, rax
  je .L21
  mov rax, 1
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  jmp .L22
  .L21:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_boolFalseCtor]
  call rt_str_eq
  test rax, rax
  je .L23
  mov rax, 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  jmp .L24
  .L23:
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  .L24:
  .L22:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_boolCtorTerm
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_boolCtorTerm:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L25:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_boolCtorValue
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L26
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 2
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  jmp .L27
  .L26:
  cmp qword ptr [rbp-40], 1
  jne .L28
  .L26x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  test rax, rax
  je .L30
  mov rax, 1
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 14
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  jmp .L31
  .L30:
  mov rax, 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 14
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  .L31:
  jmp .L29
  .L28:
  call rt_trap_impossible
  .L29:
  .L27:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_lookupSpanPair
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_lookupSpanPair:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L32:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L33
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  cmp rax, rbx
  jne .L35
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  jmp .L36
  .L35:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L32
  .L36:
  jmp .L34
  .L33:
  cmp qword ptr [rbp-40], 0
  jne .L37
  .L33x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  jmp .L38
  .L37:
  call rt_trap_impossible
  .L38:
  .L34:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_metaSpanOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_metaSpanOf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L39:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 5
  jne .L40
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-24], rax
  jmp .L39
  .L40:
  cmp qword ptr [rbp-40], 4
  jne .L42
  .L40x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecMetaSpans
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_lookupSpanPair
  .L42:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  .L43:
  .L41:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_convEc
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_convEc:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L44:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDefTbl
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolsP
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, [rbp-72]
  mov r8, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Conv_x46_conv
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L45
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_metaSpanOf
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L47
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_withFallbackSpan
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  jmp .L48
  .L47:
  cmp qword ptr [rbp-120], 0
  jne .L49
  .L47x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_metaSpanOf
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L51
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_withFallbackSpan
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  jmp .L52
  .L51:
  cmp qword ptr [rbp-160], 0
  jne .L53
  .L51x:
  mov rax, [rbp-104]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  jmp .L54
  .L53:
  call rt_trap_impossible
  .L54:
  .L52:
  jmp .L50
  .L49:
  call rt_trap_impossible
  .L50:
  .L48:
  jmp .L46
  .L45:
  cmp qword ptr [rbp-96], 0
  jne .L55
  .L45x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_solsList
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-224]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutSols
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  jmp .L56
  .L55:
  call rt_trap_impossible
  .L56:
  .L46:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_memMetaId
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_memMetaId:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L57:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L58
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  cmp rax, rbx
  jne .L60
  mov rax, 1
  jmp .L61
  .L60:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L57
  .L61:
  jmp .L59
  .L58:
  cmp qword ptr [rbp-40], 0
  jne .L62
  .L58x:
  mov rax, 0
  jmp .L63
  .L62:
  call rt_trap_impossible
  .L63:
  .L59:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll_lam77
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll_lam77:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_caseAltBody
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll_lam84
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll_lam84:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll_lam87
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll_lam87:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll_lam90
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll_lam90:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll:
  push rbp
  mov rbp, rsp
  sub rsp, 768
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  .L64:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 15
  jne .L65
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L65:
  cmp qword ptr [rbp-32], 14
  jne .L67
  .L65x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  jmp .L68
  .L67:
  cmp qword ptr [rbp-32], 16
  jne .L69
  .L67x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  jmp .L70
  .L69:
  cmp qword ptr [rbp-32], 13
  jne .L71
  .L69x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  jmp .L72
  .L71:
  cmp qword ptr [rbp-32], 12
  jne .L73
  .L71x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  jmp .L74
  .L73:
  cmp qword ptr [rbp-32], 9
  jne .L75
  .L73x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll_lam77_1]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-200]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L75:
  cmp qword ptr [rbp-32], 11
  jne .L78
  .L75x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rsi, [rbp-256]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L78:
  cmp qword ptr [rbp-32], 10
  jne .L80
  .L78x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov rax, [rbp-264]
  mov qword ptr [rbp-16], rax
  jmp .L64
  .L80:
  cmp qword ptr [rbp-32], 17
  jne .L82
  .L80x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-312], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll_lam84_1]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-328]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMap
  .L82:
  cmp qword ptr [rbp-32], 8
  jne .L85
  .L82x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-344], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll_lam87_1]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rsi, [rbp-360]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMap
  .L85:
  cmp qword ptr [rbp-32], 7
  jne .L88
  .L85x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll_lam90_1]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rsi, [rbp-392]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMap
  .L88:
  cmp qword ptr [rbp-32], 6
  jne .L91
  .L88x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-408]
  mov qword ptr [rbp-408], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rsi, [rbp-432]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L91:
  cmp qword ptr [rbp-32], 5
  jne .L93
  .L91x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-496], rax
  cmp qword ptr [rbp-496], 1
  jne .L95
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-512], rax
  mov rdx, [rbp-512]
  mov rax, [rdx]
  mov rdx, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-536]
  mov rax, [rdx]
  mov qword ptr [rbp-544], rax
  mov rdx, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-544]
  mov qword ptr [rbp-544], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAllMaybe
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAllMaybe
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rsi, [rbp-568]
  mov qword ptr [rbp-568], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  jmp .L96
  .L95:
  cmp qword ptr [rbp-496], 0
  jne .L97
  .L95x:
  call rt_alloc16
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-576]
  mov qword ptr [rdx], 0
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  jmp .L98
  .L97:
  call rt_trap_impossible
  .L98:
  .L96:
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll
  mov qword ptr [rbp-600], rax
  mov rdi, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rsi, [rbp-600]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L93:
  cmp qword ptr [rbp-32], 4
  jne .L99
  .L93x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-632], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-632]
  mov qword ptr [rbp-632], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll
  mov qword ptr [rbp-648], rax
  mov rdi, [rbp-640]
  mov qword ptr [rbp-640], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll
  mov qword ptr [rbp-656], rax
  mov rdi, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rsi, [rbp-656]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L99:
  cmp qword ptr [rbp-32], 3
  jne .L101
  .L99x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-672], rax
  mov rdx, [rbp-672]
  mov qword ptr [rdx], 0
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  jmp .L102
  .L101:
  cmp qword ptr [rbp-32], 2
  jne .L103
  .L101x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-688], rax
  mov rdx, [rbp-688]
  mov qword ptr [rdx], 0
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  jmp .L104
  .L103:
  cmp qword ptr [rbp-32], 0
  jne .L105
  .L103x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-720], rax
  mov rdx, [rbp-720]
  mov qword ptr [rdx], 0
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  jmp .L106
  .L105:
  cmp qword ptr [rbp-32], 1
  jne .L107
  .L105x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-736], rax
  call rt_alloc16
  mov qword ptr [rbp-744], rax
  mov rdx, [rbp-744]
  mov qword ptr [rdx], 0
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-752], rax
  call rt_alloc32
  mov qword ptr [rbp-760], rax
  mov rdx, [rbp-760]
  mov qword ptr [rdx], 1
  mov rax, [rbp-736]
  mov rdx, [rbp-760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rdx, [rbp-760]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  jmp .L108
  .L107:
  call rt_trap_impossible
  .L108:
  .L106:
  .L104:
  .L102:
  .L100:
  .L94:
  .L92:
  .L89:
  .L86:
  .L83:
  .L81:
  .L79:
  .L76:
  .L74:
  .L72:
  .L70:
  .L68:
  .L66:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAllMaybe
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAllMaybe:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L109:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L110
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll
  .L110:
  cmp qword ptr [rbp-32], 0
  jne .L112
  .L110x:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L113
  .L112:
  call rt_trap_impossible
  .L113:
  .L111:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasRuntime_lam127
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasRuntime_lam127:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_caseAltBody
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasRuntime
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasRuntime_lam134
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasRuntime_lam134:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsErased
  test rax, rax
  je .L135
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L136
  .L135:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasRuntime
  .L136:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasRuntime_lam139
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasRuntime_lam139:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsErased
  test rax, rax
  je .L140
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L141
  .L140:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasRuntime
  .L141:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasRuntime_lam144
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasRuntime_lam144:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsErased
  test rax, rax
  je .L145
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L146
  .L145:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasRuntime
  .L146:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasRuntime
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasRuntime:
  push rbp
  mov rbp, rsp
  sub rsp, 640
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  .L114:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 15
  jne .L115
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasRuntime
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasRuntime
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasRuntime
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L115:
  cmp qword ptr [rbp-32], 14
  jne .L117
  .L115x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  jmp .L118
  .L117:
  cmp qword ptr [rbp-32], 16
  jne .L119
  .L117x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  jmp .L120
  .L119:
  cmp qword ptr [rbp-32], 13
  jne .L121
  .L119x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  jmp .L122
  .L121:
  cmp qword ptr [rbp-32], 12
  jne .L123
  .L121x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  jmp .L124
  .L123:
  cmp qword ptr [rbp-32], 9
  jne .L125
  .L123x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasRuntime
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasRuntime_lam127_1]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-200]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L125:
  cmp qword ptr [rbp-32], 11
  jne .L128
  .L125x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasRuntime
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasRuntime
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rsi, [rbp-256]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L128:
  cmp qword ptr [rbp-32], 10
  jne .L130
  .L128x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov rax, [rbp-264]
  mov qword ptr [rbp-16], rax
  jmp .L114
  .L130:
  cmp qword ptr [rbp-32], 17
  jne .L132
  .L130x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-312], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasRuntime_lam134_1]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-328]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMap
  .L132:
  cmp qword ptr [rbp-32], 8
  jne .L137
  .L132x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-344], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasRuntime_lam139_1]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rsi, [rbp-360]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMap
  .L137:
  cmp qword ptr [rbp-32], 7
  jne .L142
  .L137x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasRuntime_lam144_1]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rsi, [rbp-392]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMap
  .L142:
  cmp qword ptr [rbp-32], 6
  jne .L147
  .L142x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-416]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsErased
  test rax, rax
  je .L149
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-16], rax
  jmp .L114
  .L149:
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasRuntime
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-408]
  mov qword ptr [rbp-408], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasRuntime
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rsi, [rbp-432]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L147:
  cmp qword ptr [rbp-32], 5
  jne .L151
  .L147x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-16], rax
  jmp .L114
  .L151:
  cmp qword ptr [rbp-32], 4
  jne .L153
  .L151x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-504]
  mov qword ptr [rbp-504], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rsi, [rbp-528]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L153:
  cmp qword ptr [rbp-32], 3
  jne .L155
  .L153x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-544], rax
  mov rdx, [rbp-544]
  mov qword ptr [rdx], 0
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  jmp .L156
  .L155:
  cmp qword ptr [rbp-32], 2
  jne .L157
  .L155x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-560]
  mov qword ptr [rdx], 0
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  jmp .L158
  .L157:
  cmp qword ptr [rbp-32], 0
  jne .L159
  .L157x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-592], rax
  mov rdx, [rbp-592]
  mov qword ptr [rdx], 0
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  jmp .L160
  .L159:
  cmp qword ptr [rbp-32], 1
  jne .L161
  .L159x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-608], rax
  call rt_alloc16
  mov qword ptr [rbp-616], rax
  mov rdx, [rbp-616]
  mov qword ptr [rdx], 0
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-624], rax
  call rt_alloc32
  mov qword ptr [rbp-632], rax
  mov rdx, [rbp-632]
  mov qword ptr [rdx], 1
  mov rax, [rbp-608]
  mov rdx, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rdx, [rbp-632]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  jmp .L162
  .L161:
  call rt_trap_impossible
  .L162:
  .L160:
  .L158:
  .L156:
  .L154:
  .L152:
  .L148:
  .L143:
  .L138:
  .L133:
  .L131:
  .L129:
  .L126:
  .L124:
  .L122:
  .L120:
  .L118:
  .L116:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_relevantMetas_lam164
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_relevantMetas_lam164:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasRuntime
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_relevantMetas_lam165
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_relevantMetas_lam165:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termMetasAll_1]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorType_1]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataCtors
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMap
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_relevantMetas
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_relevantMetas:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L163:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_relevantMetas_lam164_1]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDefs
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_relevantMetas_lam165_1]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDatas
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_maxInt
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_maxInt:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L166:
  mov rax, [rbp-16]
  cmp rax, [rbp-24]
  jl .L167
  mov rax, [rbp-16]
  jmp .L168
  .L167:
  mov rax, [rbp-24]
  .L168:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_globalLookup
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_globalLookup:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L169:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L170
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  call rt_str_eq
  test rax, rax
  je .L172
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  jmp .L173
  .L172:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L169
  .L173:
  jmp .L171
  .L170:
  cmp qword ptr [rbp-40], 0
  jne .L174
  .L170x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  jmp .L175
  .L174:
  call rt_trap_impossible
  .L175:
  .L171:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_globalsLookup
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_globalsLookup:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L176:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecGlobalsTbl
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, [rbp-64]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L177
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  jmp .L178
  .L177:
  cmp qword ptr [rbp-80], 0
  jne .L179
  .L177x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+104]
  test rax, rax
  je .L181
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  jmp .L182
  .L181:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_globalLookup
  .L182:
  jmp .L180
  .L179:
  call rt_trap_impossible
  .L180:
  .L178:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_globalsTableOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_globalsTableOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L183:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_insertAll
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_collectSigsInto
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_collectSigsInto:
  push rbp
  mov rbp, rsp
  sub rsp, 752
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-752], 0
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
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L184:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L185
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 3
  jne .L187
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+24]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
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
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  push rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  push rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  push rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  push rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rcx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov r8, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov r9, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_collectSigOne
  add rsp, 32
  jmp .L188
  .L187:
  cmp qword ptr [rbp-104], 1
  jne .L189
  .L187x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-288], rax
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-296]
  mov qword ptr [rdx], 0
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  push rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  push rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  push rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  push rax
  mov rdi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rsi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rcx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov r8, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov r9, [rbp-288]
  mov qword ptr [rbp-288], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_collectSigOne
  add rsp, 32
  jmp .L190
  .L189:
  cmp qword ptr [rbp-104], 2
  jne .L191
  .L189x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rdx, [rbp-96]
  mov rax, [rdx+24]
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-408], rax
  call rt_alloc16
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-416]
  mov qword ptr [rdx], 0
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  push rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  push rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  push rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  push rax
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rsi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rcx, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov r8, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov r9, [rbp-408]
  mov qword ptr [rbp-408], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_collectSigOne
  add rsp, 32
  jmp .L192
  .L191:
  cmp qword ptr [rbp-104], 4
  jne .L193
  .L191x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rdx, [rbp-96]
  mov rax, [rdx+24]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-456]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_redeclareBannedName
  test rax, rax
  je .L195
  mov rdi, [rbp-480]
  mov qword ptr [rbp-480], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-504]
  mov qword ptr [rdx], 42
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rsi, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-520]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr1
  .L195:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-56], rax
  jmp .L184
  .L193:
  cmp qword ptr [rbp-104], 0
  jne .L197
  .L193x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rdx, [rbp-96]
  mov rax, [rdx+24]
  mov rdx, [rbp-96]
  mov rax, [rdx+32]
  mov rdx, [rbp-96]
  mov rax, [rdx+40]
  mov rdx, [rbp-96]
  mov rax, [rdx+48]
  mov rdx, [rbp-96]
  mov rax, [rdx+56]
  mov rdx, [rbp-96]
  mov rax, [rdx+64]
  mov rdx, [rbp-96]
  mov rax, [rdx+72]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+80]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-56], rax
  jmp .L184
  .L197:
  cmp qword ptr [rbp-104], 5
  jne .L199
  .L197x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rdx, [rbp-96]
  mov rax, [rdx+24]
  mov rdx, [rbp-96]
  mov rax, [rdx+32]
  mov rdx, [rbp-96]
  mov rax, [rdx+40]
  mov rdx, [rbp-96]
  mov rax, [rdx+48]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+56]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-56], rax
  jmp .L184
  .L199:
  cmp qword ptr [rbp-104], 6
  jne .L201
  .L199x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rdx, [rbp-96]
  mov rax, [rdx+24]
  mov rdx, [rbp-96]
  mov rax, [rdx+32]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+40]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-56], rax
  jmp .L184
  .L201:
  cmp qword ptr [rbp-104], 7
  jne .L203
  .L201x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rdx, [rbp-96]
  mov rax, [rdx+24]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+32]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-56], rax
  jmp .L184
  .L203:
  call rt_trap_impossible
  .L204:
  .L202:
  .L200:
  .L198:
  .L194:
  .L192:
  .L190:
  .L188:
  jmp .L186
  .L185:
  cmp qword ptr [rbp-72], 0
  jne .L205
  .L185x:
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-736], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-744], rax
  mov rdx, [rbp-744]
  mov qword ptr [rdx], 0
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  jmp .L206
  .L205:
  call rt_trap_impossible
  .L206:
  .L186:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_collectSigOne
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_collectSigOne:
  push rbp
  mov rbp, rsp
  sub rsp, 416
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp+32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp+40]
  mov qword ptr [rbp-88], rax
  .L207:
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_redeclareBannedName
  test rax, rax
  je .L208
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 42
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr1
  .L208:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, [rbp-56]
  mov rcx, [rbp-40]
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L210
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 51
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr1
  .L210:
  mov rax, [rbp-16]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-192], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-200], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-216], rax
  mov rax, 1
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rcx, [rbp-224]
  mov r8, [rbp-232]
  mov qword ptr [rbp-232], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_modulePrefixOf
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-312], rax
  sub rsp, 8
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  push rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rsi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rcx, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov r8, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov r9, [rbp-304]
  mov qword ptr [rbp-304], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_quantifyTopSigCtxCachedKinds
  add rsp, 16
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-392]
  mov qword ptr [rdx], 1
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rcx, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov r8, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov r9, [rbp-408]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_collectSigsInto
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_collectSigs
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_collectSigs:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L212:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_definedNames
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_qualifiedBannedTbl
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_topQuantBanned
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_dataParamKindTbl
  mov qword ptr [rbp-80], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-88], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-96], rax
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-112]
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-120], rax
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, [rbp-120]
  mov r8, [rbp-136]
  mov r9, [rbp-144]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_collectSigsInto
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_collectDataDecls
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_collectDataDecls:
  push rbp
  mov rbp, rsp
  sub rsp, 496
  mov qword ptr [rbp-8], 0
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
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L213:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L214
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
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L216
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
  mov rdx, [rbp-64]
  mov rax, [rdx+48]
  mov rdx, [rbp-64]
  mov rax, [rdx+56]
  mov rdx, [rbp-64]
  mov rax, [rdx+64]
  mov rdx, [rbp-64]
  mov rax, [rdx+72]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+80]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-24], rax
  jmp .L213
  .L216:
  cmp qword ptr [rbp-72], 5
  jne .L218
  .L216x:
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
  mov rdx, [rbp-64]
  mov rax, [rdx+48]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+56]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-280]
  mov qword ptr [rdx], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-304]
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-24], rax
  jmp .L213
  .L218:
  cmp qword ptr [rbp-72], 1
  jne .L220
  .L218x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L213
  .L220:
  cmp qword ptr [rbp-72], 2
  jne .L222
  .L220x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+32]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L213
  .L222:
  cmp qword ptr [rbp-72], 3
  jne .L224
  .L222x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+32]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L213
  .L224:
  cmp qword ptr [rbp-72], 4
  jne .L226
  .L224x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+32]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L213
  .L226:
  cmp qword ptr [rbp-72], 6
  jne .L228
  .L226x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+40]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L213
  .L228:
  cmp qword ptr [rbp-72], 7
  jne .L230
  .L228x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+32]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L213
  .L230:
  call rt_trap_impossible
  .L231:
  .L229:
  .L227:
  .L225:
  .L223:
  .L221:
  .L219:
  .L217:
  jmp .L215
  .L214:
  cmp qword ptr [rbp-40], 0
  jne .L232
  .L214x:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_reverse
  .L232:
  call rt_trap_impossible
  .L233:
  .L215:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_nonEmpty
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_nonEmpty:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L234:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L235
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L236
  .L235:
  cmp qword ptr [rbp-32], 0
  jne .L237
  .L235x:
  mov rax, 0
  jmp .L238
  .L237:
  call rt_trap_impossible
  .L238:
  .L236:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_kindDomainWellFormed
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_kindDomainWellFormed:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L239:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L240
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_kindDomainWellFormed
  test rax, rax
  je .L242
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rax
  jmp .L239
  .L242:
  mov rax, 0
  .L243:
  jmp .L241
  .L240:
  cmp qword ptr [rbp-32], 3
  jne .L244
  .L240x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelToInt
  mov qword ptr [rbp-88], rax
  mov rax, 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp rt_ge_int
  .L244:
  mov rax, 1
  .L245:
  .L241:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_kindWellFormed
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_kindWellFormed:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  .L246:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 3
  jne .L247
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelToInt
  mov qword ptr [rbp-48], rax
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp rt_ge_int
  .L247:
  cmp qword ptr [rbp-32], 4
  jne .L249
  .L247x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_kindDomainWellFormed
  test rax, rax
  je .L251
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rax
  jmp .L246
  .L251:
  mov rax, 0
  .L252:
  jmp .L250
  .L249:
  mov rax, 0
  .L250:
  .L248:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_splitKind
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_splitKind:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  .L253:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L254
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_splitKind
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  jmp .L255
  .L254:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  .L255:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dtDataLookup
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dtDataLookup:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L256:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L257
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataName
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  call rt_str_eq
  test rax, rax
  je .L259
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  jmp .L260
  .L259:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L256
  .L260:
  jmp .L258
  .L257:
  cmp qword ptr [rbp-40], 0
  jne .L261
  .L257x:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  jmp .L262
  .L261:
  call rt_trap_impossible
  .L262:
  .L258:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_findCtorIn
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_findCtorIn:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L263:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L264
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorName
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  call rt_str_eq
  test rax, rax
  je .L266
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  jmp .L267
  .L266:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L263
  .L267:
  jmp .L265
  .L264:
  cmp qword ptr [rbp-40], 0
  jne .L268
  .L264x:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  jmp .L269
  .L268:
  call rt_trap_impossible
  .L269:
  .L265:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dtCtorLookup
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dtCtorLookup:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L270:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L271
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataCtors
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_findCtorIn
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L273
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  jmp .L274
  .L273:
  cmp qword ptr [rbp-88], 0
  jne .L275
  .L273x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L270
  .L275:
  call rt_trap_impossible
  .L276:
  .L274:
  jmp .L272
  .L271:
  cmp qword ptr [rbp-40], 0
  jne .L277
  .L271x:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  jmp .L278
  .L277:
  call rt_trap_impossible
  .L278:
  .L272:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dtCtorLookupEc
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dtCtorLookupEc:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L279:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+120]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, [rbp-64]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L280
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  jmp .L281
  .L280:
  cmp qword ptr [rbp-80], 0
  jne .L282
  .L280x:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecCtorIndexComplete
  test rax, rax
  je .L284
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  jmp .L285
  .L284:
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDatas
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dtCtorLookup
  .L285:
  jmp .L283
  .L282:
  call rt_trap_impossible
  .L283:
  .L281:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isDataFamilyName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isDataFamilyName:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L286:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDatas
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dtDataLookup
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L287
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L288
  .L287:
  cmp qword ptr [rbp-56], 0
  jne .L289
  .L287x:
  mov rax, 0
  jmp .L290
  .L289:
  call rt_trap_impossible
  .L290:
  .L288:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeLevelGlobal
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeLevelGlobal:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L291:
  mov rdi, [rbp-32]
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_globalsLookup
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L292
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_kindWellFormed
  .L292:
  cmp qword ptr [rbp-48], 0
  jne .L294
  .L292x:
  mov rax, 0
  jmp .L295
  .L294:
  call rt_trap_impossible
  .L295:
  .L293:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L296:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeLevelGlobal
  test rax, rax
  je .L297
  mov rax, 1
  jmp .L298
  .L297:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isDataFamilyName
  .L298:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dataShortNameOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dataShortNameOf:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L299:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_lastSeg
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_typeNameOfDualCtor
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_typeNameOfDualCtor:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L300:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_prefixOfName
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call rt_str_eq
  test rax, rax
  je .L301
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  jmp .L302
  .L301:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_prefixOfName
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dataShortNameOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_lastSeg
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  call rt_str_eq
  test rax, rax
  je .L303
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDatas
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dtDataLookup
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L305
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rax, [rbp-56]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  jmp .L306
  .L305:
  cmp qword ptr [rbp-104], 0
  jne .L307
  .L305x:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  jmp .L308
  .L307:
  call rt_trap_impossible
  .L308:
  .L306:
  jmp .L304
  .L303:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  .L304:
  .L302:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorFamilyNameOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorFamilyNameOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L309:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dtCtorLookupEc
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L310
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorFamily
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  jmp .L311
  .L310:
  cmp qword ptr [rbp-40], 0
  jne .L312
  .L310x:
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  jmp .L313
  .L312:
  call rt_trap_impossible
  .L313:
  .L311:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_expectedFamilyOfFuel
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_expectedFamilyOfFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 528
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L314:
  test rbx, rbx
  jg .L315
  .L314x:
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L316
  .L315:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 13
  jne .L317
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L318
  .L317:
  cmp qword ptr [rbp-64], 12
  jne .L319
  .L317x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  jmp .L320
  .L319:
  cmp qword ptr [rbp-64], 11
  jne .L321
  .L319x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  jmp .L322
  .L321:
  cmp qword ptr [rbp-64], 10
  jne .L323
  .L321x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  jmp .L324
  .L323:
  cmp qword ptr [rbp-64], 9
  jne .L325
  .L323x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  jmp .L326
  .L325:
  cmp qword ptr [rbp-64], 8
  jne .L327
  .L325x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  jmp .L328
  .L327:
  cmp qword ptr [rbp-64], 7
  jne .L329
  .L327x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  jmp .L330
  .L329:
  cmp qword ptr [rbp-64], 6
  jne .L331
  .L329x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx], 0
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  jmp .L332
  .L331:
  cmp qword ptr [rbp-64], 5
  jne .L333
  .L331x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-280]
  mov qword ptr [rdx], 0
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  jmp .L334
  .L333:
  cmp qword ptr [rbp-64], 4
  jne .L335
  .L333x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-304]
  mov qword ptr [rdx], 0
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  jmp .L336
  .L335:
  cmp qword ptr [rbp-64], 3
  jne .L337
  .L335x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-328], rax
  cmp qword ptr [rbp-328], 1
  jne .L339
  mov rdx, [rbp-320]
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rax, [rdx+16]
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-360]
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  jmp .L340
  .L339:
  call rt_alloc16
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-368]
  mov qword ptr [rdx], 0
  mov rax, [rbp-368]
  .L340:
  jmp .L338
  .L337:
  cmp qword ptr [rbp-64], 2
  jne .L341
  .L337x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-400]
  mov qword ptr [rdx], 0
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  jmp .L342
  .L341:
  cmp qword ptr [rbp-64], 0
  jne .L343
  .L341x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-416]
  mov qword ptr [rdx], 0
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  jmp .L344
  .L343:
  cmp qword ptr [rbp-64], 1
  jne .L345
  .L343x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-456], rax
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-464], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-472], rax
  mov rax, 0
  mov qword ptr [rbp-480], rax
  call rt_alloc16
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-488]
  mov qword ptr [rdx], 0
  mov rax, [rbp-488]
  mov qword ptr [rbp-496], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-504]
  mov qword ptr [rdx], 0
  mov rax, [rbp-472]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-520]
  mov qword ptr [rdx], 3
  mov rax, [rbp-512]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-464]
  mov rsi, [rbp-528]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-32], rax
  jmp .L314
  .L345:
  call rt_trap_impossible
  .L346:
  .L344:
  .L342:
  .L338:
  .L336:
  .L334:
  .L332:
  .L330:
  .L328:
  .L326:
  .L324:
  .L322:
  .L320:
  .L318:
  .L316:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_expectedFamilyOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_expectedFamilyOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L347:
  mov rdi, 64
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_expectedFamilyOfFuel
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_overCandidatesText
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_overCandidatesText:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L348:
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_ctorDisplayName_1]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_join
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dualFamilyOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dualFamilyOf:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L349:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L350
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dtCtorLookupEc
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L352
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorFamily
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dataShortNameOf
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  call rt_str_eq
  test rax, rax
  je .L354
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorFamily
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  jmp .L355
  .L354:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L349
  .L355:
  jmp .L353
  .L352:
  cmp qword ptr [rbp-80], 0
  jne .L356
  .L352x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L349
  .L356:
  call rt_trap_impossible
  .L357:
  .L353:
  jmp .L351
  .L350:
  cmp qword ptr [rbp-48], 0
  jne .L358
  .L350x:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  jmp .L359
  .L358:
  call rt_trap_impossible
  .L359:
  .L351:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorFamilyIs
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorFamilyIs:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L360:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorFamilyNameOf
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L361
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L361:
  cmp qword ptr [rbp-48], 0
  jne .L363
  .L361x:
  mov rax, 0
  jmp .L364
  .L363:
  call rt_trap_impossible
  .L364:
  .L362:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_candidatesInFamily_lam368
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_candidatesInFamily_lam368:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorFamilyIs
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_candidatesInFamily
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_candidatesInFamily:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L365:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L366
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_candidatesInFamily_lam368]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_filter
  .L366:
  cmp qword ptr [rbp-48], 0
  jne .L369
  .L366x:
  mov rax, [rbp-32]
  jmp .L370
  .L369:
  call rt_trap_impossible
  .L370:
  .L367:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_defaultOrOver
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_defaultOrOver:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L371:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L372
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L374
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  jmp .L375
  .L374:
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_overCandidatesText
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 82
  mov rax, [rbp-120]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_overCandidatesText
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-144]
  mov rdx, [rbp-152]
  mov rcx, [rbp-160]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr2
  .L375:
  jmp .L373
  .L372:
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_overCandidatesText
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 82
  mov rax, [rbp-176]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_overCandidatesText
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-200]
  mov rdx, [rbp-208]
  mov rcx, [rbp-216]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr2
  .L373:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_resolveOverCtorGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_resolveOverCtorGo:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L376:
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L377
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-104]
  mov rdx, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_candidatesInFamily
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L379
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-128]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 0
  jne .L381
  mov rax, [rbp-144]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 0
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  jmp .L382
  .L381:
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_overCandidatesText
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 82
  mov rax, [rbp-200]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_overCandidatesText
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-224]
  mov rdx, [rbp-232]
  mov rcx, [rbp-240]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr2
  .L382:
  jmp .L380
  .L379:
  mov rax, [rbp-24]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_overCandidatesText
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-272]
  mov qword ptr [rdx], 82
  mov rax, [rbp-256]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_overCandidatesText
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-248]
  mov rsi, [rbp-280]
  mov rdx, [rbp-288]
  mov rcx, [rbp-296]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr2
  .L380:
  jmp .L378
  .L377:
  cmp qword ptr [rbp-64], 0
  jne .L383
  .L377x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_defaultOrOver
  .L383:
  call rt_trap_impossible
  .L384:
  .L378:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_typeHeadLookup
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_typeHeadLookup:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L385:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDatas
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dtDataLookup
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L386
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataKind
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  jmp .L387
  .L386:
  cmp qword ptr [rbp-64], 0
  jne .L388
  .L386x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeLevelGlobal
  test rax, rax
  je .L390
  mov rdi, [rbp-32]
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_globalsLookup
  .L390:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  .L391:
  jmp .L389
  .L388:
  call rt_trap_impossible
  .L389:
  .L387:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_typeLookup
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_typeLookup:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L392:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_typeHeadLookup
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_valueLookup
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_valueLookup:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L393:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dtCtorLookupEc
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L394
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  jmp .L395
  .L394:
  cmp qword ptr [rbp-48], 0
  jne .L396
  .L394x:
  mov rdi, [rbp-32]
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_globalsLookup
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L398
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  jmp .L399
  .L398:
  cmp qword ptr [rbp-104], 0
  jne .L400
  .L398x:
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  jmp .L401
  .L400:
  call rt_trap_impossible
  .L401:
  .L399:
  jmp .L397
  .L396:
  call rt_trap_impossible
  .L397:
  .L395:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_teleOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_teleOf:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L402:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 4
  jne .L403
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_nat_to_int
  mov qword ptr [rbp-104], rax
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 3
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rsi, [rbp-224]
  mov qword ptr [rbp-224], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_teleOf
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  jmp .L404
  .L403:
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
  mov qword ptr [rdx], 0
  mov rax, [rbp-248]
  .L404:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_teleOfType
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_teleOfType:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L405:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_teleOf
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_spineOfType
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_spineOfType:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L406:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 2
  jne .L407
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  jmp .L408
  .L407:
  cmp qword ptr [rbp-32], 17
  jne .L409
  .L407x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Pair_x46_firstOf_1]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  jmp .L410
  .L409:
  cmp qword ptr [rbp-32], 6
  jne .L411
  .L409x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_spineOfType
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-200], rax
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rsi, [rbp-232]
  mov qword ptr [rbp-232], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  jmp .L412
  .L411:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-256], rax
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-264]
  mov qword ptr [rdx], 0
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  .L412:
  .L410:
  .L408:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_resultSpine
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_resultSpine:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L413:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L414
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-16], rax
  jmp .L413
  .L414:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_spineOfType
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_zonkFuelMax
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_zonkFuelMax:
  mov rax, 1000000
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_zonkTerm
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_zonkTerm:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L416:
  mov rax, 2
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-48], rax
  mov rax, 1
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Obs_x46_obsCountAt
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_zonkFuelMax]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolTbl
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_substSolvedMetasAtTblFuel
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_prependFamParams
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_prependFamParams:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L417:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 4
  jne .L418
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 3
  jne .L420
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-120], rax
  mov rax, 1
  mov qword ptr [rbp-128], rax
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_prependFamParams
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-192], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 5
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  jmp .L421
  .L420:
  mov rax, [rbp-24]
  .L421:
  jmp .L419
  .L418:
  mov rax, [rbp-24]
  .L419:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dropParams
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dropParams:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L422:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L423
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-16], rax
  jmp .L422
  .L423:
  mov rax, [rbp-16]
  .L424:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorGlobals
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorGlobals:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  .L425:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L426
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorName
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorType
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorGlobals
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  jmp .L427
  .L426:
  cmp qword ptr [rbp-32], 0
  jne .L428
  .L426x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  jmp .L429
  .L428:
  call rt_trap_impossible
  .L429:
  .L427:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_lookupDataHead
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_lookupDataHead:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L430:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L431
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  call rt_str_eq
  test rax, rax
  je .L433
  mov rax, [rbp-48]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  jmp .L434
  .L433:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L430
  .L434:
  jmp .L432
  .L431:
  cmp qword ptr [rbp-40], 0
  jne .L435
  .L431x:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  jmp .L436
  .L435:
  call rt_trap_impossible
  .L436:
  .L432:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dictTypeName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dictTypeName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L437:
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dictCtorName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dictCtorName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L438:
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_collectClassDecls
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_collectClassDecls:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L439:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L440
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
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 6
  jne .L442
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-24], rax
  jmp .L439
  .L442:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L439
  .L440:
  cmp qword ptr [rbp-40], 0
  jne .L444
  .L440x:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_reverse
  .L444:
  call rt_trap_impossible
  .L445:
  .L441:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_collectInstDecls
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_collectInstDecls:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L446:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L447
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
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 7
  jne .L449
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-24], rax
  jmp .L446
  .L449:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L446
  .L447:
  cmp qword ptr [rbp-40], 0
  jne .L451
  .L447x:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_reverse
  .L451:
  call rt_trap_impossible
  .L452:
  .L448:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_methodArgTermsGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_methodArgTermsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L453:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L454
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-88]
  call rt_str_from_int
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov r11, [rbp-40]
  sub r11, 1
  mov r10, [rbp-32]
  sub r11, r10
  add rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov qword ptr [rbp-128], rax
  mov rax, 0
  mov qword ptr [rbp-136], rax
  mov rax, 0
  mov qword ptr [rbp-144], rax
  mov rax, 0
  mov qword ptr [rbp-152], rax
  mov rax, 0
  mov qword ptr [rbp-160], rax
  mov rax, 0
  mov qword ptr [rbp-168], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-32]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rsi, [rbp-240]
  mov rdx, [rbp-248]
  mov rcx, [rbp-256]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_methodArgTermsGo
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-272]
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  jmp .L455
  .L454:
  cmp qword ptr [rbp-56], 0
  jne .L456
  .L454x:
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-280]
  mov qword ptr [rdx], 0
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  jmp .L457
  .L456:
  call rt_trap_impossible
  .L457:
  .L455:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_methodArgTerms
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_methodArgTerms:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L458:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  call rt_nat_to_int
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_methodArgTermsGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_methodArgLams
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_methodArgLams:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L459:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L460
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-80]
  call rt_str_from_int
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Source_x46_spanEmpty]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_methodArgLams
  mov qword ptr [rbp-160], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 5
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  jmp .L461
  .L460:
  cmp qword ptr [rbp-48], 0
  jne .L462
  .L460x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L463
  .L462:
  call rt_trap_impossible
  .L463:
  .L461:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_fieldVarName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_fieldVarName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L464:
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_fieldBinderGoGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_fieldBinderGoGo:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov r12, rsi
  mov qword ptr [rbp-32], rdx
  .L465:
  jmp .L467
  .L466:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], r12
  mov rax, r12
  sub rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_fieldVarName
  mov qword ptr [rbp-64], rax
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 2
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-32], rax
  mov rbx, [rbp-40]
  mov rax, [rbp-48]
  mov r12, rax
  .L467:
  test rbx, rbx
  jg .L466
  .L467x:
  mov rdi, [rbp-32]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_reverse
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_fieldBinderGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_fieldBinderGo:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L468:
  mov rax, [rbp-16]
  mov r11, [rbp-24]
  sub rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_fieldBinderGoGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_fieldBinderNames
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_fieldBinderNames:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L469:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_fieldBinderGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_findClassByMethod
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_findClassByMethod:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L470:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L471
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Pair_x46_firstOf_1]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-88]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-96]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L473
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  jmp .L474
  .L473:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L470
  .L474:
  jmp .L472
  .L471:
  cmp qword ptr [rbp-40], 0
  jne .L475
  .L471x:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  jmp .L476
  .L475:
  call rt_trap_impossible
  .L476:
  .L472:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_allTeleArgs
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_allTeleArgs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L477:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L478
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L480
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov rax, [rbp-88]
  test rax, rax
  jl .L482
  xor rax, rax
  mov r11, [rbp-88]
  cmp r11, rbx
  setl al
  jmp .L483
  .L482:
  mov rax, 0
  .L483:
  test rax, rax
  je .L484
  .L483x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L477
  .L484:
  mov rax, 0
  .L485:
  jmp .L481
  .L480:
  mov rax, 0
  .L481:
  jmp .L479
  .L478:
  cmp qword ptr [rbp-40], 0
  jne .L486
  .L478x:
  mov rax, 1
  jmp .L487
  .L486:
  call rt_trap_impossible
  .L487:
  .L479:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isBlanketInstHead
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isBlanketInstHead:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L488:
  mov rax, [rbp-16]
  test rax, rax
  jg .L489
  mov rax, 0
  jmp .L490
  .L489:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_flattenTaggedApp
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L491
  mov rax, 0
  jmp .L492
  .L491:
  cmp qword ptr [rbp-48], 1
  jne .L493
  .L491x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_nonEmpty
  test rax, rax
  je .L495
  mov rdi, [rbp-16]
  mov rsi, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_allTeleArgs
  .L495:
  mov rax, 0
  .L496:
  jmp .L494
  .L493:
  call rt_trap_impossible
  .L494:
  .L492:
  .L490:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isBlanketInst
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isBlanketInst:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L497:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-88]
  call rt_nat_to_int
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isBlanketInstHead
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_litEqName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_litEqName:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L498:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_strTypeName]
  call rt_str_eq
  test rax, rax
  je .L499
  lea rax, [rip + .Llit_9]
  jmp .L500
  .L499:
  lea rax, [rip + .Llit_10]
  .L500:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isStringImplicitDomain
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isStringImplicitDomain:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L501:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 3
  jne .L502
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L504
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L506
  mov rdi, [rbp-80]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_strTypeName]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L506:
  mov rax, 0
  .L507:
  jmp .L505
  .L504:
  mov rax, 0
  .L505:
  jmp .L503
  .L502:
  mov rax, 0
  .L503:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_implicitBinderRig
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_implicitBinderRig:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L508:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isStringImplicitDomain
  test rax, rax
  je .L509
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 2
  mov rax, [rbp-32]
  jmp .L510
  .L509:
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  .L510:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctxItemAt
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctxItemAt:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L511:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L512
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test rbx, rbx
  jg .L514
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  jmp .L515
  .L514:
  sub rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L511
  .L515:
  jmp .L513
  .L512:
  cmp qword ptr [rbp-40], 0
  jne .L516
  .L512x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L517
  .L516:
  call rt_trap_impossible
  .L517:
  .L513:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_neutralBinderType
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_neutralBinderType:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  .L518:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxDepth
  mov r11, [rbp-32]
  sub rax, r11
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  test rax, rax
  jge .L519
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  jmp .L520
  .L519:
  mov rax, [rbp-48]
  test rax, rax
  jge .L521
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  jmp .L522
  .L521:
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctxItemAt
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L523
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  jmp .L524
  .L523:
  cmp qword ptr [rbp-104], 1
  jne .L525
  .L523x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rdx, [rbp-144]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_varTypeValue
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  jmp .L526
  .L525:
  call rt_trap_impossible
  .L526:
  .L524:
  .L522:
  .L520:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_rigOfQty
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_rigOfQty:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L527:
  mov rax, [rbp-16]
  test rax, rax
  je .L528
  mov rax, 1
  jmp .L529x
  .L528:
  mov rax, [rbp-24]
  .L529:
  test rax, rax
  je .L530
  .L529x:
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  jmp .L531
  .L530:
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L532
  mov rdx, [rbp-56]
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L534
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  jmp .L535
  .L534:
  cmp qword ptr [rbp-88], 0
  jne .L536
  .L534x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  jmp .L537
  .L536:
  call rt_trap_impossible
  .L537:
  .L535:
  jmp .L533
  .L532:
  cmp qword ptr [rbp-64], 0
  jne .L538
  .L532x:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 2
  mov rax, [rbp-112]
  jmp .L539
  .L538:
  call rt_trap_impossible
  .L539:
  .L533:
  .L531:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeHeadOpaqueEc
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeHeadOpaqueEc:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L540:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isDataFamilyName
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_Bool_x46_not
  test rax, rax
  je .L541
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_isTypeConstructorName
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Bool_x46_not
  .L541:
  mov rax, 0
  .L542:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isUniverseValue
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isUniverseValue:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L543:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L544
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L545
  .L544:
  mov rax, 0
  .L545:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isFamilyKindFuel
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isFamilyKindFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L546:
  test rbx, rbx
  jg .L547
  .L546x:
  mov rax, 0
  jmp .L548
  .L547:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L549
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isUniverseValue
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-88]
  call vuna_Base_x46_Data_x46_Bool_x46_not
  test rax, rax
  je .L551
  mov rax, 1
  jmp .L552
  .L551:
  sub rbx, 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  mov rax, 0
  mov qword ptr [rbp-112], rax
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-128], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 3
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-160]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-24], rax
  jmp .L546
  .L552:
  jmp .L550
  .L549:
  mov rax, 0
  .L550:
  .L548:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isFamilyKindValue
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isFamilyKindValue:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L553:
  mov rdi, 64
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isFamilyKindFuel
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_valueHasImplicitPiFuel
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_valueHasImplicitPiFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L554:
  test rbx, rbx
  jg .L555
  .L554x:
  mov rax, 0
  jmp .L556
  .L555:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L557
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  test rax, rax
  je .L559
  mov rax, 1
  jmp .L560
  .L559:
  sub rbx, 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rax, 0
  mov qword ptr [rbp-104], rax
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov qword ptr [rbp-120], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 3
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-152]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-24], rax
  jmp .L554
  .L560:
  jmp .L558
  .L557:
  mov rax, 0
  .L558:
  .L556:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_valueHasImplicitPi
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_valueHasImplicitPi:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L561:
  mov rdi, 64
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_valueHasImplicitPiFuel
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeishValue
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeishValue:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L562:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L563
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L564
  .L563:
  cmp qword ptr [rbp-32], 3
  jne .L565
  .L563x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L566
  .L565:
  cmp qword ptr [rbp-32], 1
  jne .L567
  .L565x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rax, 1
  jmp .L568
  .L567:
  cmp qword ptr [rbp-32], 0
  jne .L569
  .L567x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L570
  .L569:
  mov rax, 0
  .L570:
  .L568:
  .L566:
  .L564:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_memLevel
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_memLevel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L571:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L572
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  cmp rax, rbx
  jne .L574
  mov rax, 1
  jmp .L575
  .L574:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L571
  .L575:
  jmp .L573
  .L572:
  cmp qword ptr [rbp-40], 0
  jne .L576
  .L572x:
  mov rax, 0
  jmp .L577
  .L576:
  call rt_trap_impossible
  .L577:
  .L573:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_valueOpaqueGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_valueOpaqueGo:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 704
  mov qword ptr [rbp-8], 0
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
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov qword ptr [rbp-24], rsi
  mov r12, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov rbx, r9
  mov rax, [rbp+48]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+56]
  mov qword ptr [rbp-72], rax
  .L578:
  test r13, r13
  jg .L579
  .L578x:
  mov rax, 1
  jmp .L580
  .L579:
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L581
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdi, [rbp-80]
  mov r11, [rdi]
  call r11
  jmp .L582
  .L581:
  sub rsp, 8
  mov rax, [rbp-88]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-80]
  call rt_apply
  add rsp, 16
  .L582:
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L583
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L584
  .L583:
  cmp qword ptr [rbp-104], 4
  jne .L585
  .L583x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov rax, r12
  jmp .L586
  .L585:
  cmp qword ptr [rbp-104], 3
  jne .L587
  .L585x:
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 0
  jne .L589
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov rdx, [rbp-144]
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+24]
  mov rax, [rbp-168]
  cmp rax, rbx
  jge .L591
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-184]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L593
  mov rsi, [rbp-192]
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp r11
  .L593:
  sub rsp, 8
  mov rax, [rbp-192]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-184]
  call rt_apply
  add rsp, 16
  .L594:
  jmp .L592
  .L591:
  mov rdi, [rbp-168]
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_memLevel
  .L592:
  jmp .L590
  .L589:
  cmp qword ptr [rbp-152], 1
  jne .L595
  .L589x:
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-216]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L597
  mov rsi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov r11, [rdi]
  call r11
  jmp .L598
  .L597:
  sub rsp, 8
  mov rax, [rbp-224]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-216]
  call rt_apply
  add rsp, 16
  .L598:
  test rax, rax
  je .L599
  .L598x:
  mov rax, 1
  jmp .L600
  .L599:
  mov r11, r13
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-240], rax
  mov r10, r12
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-264], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp+48], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp+56], rax
  mov rdi, r11
  mov rsi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, r10
  mov rcx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov r8, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov r9, [rbp-272]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_valueOpaqueTypeSpine
  .L600:
  jmp .L596
  .L595:
  call rt_trap_impossible
  .L596:
  .L590:
  jmp .L588
  .L587:
  cmp qword ptr [rbp-104], 1
  jne .L601
  .L587x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rdx, [rbp-96]
  mov rax, [rdx+24]
  mov rdx, [rbp-96]
  mov rax, [rdx+32]
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-336]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L603
  mov rsi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdi, [rbp-336]
  mov r11, [rdi]
  call r11
  jmp .L604
  .L603:
  sub rsp, 8
  mov rax, [rbp-344]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-336]
  call rt_apply
  add rsp, 16
  .L604:
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-352]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isFamilyKindValue
  test rax, rax
  je .L605
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-376]
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-376]
  jmp .L606
  .L605:
  mov rax, [rbp-64]
  .L606:
  mov qword ptr [rbp-384], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-400], rax
  mov r11, r12
  mov rax, [rbp-40]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-424], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-320]
  push rax
  mov rax, [rbp-440]
  push rax
  mov rdi, [rbp-392]
  mov rsi, [rbp-400]
  mov rdx, r11
  mov rcx, [rbp-416]
  mov r8, [rbp-424]
  mov r9, [rbp-432]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_valueOpaqueGo
  add rsp, 16
  test rax, rax
  je .L607
  mov rax, 1
  jmp .L608
  .L607:
  sub r13, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, rbx
  add rax, 1
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-472], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-480], rax
  call rt_alloc16
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-488]
  mov qword ptr [rdx], 0
  mov rax, [rbp-488]
  mov qword ptr [rbp-496], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-504]
  mov qword ptr [rdx], 0
  mov rax, [rbp-472]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-520]
  mov qword ptr [rdx], 3
  mov rax, [rbp-512]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-464]
  mov rsi, [rbp-528]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-456]
  mov rbx, rax
  jmp .L578
  .L608:
  jmp .L602
  .L601:
  cmp qword ptr [rbp-104], 2
  jne .L609
  .L601x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+24]
  mov rax, 1
  jmp .L610
  .L609:
  cmp qword ptr [rbp-104], 5
  jne .L611
  .L609x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L612
  .L611:
  cmp qword ptr [rbp-104], 6
  jne .L613
  .L611x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L614
  .L613:
  cmp qword ptr [rbp-104], 7
  jne .L615
  .L613x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L616
  .L615:
  cmp qword ptr [rbp-104], 8
  jne .L617
  .L615x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rdx, [rbp-96]
  mov rax, [rdx+24]
  mov rdx, [rbp-96]
  mov rax, [rdx+32]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+40]
  mov rax, 1
  jmp .L618
  .L617:
  cmp qword ptr [rbp-104], 9
  jne .L619
  .L617x:
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L620
  .L619:
  cmp qword ptr [rbp-104], 10
  jne .L621
  .L619x:
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L622
  .L621:
  cmp qword ptr [rbp-104], 11
  jne .L623
  .L621x:
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L624
  .L623:
  cmp qword ptr [rbp-104], 12
  jne .L625
  .L623x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+24]
  mov rax, 1
  jmp .L626
  .L625:
  cmp qword ptr [rbp-104], 13
  jne .L627
  .L625x:
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L628
  .L627:
  call rt_trap_impossible
  .L628:
  .L626:
  .L624:
  .L622:
  .L620:
  .L618:
  .L616:
  .L614:
  .L612:
  .L610:
  .L602:
  .L588:
  .L586:
  .L584:
  .L580:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_valueOpaqueTypeSpine
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_valueOpaqueTypeSpine:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov r13, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov r12, r9
  mov rax, [rbp+48]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp+56]
  mov qword ptr [rbp-72], rax
  .L629:
  test rbx, rbx
  jg .L630
  .L629x:
  mov rax, 1
  jmp .L631
  .L630:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L632
  mov rax, 0
  jmp .L633
  .L632:
  cmp qword ptr [rbp-88], 1
  jne .L634
  .L632x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeishValue
  test rax, rax
  je .L636
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov r11, r13
  mov rax, [rbp-40]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-144], rax
  mov r10, r12
  mov rax, [rbp-64]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-96]
  push rax
  mov rax, [rbp-160]
  push rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, r11
  mov rcx, [rbp-136]
  mov r8, [rbp-144]
  mov r9, r10
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_valueOpaqueGo
  add rsp, 16
  jmp .L637
  .L636:
  mov rax, 0
  .L637:
  test rax, rax
  je .L638
  .L637x:
  mov rax, 1
  jmp .L639
  .L638:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-72], rax
  jmp .L629
  .L639:
  jmp .L635
  .L634:
  call rt_trap_impossible
  .L635:
  .L633:
  .L631:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_valueOpaqueScoped
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_valueOpaqueScoped:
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
  .L640:
  mov rax, 128
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp+16], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp+24], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, [rbp-96]
  mov r8, [rbp-104]
  mov r9, [rbp-112]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_valueOpaqueGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_nvarOpaqueCtx
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_nvarOpaqueCtx:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L641:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxDepth
  mov qword ptr [rbp-32], rax
  mov rax, 1
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call rt_sub
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  call rt_sub
  mov qword ptr [rbp-64], rax
  test rax, rax
  jge .L642
  mov rax, 0
  jmp .L643
  .L642:
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctxItemAt
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L644
  mov rax, 0
  jmp .L645
  .L644:
  cmp qword ptr [rbp-112], 1
  jne .L646
  .L644x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov rax, [rdx]
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-64]
  mov rdx, [rbp-144]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_varTypeValue
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-152]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isFamilyKindValue
  .L646:
  call rt_trap_impossible
  .L647:
  .L645:
  .L643:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_zonkValueOnly
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_zonkValueOnly:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L648:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-56]
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolsP
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_defaultFuel]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_force
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_zonkValueOnly
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_zonkValueOnly:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_zonkValueOnly
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isOpaqueRuntimeTyIn
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isOpaqueRuntimeTyIn:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L649:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_zonkValueOnly_2]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L650
  mov rsi, [rbp-48]
  mov rdi, [rbp-40]
  mov r11, [rdi]
  call r11
  jmp .L651
  .L650:
  sub rsp, 8
  mov rax, [rbp-48]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L651:
  mov qword ptr [rbp-56], rax
  mov rax, 1
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_nvarOpaqueCtx_2]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L652
  mov rsi, [rbp-80]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L653
  .L652:
  sub rsp, 8
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L653:
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeHeadOpaqueEc_2]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L654
  mov rsi, [rbp-104]
  mov rdi, [rbp-96]
  mov r11, [rdi]
  call r11
  jmp .L655
  .L654:
  sub rsp, 8
  mov rax, [rbp-104]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-96]
  call rt_apply
  add rsp, 16
  .L655:
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxDepth
  mov qword ptr [rbp-120], rax
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-144], rax
  sub rsp, 8
  mov rax, [rbp-144]
  push rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-88]
  mov rcx, [rbp-112]
  mov r8, [rbp-120]
  mov r9, [rbp-136]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_valueOpaqueScoped
  add rsp, 16
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isOpaqueRuntimeTyDecl_lam657
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isOpaqueRuntimeTyDecl_lam657:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_nvarOpaqueCtx
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_nvarOpaqueCtx:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_nvarOpaqueCtx
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeHeadOpaqueEc
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeHeadOpaqueEc:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeHeadOpaqueEc
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isOpaqueRuntimeTyDecl
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isOpaqueRuntimeTyDecl:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L656:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isOpaqueRuntimeTyDecl_lam657_1]
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_nvarOpaqueCtx_2]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L658
  mov rsi, [rbp-64]
  mov rdi, [rbp-56]
  mov r11, [rdi]
  call r11
  jmp .L659
  .L658:
  sub rsp, 8
  mov rax, [rbp-64]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 16
  .L659:
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeHeadOpaqueEc_2]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L660
  mov rsi, [rbp-88]
  mov rdi, [rbp-80]
  mov r11, [rdi]
  call r11
  jmp .L661
  .L660:
  sub rsp, 8
  mov rax, [rbp-88]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-80]
  call rt_apply
  add rsp, 16
  .L661:
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxDepth
  mov qword ptr [rbp-104], rax
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_zonkValueOnly
  mov qword ptr [rbp-128], rax
  sub rsp, 8
  mov rax, [rbp-128]
  push rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-72]
  mov rcx, [rbp-96]
  mov r8, [rbp-104]
  mov r9, [rbp-120]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_valueOpaqueScoped
  add rsp, 16
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_opaqueRuntimeBinder
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_opaqueRuntimeBinder:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .p2align 4
  .L662:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsErased
  test rax, rax
  je .L663
  mov rax, 0
  jmp .L664
  .L663:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isOpaqueRuntimeTyIn
  .L664:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_castErased
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_castErased:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L665:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_primEraseName]
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 2
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 6
  mov rax, [rbp-40]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueVar
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueVar:
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L666:
  mov rax, [rbp-40]
  cmp rax, [rbp-16]
  jge .L667
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rax, 0
  mov qword ptr [rbp-88], rax
  mov rax, 0
  mov qword ptr [rbp-96], rax
  mov rax, 0
  mov qword ptr [rbp-104], rax
  mov rax, 0
  mov qword ptr [rbp-112], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-128], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-136]
  jmp .L668
  .L667:
  mov rax, [rbp-40]
  mov r11, [rbp-16]
  sub rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_memLevel
  test rax, rax
  je .L669
  mov rax, [rbp-32]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-176], rax
  mov rax, 0
  mov qword ptr [rbp-184], rax
  mov rax, 0
  mov qword ptr [rbp-192], rax
  mov rax, 0
  mov qword ptr [rbp-200], rax
  mov rax, 0
  mov qword ptr [rbp-208], rax
  mov rax, 0
  mov qword ptr [rbp-216], rax
  mov rax, 0
  mov qword ptr [rbp-224], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-240], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-256]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_castErased
  .L669:
  mov rax, [rbp-32]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-272], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-280], rax
  mov rax, 0
  mov qword ptr [rbp-288], rax
  mov rax, 0
  mov qword ptr [rbp-296], rax
  mov rax, 0
  mov qword ptr [rbp-304], rax
  mov rax, 0
  mov qword ptr [rbp-312], rax
  mov rax, 0
  mov qword ptr [rbp-320], rax
  mov rax, 0
  mov qword ptr [rbp-328], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-336]
  mov qword ptr [rdx], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-344], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-352]
  mov qword ptr [rdx], 0
  mov rax, [rbp-264]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-352]
  .L670:
  .L668:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel_lam710
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel_lam710:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rcx, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel_lam713
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel_lam713:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rcx, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel_lam716
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel_lam716:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rcx, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel_lam723
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel_lam723:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rcx, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueAltFuel
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 1744
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L671:
  mov rax, [rbp-16]
  test rax, rax
  jg .L672
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L673
  .L672:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L674
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rcx, [rbp-112]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueVar
  .L674:
  cmp qword ptr [rbp-56], 2
  jne .L676
  .L674x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 2
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  jmp .L677
  .L676:
  cmp qword ptr [rbp-56], 1
  jne .L678
  .L676x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  jmp .L679
  .L678:
  cmp qword ptr [rbp-56], 3
  jne .L680
  .L678x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 3
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  jmp .L681
  .L680:
  cmp qword ptr [rbp-56], 12
  jne .L682
  .L680x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 12
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  jmp .L683
  .L682:
  cmp qword ptr [rbp-56], 13
  jne .L684
  .L682x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx], 13
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  jmp .L685
  .L684:
  cmp qword ptr [rbp-56], 16
  jne .L686
  .L684x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx], 16
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  jmp .L687
  .L686:
  cmp qword ptr [rbp-56], 14
  jne .L688
  .L686x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-280]
  mov qword ptr [rdx], 14
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  jmp .L689
  .L688:
  cmp qword ptr [rbp-56], 4
  jne .L690
  .L688x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-352]
  mov rsi, [rbp-360]
  mov rdx, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rcx, [rbp-376]
  mov qword ptr [rbp-376], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-392]
  mov rsi, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rcx, [rbp-416]
  mov qword ptr [rbp-416], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-424], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-432]
  mov qword ptr [rdx], 4
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  jmp .L691
  .L690:
  cmp qword ptr [rbp-56], 5
  jne .L692
  .L690x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-496], rax
  cmp qword ptr [rbp-496], 1
  jne .L694
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-512], rax
  mov rdx, [rbp-512]
  mov rax, [rdx]
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-536]
  mov rax, [rdx]
  mov qword ptr [rbp-544], rax
  mov rdx, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-568], rax
  cmp qword ptr [rbp-568], 0
  jne .L696
  call rt_alloc16
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-576]
  mov qword ptr [rdx], 0
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  jmp .L697
  .L696:
  cmp qword ptr [rbp-568], 1
  jne .L698
  .L696x:
  mov rdx, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-592]
  mov rsi, [rbp-600]
  mov rdx, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rcx, [rbp-616]
  mov qword ptr [rbp-616], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-624], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-632], rax
  mov rdx, [rbp-632]
  mov qword ptr [rdx], 1
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rdx, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  jmp .L699
  .L698:
  call rt_trap_impossible
  .L699:
  .L697:
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-656], rax
  cmp qword ptr [rbp-656], 0
  jne .L700
  call rt_alloc16
  mov qword ptr [rbp-664], rax
  mov rdx, [rbp-664]
  mov qword ptr [rdx], 0
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  jmp .L701
  .L700:
  cmp qword ptr [rbp-656], 1
  jne .L702
  .L700x:
  mov rdx, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-680]
  mov rsi, [rbp-688]
  mov rdx, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rcx, [rbp-704]
  mov qword ptr [rbp-704], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-712], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-720], rax
  mov rdx, [rbp-720]
  mov qword ptr [rdx], 1
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  jmp .L703
  .L702:
  call rt_trap_impossible
  .L703:
  .L701:
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-752], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rdx, [rbp-760]
  mov qword ptr [rdx], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rdx, [rbp-760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-768], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov rdx, [rbp-776]
  mov qword ptr [rdx], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rdx, [rbp-776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-784], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-792], rax
  mov rdx, [rbp-792]
  mov qword ptr [rdx], 1
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rdx, [rbp-792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  jmp .L695
  .L694:
  cmp qword ptr [rbp-496], 0
  jne .L704
  .L694x:
  call rt_alloc16
  mov qword ptr [rbp-800], rax
  mov rdx, [rbp-800]
  mov qword ptr [rdx], 0
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  jmp .L705
  .L704:
  call rt_trap_impossible
  .L705:
  .L695:
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-832], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-840], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-872], rax
  mov rdi, [rbp-848]
  mov rsi, [rbp-856]
  mov rdx, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rcx, [rbp-872]
  mov qword ptr [rbp-872], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-880], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-888], rax
  mov rdx, [rbp-888]
  mov qword ptr [rdx], 5
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  jmp .L693
  .L692:
  cmp qword ptr [rbp-56], 6
  jne .L706
  .L692x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-896], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-904], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-944], rax
  mov rdi, [rbp-920]
  mov rsi, [rbp-928]
  mov rdx, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rcx, [rbp-944]
  mov qword ptr [rbp-944], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-960], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-976], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-984], rax
  mov rdi, [rbp-960]
  mov rsi, [rbp-968]
  mov rdx, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rcx, [rbp-984]
  mov qword ptr [rbp-984], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-992], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-1000], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1008], rax
  mov rdx, [rbp-1008]
  mov qword ptr [rdx], 6
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  jmp .L707
  .L706:
  cmp qword ptr [rbp-56], 7
  jne .L708
  .L706x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1016], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1032], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1040], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel_lam710]
  mov rdx, [rbp-1040]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1040]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-1040]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-1040]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-1040]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rbp-1056], rax
  mov rdi, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rsi, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1064], rax
  call rt_alloc32
  mov qword ptr [rbp-1072], rax
  mov rdx, [rbp-1072]
  mov qword ptr [rdx], 7
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  jmp .L709
  .L708:
  cmp qword ptr [rbp-56], 8
  jne .L711
  .L708x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1080], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-1096], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1104], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel_lam713]
  mov rdx, [rbp-1104]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1120], rax
  mov rdi, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rsi, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1128], rax
  call rt_alloc32
  mov qword ptr [rbp-1136], rax
  mov rdx, [rbp-1136]
  mov qword ptr [rdx], 8
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  jmp .L712
  .L711:
  cmp qword ptr [rbp-56], 17
  jne .L714
  .L711x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1144], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rbp-1160], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1168], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel_lam716]
  mov rdx, [rbp-1168]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rbp-1176], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rbp-1184], rax
  mov rdi, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov rsi, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1192], rax
  call rt_alloc32
  mov qword ptr [rbp-1200], rax
  mov rdx, [rbp-1200]
  mov qword ptr [rdx], 17
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  jmp .L715
  .L714:
  cmp qword ptr [rbp-56], 10
  jne .L717
  .L714x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1208], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1216], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1224], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1232], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1240], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1248], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1256], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov qword ptr [rbp-1272], rax
  mov rdi, [rbp-1248]
  mov rsi, [rbp-1256]
  mov rdx, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov rcx, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-1280], rax
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rbp-1288], rax
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1296], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-1240]
  mov qword ptr [rbp-1312], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1320], rax
  mov rdx, [rbp-1320]
  mov qword ptr [rdx], 10
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov rdx, [rbp-1320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov rdx, [rbp-1320]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov rdx, [rbp-1320]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1304]
  mov rdx, [rbp-1320]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1312]
  mov rdx, [rbp-1320]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  jmp .L718
  .L717:
  cmp qword ptr [rbp-56], 11
  jne .L719
  .L717x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1328], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1336], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1344], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1352], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1360], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1368], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1376], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1384], rax
  mov rax, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rbp-1392], rax
  mov rdi, [rbp-1368]
  mov rsi, [rbp-1376]
  mov rdx, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov rcx, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-1400], rax
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rbp-1408], rax
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1416], rax
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rbp-1424], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1432], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1440], rax
  mov rdi, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-1448], rax
  mov rdi, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  call rt_nat_to_int
  mov qword ptr [rbp-1456], rax
  mov rdi, [rbp-1440]
  mov rsi, [rbp-1456]
  call rt_add
  mov qword ptr [rbp-1464], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1472], rax
  mov rax, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov qword ptr [rbp-1480], rax
  mov rdi, [rbp-1432]
  mov rsi, [rbp-1464]
  mov rdx, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov rcx, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-1488], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1496], rax
  mov rdx, [rbp-1496]
  mov qword ptr [rdx], 11
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov rdx, [rbp-1496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov rdx, [rbp-1496]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov rdx, [rbp-1496]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov rdx, [rbp-1496]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  mov rdx, [rbp-1496]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  jmp .L720
  .L719:
  cmp qword ptr [rbp-56], 9
  jne .L721
  .L719x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1504], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1512], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1520], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1528], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1536], rax
  mov rax, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov qword ptr [rbp-1544], rax
  mov rdi, [rbp-1520]
  mov rsi, [rbp-1528]
  mov rdx, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov rcx, [rbp-1544]
  mov qword ptr [rbp-1544], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-1552], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1560], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel_lam723]
  mov rdx, [rbp-1560]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1560]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-1560]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-1560]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-1560]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov qword ptr [rbp-1568], rax
  mov rax, [rbp-1512]
  mov qword ptr [rbp-1512], 0
  mov qword ptr [rbp-1576], rax
  mov rdi, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  mov rsi, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1584], rax
  call rt_alloc32
  mov qword ptr [rbp-1592], rax
  mov rdx, [rbp-1592]
  mov qword ptr [rdx], 9
  mov rax, [rbp-1552]
  mov qword ptr [rbp-1552], 0
  mov rdx, [rbp-1592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1584]
  mov qword ptr [rbp-1584], 0
  mov rdx, [rbp-1592]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  jmp .L722
  .L721:
  cmp qword ptr [rbp-56], 15
  jne .L724
  .L721x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1600], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1608], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1616], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1624], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1632], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1640], rax
  mov rax, [rbp-1600]
  mov qword ptr [rbp-1600], 0
  mov qword ptr [rbp-1648], rax
  mov rdi, [rbp-1624]
  mov rsi, [rbp-1632]
  mov rdx, [rbp-1640]
  mov qword ptr [rbp-1640], 0
  mov rcx, [rbp-1648]
  mov qword ptr [rbp-1648], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-1656], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1664], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1672], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1680], rax
  mov rax, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  mov qword ptr [rbp-1688], rax
  mov rdi, [rbp-1664]
  mov rsi, [rbp-1672]
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rcx, [rbp-1688]
  mov qword ptr [rbp-1688], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-1696], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-1704], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1712], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1720], rax
  mov rax, [rbp-1616]
  mov qword ptr [rbp-1616], 0
  mov qword ptr [rbp-1728], rax
  mov rdi, [rbp-1704]
  mov rsi, [rbp-1712]
  mov rdx, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  mov rcx, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-1736], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1744], rax
  mov rdx, [rbp-1744]
  mov qword ptr [rdx], 15
  mov rax, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1696]
  mov qword ptr [rbp-1696], 0
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1736]
  mov qword ptr [rbp-1736], 0
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1744]
  mov qword ptr [rbp-1744], 0
  jmp .L725
  .L724:
  call rt_trap_impossible
  .L725:
  .L722:
  .L720:
  .L718:
  .L715:
  .L712:
  .L709:
  .L707:
  .L693:
  .L691:
  .L689:
  .L687:
  .L685:
  .L683:
  .L681:
  .L679:
  .L677:
  .L675:
  .L673:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueAltFuel
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueAltFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L726:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call rt_nat_to_int
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-120]
  call rt_add
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rcx, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-160]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUses
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUses:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L727:
  mov rdi, 512
  mov rsi, 0
  mov rdx, [rbp-16]
  mov rcx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dataLinearName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dataLinearName:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L728:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDatas
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dtDataLookup
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L729
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataLinear
  .L729:
  cmp qword ptr [rbp-56], 0
  jne .L731
  .L729x:
  mov rax, 0
  jmp .L732
  .L731:
  call rt_trap_impossible
  .L732:
  .L730:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorLinearName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorLinearName:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L733:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dtCtorLookupEc
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L734
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorFamily
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dataLinearName
  .L734:
  cmp qword ptr [rbp-40], 0
  jne .L736
  .L734x:
  mov rax, 0
  jmp .L737
  .L736:
  call rt_trap_impossible
  .L737:
  .L735:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isLinearTypeFuel
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isLinearTypeFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L738:
  mov rax, [rbp-16]
  test rax, rax
  jg .L739
  mov rax, 0
  jmp .L740
  .L739:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 3
  jne .L741
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L743
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdi, [rbp-24]
  mov rsi, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dataLinearName
  .L743:
  cmp qword ptr [rbp-72], 0
  jne .L745
  .L743x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L746
  .L745:
  call rt_trap_impossible
  .L746:
  .L744:
  jmp .L742
  .L741:
  cmp qword ptr [rbp-48], 6
  jne .L747
  .L741x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdi, [rbp-24]
  mov rsi, [rbp-120]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorLinearName
  .L747:
  cmp qword ptr [rbp-48], 0
  jne .L749
  .L747x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L750
  .L749:
  cmp qword ptr [rbp-48], 1
  jne .L751
  .L749x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov rax, [rdx+40]
  mov rax, 0
  jmp .L752
  .L751:
  cmp qword ptr [rbp-48], 2
  jne .L753
  .L751x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L754
  .L753:
  cmp qword ptr [rbp-48], 4
  jne .L755
  .L753x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L756
  .L755:
  cmp qword ptr [rbp-48], 5
  jne .L757
  .L755x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L758
  .L757:
  cmp qword ptr [rbp-48], 7
  jne .L759
  .L757x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L760
  .L759:
  cmp qword ptr [rbp-48], 8
  jne .L761
  .L759x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov rax, [rdx+40]
  mov rax, 0
  jmp .L762
  .L761:
  cmp qword ptr [rbp-48], 9
  jne .L763
  .L761x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L764
  .L763:
  cmp qword ptr [rbp-48], 10
  jne .L765
  .L763x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L766
  .L765:
  cmp qword ptr [rbp-48], 11
  jne .L767
  .L765x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L768
  .L767:
  cmp qword ptr [rbp-48], 12
  jne .L769
  .L767x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L770
  .L769:
  cmp qword ptr [rbp-48], 13
  jne .L771
  .L769x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L772
  .L771:
  call rt_trap_impossible
  .L772:
  .L770:
  .L768:
  .L766:
  .L764:
  .L762:
  .L760:
  .L758:
  .L756:
  .L754:
  .L752:
  .L750:
  .L748:
  .L742:
  .L740:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isLinearType
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isLinearType:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L773:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecHasLinear
  test rax, rax
  je .L774
  mov rdi, 64
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isLinearTypeFuel
  .L774:
  mov rax, 0
  .L775:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_rigForLinearDomain
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_rigForLinearDomain:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L776:
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isLinearType
  test rax, rax
  je .L777
  mov rdx, [rbp-40]
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L779
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  jmp .L780
  .L779:
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 74
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Tc_x46_tcErr1
  .L780:
  jmp .L778
  .L777:
  mov rax, [rbp-40]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  .L778:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_rigOfLinearValue
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_rigOfLinearValue:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L781:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isLinearType
  test rax, rax
  je .L782
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  jmp .L783
  .L782:
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx], 2
  mov rax, [rbp-40]
  .L783:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctxHasLinearItems
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctxHasLinearItems:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rbx, rcx
  .L784:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L785
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov rax, [rdx]
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_varTypeValue
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-136]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isLinearType
  test rax, rax
  je .L787
  mov rax, 1
  jmp .L788
  .L787:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-32], rax
  add rbx, 1
  jmp .L784
  .L788:
  jmp .L786
  .L785:
  cmp qword ptr [rbp-56], 0
  jne .L789
  .L785x:
  mov rax, 0
  jmp .L790
  .L789:
  call rt_trap_impossible
  .L790:
  .L786:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctxHasLinear
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctxHasLinear:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L791:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-56]
  mov rcx, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctxHasLinearItems
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_outerScan
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_outerScan:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1056
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rbp-984], 0
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-856], 0
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L792:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 15
  jne .L793
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rcx, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_outerScan
  test rax, rax
  je .L795
  mov rax, 1
  jmp .L796x
  .L795:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov rdx, [rbp-136]
  mov rcx, [rbp-144]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_outerScan
  .L796:
  test rax, rax
  je .L797
  .L796x:
  mov rax, 1
  jmp .L798
  .L797:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-40], rax
  jmp .L792
  .L798:
  jmp .L794
  .L793:
  cmp qword ptr [rbp-56], 9
  jne .L799
  .L793x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-176], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov rcx, [rbp-192]
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_outerScan
  test rax, rax
  je .L801
  mov rax, 1
  jmp .L802
  .L801:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-208], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov rcx, [rbp-224]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_outerScanAlts
  .L802:
  jmp .L800
  .L799:
  cmp qword ptr [rbp-56], 11
  jne .L803
  .L799x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-280], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-272]
  mov rsi, [rbp-280]
  mov rdx, [rbp-288]
  mov rcx, [rbp-296]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_outerScan
  test rax, rax
  je .L805
  mov rax, 1
  jmp .L806
  .L805:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-248]
  mov qword ptr [rbp-248], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-312]
  call rt_nat_to_int
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-304]
  mov rsi, [rbp-320]
  call rt_add
  mov rbx, rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-40], rax
  jmp .L792
  .L806:
  jmp .L804
  .L803:
  cmp qword ptr [rbp-56], 17
  jne .L807
  .L803x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  cmp qword ptr [rbp-352], 1
  jne .L809
  mov rdx, [rbp-344]
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-376]
  mov rax, [rdx]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-408], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rsi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-416]
  mov rcx, [rbp-424]
  mov qword ptr [rbp-424], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_outerScan
  test rax, rax
  je .L811
  mov rax, 1
  jmp .L812
  .L811:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-440], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rsi, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-448]
  mov rcx, [rbp-456]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_outerScanArgs
  .L812:
  jmp .L810
  .L809:
  cmp qword ptr [rbp-352], 0
  jne .L813
  .L809x:
  mov rax, 0
  jmp .L814
  .L813:
  call rt_trap_impossible
  .L814:
  .L810:
  jmp .L808
  .L807:
  cmp qword ptr [rbp-56], 10
  jne .L815
  .L807x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-40], rax
  jmp .L792
  .L815:
  cmp qword ptr [rbp-56], 8
  jne .L817
  .L815x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-528], rax
  cmp qword ptr [rbp-528], 1
  jne .L819
  mov rdx, [rbp-520]
  mov rax, [rdx+8]
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-552], rax
  mov rdx, [rbp-552]
  mov rax, [rdx]
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-584], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-600], rax
  mov rdi, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rsi, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, [rbp-592]
  mov rcx, [rbp-600]
  mov qword ptr [rbp-600], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_outerScan
  test rax, rax
  je .L821
  mov rax, 1
  jmp .L822
  .L821:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-616], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rsi, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-624]
  mov rcx, [rbp-632]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_outerScanArgs
  .L822:
  jmp .L820
  .L819:
  cmp qword ptr [rbp-528], 0
  jne .L823
  .L819x:
  mov rax, 0
  jmp .L824
  .L823:
  call rt_trap_impossible
  .L824:
  .L820:
  jmp .L818
  .L817:
  cmp qword ptr [rbp-56], 7
  jne .L825
  .L817x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-664], rax
  cmp qword ptr [rbp-664], 1
  jne .L827
  mov rdx, [rbp-656]
  mov rax, [rdx+8]
  mov qword ptr [rbp-672], rax
  mov rdx, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-688], rax
  mov rdx, [rbp-688]
  mov rax, [rdx]
  mov qword ptr [rbp-696], rax
  mov rdx, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-720], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rsi, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdx, [rbp-728]
  mov rcx, [rbp-736]
  mov qword ptr [rbp-736], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_outerScan
  test rax, rax
  je .L829
  mov rax, 1
  jmp .L830
  .L829:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-752], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-768], rax
  mov rdi, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rsi, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rdx, [rbp-760]
  mov rcx, [rbp-768]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_outerScanArgs
  .L830:
  jmp .L828
  .L827:
  cmp qword ptr [rbp-664], 0
  jne .L831
  .L827x:
  mov rax, 0
  jmp .L832
  .L831:
  call rt_trap_impossible
  .L832:
  .L828:
  jmp .L826
  .L825:
  cmp qword ptr [rbp-56], 6
  jne .L833
  .L825x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-776], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-784], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-808], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-824], rax
  mov rdi, [rbp-800]
  mov rsi, [rbp-808]
  mov rdx, [rbp-816]
  mov rcx, [rbp-824]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_outerScan
  test rax, rax
  je .L835
  mov rax, 1
  jmp .L836
  .L835:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-40], rax
  jmp .L792
  .L836:
  jmp .L834
  .L833:
  cmp qword ptr [rbp-56], 5
  jne .L837
  .L833x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  add rbx, 1
  mov rax, [rbp-864]
  mov qword ptr [rbp-40], rax
  jmp .L792
  .L837:
  cmp qword ptr [rbp-56], 4
  jne .L839
  .L837x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov rax, 0
  jmp .L840
  .L839:
  cmp qword ptr [rbp-56], 0
  jne .L841
  .L839x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-920], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov rax, [rbp-920]
  cmp rax, rbx
  jle .L843
  mov rax, [rbp-920]
  sub rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-944], rax
  mov rdx, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rax, [rdx]
  mov qword ptr [rbp-952], rax
  mov rdi, [rbp-936]
  mov rsi, [rbp-952]
  mov qword ptr [rbp-952], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctxItemAt
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-976], rax
  cmp qword ptr [rbp-976], 0
  jne .L845
  mov rax, 0
  jmp .L846
  .L845:
  cmp qword ptr [rbp-976], 1
  jne .L847
  .L845x:
  mov rdx, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-992], rax
  mov rdx, [rbp-992]
  mov rax, [rdx]
  mov rdx, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1008], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1016], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-920]
  sub rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rbp-1040], rax
  mov rdi, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov rsi, [rbp-1032]
  mov rdx, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_varTypeValue
  mov qword ptr [rbp-1048], rax
  mov rdi, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rsi, [rbp-1048]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isLinearType
  .L847:
  call rt_trap_impossible
  .L848:
  .L846:
  jmp .L844
  .L843:
  mov rax, 0
  .L844:
  jmp .L842
  .L841:
  mov rax, 0
  .L842:
  .L840:
  .L838:
  .L834:
  .L826:
  .L818:
  .L816:
  .L808:
  .L804:
  .L800:
  .L794:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_outerScanArgs
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_outerScanArgs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L849:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L850
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rbx
  mov rcx, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_outerScan
  test rax, rax
  je .L852
  mov rax, 1
  jmp .L853
  .L852:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L849
  .L853:
  jmp .L851
  .L850:
  cmp qword ptr [rbp-56], 0
  jne .L854
  .L850x:
  mov rax, 0
  jmp .L855
  .L854:
  call rt_trap_impossible
  .L855:
  .L851:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_outerScanAlts
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_outerScanAlts:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L856:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L857
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov rax, [rdx]
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov qword ptr [rbp-128], rbx
  mov rdi, [rbp-96]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-136]
  call rt_nat_to_int
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-144]
  call rt_add
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, [rbp-152]
  mov rcx, [rbp-160]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_outerScan
  test rax, rax
  je .L859
  mov rax, 1
  jmp .L860
  .L859:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L856
  .L860:
  jmp .L858
  .L857:
  cmp qword ptr [rbp-56], 0
  jne .L861
  .L857x:
  mov rax, 0
  jmp .L862
  .L861:
  call rt_trap_impossible
  .L862:
  .L858:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termHasOuterLinear
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_termHasOuterLinear:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L863:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, 0
  mov rcx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_outerScan
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeLayerValueFuel
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeLayerValueFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L864:
  test rbx, rbx
  jg .L865
  .L864x:
  mov rax, 0
  jmp .L866
  .L865:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L867
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L868
  .L867:
  cmp qword ptr [rbp-40], 1
  jne .L869
  .L867x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-88], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeLayerValueFuel
  test rax, rax
  je .L871
  sub rbx, 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov qword ptr [rbp-128], rax
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-144], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 3
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-176]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-24], rax
  jmp .L864
  .L871:
  mov rax, 0
  .L872:
  jmp .L870
  .L869:
  cmp qword ptr [rbp-40], 2
  jne .L873
  .L869x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L874
  .L873:
  cmp qword ptr [rbp-40], 3
  jne .L875
  .L873x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L876
  .L875:
  cmp qword ptr [rbp-40], 4
  jne .L877
  .L875x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L878
  .L877:
  cmp qword ptr [rbp-40], 5
  jne .L879
  .L877x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L880
  .L879:
  cmp qword ptr [rbp-40], 6
  jne .L881
  .L879x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L882
  .L881:
  cmp qword ptr [rbp-40], 7
  jne .L883
  .L881x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L884
  .L883:
  cmp qword ptr [rbp-40], 8
  jne .L885
  .L883x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov rax, 0
  jmp .L886
  .L885:
  cmp qword ptr [rbp-40], 9
  jne .L887
  .L885x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L888
  .L887:
  cmp qword ptr [rbp-40], 10
  jne .L889
  .L887x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L890
  .L889:
  cmp qword ptr [rbp-40], 11
  jne .L891
  .L889x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L892
  .L891:
  cmp qword ptr [rbp-40], 12
  jne .L893
  .L891x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L894
  .L893:
  cmp qword ptr [rbp-40], 13
  jne .L895
  .L893x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L896
  .L895:
  call rt_trap_impossible
  .L896:
  .L894:
  .L892:
  .L890:
  .L888:
  .L886:
  .L884:
  .L882:
  .L880:
  .L878:
  .L876:
  .L874:
  .L870:
  .L868:
  .L866:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeLayerValue
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeLayerValue:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L897:
  mov rdi, 128
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeLayerValueFuel
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeDomain
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeDomain:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L898:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeLayerValue
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_piBinderRig
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_piBinderRig:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L899:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeDomain
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigOfBinder
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isDataHead
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isDataHead:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L900:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 3
  jne .L901
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L903
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdi, [rbp-72]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dtDataLookup
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L905
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L906
  .L905:
  cmp qword ptr [rbp-96], 0
  jne .L907
  .L905x:
  mov rax, 0
  jmp .L908
  .L907:
  call rt_trap_impossible
  .L908:
  .L906:
  jmp .L904
  .L903:
  mov rax, 0
  .L904:
  jmp .L902
  .L901:
  mov rax, 0
  .L902:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isIndexDomain
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isIndexDomain:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L909:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeDomain
  test rax, rax
  je .L910
  mov rax, 1
  jmp .L911
  .L910:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDatas
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isDataHead
  .L911:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_neutralBinderIndexDomain
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_neutralBinderIndexDomain:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L912:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_neutralBinderType
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L913
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isIndexDomain
  .L913:
  cmp qword ptr [rbp-48], 0
  jne .L915
  .L913x:
  mov rax, 0
  jmp .L916
  .L915:
  call rt_trap_impossible
  .L916:
  .L914:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeLikeWithCtx
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeLikeWithCtx:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 464
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L917:
  test rbx, rbx
  jg .L918
  .L917x:
  mov rax, 0
  jmp .L919
  .L918:
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L920
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L921
  .L920:
  cmp qword ptr [rbp-56], 1
  jne .L922
  .L920x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-104], rax
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov qword ptr [rbp-128], rax
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-144], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 3
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-176]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-40], rax
  jmp .L917
  .L922:
  cmp qword ptr [rbp-56], 3
  jne .L924
  .L922x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 0
  jne .L926
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov rdx, [rbp-192]
  mov rax, [rdx+16]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-216]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_neutralBinderType
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 1
  jne .L928
  mov rdx, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-248]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeDomain
  .L928:
  cmp qword ptr [rbp-240], 0
  jne .L930
  .L928x:
  mov rax, 0
  jmp .L931
  .L930:
  call rt_trap_impossible
  .L931:
  .L929:
  jmp .L927
  .L926:
  cmp qword ptr [rbp-200], 1
  jne .L932
  .L926x:
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDatas
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rsi, [rbp-280]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isDataHead
  .L932:
  mov rax, 0
  .L933:
  .L927:
  jmp .L925
  .L924:
  cmp qword ptr [rbp-56], 4
  jne .L934
  .L924x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L935
  .L934:
  cmp qword ptr [rbp-56], 2
  jne .L936
  .L934x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L937
  .L936:
  cmp qword ptr [rbp-56], 5
  jne .L938
  .L936x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L939
  .L938:
  cmp qword ptr [rbp-56], 6
  jne .L940
  .L938x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L941
  .L940:
  cmp qword ptr [rbp-56], 7
  jne .L942
  .L940x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L943
  .L942:
  cmp qword ptr [rbp-56], 8
  jne .L944
  .L942x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov rax, 0
  jmp .L945
  .L944:
  cmp qword ptr [rbp-56], 9
  jne .L946
  .L944x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L947
  .L946:
  cmp qword ptr [rbp-56], 10
  jne .L948
  .L946x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L949
  .L948:
  cmp qword ptr [rbp-56], 11
  jne .L950
  .L948x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L951
  .L950:
  cmp qword ptr [rbp-56], 12
  jne .L952
  .L950x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L953
  .L952:
  cmp qword ptr [rbp-56], 13
  jne .L954
  .L952x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L955
  .L954:
  call rt_trap_impossible
  .L955:
  .L953:
  .L951:
  .L949:
  .L947:
  .L945:
  .L943:
  .L941:
  .L939:
  .L937:
  .L935:
  .L925:
  .L923:
  .L921:
  .L919:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isKindWithCtxFuel
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isKindWithCtxFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L956:
  test rbx, rbx
  jg .L957
  .L956x:
  mov rax, 0
  jmp .L958
  .L957:
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L959
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L960
  .L959:
  cmp qword ptr [rbp-56], 1
  jne .L961
  .L959x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-104], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeLikeWithCtx
  test rax, rax
  je .L963
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov qword ptr [rbp-128], rax
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-144], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 3
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-176]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-40], rax
  jmp .L956
  .L963:
  mov rax, 0
  .L964:
  jmp .L962
  .L961:
  cmp qword ptr [rbp-56], 2
  jne .L965
  .L961x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L966
  .L965:
  cmp qword ptr [rbp-56], 3
  jne .L967
  .L965x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L968
  .L967:
  cmp qword ptr [rbp-56], 4
  jne .L969
  .L967x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L970
  .L969:
  cmp qword ptr [rbp-56], 5
  jne .L971
  .L969x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L972
  .L971:
  cmp qword ptr [rbp-56], 6
  jne .L973
  .L971x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L974
  .L973:
  cmp qword ptr [rbp-56], 7
  jne .L975
  .L973x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L976
  .L975:
  cmp qword ptr [rbp-56], 8
  jne .L977
  .L975x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov rax, 0
  jmp .L978
  .L977:
  cmp qword ptr [rbp-56], 9
  jne .L979
  .L977x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L980
  .L979:
  cmp qword ptr [rbp-56], 10
  jne .L981
  .L979x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L982
  .L981:
  cmp qword ptr [rbp-56], 11
  jne .L983
  .L981x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L984
  .L983:
  cmp qword ptr [rbp-56], 12
  jne .L985
  .L983x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L986
  .L985:
  cmp qword ptr [rbp-56], 13
  jne .L987
  .L985x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L988
  .L987:
  call rt_trap_impossible
  .L988:
  .L986:
  .L984:
  .L982:
  .L980:
  .L978:
  .L976:
  .L974:
  .L972:
  .L970:
  .L968:
  .L966:
  .L962:
  .L960:
  .L958:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isKindWithCtx
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isKindWithCtx:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L989:
  mov rdi, 64
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rcx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isKindWithCtxFuel
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isImplicitDomain
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isImplicitDomain:
  push rbp
  mov rbp, rsp
  sub rsp, 448
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L990:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isIndexDomain
  test rax, rax
  je .L991
  mov rax, 1
  jmp .L992
  .L991:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 13
  jne .L993
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L994
  .L993:
  cmp qword ptr [rbp-56], 12
  jne .L995
  .L993x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L996
  .L995:
  cmp qword ptr [rbp-56], 11
  jne .L997
  .L995x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L998
  .L997:
  cmp qword ptr [rbp-56], 10
  jne .L999
  .L997x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L1000
  .L999:
  cmp qword ptr [rbp-56], 9
  jne .L1001
  .L999x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L1002
  .L1001:
  cmp qword ptr [rbp-56], 8
  jne .L1003
  .L1001x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov rdx, [rbp-48]
  mov rax, [rdx+40]
  mov rax, 0
  jmp .L1004
  .L1003:
  cmp qword ptr [rbp-56], 7
  jne .L1005
  .L1003x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L1006
  .L1005:
  cmp qword ptr [rbp-56], 6
  jne .L1007
  .L1005x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L1008
  .L1007:
  cmp qword ptr [rbp-56], 5
  jne .L1009
  .L1007x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L1010
  .L1009:
  cmp qword ptr [rbp-56], 2
  jne .L1011
  .L1009x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L1012
  .L1011:
  cmp qword ptr [rbp-56], 0
  jne .L1013
  .L1011x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L1014
  .L1013:
  cmp qword ptr [rbp-56], 1
  jne .L1015
  .L1013x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov rdx, [rbp-48]
  mov rax, [rdx+40]
  mov rax, [rbp-16]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-280]
  mov rsi, [rbp-288]
  mov rdx, [rbp-296]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isKindWithCtx
  .L1015:
  cmp qword ptr [rbp-56], 3
  jne .L1017
  .L1015x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  cmp qword ptr [rbp-320], 1
  jne .L1019
  mov rdx, [rbp-312]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-312]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  cmp qword ptr [rbp-352], 0
  jne .L1021
  mov rdi, [rbp-328]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_strTypeName]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L1021:
  mov rax, [rbp-304]
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-368], rax
  cmp qword ptr [rbp-368], 0
  jne .L1023
  mov rdx, [rbp-360]
  mov rax, [rdx+8]
  mov rdx, [rbp-360]
  mov rax, [rdx+16]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-360]
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-384]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_neutralBinderIndexDomain
  .L1023:
  mov rax, 0
  .L1024:
  .L1022:
  jmp .L1020
  .L1019:
  mov rax, [rbp-304]
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-408], rax
  cmp qword ptr [rbp-408], 0
  jne .L1025
  mov rdx, [rbp-400]
  mov rax, [rdx+8]
  mov rdx, [rbp-400]
  mov rax, [rdx+16]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-400]
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-424]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_neutralBinderIndexDomain
  .L1025:
  mov rax, 0
  .L1026:
  .L1020:
  jmp .L1018
  .L1017:
  cmp qword ptr [rbp-56], 4
  jne .L1027
  .L1017x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L1028
  .L1027:
  call rt_trap_impossible
  .L1028:
  .L1018:
  .L1016:
  .L1014:
  .L1012:
  .L1010:
  .L1008:
  .L1006:
  .L1004:
  .L1002:
  .L1000:
  .L998:
  .L996:
  .L994:
  .L992:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_instantiateNullaryCtorFuel_lam1038
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_instantiateNullaryCtorFuel_lam1038:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-40], rsi
  mov rdx, [rbp-40]
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_instantiateNullaryCtorFuel
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_instantiateNullaryCtorFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 512
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1029:
  mov rax, [rbp-16]
  test rax, rax
  jg .L1030
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  jmp .L1031
  .L1030:
  mov rdi, [rbp-24]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1032
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov rdx, [rbp-128]
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-128]
  mov rax, [rdx+24]
  mov rdx, [rbp-128]
  mov rax, [rdx+32]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-152]
  test rax, rax
  je .L1034
  mov rdi, [rbp-32]
  mov rsi, [rbp-24]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isImplicitDomain
  test rax, rax
  je .L1036
  mov rdi, [rbp-32]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_newMeta
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxEnv
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rsi, [rbp-248]
  mov qword ptr [rbp-248], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rsi, [rbp-256]
  mov qword ptr [rbp-256], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rcx, [rbp-264]
  mov qword ptr [rbp-264], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_instantiateNullaryCtorFuel
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_instantiateNullaryCtorFuel_lam1038]
  mov rdx, [rbp-280]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rsi, [rbp-288]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L1036:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-296], rax
  call rt_alloc16
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-304]
  mov qword ptr [rdx], 0
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-360]
  mov qword ptr [rdx], 0
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-360]
  .L1037:
  jmp .L1035
  .L1034:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-368], rax
  call rt_alloc16
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-376]
  mov qword ptr [rdx], 0
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-408], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-432]
  mov qword ptr [rdx], 0
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  .L1035:
  jmp .L1033
  .L1032:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-440], rax
  call rt_alloc16
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-448]
  mov qword ptr [rdx], 0
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-472]
  mov qword ptr [rdx], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-504]
  mov qword ptr [rdx], 0
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-504]
  .L1033:
  .L1031:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_instantiateNullaryCtor
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_instantiateNullaryCtor:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L1039:
  mov rdi, 64
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rcx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_instantiateNullaryCtorFuel
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_freshVarValue
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_freshVarValue:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1040:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 3
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_neutralHeadName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_neutralHeadName:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1041:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1042
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  jmp .L1043
  .L1042:
  cmp qword ptr [rbp-32], 0
  jne .L1044
  .L1042x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rax, [rbp-56]
  jmp .L1045
  .L1044:
  call rt_trap_impossible
  .L1045:
  .L1043:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isBoolGlobal
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isBoolGlobal:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1046:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_isBoolCanonical
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isBoolType
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isBoolType:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1047:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 3
  jne .L1048
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_neutralHeadName
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isBoolGlobal
  .L1048:
  mov rax, 0
  .L1049:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isSortVal
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isSortVal:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1050:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L1051
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L1052
  .L1051:
  mov rax, 0
  .L1052:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_resolveOverCtor
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_resolveOverCtor:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L1053:
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L1054
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isSortVal
  test rax, rax
  je .L1056
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dualFamilyOf
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L1058
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  jmp .L1059
  .L1058:
  cmp qword ptr [rbp-88], 0
  jne .L1060
  .L1058x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_expectedFamilyOf
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov rdx, [rbp-136]
  mov rcx, [rbp-144]
  mov r8, [rbp-152]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_resolveOverCtorGo
  .L1060:
  call rt_trap_impossible
  .L1061:
  .L1059:
  jmp .L1057
  .L1056:
  mov rax, [rbp-16]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_expectedFamilyOf
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov rdx, [rbp-176]
  mov rcx, [rbp-184]
  mov r8, [rbp-192]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_resolveOverCtorGo
  .L1057:
  jmp .L1055
  .L1054:
  cmp qword ptr [rbp-64], 0
  jne .L1062
  .L1054x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_defaultOrOver
  .L1062:
  call rt_trap_impossible
  .L1063:
  .L1055:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_mkCtorTerm
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_mkCtorTerm:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1064:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorFamily
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_findDtData
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L1065
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataIsRecord
  test rax, rax
  je .L1067
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 8
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  jmp .L1068
  .L1067:
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 7
  mov rax, [rbp-112]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  .L1068:
  jmp .L1066
  .L1065:
  cmp qword ptr [rbp-72], 0
  jne .L1069
  .L1065x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 7
  mov rax, [rbp-136]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  jmp .L1070
  .L1069:
  call rt_trap_impossible
  .L1070:
  .L1066:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_shiftCtorArgs
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_shiftCtorArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1071:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1072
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
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, 0
  mov rsi, [rbp-16]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_shift
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_shiftCtorArgs
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  jmp .L1073
  .L1072:
  cmp qword ptr [rbp-40], 0
  jne .L1074
  .L1072x:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  jmp .L1075
  .L1074:
  call rt_trap_impossible
  .L1075:
  .L1073:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_etaCtorLa
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_etaCtorLa:
  push rbp
  mov rbp, rsp
  sub rsp, 400
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1076:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L1077
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov rax, [rdx]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_etaBinderName
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-128], rax
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Source_x46_spanEmpty]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  call rt_nat_to_int
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-216], rax
  mov rax, 0
  mov qword ptr [rbp-224], rax
  mov rax, 0
  mov qword ptr [rbp-232], rax
  mov rax, 0
  mov qword ptr [rbp-240], rax
  mov rax, 0
  mov qword ptr [rbp-248], rax
  mov rax, 0
  mov qword ptr [rbp-256], rax
  mov rax, 0
  mov qword ptr [rbp-264], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-288]
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-320], rax
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-328]
  mov qword ptr [rdx], 0
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-344]
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, [rbp-352]
  mov qword ptr [rbp-352], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rcx, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_etaCtorLa
  mov qword ptr [rbp-368], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-376]
  mov qword ptr [rdx], 5
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  jmp .L1078
  .L1077:
  cmp qword ptr [rbp-56], 0
  jne .L1079
  .L1077x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-400]
  mov qword ptr [rdx], 7
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  jmp .L1080
  .L1079:
  call rt_trap_impossible
  .L1080:
  .L1078:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dropCount
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dropCount:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L1081:
  test rbx, rbx
  jg .L1082
  .L1081x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1083
  .L1082:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L1084
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L1085
  .L1084:
  cmp qword ptr [rbp-40], 1
  jne .L1086
  .L1084x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  sub rbx, 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-24], rax
  jmp .L1081
  .L1086:
  call rt_trap_impossible
  .L1087:
  .L1085:
  .L1083:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_etaCtorTerm
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_etaCtorTerm:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1088:
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-32]
  call rt_nat_to_int
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorTelescope
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dropCount
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorName
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_shiftCtorArgs
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, [rbp-112]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_etaCtorLa
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorRefTermOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorRefTermOf:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1089:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1090
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorFamily
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_isBoolCanonical
  test rax, rax
  je .L1092
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorName
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_boolCtorTerm
  .L1092:
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorTelescope
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-72]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-80]
  call rt_nat_to_int
  mov qword ptr [rbp-88], rax
  mov rax, 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  call rt_eq_int
  test rax, rax
  je .L1094
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 7
  mov rax, [rbp-104]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  jmp .L1095
  .L1094:
  mov rax, [rbp-48]
  mov qword ptr [rbp-136], rax
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-152]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_etaCtorTerm
  .L1095:
  .L1093:
  jmp .L1091
  .L1090:
  cmp qword ptr [rbp-40], 0
  jne .L1096
  .L1090x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 2
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  jmp .L1097
  .L1096:
  call rt_trap_impossible
  .L1097:
  .L1091:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorRefTermEc
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorRefTermEc:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L1098:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dtCtorLookupEc
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorRefTermOf
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_inferCtorRef
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_inferCtorRef:
  push rbp
  mov rbp, rsp
  sub rsp, 496
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1099:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dtCtorLookupEc
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L1100
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorFamily
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_isBoolCanonical
  test rax, rax
  je .L1102
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorName
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_boolCtorTerm
  mov qword ptr [rbp-88], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Prelude_x46_boolTyValue]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  jmp .L1103
  .L1102:
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-176]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_hasNoExplicitPi
  test rax, rax
  je .L1104
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-176]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_instantiateNullaryCtor
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L1106
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  jmp .L1107
  .L1106:
  cmp qword ptr [rbp-200], 0
  jne .L1108
  .L1106x:
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-264]
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-264]
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-272]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_nullaryCtorTerm
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-312]
  mov qword ptr [rdx], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-328]
  mov qword ptr [rdx], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-344]
  mov qword ptr [rdx], 0
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  jmp .L1109
  .L1108:
  call rt_trap_impossible
  .L1109:
  .L1107:
  jmp .L1105
  .L1104:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorRefTermEc
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-360]
  mov rdx, [rbp-376]
  mov qword ptr [rdx], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-392]
  mov qword ptr [rdx], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-408]
  mov qword ptr [rdx], 0
  mov rax, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-408]
  .L1105:
  .L1103:
  jmp .L1101
  .L1100:
  cmp qword ptr [rbp-56], 0
  jne .L1110
  .L1100x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorRefTermEc
  mov qword ptr [rbp-416], rax
  call rt_alloc16
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-424]
  mov qword ptr [rdx], 0
  mov rax, [rbp-424]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-432]
  mov rsi, [rbp-440]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-464]
  mov qword ptr [rdx], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-480]
  mov qword ptr [rdx], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-488], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-496]
  mov qword ptr [rdx], 0
  mov rax, [rbp-488]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  jmp .L1111
  .L1110:
  call rt_trap_impossible
  .L1111:
  .L1101:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorRefTerm
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorRefTerm:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L1112:
  mov rdi, [rbp-24]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dtCtorLookup
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorRefTermOf
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_foldAppTerms
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_foldAppTerms:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1113:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1114
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-104], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 6
  mov rax, [rbp-88]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-24], rax
  jmp .L1113
  .L1114:
  cmp qword ptr [rbp-40], 0
  jne .L1116
  .L1114x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  jmp .L1117
  .L1116:
  call rt_trap_impossible
  .L1117:
  .L1115:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorAppTermEc
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorAppTermEc:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1118:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 2
  jne .L1119
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dtCtorLookupEc
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L1121
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorFamily
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_isBoolCanonical
  test rax, rax
  je .L1123
  mov rdi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_boolCtorTerm
  .L1123:
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-96]
  call rt_nat_to_int
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorTelescope
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-112]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-120]
  call rt_nat_to_int
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-128]
  call rt_ge_int
  test rax, rax
  je .L1125
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDatas
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov rdx, [rbp-152]
  mov rcx, [rbp-160]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_mkCtorTerm
  .L1125:
  mov rdi, [rbp-80]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_etaCtorTerm
  .L1121:
  cmp qword ptr [rbp-72], 0
  jne .L1127
  .L1121x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx], 2
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-192]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_foldAppTerms
  .L1127:
  call rt_trap_impossible
  .L1128:
  .L1122:
  jmp .L1120
  .L1119:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_foldAppTerms
  .L1120:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorAppTerm
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorAppTerm:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1129:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 2
  jne .L1130
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dtCtorLookup
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L1132
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorFamily
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_isBoolCanonical
  test rax, rax
  je .L1134
  mov rdi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_boolCtorTerm
  .L1134:
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-96]
  call rt_nat_to_int
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorTelescope
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-112]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-120]
  call rt_nat_to_int
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-128]
  call rt_ge_int
  test rax, rax
  je .L1136
  mov rdi, [rbp-16]
  mov rsi, [rbp-80]
  mov rdx, [rbp-56]
  mov rcx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_mkCtorTerm
  .L1136:
  mov rdi, [rbp-80]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_etaCtorTerm
  .L1132:
  cmp qword ptr [rbp-72], 0
  jne .L1138
  .L1132x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 2
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_foldAppTerms
  .L1138:
  call rt_trap_impossible
  .L1139:
  .L1133:
  jmp .L1131
  .L1130:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_foldAppTerms
  .L1131:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isSortExpr
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isSortExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1140:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L1141
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L1143
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  call rt_str_eq
  jmp .L1144
  .L1143:
  mov rax, 0
  .L1144:
  jmp .L1142
  .L1141:
  cmp qword ptr [rbp-32], 0
  jne .L1145
  .L1141x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-112]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  call rt_str_eq
  jmp .L1146
  .L1145:
  mov rax, 0
  .L1146:
  .L1142:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_hasFamParams
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_hasFamParams:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1147:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 5
  jne .L1148
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  call rt_str_neq
  test rax, rax
  je .L1150
  mov rdi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isSortExpr
  .L1150:
  mov rax, 0
  .L1151:
  jmp .L1149
  .L1148:
  mov rax, 0
  .L1149:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_baseNameOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_baseNameOf:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1152:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_lastSeg
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_explicitPiArity
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_explicitPiArity:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L1153:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L1154
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  test rax, rax
  je .L1156
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rax
  jmp .L1153
  .L1156:
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_explicitPiArity
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L1154:
  mov rax, 0
  .L1155:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dropPis
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dropPis:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L1158:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L1159
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-16], rax
  jmp .L1158
  .L1159:
  mov rax, [rbp-16]
  .L1160:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_anyNonVarArg
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_anyNonVarArg:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L1161:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1162
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L1164
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1161
  .L1164:
  mov rax, 1
  .L1165:
  jmp .L1163
  .L1162:
  cmp qword ptr [rbp-32], 0
  jne .L1166
  .L1162x:
  mov rax, 0
  jmp .L1167
  .L1166:
  call rt_trap_impossible
  .L1167:
  .L1163:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorResultIndexed
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorResultIndexed:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1168:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorType
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dropPis
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_resultSpine
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov rax, [rdx]
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_anyNonVarArg
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_anyCtorIndexed
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_anyCtorIndexed:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1169:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1170
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorResultIndexed
  test rax, rax
  je .L1172
  mov rax, 1
  jmp .L1173
  .L1172:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1169
  .L1173:
  jmp .L1171
  .L1170:
  cmp qword ptr [rbp-32], 0
  jne .L1174
  .L1170x:
  mov rax, 0
  jmp .L1175
  .L1174:
  call rt_trap_impossible
  .L1175:
  .L1171:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_familyIndexed
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_familyIndexed:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1176:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataCtors
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_anyCtorIndexed
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorFamilyTable_lam1179
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorFamilyTable_lam1179:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorName
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorType
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_explicitPiArity
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorFamilyTable_lam1178
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorFamilyTable_lam1178:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataName
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_familyIndexed
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_Bool_x46_not
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorFamilyTable_lam1179_1]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataCtors
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorFamilyTable
vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorFamilyTable:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1177:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_ctorFamilyTable_lam1178_1]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDatas
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.section .note.GNU-stack,"",@progbits
