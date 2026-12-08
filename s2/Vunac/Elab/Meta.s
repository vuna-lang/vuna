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
  .quad 4
  .ascii "Type"
.Llit_4:
  .quad 5
  .ascii "Dict_"
.Llit_5:
  .quad 7
  .ascii "MkDict_"
.Llit_6:
  .quad 4
  .ascii "_ctx"
.Llit_7:
  .quad 5
  .ascii "_dctx"
.Llit_8:
  .quad 1
  .ascii "x"
.Llit_9:
  .quad 2
  .ascii "_f"
.Llit_10:
  .quad 9
  .ascii "bi_eq_str"
.Llit_11:
  .quad 9
  .ascii "bi_eq_int"
.Llit_12:
  .quad 22
  .ascii "vuna.counter.meta.zonk"
.Llit_13:
  .quad 2
  .ascii "ty"
.Llit_14:
  .quad 4
  .ascii "kind"
.Llit_15:
  .quad 1
  .ascii "_"
.section .text
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_hasNoExplicitPiFuel
vuna_Vunac_x46_Elab_x46_Meta_x46_hasNoExplicitPiFuel:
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
  call vuna_Vunac_x46_Elab_x46_Types_x46_forceVal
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
  call vuna_Vunac_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_applyClosure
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
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_hasNoExplicitPi
vuna_Vunac_x46_Elab_x46_Meta_x46_hasNoExplicitPi:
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
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_hasNoExplicitPiFuel
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_zipTeleRigs
vuna_Vunac_x46_Elab_x46_Meta_x46_zipTeleRigs:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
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
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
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
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_zipTeleRigs
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L12
  .L11:
  cmp qword ptr [rbp-72], 0
  jne .L13
  .L11x:
  lea rax, [rip + rt_zero_ctor]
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
  lea rax, [rip + rt_zero_ctor]
  jmp .L16
  .L15:
  call rt_trap_impossible
  .L16:
  .L10:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_nullaryCtorTerm
vuna_Vunac_x46_Elab_x46_Meta_x46_nullaryCtorTerm:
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
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorTelescope
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L18
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorName
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorTelescope
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_zipTeleRigs
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-72]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L19
  .L18:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorName
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L19:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_boolCtorValue
vuna_Vunac_x46_Elab_x46_Meta_x46_boolCtorValue:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L20:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_boolTrueCtor]
  call rt_str_eq
  test rax, rax
  je .L21
  mov rax, 1
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L22
  .L21:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_boolFalseCtor]
  call rt_str_eq
  test rax, rax
  je .L23
  mov rax, 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L24
  .L23:
  lea rax, [rip + rt_zero_ctor]
  .L24:
  .L22:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_boolCtorTerm
vuna_Vunac_x46_Elab_x46_Meta_x46_boolCtorTerm:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L25:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_boolCtorValue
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
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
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
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L31
  .L30:
  mov rax, 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L31:
  jmp .L29
  .L28:
  call rt_trap_impossible
  .L29:
  .L27:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_lookupSpanPair
vuna_Vunac_x46_Elab_x46_Meta_x46_lookupSpanPair:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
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
  mov rdx, rax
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
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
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
  lea rax, [rip + rt_zero_ctor]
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
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_metaSpanOf
vuna_Vunac_x46_Elab_x46_Meta_x46_metaSpanOf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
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
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecMetaSpans
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_lookupSpanPair
  .L42:
  lea rax, [rip + rt_zero_ctor]
  .L43:
  .L41:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_convEc
vuna_Vunac_x46_Elab_x46_Meta_x46_convEc:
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
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecDefTbl
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecSolsP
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
  mov r8, rax
  call vuna_Vunac_x46_Core_x46_Conv_x46_conv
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
  call vuna_Vunac_x46_Elab_x46_Meta_x46_metaSpanOf
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L47
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  mov rsi, [rbp-104]
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_withFallbackSpan
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L48
  .L47:
  cmp qword ptr [rbp-120], 0
  jne .L49
  .L47x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_metaSpanOf
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L51
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  mov rsi, [rbp-104]
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_withFallbackSpan
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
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
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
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
  call vuna_Vunac_x46_Core_x46_Term_x46_solsList
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecPutSols
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L56
  .L55:
  call rt_trap_impossible
  .L56:
  .L46:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_memMetaId
vuna_Vunac_x46_Elab_x46_Meta_x46_memMetaId:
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
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll_lam79
vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll_lam79:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  mov qword ptr [rbp-16], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_caseAltBody
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll_lam86
vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll_lam86:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov qword ptr [rbp-24], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll_lam89
vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll_lam89:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov qword ptr [rbp-24], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll_lam92
vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll_lam92:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov qword ptr [rbp-24], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll
vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll:
  push rbp
  mov rbp, rsp
  sub rsp, 688
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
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
  call vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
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
  lea rax, [rip + rt_zero_ctor]
  jmp .L68
  .L67:
  cmp qword ptr [rbp-32], 16
  jne .L69
  .L67x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L70
  .L69:
  cmp qword ptr [rbp-32], 13
  jne .L71
  .L69x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L72
  .L71:
  cmp qword ptr [rbp-32], 18
  jne .L73
  .L71x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L74
  .L73:
  cmp qword ptr [rbp-32], 12
  jne .L75
  .L73x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L76
  .L75:
  cmp qword ptr [rbp-32], 9
  jne .L77
  .L75x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll_lam79_1]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, rax
  mov qword ptr [rbp-168], 0
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L77:
  cmp qword ptr [rbp-32], 11
  jne .L80
  .L77x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L80:
  cmp qword ptr [rbp-32], 10
  jne .L82
  .L80x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov rax, [rbp-240]
  mov qword ptr [rbp-16], rax
  jmp .L64
  .L82:
  cmp qword ptr [rbp-32], 17
  jne .L84
  .L82x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-288], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll_lam86_1]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMap
  .L84:
  cmp qword ptr [rbp-32], 8
  jne .L87
  .L84x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-320], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll_lam89_1]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMap
  .L87:
  cmp qword ptr [rbp-32], 7
  jne .L90
  .L87x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-352], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll_lam92_1]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMap
  .L90:
  cmp qword ptr [rbp-32], 6
  jne .L93
  .L90x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L93:
  cmp qword ptr [rbp-32], 5
  jne .L95
  .L93x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-472], rax
  cmp qword ptr [rbp-472], 1
  jne .L97
  mov rdx, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-488]
  mov rax, [rdx+8]
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-504]
  mov qword ptr [rbp-504], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAllMaybe
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAllMaybe
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rsi, rax
  mov qword ptr [rbp-528], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  jmp .L98
  .L97:
  cmp qword ptr [rbp-472], 0
  jne .L99
  .L97x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L100
  .L99:
  call rt_trap_impossible
  .L100:
  .L98:
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-456]
  mov qword ptr [rbp-456], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L95:
  cmp qword ptr [rbp-32], 4
  jne .L101
  .L95x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-584]
  mov qword ptr [rbp-584], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll
  mov qword ptr [rbp-600], rax
  mov rdi, [rbp-592]
  mov qword ptr [rbp-592], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L101:
  cmp qword ptr [rbp-32], 3
  jne .L103
  .L101x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L104
  .L103:
  cmp qword ptr [rbp-32], 2
  jne .L105
  .L103x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L106
  .L105:
  cmp qword ptr [rbp-32], 0
  jne .L107
  .L105x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  lea rax, [rip + rt_zero_ctor]
  jmp .L108
  .L107:
  cmp qword ptr [rbp-32], 1
  jne .L109
  .L107x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-664], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-672], rax
  call rt_alloc32
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-664]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-680], 0
  jmp .L110
  .L109:
  call rt_trap_impossible
  .L110:
  .L108:
  .L106:
  .L104:
  .L102:
  .L96:
  .L94:
  .L91:
  .L88:
  .L85:
  .L83:
  .L81:
  .L78:
  .L76:
  .L74:
  .L72:
  .L70:
  .L68:
  .L66:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAllMaybe
vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAllMaybe:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  .L111:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L112
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll
  .L112:
  cmp qword ptr [rbp-32], 0
  jne .L114
  .L112x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L115
  .L114:
  call rt_trap_impossible
  .L115:
  .L113:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime_lam131
vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime_lam131:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  mov qword ptr [rbp-16], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_caseAltBody
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime_lam138
vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime_lam138:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_rigIsErased
  test rax, rax
  je .L139
  lea rax, [rip + rt_zero_ctor]
  jmp .L140
  .L139:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime
  .L140:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime_lam143
vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime_lam143:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_rigIsErased
  test rax, rax
  je .L144
  lea rax, [rip + rt_zero_ctor]
  jmp .L145
  .L144:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime
  .L145:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime_lam148
vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime_lam148:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_rigIsErased
  test rax, rax
  je .L149
  lea rax, [rip + rt_zero_ctor]
  jmp .L150
  .L149:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime
  .L150:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime
vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime:
  push rbp
  mov rbp, rsp
  sub rsp, 592
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  .L116:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 15
  jne .L117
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
  call vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L117:
  cmp qword ptr [rbp-32], 14
  jne .L119
  .L117x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L120
  .L119:
  cmp qword ptr [rbp-32], 16
  jne .L121
  .L119x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L122
  .L121:
  cmp qword ptr [rbp-32], 13
  jne .L123
  .L121x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L124
  .L123:
  cmp qword ptr [rbp-32], 18
  jne .L125
  .L123x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L126
  .L125:
  cmp qword ptr [rbp-32], 12
  jne .L127
  .L125x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L128
  .L127:
  cmp qword ptr [rbp-32], 9
  jne .L129
  .L127x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime_lam131_1]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, rax
  mov qword ptr [rbp-168], 0
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L129:
  cmp qword ptr [rbp-32], 11
  jne .L132
  .L129x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L132:
  cmp qword ptr [rbp-32], 10
  jne .L134
  .L132x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov rax, [rbp-240]
  mov qword ptr [rbp-16], rax
  jmp .L116
  .L134:
  cmp qword ptr [rbp-32], 17
  jne .L136
  .L134x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-288], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime_lam138_1]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMap
  .L136:
  cmp qword ptr [rbp-32], 8
  jne .L141
  .L136x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-320], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime_lam143_1]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMap
  .L141:
  cmp qword ptr [rbp-32], 7
  jne .L146
  .L141x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-352], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime_lam148_1]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMap
  .L146:
  cmp qword ptr [rbp-32], 6
  jne .L151
  .L146x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-392]
  call vuna_Vunac_x46_Core_x46_Term_x46_rigIsErased
  test rax, rax
  je .L153
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-16], rax
  jmp .L116
  .L153:
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L151:
  cmp qword ptr [rbp-32], 5
  jne .L155
  .L151x:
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
  jmp .L116
  .L155:
  cmp qword ptr [rbp-32], 4
  jne .L157
  .L155x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-488]
  mov qword ptr [rbp-488], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-496]
  mov qword ptr [rbp-496], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L157:
  cmp qword ptr [rbp-32], 3
  jne .L159
  .L157x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L160
  .L159:
  cmp qword ptr [rbp-32], 2
  jne .L161
  .L159x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L162
  .L161:
  cmp qword ptr [rbp-32], 0
  jne .L163
  .L161x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  lea rax, [rip + rt_zero_ctor]
  jmp .L164
  .L163:
  cmp qword ptr [rbp-32], 1
  jne .L165
  .L163x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-568], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-576], rax
  call rt_alloc32
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-568]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdx, [rbp-584]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-584], 0
  jmp .L166
  .L165:
  call rt_trap_impossible
  .L166:
  .L164:
  .L162:
  .L160:
  .L158:
  .L156:
  .L152:
  .L147:
  .L142:
  .L137:
  .L135:
  .L133:
  .L130:
  .L128:
  .L126:
  .L124:
  .L122:
  .L120:
  .L118:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_relevantMetas_lam168
vuna_Vunac_x46_Elab_x46_Meta_x46_relevantMetas_lam168:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasRuntime
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Elab_x46_Meta_x46_termMetasAll
vuna_gv_Vunac_x46_Elab_x46_Meta_x46_termMetasAll:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_termMetasAll
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_relevantMetas_lam169
vuna_Vunac_x46_Elab_x46_Meta_x46_relevantMetas_lam169:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Meta_x46_termMetasAll_1]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Types_x46_dtCtorType_1]
  mov qword ptr [rbp-32], rax
  mov rdi, rsi
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDataCtors
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMap
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_relevantMetas
vuna_Vunac_x46_Elab_x46_Meta_x46_relevantMetas:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L167:
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_relevantMetas_lam168_1]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecDefs
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_relevantMetas_lam169_1]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecDatas
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_maxInt
vuna_Vunac_x46_Elab_x46_Meta_x46_maxInt:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L170:
  cmp rdi, rsi
  jl .L171
  .L170x:
  mov rax, rdi
  jmp .L172
  .L171:
  mov rax, rsi
  .L172:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_globalLookup
vuna_Vunac_x46_Elab_x46_Meta_x46_globalLookup:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L173:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L174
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
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  call rt_str_eq
  test rax, rax
  je .L176
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L177
  .L176:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L173
  .L177:
  jmp .L175
  .L174:
  cmp qword ptr [rbp-40], 0
  jne .L178
  .L174x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L179
  .L178:
  call rt_trap_impossible
  .L179:
  .L175:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_globalsLookup
vuna_Vunac_x46_Elab_x46_Meta_x46_globalsLookup:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L180:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecGlobalsTbl
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L181
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L182
  .L181:
  cmp qword ptr [rbp-80], 0
  jne .L183
  .L181x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx+120]
  test rax, rax
  je .L185
  lea rax, [rip + rt_zero_ctor]
  jmp .L186
  .L185:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_globalLookup
  .L186:
  jmp .L184
  .L183:
  call rt_trap_impossible
  .L184:
  .L182:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_globalsTableOf
vuna_Vunac_x46_Elab_x46_Meta_x46_globalsTableOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L187:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_insertAll
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_collectSigsInto
vuna_Vunac_x46_Elab_x46_Meta_x46_collectSigsInto:
  push rbp
  mov rbp, rsp
  sub rsp, 624
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-624], 0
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
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L188:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L189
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
  cmp qword ptr [rbp-104], 2
  jne .L191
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
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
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
  call vuna_Vunac_x46_Elab_x46_Meta_x46_collectSigOne
  add rsp, 32
  jmp .L192
  .L191:
  cmp qword ptr [rbp-104], 1
  jne .L193
  .L191x:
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
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  push rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  push rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  push rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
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
  call vuna_Vunac_x46_Elab_x46_Meta_x46_collectSigOne
  add rsp, 32
  jmp .L194
  .L193:
  cmp qword ptr [rbp-104], 3
  jne .L195
  .L193x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rdx, [rbp-96]
  mov rax, [rdx+24]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-328]
  call vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_redeclareBannedName
  test rax, rax
  je .L197
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 42
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rsi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L197:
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
  jmp .L188
  .L195:
  cmp qword ptr [rbp-104], 0
  jne .L199
  .L195x:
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
  jmp .L188
  .L199:
  cmp qword ptr [rbp-104], 4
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
  jmp .L188
  .L201:
  cmp qword ptr [rbp-104], 5
  jne .L203
  .L201x:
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
  jmp .L188
  .L203:
  cmp qword ptr [rbp-104], 6
  jne .L205
  .L203x:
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
  jmp .L188
  .L205:
  call rt_trap_impossible
  .L206:
  .L204:
  .L202:
  .L200:
  .L196:
  .L194:
  .L192:
  jmp .L190
  .L189:
  cmp qword ptr [rbp-72], 0
  jne .L207
  .L189x:
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-608], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rdx, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-616], 0
  jmp .L208
  .L207:
  call rt_trap_impossible
  .L208:
  .L190:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_collectSigOne
vuna_Vunac_x46_Elab_x46_Meta_x46_collectSigOne:
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-384], 0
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
  .L209:
  mov rdi, [rbp-56]
  call vuna_Vunac_x46_Elab_x46_BuiltinEnv_x46_redeclareBannedName
  test rax, rax
  je .L210
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 42
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L210:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov rsi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rdx, [rbp-56]
  mov rcx, [rbp-40]
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L212
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 51
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L212:
  mov rax, [rbp-16]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-192], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov qword ptr [rbp-200], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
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
  mov r8, rax
  mov qword ptr [rbp-232], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Elab_x46_Sig_x46_modulePrefixOf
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
  call vuna_Vunac_x46_Elab_x46_Sig_x46_quantifyTopSigCtxCachedKinds
  add rsp, 16
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-328], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rcx, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov r8, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_collectSigsInto
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_collectSigs
vuna_Vunac_x46_Elab_x46_Meta_x46_collectSigs:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L214:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Sig_x46_definedNames
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Sig_x46_qualifiedBannedTbl
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Sig_x46_topQuantBanned
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Sig_x46_dataParamKindTbl
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov qword ptr [rbp-80], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-104], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rcx, [rbp-104]
  mov r8, [rbp-112]
  mov r9, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_collectSigsInto
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_collectDataDecls
vuna_Vunac_x46_Elab_x46_Meta_x46_collectDataDecls:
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
  .L215:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L216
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
  jne .L218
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
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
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
  mov qword ptr [rbp-184], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  jmp .L215
  .L218:
  cmp qword ptr [rbp-72], 4
  jne .L220
  .L218x:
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
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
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
  mov qword ptr [rbp-288], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  jmp .L215
  .L220:
  cmp qword ptr [rbp-72], 1
  jne .L222
  .L220x:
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
  jmp .L215
  .L222:
  cmp qword ptr [rbp-72], 2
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
  jmp .L215
  .L224:
  cmp qword ptr [rbp-72], 3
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
  jmp .L215
  .L226:
  cmp qword ptr [rbp-72], 5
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
  jmp .L215
  .L228:
  cmp qword ptr [rbp-72], 6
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
  jmp .L215
  .L230:
  call rt_trap_impossible
  .L231:
  .L229:
  .L227:
  .L225:
  .L223:
  .L221:
  .L219:
  jmp .L217
  .L216:
  cmp qword ptr [rbp-40], 0
  jne .L232
  .L216x:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_reverse
  .L232:
  call rt_trap_impossible
  .L233:
  .L217:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_nonEmpty
vuna_Vunac_x46_Elab_x46_Meta_x46_nonEmpty:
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
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_kindDomainWellFormed
vuna_Vunac_x46_Elab_x46_Meta_x46_kindDomainWellFormed:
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
  call vuna_Vunac_x46_Elab_x46_Meta_x46_kindDomainWellFormed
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
  mov rdi, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_levelToInt
  mov qword ptr [rbp-88], rax
  mov rax, 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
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
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_kindWellFormed
vuna_Vunac_x46_Elab_x46_Meta_x46_kindWellFormed:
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
  mov rdi, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_levelToInt
  mov qword ptr [rbp-48], rax
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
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
  call vuna_Vunac_x46_Elab_x46_Meta_x46_kindDomainWellFormed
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
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_splitKind
vuna_Vunac_x46_Elab_x46_Meta_x46_splitKind:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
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
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_splitKind
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L255
  .L254:
  lea rax, [rip + rt_zero_ctor]
  .L255:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_dtDataLookup
vuna_Vunac_x46_Elab_x46_Meta_x46_dtDataLookup:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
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
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDataName
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L259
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
  lea rax, [rip + rt_zero_ctor]
  jmp .L262
  .L261:
  call rt_trap_impossible
  .L262:
  .L258:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_dtDataLookupEc
vuna_Vunac_x46_Elab_x46_Meta_x46_dtDataLookupEc:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L263:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecDataTbl
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L264
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L265
  .L264:
  cmp qword ptr [rbp-72], 0
  jne .L266
  .L264x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecDatas
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_dtDataLookup
  .L266:
  call rt_trap_impossible
  .L267:
  .L265:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_findCtorIn
vuna_Vunac_x46_Elab_x46_Meta_x46_findCtorIn:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L268:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L269
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorName
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L271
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
  jmp .L272
  .L271:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L268
  .L272:
  jmp .L270
  .L269:
  cmp qword ptr [rbp-40], 0
  jne .L273
  .L269x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L274
  .L273:
  call rt_trap_impossible
  .L274:
  .L270:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_dtCtorLookup
vuna_Vunac_x46_Elab_x46_Meta_x46_dtCtorLookup:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L275:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L276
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
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDataCtors
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_findCtorIn
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L278
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L279
  .L278:
  cmp qword ptr [rbp-88], 0
  jne .L280
  .L278x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L275
  .L280:
  call rt_trap_impossible
  .L281:
  .L279:
  jmp .L277
  .L276:
  cmp qword ptr [rbp-40], 0
  jne .L282
  .L276x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L283
  .L282:
  call rt_trap_impossible
  .L283:
  .L277:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_dtCtorLookupEc
vuna_Vunac_x46_Elab_x46_Meta_x46_dtCtorLookupEc:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L284:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecCtorTbl
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_lookup
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isDataFamilyName
vuna_Vunac_x46_Elab_x46_Meta_x46_isDataFamilyName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L285:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_dtDataLookupEc
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L286
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L287
  .L286:
  cmp qword ptr [rbp-40], 0
  jne .L288
  .L286x:
  mov rax, 0
  jmp .L289
  .L288:
  call rt_trap_impossible
  .L289:
  .L287:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeLevelGlobal
vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeLevelGlobal:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L290:
  mov rdi, [rbp-32]
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_globalsLookup
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L291
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_kindWellFormed
  .L291:
  cmp qword ptr [rbp-48], 0
  jne .L293
  .L291x:
  mov rax, 0
  jmp .L294
  .L293:
  call rt_trap_impossible
  .L294:
  .L292:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeName
vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L295:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeLevelGlobal
  test rax, rax
  je .L296
  mov rax, 1
  jmp .L297
  .L296:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_isDataFamilyName
  .L297:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_dataShortNameOf
vuna_Vunac_x46_Elab_x46_Meta_x46_dataShortNameOf:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L298:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Loc_x46_lastSeg
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_typeNameOfDualCtor
vuna_Vunac_x46_Elab_x46_Meta_x46_typeNameOfDualCtor:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L299:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Loc_x46_prefixOfName
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L300
  lea rax, [rip + rt_zero_ctor]
  jmp .L301
  .L300:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Loc_x46_prefixOfName
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_dataShortNameOf
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Loc_x46_lastSeg
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L302
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_dtDataLookupEc
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L304
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rax, [rbp-48]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L305
  .L304:
  cmp qword ptr [rbp-80], 0
  jne .L306
  .L304x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L307
  .L306:
  call rt_trap_impossible
  .L307:
  .L305:
  jmp .L303
  .L302:
  lea rax, [rip + rt_zero_ctor]
  .L303:
  .L301:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_ctorFamilyNameOf
vuna_Vunac_x46_Elab_x46_Meta_x46_ctorFamilyNameOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L308:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_dtCtorLookupEc
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L309
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorFamily
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L310
  .L309:
  cmp qword ptr [rbp-40], 0
  jne .L311
  .L309x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L312
  .L311:
  call rt_trap_impossible
  .L312:
  .L310:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_expectedFamilyOfFuel
vuna_Vunac_x46_Elab_x46_Meta_x46_expectedFamilyOfFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 416
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L313:
  test rbx, rbx
  jg .L314
  .L313x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L315
  .L314:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 13
  jne .L316
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L317
  .L316:
  cmp qword ptr [rbp-56], 12
  jne .L318
  .L316x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  lea rax, [rip + rt_zero_ctor]
  jmp .L319
  .L318:
  cmp qword ptr [rbp-56], 11
  jne .L320
  .L318x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L321
  .L320:
  cmp qword ptr [rbp-56], 10
  jne .L322
  .L320x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L323
  .L322:
  cmp qword ptr [rbp-56], 14
  jne .L324
  .L322x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L325
  .L324:
  cmp qword ptr [rbp-56], 9
  jne .L326
  .L324x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L327
  .L326:
  cmp qword ptr [rbp-56], 8
  jne .L328
  .L326x:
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
  lea rax, [rip + rt_zero_ctor]
  jmp .L329
  .L328:
  cmp qword ptr [rbp-56], 7
  jne .L330
  .L328x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  lea rax, [rip + rt_zero_ctor]
  jmp .L331
  .L330:
  cmp qword ptr [rbp-56], 6
  jne .L332
  .L330x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  lea rax, [rip + rt_zero_ctor]
  jmp .L333
  .L332:
  cmp qword ptr [rbp-56], 5
  jne .L334
  .L332x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  lea rax, [rip + rt_zero_ctor]
  jmp .L335
  .L334:
  cmp qword ptr [rbp-56], 4
  jne .L336
  .L334x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  lea rax, [rip + rt_zero_ctor]
  jmp .L337
  .L336:
  cmp qword ptr [rbp-56], 3
  jne .L338
  .L336x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  cmp qword ptr [rbp-248], 1
  jne .L340
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rax, [rdx+16]
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  jmp .L341
  .L340:
  lea rax, [rip + rt_zero_ctor]
  .L341:
  jmp .L339
  .L338:
  cmp qword ptr [rbp-56], 2
  jne .L342
  .L338x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  lea rax, [rip + rt_zero_ctor]
  jmp .L343
  .L342:
  cmp qword ptr [rbp-56], 0
  jne .L344
  .L342x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L345
  .L344:
  cmp qword ptr [rbp-56], 1
  jne .L346
  .L344x:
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
  mov qword ptr [rbp-352], rax
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-360], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-368], rax
  mov rax, 0
  mov qword ptr [rbp-376], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-384], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-368]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-400], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-360]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-32], rax
  jmp .L313
  .L346:
  call rt_trap_impossible
  .L347:
  .L345:
  .L343:
  .L339:
  .L337:
  .L335:
  .L333:
  .L331:
  .L329:
  .L327:
  .L325:
  .L323:
  .L321:
  .L319:
  .L317:
  .L315:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_expectedFamilyOf
vuna_Vunac_x46_Elab_x46_Meta_x46_expectedFamilyOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L348:
  mov rdi, 64
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_expectedFamilyOfFuel
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_overCandidatesText
vuna_Vunac_x46_Elab_x46_Meta_x46_overCandidatesText:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L349:
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Frontend_x46_Ast_x46_ctorDisplayName_1]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_join
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_dualFamilyOf
vuna_Vunac_x46_Elab_x46_Meta_x46_dualFamilyOf:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L350:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L351
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_dtCtorLookupEc
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L353
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorFamily
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_dataShortNameOf
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L355
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorFamily
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L356
  .L355:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L350
  .L356:
  jmp .L354
  .L353:
  cmp qword ptr [rbp-80], 0
  jne .L357
  .L353x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L350
  .L357:
  call rt_trap_impossible
  .L358:
  .L354:
  jmp .L352
  .L351:
  cmp qword ptr [rbp-48], 0
  jne .L359
  .L351x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L360
  .L359:
  call rt_trap_impossible
  .L360:
  .L352:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_ctorFamilyIs
vuna_Vunac_x46_Elab_x46_Meta_x46_ctorFamilyIs:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L361:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_ctorFamilyNameOf
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L362
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L362:
  cmp qword ptr [rbp-48], 0
  jne .L364
  .L362x:
  mov rax, 0
  jmp .L365
  .L364:
  call rt_trap_impossible
  .L365:
  .L363:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_candidatesInFamily_lam369
vuna_Vunac_x46_Elab_x46_Meta_x46_candidatesInFamily_lam369:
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
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_ctorFamilyIs
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_candidatesInFamily
vuna_Vunac_x46_Elab_x46_Meta_x46_candidatesInFamily:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L366:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L367
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Meta_x46_candidatesInFamily_lam369]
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
  mov qword ptr [rbp-72], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_filter
  .L367:
  cmp qword ptr [rbp-48], 0
  jne .L370
  .L367x:
  mov rax, [rbp-32]
  jmp .L371
  .L370:
  call rt_trap_impossible
  .L371:
  .L368:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_defaultOrOver
vuna_Vunac_x46_Elab_x46_Meta_x46_defaultOrOver:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L372:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L373
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L375
  mov rax, [rbp-64]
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
  jmp .L376
  .L375:
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_overCandidatesText
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 83
  mov rax, [rbp-120]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-144], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_overCandidatesText
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-144]
  mov rdx, [rbp-152]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr2
  .L376:
  jmp .L374
  .L373:
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_overCandidatesText
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 83
  mov rax, [rbp-176]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-200], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_overCandidatesText
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-200]
  mov rdx, [rbp-208]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr2
  .L374:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_resolveOverCtorGo
vuna_Vunac_x46_Elab_x46_Meta_x46_resolveOverCtorGo:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L377:
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L378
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
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-104]
  mov rdx, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_candidatesInFamily
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L380
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-128]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 0
  jne .L382
  mov rax, [rbp-144]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L383
  .L382:
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_overCandidatesText
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 83
  mov rax, [rbp-200]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-224], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_overCandidatesText
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-224]
  mov rdx, [rbp-232]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr2
  .L383:
  jmp .L381
  .L380:
  mov rax, [rbp-24]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_overCandidatesText
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 83
  mov rax, [rbp-256]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-280], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_overCandidatesText
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-248]
  mov rsi, [rbp-280]
  mov rdx, [rbp-288]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr2
  .L381:
  jmp .L379
  .L378:
  cmp qword ptr [rbp-64], 0
  jne .L384
  .L378x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_defaultOrOver
  .L384:
  call rt_trap_impossible
  .L385:
  .L379:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_typeHeadLookup
vuna_Vunac_x46_Elab_x46_Meta_x46_typeHeadLookup:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L386:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_dtDataLookupEc
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L387
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDataKind
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L388
  .L387:
  cmp qword ptr [rbp-48], 0
  jne .L389
  .L387x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeLevelGlobal
  test rax, rax
  je .L391
  mov rdi, [rbp-32]
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_globalsLookup
  .L391:
  lea rax, [rip + rt_zero_ctor]
  .L392:
  jmp .L390
  .L389:
  call rt_trap_impossible
  .L390:
  .L388:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_typeLookup
vuna_Vunac_x46_Elab_x46_Meta_x46_typeLookup:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L393:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_typeHeadLookup
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_valueLookup
vuna_Vunac_x46_Elab_x46_Meta_x46_valueLookup:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L394:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_dtCtorLookupEc
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L395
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
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L396
  .L395:
  cmp qword ptr [rbp-48], 0
  jne .L397
  .L395x:
  mov rdi, [rbp-32]
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_globalsLookup
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L399
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-136], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L400
  .L399:
  cmp qword ptr [rbp-104], 0
  jne .L401
  .L399x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L402
  .L401:
  call rt_trap_impossible
  .L402:
  .L400:
  jmp .L398
  .L397:
  call rt_trap_impossible
  .L398:
  .L396:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_teleOf
vuna_Vunac_x46_Elab_x46_Meta_x46_teleOf:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L403:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 4
  jne .L404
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
  mov rdi, rax
  mov qword ptr [rbp-96], 0
  call rt_nat_to_int
  mov qword ptr [rbp-104], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-112], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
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
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, rax
  mov qword ptr [rbp-216], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_teleOf
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  jmp .L405
  .L404:
  lea rax, [rip + rt_zero_ctor]
  .L405:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_teleOfType
vuna_Vunac_x46_Elab_x46_Meta_x46_teleOfType:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L406:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_teleOf
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_zonkFuelMax
vuna_Vunac_x46_Elab_x46_Meta_x46_zonkFuelMax:
  mov rax, 1000000
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_prependFamParams
vuna_Vunac_x46_Elab_x46_Meta_x46_prependFamParams:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L407:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 4
  jne .L408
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
  jne .L410
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-120], rax
  mov rax, 1
  mov qword ptr [rbp-128], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_prependFamParams
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_detachedNodeRef
  mov qword ptr [rbp-184], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L411
  .L410:
  mov rax, [rbp-24]
  .L411:
  jmp .L409
  .L408:
  mov rax, [rbp-24]
  .L409:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_dropParams
vuna_Vunac_x46_Elab_x46_Meta_x46_dropParams:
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
  .L412:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L413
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
  jmp .L412
  .L413:
  mov rax, [rbp-16]
  .L414:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_ctorGlobals
vuna_Vunac_x46_Elab_x46_Meta_x46_ctorGlobals:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L415:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L416
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorName
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorType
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
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_ctorGlobals
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L417
  .L416:
  cmp qword ptr [rbp-32], 0
  jne .L418
  .L416x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L419
  .L418:
  call rt_trap_impossible
  .L419:
  .L417:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_lookupDataHead
vuna_Vunac_x46_Elab_x46_Meta_x46_lookupDataHead:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L420:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L421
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
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L423
  mov rax, [rbp-48]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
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
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L424
  .L423:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L420
  .L424:
  jmp .L422
  .L421:
  cmp qword ptr [rbp-40], 0
  jne .L425
  .L421x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L426
  .L425:
  call rt_trap_impossible
  .L426:
  .L422:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_dictTypeName
vuna_Vunac_x46_Elab_x46_Meta_x46_dictTypeName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L427:
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_dictCtorName
vuna_Vunac_x46_Elab_x46_Meta_x46_dictCtorName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L428:
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_leadingImplicitCount
vuna_Vunac_x46_Elab_x46_Meta_x46_leadingImplicitCount:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L429:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L430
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
  je .L432
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_leadingImplicitCount
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L432:
  mov rax, 0
  .L433:
  jmp .L431
  .L430:
  mov rax, 0
  .L431:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_prependSigDictsGo
vuna_Vunac_x46_Elab_x46_Meta_x46_prependSigDictsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L434:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L435
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L437
  mov rsi, [rbp-96]
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov r11, [rdi]
  call r11
  jmp .L438
  .L437:
  sub rsp, 8
  mov rax, [rbp-96]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-88]
  call rt_apply
  add rsp, 16
  .L438:
  mov qword ptr [rbp-104], rax
  mov rax, 1
  mov qword ptr [rbp-112], rax
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rax, 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-40]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov rdx, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_shift
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-168], rax
  mov rdi, 0
  mov rsi, 1
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_shift
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-40]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-48]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rcx, [rbp-192]
  mov r8, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_prependSigDictsGo
  mov qword ptr [rbp-208], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  jmp .L436
  .L435:
  cmp qword ptr [rbp-64], 0
  jne .L439
  .L435x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L440
  .L439:
  call rt_trap_impossible
  .L440:
  .L436:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_prependSigDicts
vuna_Vunac_x46_Elab_x46_Meta_x46_prependSigDicts:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .p2align 4
  .L441:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, 0
  mov r8, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_prependSigDictsGo
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_insertSigDictsRev
vuna_Vunac_x46_Elab_x46_Meta_x46_insertSigDictsRev:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov r12, rcx
  mov rbx, r8
  .L442:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L443
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-96], rax
  mov rax, r12
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L445
  mov rsi, [rbp-104]
  mov rdi, [rbp-96]
  mov r11, [rdi]
  call r11
  jmp .L446
  .L445:
  sub rsp, 8
  mov rax, [rbp-104]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-96]
  call rt_apply
  add rsp, 16
  .L446:
  mov qword ptr [rbp-112], rax
  mov r11, rbx
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov rsi, r11
  mov rdx, [rbp-128]
  mov rcx, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_insertDictBinder
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], rax
  sub r12, 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rax
  jmp .L442
  .L443:
  cmp qword ptr [rbp-64], 0
  jne .L447
  .L443x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L448
  .L447:
  call rt_trap_impossible
  .L448:
  .L444:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_insertSigDictsNamed
vuna_Vunac_x46_Elab_x46_Meta_x46_insertSigDictsNamed:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L449:
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L450
  mov rax, [rbp-24]
  jmp .L451
  .L450:
  mov rax, [rbp-40]
  test rax, rax
  jg .L452
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, 0
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_prependSigDicts
  .L452:
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-96], rax
  mov rax, 1
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  sub rax, 1
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, [rbp-112]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_insertSigDictsRev
  .L451:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_sigDictName
vuna_Vunac_x46_Elab_x46_Meta_x46_sigDictName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L454:
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_gv_Vunac_x46_Elab_x46_Meta_x46_insertSigDictsNamed
vuna_gv_Vunac_x46_Elab_x46_Meta_x46_insertSigDictsNamed:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  mov rcx, r8
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_insertSigDictsNamed
.globl vuna_gv_Vunac_x46_Elab_x46_Meta_x46_sigDictName
vuna_gv_Vunac_x46_Elab_x46_Meta_x46_sigDictName:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_sigDictName
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_insertSigDicts
vuna_Vunac_x46_Elab_x46_Meta_x46_insertSigDicts:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Meta_x46_insertSigDictsNamed_4]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Meta_x46_sigDictName_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L455
  mov rsi, [rbp-24]
  mov rdi, [rbp-16]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L455:
  sub rsp, 8
  mov rax, [rbp-24]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-16]
  call rt_apply
  add rsp, 16
  .L456:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_localSigDictName
vuna_Vunac_x46_Elab_x46_Meta_x46_localSigDictName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L457:
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov r11, [rbp-24]
  add rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_leadingImplicitCtxGo
vuna_Vunac_x46_Elab_x46_Meta_x46_leadingImplicitCtxGo:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L458:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 4
  jne .L459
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
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  test rax, rax
  je .L461
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_ctxEnv
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  mov rdx, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vunac_x46_Elab_x46_Types_x46_ctxBindValue
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-24], rax
  jmp .L458
  .L461:
  mov rax, [rbp-16]
  .L462:
  jmp .L460
  .L459:
  mov rax, [rbp-16]
  .L460:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_leadingImplicitCtx
vuna_Vunac_x46_Elab_x46_Meta_x46_leadingImplicitCtx:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L463:
  mov rdi, [rip + rt_caf_Vunac_x46_Elab_x46_Types_x46_emptyCtx]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_leadingImplicitCtxGo
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_collectClassDecls
vuna_Vunac_x46_Elab_x46_Meta_x46_collectClassDecls:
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
  .L464:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L465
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
  cmp qword ptr [rbp-72], 5
  jne .L467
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
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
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
  mov qword ptr [rbp-144], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  jmp .L464
  .L467:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L464
  .L465:
  cmp qword ptr [rbp-40], 0
  jne .L469
  .L465x:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_reverse
  .L469:
  call rt_trap_impossible
  .L470:
  .L466:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_collectInstDecls
vuna_Vunac_x46_Elab_x46_Meta_x46_collectInstDecls:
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
  .L471:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L472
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
  jne .L474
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
  call vuna_Vunac_x46_Frontend_x46_Ast_x46_nodeRefSpan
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
  mov qword ptr [rbp-136], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  jmp .L471
  .L474:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L471
  .L472:
  cmp qword ptr [rbp-40], 0
  jne .L476
  .L472x:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_reverse
  .L476:
  call rt_trap_impossible
  .L477:
  .L473:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_methodArgTermsGo
vuna_Vunac_x46_Elab_x46_Meta_x46_methodArgTermsGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L478:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L479
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-80], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov r11, [rbp-40]
  sub r11, 1
  sub r11, rbx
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
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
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
  mov rax, rdx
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
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-240], rax
  mov rax, rbx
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
  mov rcx, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_methodArgTermsGo
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  jmp .L480
  .L479:
  cmp qword ptr [rbp-56], 0
  jne .L481
  .L479x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L482
  .L481:
  call rt_trap_impossible
  .L482:
  .L480:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_methodArgTerms
vuna_Vunac_x46_Elab_x46_Meta_x46_methodArgTerms:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L483:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_methodArgTermsGo
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_methodArgLams
vuna_Vunac_x46_Elab_x46_Meta_x46_methodArgLams:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L484:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L485
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-112], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, [rbp-136]
  mov rdx, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_methodArgLams
  mov qword ptr [rbp-152], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L486
  .L485:
  cmp qword ptr [rbp-48], 0
  jne .L487
  .L485x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L488
  .L487:
  call rt_trap_impossible
  .L488:
  .L486:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_fieldVarName
vuna_Vunac_x46_Elab_x46_Meta_x46_fieldVarName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L489:
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_str_from_int
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_fieldBinderGoGo
vuna_Vunac_x46_Elab_x46_Meta_x46_fieldBinderGoGo:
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
  .L490:
  jmp .L492
  .L491:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], r12
  mov rax, r12
  sub rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_fieldVarName
  mov qword ptr [rbp-64], rax
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-96], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-32], rdx
  mov rbx, [rbp-40]
  mov rax, r12
  mov r12, rax
  .L492:
  test rbx, rbx
  jg .L491
  .L492x:
  mov rdi, [rbp-32]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_reverse
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_fieldBinderGo
vuna_Vunac_x46_Elab_x46_Meta_x46_fieldBinderGo:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L493:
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
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_fieldBinderGoGo
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_fieldBinderNames
vuna_Vunac_x46_Elab_x46_Meta_x46_fieldBinderNames:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L494:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_fieldBinderGo
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_findClassByMethod
vuna_Vunac_x46_Elab_x46_Meta_x46_findClassByMethod:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L495:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L496
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L498
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L499
  .L498:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L495
  .L499:
  jmp .L497
  .L496:
  cmp qword ptr [rbp-40], 0
  jne .L500
  .L496x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L501
  .L500:
  call rt_trap_impossible
  .L501:
  .L497:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_allTeleArgs
vuna_Vunac_x46_Elab_x46_Meta_x46_allTeleArgs:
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
  .L502:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L503
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L505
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
  jl .L507
  xor rax, rax
  mov r11, [rbp-88]
  cmp r11, rbx
  setl al
  jmp .L508
  .L507:
  mov rax, 0
  .L508:
  test rax, rax
  je .L509
  .L508x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L502
  .L509:
  mov rax, 0
  .L510:
  jmp .L506
  .L505:
  mov rax, 0
  .L506:
  jmp .L504
  .L503:
  cmp qword ptr [rbp-40], 0
  jne .L511
  .L503x:
  mov rax, 1
  jmp .L512
  .L511:
  call rt_trap_impossible
  .L512:
  .L504:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isBlanketInstHead
vuna_Vunac_x46_Elab_x46_Meta_x46_isBlanketInstHead:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L513:
  mov rax, [rbp-16]
  test rax, rax
  jg .L514
  mov rax, 0
  jmp .L515
  .L514:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_flattenTaggedApp
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L516
  mov rax, 0
  jmp .L517
  .L516:
  cmp qword ptr [rbp-48], 1
  jne .L518
  .L516x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_nonEmpty
  test rax, rax
  je .L520
  mov rdi, [rbp-16]
  mov rsi, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_allTeleArgs
  .L520:
  mov rax, 0
  .L521:
  jmp .L519
  .L518:
  call rt_trap_impossible
  .L519:
  .L517:
  .L515:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isBlanketInst
vuna_Vunac_x46_Elab_x46_Meta_x46_isBlanketInst:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L522:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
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
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_isBlanketInstHead
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_litEqName
vuna_Vunac_x46_Elab_x46_Meta_x46_litEqName:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L523:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_strTypeName]
  call rt_str_eq
  test rax, rax
  je .L524
  lea rax, [rip + .Llit_10]
  jmp .L525
  .L524:
  lea rax, [rip + .Llit_11]
  .L525:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isStringImplicitDomain
vuna_Vunac_x46_Elab_x46_Meta_x46_isStringImplicitDomain:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L526:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 3
  jne .L527
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L529
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L531
  mov rdi, [rbp-80]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_strTypeName]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L531:
  mov rax, 0
  .L532:
  jmp .L530
  .L529:
  mov rax, 0
  .L530:
  jmp .L528
  .L527:
  mov rax, 0
  .L528:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_implicitBinderRig
vuna_Vunac_x46_Elab_x46_Meta_x46_implicitBinderRig:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L533:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_isStringImplicitDomain
  test rax, rax
  je .L534
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L535
  .L534:
  lea rax, [rip + rt_zero_ctor]
  .L535:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_ctxItemAt
vuna_Vunac_x46_Elab_x46_Meta_x46_ctxItemAt:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L536:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L537
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test rbx, rbx
  jg .L539
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L540
  .L539:
  sub rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L536
  .L540:
  jmp .L538
  .L537:
  cmp qword ptr [rbp-40], 0
  jne .L541
  .L537x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L542
  .L541:
  call rt_trap_impossible
  .L542:
  .L538:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_neutralBinderType
vuna_Vunac_x46_Elab_x46_Meta_x46_neutralBinderType:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  .L543:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ctxDepth
  mov r11, [rbp-32]
  sub rax, r11
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov rbx, rax
  test r11, r11
  jge .L544
  lea rax, [rip + rt_zero_ctor]
  jmp .L545
  .L544:
  test rbx, rbx
  jge .L546
  .L544x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L547
  .L546:
  mov r11, rbx
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdi, r11
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_ctxItemAt
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L548
  lea rax, [rip + rt_zero_ctor]
  jmp .L549
  .L548:
  cmp qword ptr [rbp-88], 1
  jne .L550
  .L548x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-112], rbx
  mov rdi, [rbp-96]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, rbx
  mov rdx, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_varTypeValue
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L551
  .L550:
  call rt_trap_impossible
  .L551:
  .L549:
  .L547:
  .L545:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeLayerSignatureFuel
vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeLayerSignatureFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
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
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L552:
  test rbx, rbx
  jg .L553
  .L552x:
  mov rax, 0
  jmp .L554
  .L553:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L555
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L556
  .L555:
  cmp qword ptr [rbp-40], 1
  jne .L557
  .L555x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-88], rax
  sub rbx, 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  mov rax, 0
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
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-136], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-24], rax
  jmp .L552
  .L557:
  cmp qword ptr [rbp-40], 2
  jne .L559
  .L557x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L560
  .L559:
  cmp qword ptr [rbp-40], 3
  jne .L561
  .L559x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L562
  .L561:
  cmp qword ptr [rbp-40], 4
  jne .L563
  .L561x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L564
  .L563:
  cmp qword ptr [rbp-40], 5
  jne .L565
  .L563x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L566
  .L565:
  cmp qword ptr [rbp-40], 6
  jne .L567
  .L565x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L568
  .L567:
  cmp qword ptr [rbp-40], 7
  jne .L569
  .L567x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L570
  .L569:
  cmp qword ptr [rbp-40], 8
  jne .L571
  .L569x:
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
  jmp .L572
  .L571:
  cmp qword ptr [rbp-40], 9
  jne .L573
  .L571x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L574
  .L573:
  cmp qword ptr [rbp-40], 14
  jne .L575
  .L573x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L576
  .L575:
  cmp qword ptr [rbp-40], 10
  jne .L577
  .L575x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L578
  .L577:
  cmp qword ptr [rbp-40], 11
  jne .L579
  .L577x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L580
  .L579:
  cmp qword ptr [rbp-40], 12
  jne .L581
  .L579x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L582
  .L581:
  cmp qword ptr [rbp-40], 13
  jne .L583
  .L581x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L584
  .L583:
  call rt_trap_impossible
  .L584:
  .L582:
  .L580:
  .L578:
  .L576:
  .L574:
  .L572:
  .L570:
  .L568:
  .L566:
  .L564:
  .L562:
  .L560:
  .L558:
  .L556:
  .L554:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeLayerSignature
vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeLayerSignature:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L585:
  mov rdi, 128
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeLayerSignatureFuel
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeDomainFuel
vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeDomainFuel:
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
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L586:
  test rbx, rbx
  jg .L587
  .L586x:
  mov rax, 0
  jmp .L588
  .L587:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L589
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L590
  .L589:
  cmp qword ptr [rbp-40], 1
  jne .L591
  .L589x:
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
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeDomainFuel
  test rax, rax
  je .L593
  sub rbx, 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov qword ptr [rbp-128], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-136], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-152], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-24], rax
  jmp .L586
  .L593:
  mov rax, 0
  .L594:
  jmp .L592
  .L591:
  cmp qword ptr [rbp-40], 2
  jne .L595
  .L591x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L596
  .L595:
  cmp qword ptr [rbp-40], 3
  jne .L597
  .L595x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L598
  .L597:
  cmp qword ptr [rbp-40], 4
  jne .L599
  .L597x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L600
  .L599:
  cmp qword ptr [rbp-40], 5
  jne .L601
  .L599x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L602
  .L601:
  cmp qword ptr [rbp-40], 6
  jne .L603
  .L601x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L604
  .L603:
  cmp qword ptr [rbp-40], 7
  jne .L605
  .L603x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L606
  .L605:
  cmp qword ptr [rbp-40], 8
  jne .L607
  .L605x:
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
  jmp .L608
  .L607:
  cmp qword ptr [rbp-40], 9
  jne .L609
  .L607x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L610
  .L609:
  cmp qword ptr [rbp-40], 14
  jne .L611
  .L609x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L612
  .L611:
  cmp qword ptr [rbp-40], 10
  jne .L613
  .L611x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L614
  .L613:
  cmp qword ptr [rbp-40], 11
  jne .L615
  .L613x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L616
  .L615:
  cmp qword ptr [rbp-40], 12
  jne .L617
  .L615x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L618
  .L617:
  cmp qword ptr [rbp-40], 13
  jne .L619
  .L617x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L620
  .L619:
  call rt_trap_impossible
  .L620:
  .L618:
  .L616:
  .L614:
  .L612:
  .L610:
  .L608:
  .L606:
  .L604:
  .L602:
  .L600:
  .L598:
  .L596:
  .L592:
  .L590:
  .L588:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeDomain
vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeDomain:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L621:
  mov rdi, 128
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeDomainFuel
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_piBinderRig
vuna_Vunac_x46_Elab_x46_Meta_x46_piBinderRig:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L622:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeDomain
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_rigOfBinder
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_rigOfQty
vuna_Vunac_x46_Elab_x46_Meta_x46_rigOfQty:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L623:
  mov rax, [rbp-16]
  test rax, rax
  je .L624
  mov rax, 1
  jmp .L625x
  .L624:
  mov rax, [rbp-24]
  .L625:
  test rax, rax
  je .L626
  .L625x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L627
  .L626:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L628
  mov rdx, [rbp-40]
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L630
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L631
  .L630:
  cmp qword ptr [rbp-72], 0
  jne .L632
  .L630x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L633
  .L632:
  call rt_trap_impossible
  .L633:
  .L631:
  jmp .L629
  .L628:
  cmp qword ptr [rbp-48], 0
  jne .L634
  .L628x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L635
  .L634:
  call rt_trap_impossible
  .L635:
  .L629:
  .L627:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_ctorTelescopeRigsIn
vuna_Vunac_x46_Elab_x46_Meta_x46_ctorTelescopeRigsIn:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L636:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_dtCtorLookup
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L637
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf_1]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorTelescope
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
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
  jmp .L638
  .L637:
  cmp qword ptr [rbp-40], 0
  jne .L639
  .L637x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L640
  .L639:
  call rt_trap_impossible
  .L640:
  .L638:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_dataParamRigsIn
vuna_Vunac_x46_Elab_x46_Meta_x46_dataParamRigsIn:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L641:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L642
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDataName
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L644
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf_1]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDataParams
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L645
  .L644:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L641
  .L645:
  jmp .L643
  .L642:
  cmp qword ptr [rbp-40], 0
  jne .L646
  .L642x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L647
  .L646:
  call rt_trap_impossible
  .L647:
  .L643:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_instSignatureRigsIn_lam653
vuna_Vunac_x46_Elab_x46_Meta_x46_instSignatureRigsIn_lam653:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  lea rax, [rip + rt_zero_ctor]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_instSignatureRigsIn_lam654
vuna_Vunac_x46_Elab_x46_Meta_x46_instSignatureRigsIn_lam654:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_instSignatureRigsIn
vuna_Vunac_x46_Elab_x46_Meta_x46_instSignatureRigsIn:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L648:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L649
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtInstSym
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L651
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_instSignatureRigsIn_lam653_1]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtInstTele
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_instSignatureRigsIn_lam654_1]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtInstCtx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L652
  .L651:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L648
  .L652:
  jmp .L650
  .L649:
  cmp qword ptr [rbp-40], 0
  jne .L655
  .L649x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L656
  .L655:
  call rt_trap_impossible
  .L656:
  .L650:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_piPrefixRigs
vuna_Vunac_x46_Elab_x46_Meta_x46_piPrefixRigs:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L657:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L658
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
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_piPrefixRigs
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L659
  .L658:
  lea rax, [rip + rt_zero_ctor]
  .L659:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_headArgRigsOf
vuna_Vunac_x46_Elab_x46_Meta_x46_headArgRigsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L660:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov rsi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rdx, [rbp-40]
  mov rcx, [rbp-16]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L661
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_piPrefixRigs
  .L661:
  cmp qword ptr [rbp-56], 0
  jne .L663
  .L661x:
  mov rdi, [rbp-40]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_ctorTelescopeRigsIn
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L665
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  jmp .L666
  .L665:
  cmp qword ptr [rbp-80], 0
  jne .L667
  .L665x:
  mov rdi, [rbp-40]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_dataParamRigsIn
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L669
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  jmp .L670
  .L669:
  cmp qword ptr [rbp-104], 0
  jne .L671
  .L669x:
  mov rdi, [rbp-40]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_instSignatureRigsIn
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L673
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  jmp .L674
  .L673:
  cmp qword ptr [rbp-128], 0
  jne .L675
  .L673x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L676
  .L675:
  call rt_trap_impossible
  .L676:
  .L674:
  jmp .L672
  .L671:
  call rt_trap_impossible
  .L672:
  .L670:
  jmp .L668
  .L667:
  call rt_trap_impossible
  .L668:
  .L666:
  jmp .L664
  .L663:
  call rt_trap_impossible
  .L664:
  .L662:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_argRigsOfGlobals_lam678
vuna_Vunac_x46_Elab_x46_Meta_x46_argRigsOfGlobals_lam678:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  mov rcx, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_headArgRigsOf
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_argRigsOfGlobals
vuna_Vunac_x46_Elab_x46_Meta_x46_argRigsOfGlobals:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L677:
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Meta_x46_argRigsOfGlobals_lam678]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_argRigsOfEc
vuna_Vunac_x46_Elab_x46_Meta_x46_argRigsOfEc:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L679:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecGlobalsTbl
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecInstList
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecDatas
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_argRigsOfGlobals
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_zonkTerm
vuna_Vunac_x46_Elab_x46_Meta_x46_zonkTerm:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L680:
  mov rax, 2
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-48], rax
  mov rax, 1
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, rax
  call vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCountAt
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_argRigsOfEc
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Vunac_x46_Elab_x46_Meta_x46_zonkFuelMax]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecSolTbl
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, [rbp-96]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_substSolvedMetasAtTblFuelWith
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeHeadOpaqueFor
vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeHeadOpaqueFor:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L681:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Intrinsics_x46_isUnboxedCanonical
  test rax, rax
  je .L682
  mov rax, 0
  jmp .L683
  .L682:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L684
  mov rsi, [rbp-40]
  mov rdi, [rbp-32]
  mov r11, [rdi]
  call r11
  jmp .L685
  .L684:
  sub rsp, 8
  mov rax, [rbp-40]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-32]
  call rt_apply
  add rsp, 16
  .L685:
  test rax, rax
  je .L686
  .L685x:
  mov rax, 0
  jmp .L687
  .L686:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Intrinsics_x46_isTypeConstructorName
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46_not
  .L687:
  .L683:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeHeadOpaqueEc_lam689
vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeHeadOpaqueEc_lam689:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rax
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_isDataFamilyName
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeHeadOpaqueEc
vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeHeadOpaqueEc:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L688:
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeHeadOpaqueEc_lam689]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeHeadOpaqueFor
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isUniverseValue
vuna_Vunac_x46_Elab_x46_Meta_x46_isUniverseValue:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L690:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L691
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L692
  .L691:
  mov rax, 0
  .L692:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isFamilyKindFuel
vuna_Vunac_x46_Elab_x46_Meta_x46_isFamilyKindFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L693:
  test rbx, rbx
  jg .L694
  .L693x:
  mov rax, 0
  jmp .L695
  .L694:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L696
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
  call vuna_Vunac_x46_Elab_x46_Meta_x46_isUniverseValue
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Core_x46_not
  test rax, rax
  je .L698
  mov rax, 1
  jmp .L699
  .L698:
  sub rbx, 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  mov rax, 0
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
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-136], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-24], rax
  jmp .L693
  .L699:
  jmp .L697
  .L696:
  mov rax, 0
  .L697:
  .L695:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isFamilyKindValue
vuna_Vunac_x46_Elab_x46_Meta_x46_isFamilyKindValue:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L700:
  mov rdi, 64
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_isFamilyKindFuel
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_valueHasImplicitPiFuel
vuna_Vunac_x46_Elab_x46_Meta_x46_valueHasImplicitPiFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L701:
  test rbx, rbx
  jg .L702
  .L701x:
  mov rax, 0
  jmp .L703
  .L702:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L704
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
  je .L706
  mov rax, 1
  jmp .L707
  .L706:
  sub rbx, 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rax, 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-112], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-128], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-24], rax
  jmp .L701
  .L707:
  jmp .L705
  .L704:
  mov rax, 0
  .L705:
  .L703:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_valueHasImplicitPi
vuna_Vunac_x46_Elab_x46_Meta_x46_valueHasImplicitPi:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L708:
  mov rdi, 64
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_valueHasImplicitPiFuel
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeishValue
vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeishValue:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L709:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 4
  jne .L710
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L711
  .L710:
  cmp rbx, 3
  jne .L712
  .L710x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L713
  .L712:
  cmp rbx, 1
  jne .L714
  .L712x:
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
  jmp .L715
  .L714:
  test rbx, rbx
  jne .L716
  .L714x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L717
  .L716:
  mov rax, 0
  .L717:
  .L715:
  .L713:
  .L711:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_memLevel
vuna_Vunac_x46_Elab_x46_Meta_x46_memLevel:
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
  .L718:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L719
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  cmp rax, rbx
  jne .L721
  mov rax, 1
  jmp .L722
  .L721:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L718
  .L722:
  jmp .L720
  .L719:
  cmp qword ptr [rbp-40], 0
  jne .L723
  .L719x:
  mov rax, 0
  jmp .L724
  .L723:
  call rt_trap_impossible
  .L724:
  .L720:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_valueOpaqueGo
vuna_Vunac_x46_Elab_x46_Meta_x46_valueOpaqueGo:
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
  mov qword ptr [rbp-528], 0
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
  .L725:
  test r13, r13
  jg .L726
  .L725x:
  mov rax, 1
  jmp .L727
  .L726:
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L728
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdi, [rbp-80]
  mov r11, [rdi]
  call r11
  jmp .L729
  .L728:
  sub rsp, 8
  mov rax, [rbp-88]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-80]
  call rt_apply
  add rsp, 16
  .L729:
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L730
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L731
  .L730:
  cmp qword ptr [rbp-104], 4
  jne .L732
  .L730x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov rax, r12
  jmp .L733
  .L732:
  cmp qword ptr [rbp-104], 3
  jne .L734
  .L732x:
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 0
  jne .L736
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
  jge .L738
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-184]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L740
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
  .L740:
  sub rsp, 8
  mov rax, [rbp-192]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-184]
  call rt_apply
  add rsp, 16
  .L741:
  jmp .L739
  .L738:
  mov rdi, [rbp-168]
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_memLevel
  .L739:
  jmp .L737
  .L736:
  cmp qword ptr [rbp-152], 1
  jne .L742
  .L736x:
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
  jne .L744
  mov rsi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov r11, [rdi]
  call r11
  jmp .L745
  .L744:
  sub rsp, 8
  mov rax, [rbp-224]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-216]
  call rt_apply
  add rsp, 16
  .L745:
  test rax, rax
  je .L746
  .L745x:
  mov rax, 1
  jmp .L747
  .L746:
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
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_valueOpaqueTypeSpine
  .L747:
  jmp .L743
  .L742:
  call rt_trap_impossible
  .L743:
  .L737:
  jmp .L735
  .L734:
  cmp qword ptr [rbp-104], 1
  jne .L748
  .L734x:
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
  jne .L750
  mov rsi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdi, [rbp-336]
  mov r11, [rdi]
  call r11
  jmp .L751
  .L750:
  sub rsp, 8
  mov rax, [rbp-344]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-336]
  call rt_apply
  add rsp, 16
  .L751:
  mov qword ptr [rbp-352], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_isFamilyKindValue
  test rax, rax
  je .L752
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L753
  .L752:
  mov rax, [rbp-64]
  .L753:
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
  call vuna_Vunac_x46_Elab_x46_Meta_x46_valueOpaqueGo
  add rsp, 16
  test rax, rax
  je .L754
  mov rax, 1
  jmp .L755
  .L754:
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
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-488], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-472]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-488]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-504], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-504]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-464]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-456]
  mov rbx, rax
  jmp .L725
  .L755:
  jmp .L749
  .L748:
  cmp qword ptr [rbp-104], 2
  jne .L756
  .L748x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+24]
  mov rax, 1
  jmp .L757
  .L756:
  cmp qword ptr [rbp-104], 5
  jne .L758
  .L756x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L759
  .L758:
  cmp qword ptr [rbp-104], 6
  jne .L760
  .L758x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L761
  .L760:
  cmp qword ptr [rbp-104], 7
  jne .L762
  .L760x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L763
  .L762:
  cmp qword ptr [rbp-104], 8
  jne .L764
  .L762x:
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
  jmp .L765
  .L764:
  cmp qword ptr [rbp-104], 9
  jne .L766
  .L764x:
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L767
  .L766:
  cmp qword ptr [rbp-104], 14
  jne .L768
  .L766x:
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L769
  .L768:
  cmp qword ptr [rbp-104], 10
  jne .L770
  .L768x:
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L771
  .L770:
  cmp qword ptr [rbp-104], 11
  jne .L772
  .L770x:
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L773
  .L772:
  cmp qword ptr [rbp-104], 12
  jne .L774
  .L772x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+24]
  mov rax, 1
  jmp .L775
  .L774:
  cmp qword ptr [rbp-104], 13
  jne .L776
  .L774x:
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L777
  .L776:
  call rt_trap_impossible
  .L777:
  .L775:
  .L773:
  .L771:
  .L769:
  .L767:
  .L765:
  .L763:
  .L761:
  .L759:
  .L757:
  .L749:
  .L735:
  .L733:
  .L731:
  .L727:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_valueOpaqueTypeSpine
vuna_Vunac_x46_Elab_x46_Meta_x46_valueOpaqueTypeSpine:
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
  .L778:
  test rbx, rbx
  jg .L779
  .L778x:
  mov rax, 1
  jmp .L780
  .L779:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L781
  mov rax, 0
  jmp .L782
  .L781:
  cmp qword ptr [rbp-88], 1
  jne .L783
  .L781x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeishValue
  test rax, rax
  je .L785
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
  call vuna_Vunac_x46_Elab_x46_Meta_x46_valueOpaqueGo
  add rsp, 16
  jmp .L786
  .L785:
  mov rax, 0
  .L786:
  test rax, rax
  je .L787
  .L786x:
  mov rax, 1
  jmp .L788
  .L787:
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
  jmp .L778
  .L788:
  jmp .L784
  .L783:
  call rt_trap_impossible
  .L784:
  .L782:
  .L780:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_valueOpaqueScoped
vuna_Vunac_x46_Elab_x46_Meta_x46_valueOpaqueScoped:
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
  .L789:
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
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_valueOpaqueGo
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_nvarOpaqueCtx
vuna_Vunac_x46_Elab_x46_Meta_x46_nvarOpaqueCtx:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L790:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ctxDepth
  mov qword ptr [rbp-32], rax
  mov rax, 1
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-64], rax
  test rax, rax
  jge .L791
  mov rax, 0
  jmp .L792
  .L791:
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_ctxItemAt
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L793
  mov rax, 0
  jmp .L794
  .L793:
  cmp qword ptr [rbp-112], 1
  jne .L795
  .L793x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-64]
  mov rdx, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_varTypeValue
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_isFamilyKindValue
  .L795:
  call rt_trap_impossible
  .L796:
  .L794:
  .L792:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_zonkValueOnly
vuna_Vunac_x46_Elab_x46_Meta_x46_zonkValueOnly:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L797:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecSolsP
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_defaultFuel]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_force
.globl vuna_gv_Vunac_x46_Elab_x46_Meta_x46_zonkValueOnly
vuna_gv_Vunac_x46_Elab_x46_Meta_x46_zonkValueOnly:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_zonkValueOnly
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isOpaqueRuntimeTyIn
vuna_Vunac_x46_Elab_x46_Meta_x46_isOpaqueRuntimeTyIn:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L798:
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Meta_x46_zonkValueOnly_2]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L799
  mov rsi, [rbp-48]
  mov rdi, [rbp-40]
  mov r11, [rdi]
  call r11
  jmp .L800
  .L799:
  sub rsp, 8
  mov rax, [rbp-48]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L800:
  mov qword ptr [rbp-56], rax
  mov rax, 1
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Meta_x46_nvarOpaqueCtx_2]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L801
  mov rsi, [rbp-80]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L802
  .L801:
  sub rsp, 8
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L802:
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Meta_x46_isTypeHeadOpaqueEc_2]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L803
  mov rsi, [rbp-104]
  mov rdi, [rbp-96]
  mov r11, [rdi]
  call r11
  jmp .L804
  .L803:
  sub rsp, 8
  mov rax, [rbp-104]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-96]
  call rt_apply
  add rsp, 16
  .L804:
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ctxDepth
  mov qword ptr [rbp-120], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  sub rsp, 8
  mov rax, [rbp-136]
  push rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-88]
  mov rcx, [rbp-112]
  mov r8, [rbp-120]
  mov r9, [rbp-128]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_valueOpaqueScoped
  add rsp, 16
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isOpaqueRuntimeTyDecl_lam806
vuna_Vunac_x46_Elab_x46_Meta_x46_isOpaqueRuntimeTyDecl_lam806:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Elab_x46_Meta_x46_nvarOpaqueCtx
vuna_gv_Vunac_x46_Elab_x46_Meta_x46_nvarOpaqueCtx:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_nvarOpaqueCtx
.globl vuna_gv_Vunac_x46_Elab_x46_Meta_x46_isTypeHeadOpaqueEc
vuna_gv_Vunac_x46_Elab_x46_Meta_x46_isTypeHeadOpaqueEc:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeHeadOpaqueEc
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isOpaqueRuntimeTyDecl
vuna_Vunac_x46_Elab_x46_Meta_x46_isOpaqueRuntimeTyDecl:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L805:
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Elab_x46_Meta_x46_isOpaqueRuntimeTyDecl_lam806_1]
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Meta_x46_nvarOpaqueCtx_2]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L807
  mov rsi, [rbp-64]
  mov rdi, [rbp-56]
  mov r11, [rdi]
  call r11
  jmp .L808
  .L807:
  sub rsp, 8
  mov rax, [rbp-64]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 16
  .L808:
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Meta_x46_isTypeHeadOpaqueEc_2]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L809
  mov rsi, [rbp-88]
  mov rdi, [rbp-80]
  mov r11, [rdi]
  call r11
  jmp .L810
  .L809:
  sub rsp, 8
  mov rax, [rbp-88]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-80]
  call rt_apply
  add rsp, 16
  .L810:
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ctxDepth
  mov qword ptr [rbp-104], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_zonkValueOnly
  mov qword ptr [rbp-120], rax
  sub rsp, 8
  mov rax, [rbp-120]
  push rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-72]
  mov rcx, [rbp-96]
  mov r8, [rbp-104]
  mov r9, [rbp-112]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_valueOpaqueScoped
  add rsp, 16
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_opaqueDeclFieldOf
vuna_Vunac_x46_Elab_x46_Meta_x46_opaqueDeclFieldOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L811:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L812
  mov rsi, [rbp-40]
  mov rdi, [rbp-32]
  mov r11, [rdi]
  call r11
  jmp .L813
  .L812:
  sub rsp, 8
  mov rax, [rbp-40]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-32]
  call rt_apply
  add rsp, 16
  .L813:
  test rax, rax
  je .L814
  .L813x:
  mov rax, 1
  jmp .L815
  .L814:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_valueHasImplicitPi
  .L815:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_needsRuntimeCastFlag
vuna_Vunac_x46_Elab_x46_Meta_x46_needsRuntimeCastFlag:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L816:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Core_x46_Term_x46_rigIsErased
  test rax, rax
  je .L817
  mov rax, 0
  jmp .L818
  .L817:
  mov rax, [rbp-24]
  .L818:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_opaqueRuntimeBinder
vuna_Vunac_x46_Elab_x46_Meta_x46_opaqueRuntimeBinder:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .p2align 4
  .L819:
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-40]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_isOpaqueRuntimeTyIn
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_needsRuntimeCastFlag
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_castErased
vuna_Vunac_x46_Elab_x46_Meta_x46_castErased:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L820:
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_primEraseName]
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-64], rdx
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-40]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueVar
vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueVar:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rbx, rcx
  .L821:
  cmp rbx, [rbp-16]
  jge .L822
  .L821x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rbx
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
  mov qword ptr [rbp-128], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rbx
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L823
  .L822:
  mov rax, rbx
  mov r11, [rbp-16]
  sub rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_memLevel
  test rax, rax
  je .L824
  mov rax, [rbp-32]
  mov qword ptr [rbp-160], rax
  mov qword ptr [rbp-168], rbx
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
  mov qword ptr [rbp-240], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rbx
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-256], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_castErased
  .L824:
  mov rax, [rbp-32]
  mov qword ptr [rbp-264], rax
  mov qword ptr [rbp-272], rbx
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
  mov qword ptr [rbp-344], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-264]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, rbx
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L825:
  .L823:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel_lam867
vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel_lam867:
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
  mov rax, rsi
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rcx, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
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
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel_lam870
vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel_lam870:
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
  mov rax, rsi
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rcx, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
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
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel_lam873
vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel_lam873:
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
  mov rax, rsi
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rcx, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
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
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel_lam880
vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel_lam880:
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
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueAltFuel
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1728
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1728], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov r12, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L826:
  test r13, r13
  jg .L827
  .L826x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L828
  .L827:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L829
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov rax, r12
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
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueVar
  .L829:
  cmp rbx, 2
  jne .L831
  .L829x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L832
  .L831:
  cmp rbx, 1
  jne .L833
  .L831x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L834
  .L833:
  cmp rbx, 3
  jne .L835
  .L833x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  jmp .L836
  .L835:
  cmp rbx, 12
  jne .L837
  .L835x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  jmp .L838
  .L837:
  cmp rbx, 18
  jne .L839
  .L837x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  jmp .L840
  .L839:
  cmp rbx, 13
  jne .L841
  .L839x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  jmp .L842
  .L841:
  cmp rbx, 16
  jne .L843
  .L841x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  jmp .L844
  .L843:
  cmp rbx, 14
  jne .L845
  .L843x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  jmp .L846
  .L845:
  cmp rbx, 4
  jne .L847
  .L845x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-368], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-376], rax
  mov rax, r12
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-376]
  mov rsi, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rcx, rax
  mov qword ptr [rbp-400], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-408], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-416], rax
  mov rax, r12
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-416]
  mov rsi, [rbp-424]
  mov rdx, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rcx, rax
  mov qword ptr [rbp-440], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-448], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-360]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-456], 0
  jmp .L848
  .L847:
  cmp rbx, 5
  jne .L849
  .L847x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-512], rax
  cmp qword ptr [rbp-512], 1
  jne .L851
  mov rdx, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-528]
  mov rax, [rdx+8]
  mov qword ptr [rbp-544], rax
  mov rdx, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-568], rax
  cmp qword ptr [rbp-568], 0
  jne .L853
  lea rax, [rip + rt_zero_ctor]
  jmp .L854
  .L853:
  cmp qword ptr [rbp-568], 1
  jne .L855
  .L853x:
  mov rdx, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-576], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-584], rax
  mov rax, r12
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-584]
  mov rsi, [rbp-592]
  mov rdx, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rcx, rax
  mov qword ptr [rbp-608], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-616], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-624], 0
  jmp .L856
  .L855:
  call rt_trap_impossible
  .L856:
  .L854:
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-648], rax
  cmp qword ptr [rbp-648], 0
  jne .L857
  lea rax, [rip + rt_zero_ctor]
  jmp .L858
  .L857:
  cmp qword ptr [rbp-648], 1
  jne .L859
  .L857x:
  mov rdx, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-656], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-664], rax
  mov rax, r12
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-688], rax
  mov rdi, [rbp-664]
  mov rsi, [rbp-672]
  mov rdx, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rcx, rax
  mov qword ptr [rbp-688], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-696], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-704], 0
  jmp .L860
  .L859:
  call rt_trap_impossible
  .L860:
  .L858:
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-736], rax
  call rt_alloc32
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-752], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rdx, [rbp-760]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-760], 0
  jmp .L852
  .L851:
  cmp qword ptr [rbp-512], 0
  jne .L861
  .L851x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L862
  .L861:
  call rt_trap_impossible
  .L862:
  .L852:
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-800], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-808], rax
  mov rax, r12
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-808]
  mov rsi, [rbp-816]
  mov rdx, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rcx, rax
  mov qword ptr [rbp-832], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-840], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-848], 0
  jmp .L850
  .L849:
  cmp rbx, 6
  jne .L863
  .L849x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-856], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-864], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-872], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-880], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-888], rax
  mov rax, r12
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-888]
  mov rsi, [rbp-896]
  mov rdx, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov rcx, rax
  mov qword ptr [rbp-912], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-920], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-928], rax
  mov rax, r12
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov qword ptr [rbp-952], rax
  mov rdi, [rbp-928]
  mov rsi, [rbp-936]
  mov rdx, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rcx, rax
  mov qword ptr [rbp-952], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-960], rax
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-976], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-984], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rdx, [rbp-984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov rdx, [rbp-984]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rdx, [rbp-984]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rdx, [rbp-984]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-984], 0
  jmp .L864
  .L863:
  cmp rbx, 7
  jne .L865
  .L863x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-992], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-1008], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1016], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel_lam867]
  mov rdx, [rbp-1016]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+8], 1
  mov rax, r13
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+16], rax
  mov rax, r12
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rbp-1032], rax
  mov rdi, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov rsi, rax
  mov qword ptr [rbp-1032], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1040], rax
  call rt_alloc32
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1048], 0
  jmp .L866
  .L865:
  cmp rbx, 8
  jne .L868
  .L865x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1056], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1064], rax
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rbp-1072], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1080], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel_lam870]
  mov rdx, [rbp-1080]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+8], 1
  mov rax, r13
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+16], rax
  mov rax, r12
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rbp-1096], rax
  mov rdi, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov rsi, rax
  mov qword ptr [rbp-1096], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1104], rax
  call rt_alloc32
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rdx, [rbp-1112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov rdx, [rbp-1112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1112], 0
  jmp .L869
  .L868:
  cmp rbx, 17
  jne .L871
  .L868x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1120], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1128], rax
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov qword ptr [rbp-1136], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1144], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel_lam873]
  mov rdx, [rbp-1144]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+8], 1
  mov rax, r13
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+16], rax
  mov rax, r12
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov qword ptr [rbp-1160], rax
  mov rdi, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rsi, rax
  mov qword ptr [rbp-1160], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1168], rax
  call rt_alloc32
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1176], 0
  jmp .L872
  .L871:
  cmp rbx, 10
  jne .L874
  .L871x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1184], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1192], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1200], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1208], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1216], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-1224], rax
  mov rax, r12
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1232], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1240], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1248], rax
  mov rdi, [rbp-1224]
  mov rsi, [rbp-1232]
  mov rdx, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov rcx, rax
  mov qword ptr [rbp-1248], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-1256], rax
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1272], rax
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1280], rax
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1288], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov rdx, [rbp-1296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov rdx, [rbp-1296]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov rdx, [rbp-1296]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1280]
  mov rdx, [rbp-1296]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1288]
  mov rdx, [rbp-1296]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1296], 0
  jmp .L875
  .L874:
  cmp rbx, 11
  jne .L876
  .L874x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1304], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1312], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1320], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1328], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1336], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-1344], rax
  mov rax, r12
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1352], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1360], rax
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov qword ptr [rbp-1368], rax
  mov rdi, [rbp-1344]
  mov rsi, [rbp-1352]
  mov rdx, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov rcx, rax
  mov qword ptr [rbp-1368], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-1376], rax
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov qword ptr [rbp-1384], rax
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1392], rax
  mov rax, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rbp-1400], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-1408], rax
  mov rax, r12
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1416], rax
  mov rdi, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-1424], rax
  mov rdi, rax
  mov qword ptr [rbp-1424], 0
  call rt_nat_to_int
  mov qword ptr [rbp-1432], rax
  mov rdi, [rbp-1416]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-1440], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1448], rax
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rbp-1456], rax
  mov rdi, [rbp-1408]
  mov rsi, [rbp-1440]
  mov rdx, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov rcx, rax
  mov qword ptr [rbp-1456], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-1464], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1472], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1472], 0
  jmp .L877
  .L876:
  cmp rbx, 9
  jne .L878
  .L876x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1480], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1488], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-1496], rax
  mov rax, r12
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1504], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1512], rax
  mov rax, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov qword ptr [rbp-1520], rax
  mov rdi, [rbp-1496]
  mov rsi, [rbp-1504]
  mov rdx, [rbp-1512]
  mov qword ptr [rbp-1512], 0
  mov rcx, rax
  mov qword ptr [rbp-1520], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-1528], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1536], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel_lam880]
  mov rdx, [rbp-1536]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1536]
  mov qword ptr [rdx+8], 1
  mov rax, r13
  mov rdx, [rbp-1536]
  mov qword ptr [rdx+16], rax
  mov rax, r12
  mov rdx, [rbp-1536]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-1536]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1536], 0
  mov qword ptr [rbp-1544], rax
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  mov qword ptr [rbp-1552], rax
  mov rdi, [rbp-1544]
  mov qword ptr [rbp-1544], 0
  mov rsi, rax
  mov qword ptr [rbp-1552], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1560], rax
  call rt_alloc32
  mov qword ptr [rbp-1568], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  mov rdx, [rbp-1568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov rdx, [rbp-1568]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1568], 0
  jmp .L879
  .L878:
  cmp rbx, 15
  jne .L881
  .L878x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1576], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1584], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1592], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-1600], rax
  mov rax, r12
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1608], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1616], rax
  mov rax, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov qword ptr [rbp-1624], rax
  mov rdi, [rbp-1600]
  mov rsi, [rbp-1608]
  mov rdx, [rbp-1616]
  mov qword ptr [rbp-1616], 0
  mov rcx, rax
  mov qword ptr [rbp-1624], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-1632], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-1640], rax
  mov rax, r12
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1648], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1656], rax
  mov rax, [rbp-1584]
  mov qword ptr [rbp-1584], 0
  mov qword ptr [rbp-1664], rax
  mov rdi, [rbp-1640]
  mov rsi, [rbp-1648]
  mov rdx, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov rcx, rax
  mov qword ptr [rbp-1664], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-1672], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-1680], rax
  mov rax, r12
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1688], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1696], rax
  mov rax, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  mov qword ptr [rbp-1704], rax
  mov rdi, [rbp-1680]
  mov rsi, [rbp-1688]
  mov rdx, [rbp-1696]
  mov qword ptr [rbp-1696], 0
  mov rcx, rax
  mov qword ptr [rbp-1704], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
  mov qword ptr [rbp-1712], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1720], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-1632]
  mov qword ptr [rbp-1632], 0
  mov rdx, [rbp-1720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1672]
  mov qword ptr [rbp-1672], 0
  mov rdx, [rbp-1720]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  mov rdx, [rbp-1720]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1720], 0
  jmp .L882
  .L881:
  call rt_trap_impossible
  .L882:
  .L879:
  .L877:
  .L875:
  .L872:
  .L869:
  .L866:
  .L864:
  .L850:
  .L848:
  .L846:
  .L844:
  .L842:
  .L840:
  .L838:
  .L836:
  .L834:
  .L832:
  .L830:
  .L828:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueAltFuel
vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueAltFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L883:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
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
  mov rdi, rax
  mov qword ptr [rbp-112], 0
  call rt_nat_to_int
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, rax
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
  mov rcx, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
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
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUses
vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUses:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L884:
  mov rdi, 512
  mov rsi, 0
  mov rdx, [rbp-16]
  mov rcx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_wrapOpaqueUsesFuel
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_dataLinearName
vuna_Vunac_x46_Elab_x46_Meta_x46_dataLinearName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L885:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_dtDataLookupEc
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L886
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_dtDataLinear
  .L886:
  cmp qword ptr [rbp-40], 0
  jne .L888
  .L886x:
  mov rax, 0
  jmp .L889
  .L888:
  call rt_trap_impossible
  .L889:
  .L887:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_ctorLinearName
vuna_Vunac_x46_Elab_x46_Meta_x46_ctorLinearName:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L890:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_dtCtorLookupEc
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L891
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorFamily
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_dataLinearName
  .L891:
  cmp qword ptr [rbp-40], 0
  jne .L893
  .L891x:
  mov rax, 0
  jmp .L894
  .L893:
  call rt_trap_impossible
  .L894:
  .L892:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isLinearTypeFuel
vuna_Vunac_x46_Elab_x46_Meta_x46_isLinearTypeFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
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
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L895:
  mov rax, [rbp-16]
  test rax, rax
  jg .L896
  mov rax, 0
  jmp .L897
  .L896:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 3
  jne .L898
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L900
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_linFunTypeName]
  call rt_str_eq
  test rax, rax
  je .L902
  mov rax, 1
  jmp .L903
  .L902:
  mov rdi, [rbp-24]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_dataLinearName
  test rax, rax
  je .L904
  mov rax, 1
  jmp .L905
  .L904:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_anyLinearVals
  .L905:
  .L903:
  jmp .L901
  .L900:
  cmp qword ptr [rbp-72], 0
  jne .L906
  .L900x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L907
  .L906:
  call rt_trap_impossible
  .L907:
  .L901:
  jmp .L899
  .L898:
  cmp rbx, 6
  jne .L908
  .L898x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-144]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_ctorLinearName
  .L908:
  test rbx, rbx
  jne .L910
  .L908x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L911
  .L910:
  cmp rbx, 1
  jne .L912
  .L910x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov rax, 0
  jmp .L913
  .L912:
  cmp rbx, 2
  jne .L914
  .L912x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L915
  .L914:
  cmp rbx, 4
  jne .L916
  .L914x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L917
  .L916:
  cmp rbx, 5
  jne .L918
  .L916x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L919
  .L918:
  cmp rbx, 7
  jne .L920
  .L918x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L921
  .L920:
  cmp rbx, 8
  jne .L922
  .L920x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov rax, 0
  jmp .L923
  .L922:
  cmp rbx, 9
  jne .L924
  .L922x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L925
  .L924:
  cmp rbx, 14
  jne .L926
  .L924x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L927
  .L926:
  cmp rbx, 10
  jne .L928
  .L926x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L929
  .L928:
  cmp rbx, 11
  jne .L930
  .L928x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L931
  .L930:
  cmp rbx, 12
  jne .L932
  .L930x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L933
  .L932:
  cmp rbx, 13
  jne .L934
  .L932x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L935
  .L934:
  call rt_trap_impossible
  .L935:
  .L933:
  .L931:
  .L929:
  .L927:
  .L925:
  .L923:
  .L921:
  .L919:
  .L917:
  .L915:
  .L913:
  .L911:
  .L909:
  .L899:
  .L897:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_anyLinearVals
vuna_Vunac_x46_Elab_x46_Meta_x46_anyLinearVals:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L936:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L937
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov rdx, [rbp-56]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_isLinearTypeFuel
  test rax, rax
  je .L939
  mov rax, 1
  jmp .L940
  .L939:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L936
  .L940:
  jmp .L938
  .L937:
  cmp qword ptr [rbp-48], 0
  jne .L941
  .L937x:
  mov rax, 0
  jmp .L942
  .L941:
  call rt_trap_impossible
  .L942:
  .L938:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isLinearType
vuna_Vunac_x46_Elab_x46_Meta_x46_isLinearType:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L943:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecHasLinear
  test rax, rax
  je .L944
  mov rdi, 64
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_isLinearTypeFuel
  .L944:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 3
  jne .L946
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L948
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdi, [rbp-80]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_linFunTypeName]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L948:
  mov rax, 0
  .L949:
  jmp .L947
  .L946:
  mov rax, 0
  .L947:
  .L945:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_firstLinearValue
vuna_Vunac_x46_Elab_x46_Meta_x46_firstLinearValue:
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
  mov qword ptr [rbp-32], rdx
  .L950:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L951
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  test rbx, rbx
  jg .L953
  lea rax, [rip + rt_zero_ctor]
  jmp .L954
  .L953:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_isLinearTypeFuel
  test rax, rax
  je .L955
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L956
  .L955:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L950
  .L956:
  .L954:
  jmp .L952
  .L951:
  cmp qword ptr [rbp-48], 0
  jne .L957
  .L951x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L958
  .L957:
  call rt_trap_impossible
  .L958:
  .L952:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_linearContainmentOf
vuna_Vunac_x46_Elab_x46_Meta_x46_linearContainmentOf:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L959:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 3
  jne .L960
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L962
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_linFunTypeName]
  call rt_str_eq
  test rax, rax
  je .L964
  mov rax, 1
  jmp .L965x
  .L964:
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_dataLinearName
  .L965:
  test rax, rax
  je .L966
  .L965x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L967
  .L966:
  mov rdi, 64
  mov rsi, [rbp-16]
  mov rdx, [rbp-80]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_firstLinearValue
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L968
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rax, [rbp-72]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L969
  .L968:
  cmp qword ptr [rbp-96], 0
  jne .L970
  .L968x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L971
  .L970:
  call rt_trap_impossible
  .L971:
  .L969:
  .L967:
  jmp .L963
  .L962:
  lea rax, [rip + rt_zero_ctor]
  .L963:
  jmp .L961
  .L960:
  lea rax, [rip + rt_zero_ctor]
  .L961:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_containmentInTypeFuel
vuna_Vunac_x46_Elab_x46_Meta_x46_containmentInTypeFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L972:
  test rbx, rbx
  jg .L973
  .L972x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L974
  .L973:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L975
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
  mov rdi, [rbp-24]
  mov rsi, [rbp-80]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_linearContainmentOf
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L977
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L978
  .L977:
  cmp qword ptr [rbp-104], 0
  jne .L979
  .L977x:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-144], rax
  mov rax, 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-160], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-176], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-32], rax
  jmp .L972
  .L979:
  call rt_trap_impossible
  .L980:
  .L978:
  jmp .L976
  .L975:
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_linearContainmentOf
  .L976:
  .L974:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_containmentInType
vuna_Vunac_x46_Elab_x46_Meta_x46_containmentInType:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L981:
  mov rdi, 64
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_containmentInTypeFuel
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_linFunArgs
vuna_Vunac_x46_Elab_x46_Meta_x46_linFunArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L982:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 3
  jne .L983
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L985
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_linFunTypeName]
  call rt_str_eq
  test rax, rax
  je .L987
  mov rax, [rbp-80]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L989
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L991
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-120]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 0
  jne .L993
  mov rax, [rbp-104]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-192], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L994
  .L993:
  lea rax, [rip + rt_zero_ctor]
  .L994:
  jmp .L992
  .L991:
  lea rax, [rip + rt_zero_ctor]
  .L992:
  jmp .L990
  .L989:
  lea rax, [rip + rt_zero_ctor]
  .L990:
  jmp .L988
  .L987:
  lea rax, [rip + rt_zero_ctor]
  .L988:
  jmp .L986
  .L985:
  lea rax, [rip + rt_zero_ctor]
  .L986:
  jmp .L984
  .L983:
  lea rax, [rip + rt_zero_ctor]
  .L984:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_rigForLinearDomain
vuna_Vunac_x46_Elab_x46_Meta_x46_rigForLinearDomain:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L995:
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_linearContainmentOf
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L996
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 76
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  mov rax, [rbp-72]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-104]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L996:
  cmp qword ptr [rbp-64], 0
  jne .L998
  .L996x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_isLinearType
  test rax, rax
  je .L1000
  mov rdx, [rbp-40]
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L1002
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-144], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1003
  .L1002:
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 73
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-184], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-184]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L1003:
  jmp .L1001
  .L1000:
  mov rax, [rbp-40]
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
  .L1001:
  jmp .L999
  .L998:
  call rt_trap_impossible
  .L999:
  .L997:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_rigOfLinearValue
vuna_Vunac_x46_Elab_x46_Meta_x46_rigOfLinearValue:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1004:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_isLinearType
  test rax, rax
  je .L1005
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L1006
  .L1005:
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  .L1006:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_ctxHasLinearItems
vuna_Vunac_x46_Elab_x46_Meta_x46_ctxHasLinearItems:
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
  .L1007:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L1008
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
  mov rdx, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_varTypeValue
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_isLinearType
  test rax, rax
  je .L1010
  mov rax, 1
  jmp .L1011
  .L1010:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-32], rax
  add rbx, 1
  jmp .L1007
  .L1011:
  jmp .L1009
  .L1008:
  cmp qword ptr [rbp-56], 0
  jne .L1012
  .L1008x:
  mov rax, 0
  jmp .L1013
  .L1012:
  call rt_trap_impossible
  .L1013:
  .L1009:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_ctxHasLinear
vuna_Vunac_x46_Elab_x46_Meta_x46_ctxHasLinear:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1014:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-56]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_ctxHasLinearItems
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_outerScan
vuna_Vunac_x46_Elab_x46_Meta_x46_outerScan:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1056
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-936], 0
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-864], 0
  mov qword ptr [rbp-856], 0
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-800], 0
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
  .L1015:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 15
  jne .L1016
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
  mov rcx, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_outerScan
  test rax, rax
  je .L1018
  mov rax, 1
  jmp .L1019x
  .L1018:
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
  mov rcx, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_outerScan
  .L1019:
  test rax, rax
  je .L1020
  .L1019x:
  mov rax, 1
  jmp .L1021
  .L1020:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-40], rax
  jmp .L1015
  .L1021:
  jmp .L1017
  .L1016:
  cmp qword ptr [rbp-56], 9
  jne .L1022
  .L1016x:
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
  mov rcx, rax
  mov qword ptr [rbp-192], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_outerScan
  test rax, rax
  je .L1024
  mov rax, 1
  jmp .L1025
  .L1024:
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
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_outerScanAlts
  .L1025:
  jmp .L1023
  .L1022:
  cmp qword ptr [rbp-56], 11
  jne .L1026
  .L1022x:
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
  mov rcx, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_outerScan
  test rax, rax
  je .L1028
  mov rax, 1
  jmp .L1029
  .L1028:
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
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-304]
  mov rsi, rax
  call rt_add
  mov rbx, rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-40], rax
  jmp .L1015
  .L1029:
  jmp .L1027
  .L1026:
  cmp qword ptr [rbp-56], 17
  jne .L1030
  .L1026x:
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
  jne .L1032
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
  mov rdx, rax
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
  mov rcx, rax
  mov qword ptr [rbp-424], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_outerScan
  test rax, rax
  je .L1034
  mov rax, 1
  jmp .L1035
  .L1034:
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
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_outerScanArgs
  .L1035:
  jmp .L1033
  .L1032:
  cmp qword ptr [rbp-352], 0
  jne .L1036
  .L1032x:
  mov rax, 0
  jmp .L1037
  .L1036:
  call rt_trap_impossible
  .L1037:
  .L1033:
  jmp .L1031
  .L1030:
  cmp qword ptr [rbp-56], 10
  jne .L1038
  .L1030x:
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
  jmp .L1015
  .L1038:
  cmp qword ptr [rbp-56], 8
  jne .L1040
  .L1038x:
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
  jne .L1042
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
  mov rdx, rax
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
  mov rcx, rax
  mov qword ptr [rbp-600], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_outerScan
  test rax, rax
  je .L1044
  mov rax, 1
  jmp .L1045
  .L1044:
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
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_outerScanArgs
  .L1045:
  jmp .L1043
  .L1042:
  cmp qword ptr [rbp-528], 0
  jne .L1046
  .L1042x:
  mov rax, 0
  jmp .L1047
  .L1046:
  call rt_trap_impossible
  .L1047:
  .L1043:
  jmp .L1041
  .L1040:
  cmp qword ptr [rbp-56], 7
  jne .L1048
  .L1040x:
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
  jne .L1050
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
  mov rdx, rax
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
  mov rcx, rax
  mov qword ptr [rbp-736], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_outerScan
  test rax, rax
  je .L1052
  mov rax, 1
  jmp .L1053
  .L1052:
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
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_outerScanArgs
  .L1053:
  jmp .L1051
  .L1050:
  cmp qword ptr [rbp-664], 0
  jne .L1054
  .L1050x:
  mov rax, 0
  jmp .L1055
  .L1054:
  call rt_trap_impossible
  .L1055:
  .L1051:
  jmp .L1049
  .L1048:
  cmp qword ptr [rbp-56], 6
  jne .L1056
  .L1048x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-776], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-784], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+32]
  mov rax, [rbp-16]
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-816], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-808]
  mov rsi, [rbp-816]
  mov rdx, [rbp-824]
  mov rcx, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_outerScan
  test rax, rax
  je .L1058
  mov rax, 1
  jmp .L1059
  .L1058:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-40], rax
  jmp .L1015
  .L1059:
  jmp .L1057
  .L1056:
  cmp qword ptr [rbp-56], 5
  jne .L1060
  .L1056x:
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
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  add rbx, 1
  mov rax, [rbp-872]
  mov qword ptr [rbp-40], rax
  jmp .L1015
  .L1060:
  cmp qword ptr [rbp-56], 4
  jne .L1062
  .L1060x:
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
  jmp .L1063
  .L1062:
  cmp qword ptr [rbp-56], 0
  jne .L1064
  .L1062x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-928], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov rax, [rbp-928]
  cmp rax, rbx
  jle .L1066
  mov rax, [rbp-928]
  sub rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov qword ptr [rbp-952], 0
  mov rax, [rdx]
  mov qword ptr [rbp-960], rax
  mov rdi, [rbp-944]
  mov rsi, rax
  mov qword ptr [rbp-960], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_ctxItemAt
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-984], rax
  cmp qword ptr [rbp-984], 0
  jne .L1068
  mov rax, 0
  jmp .L1069
  .L1068:
  cmp qword ptr [rbp-984], 1
  jne .L1070
  .L1068x:
  mov rdx, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1016], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-928]
  sub rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1048], rax
  mov rdi, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov rsi, [rbp-1040]
  mov rdx, rax
  mov qword ptr [rbp-1048], 0
  call vuna_Vunac_x46_Elab_x46_Types_x46_varTypeValue
  mov qword ptr [rbp-1056], rax
  mov rdi, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_isLinearType
  .L1070:
  call rt_trap_impossible
  .L1071:
  .L1069:
  jmp .L1067
  .L1066:
  mov rax, 0
  .L1067:
  jmp .L1065
  .L1064:
  mov rax, 0
  .L1065:
  .L1063:
  .L1061:
  .L1057:
  .L1049:
  .L1041:
  .L1039:
  .L1031:
  .L1027:
  .L1023:
  .L1017:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_outerScanArgs
vuna_Vunac_x46_Elab_x46_Meta_x46_outerScanArgs:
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
  .L1072:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L1073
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
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rbx
  mov rcx, [rbp-88]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_outerScan
  test rax, rax
  je .L1075
  mov rax, 1
  jmp .L1076
  .L1075:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L1072
  .L1076:
  jmp .L1074
  .L1073:
  cmp qword ptr [rbp-56], 0
  jne .L1077
  .L1073x:
  mov rax, 0
  jmp .L1078
  .L1077:
  call rt_trap_impossible
  .L1078:
  .L1074:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_outerScanAlts
vuna_Vunac_x46_Elab_x46_Meta_x46_outerScanAlts:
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
  .L1079:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L1080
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
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-144], rax
  mov rdi, rbx
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, [rbp-152]
  mov rcx, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_outerScan
  test rax, rax
  je .L1082
  mov rax, 1
  jmp .L1083
  .L1082:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L1079
  .L1083:
  jmp .L1081
  .L1080:
  cmp qword ptr [rbp-56], 0
  jne .L1084
  .L1080x:
  mov rax, 0
  jmp .L1085
  .L1084:
  call rt_trap_impossible
  .L1085:
  .L1081:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_termHasOuterLinear
vuna_Vunac_x46_Elab_x46_Meta_x46_termHasOuterLinear:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L1086:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, 0
  mov rcx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_outerScan
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isDataHead
vuna_Vunac_x46_Elab_x46_Meta_x46_isDataHead:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1087:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 3
  jne .L1088
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L1090
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdi, [rbp-72]
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_dtDataLookup
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L1092
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L1093
  .L1092:
  cmp qword ptr [rbp-96], 0
  jne .L1094
  .L1092x:
  mov rax, 0
  jmp .L1095
  .L1094:
  call rt_trap_impossible
  .L1095:
  .L1093:
  jmp .L1091
  .L1090:
  mov rax, 0
  .L1091:
  jmp .L1089
  .L1088:
  mov rax, 0
  .L1089:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isIndexDomain
vuna_Vunac_x46_Elab_x46_Meta_x46_isIndexDomain:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1096:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeDomain
  test rax, rax
  je .L1097
  mov rax, 1
  jmp .L1098
  .L1097:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecDatas
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_isDataHead
  .L1098:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_neutralBinderIndexDomain
vuna_Vunac_x46_Elab_x46_Meta_x46_neutralBinderIndexDomain:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1099:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_neutralBinderType
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L1100
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_isIndexDomain
  .L1100:
  cmp qword ptr [rbp-48], 0
  jne .L1102
  .L1100x:
  mov rax, 0
  jmp .L1103
  .L1102:
  call rt_trap_impossible
  .L1103:
  .L1101:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeLikeWithCtx
vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeLikeWithCtx:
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
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-176], 0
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
  .L1104:
  test rbx, rbx
  jg .L1105
  .L1104x:
  mov rax, 0
  jmp .L1106
  .L1105:
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Vunac_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L1107
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L1108
  .L1107:
  cmp qword ptr [rbp-56], 1
  jne .L1109
  .L1107x:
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
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov qword ptr [rbp-128], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-136], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-152], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-40], rax
  jmp .L1104
  .L1109:
  cmp qword ptr [rbp-56], 3
  jne .L1111
  .L1109x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 0
  jne .L1113
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov rdx, [rbp-184]
  mov rax, [rdx+16]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-208]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_neutralBinderType
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 1
  jne .L1115
  mov rdx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeDomain
  .L1115:
  cmp qword ptr [rbp-232], 0
  jne .L1117
  .L1115x:
  mov rax, 0
  jmp .L1118
  .L1117:
  call rt_trap_impossible
  .L1118:
  .L1116:
  jmp .L1114
  .L1113:
  cmp qword ptr [rbp-192], 1
  jne .L1119
  .L1113x:
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecDatas
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_isDataHead
  .L1119:
  mov rax, 0
  .L1120:
  .L1114:
  jmp .L1112
  .L1111:
  cmp qword ptr [rbp-56], 4
  jne .L1121
  .L1111x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L1122
  .L1121:
  cmp qword ptr [rbp-56], 2
  jne .L1123
  .L1121x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L1124
  .L1123:
  cmp qword ptr [rbp-56], 5
  jne .L1125
  .L1123x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L1126
  .L1125:
  cmp qword ptr [rbp-56], 6
  jne .L1127
  .L1125x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L1128
  .L1127:
  cmp qword ptr [rbp-56], 7
  jne .L1129
  .L1127x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L1130
  .L1129:
  cmp qword ptr [rbp-56], 8
  jne .L1131
  .L1129x:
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
  jmp .L1132
  .L1131:
  cmp qword ptr [rbp-56], 9
  jne .L1133
  .L1131x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L1134
  .L1133:
  cmp qword ptr [rbp-56], 14
  jne .L1135
  .L1133x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L1136
  .L1135:
  cmp qword ptr [rbp-56], 10
  jne .L1137
  .L1135x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L1138
  .L1137:
  cmp qword ptr [rbp-56], 11
  jne .L1139
  .L1137x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L1140
  .L1139:
  cmp qword ptr [rbp-56], 12
  jne .L1141
  .L1139x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L1142
  .L1141:
  cmp qword ptr [rbp-56], 13
  jne .L1143
  .L1141x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L1144
  .L1143:
  call rt_trap_impossible
  .L1144:
  .L1142:
  .L1140:
  .L1138:
  .L1136:
  .L1134:
  .L1132:
  .L1130:
  .L1128:
  .L1126:
  .L1124:
  .L1122:
  .L1112:
  .L1110:
  .L1108:
  .L1106:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isKindWithCtxFuel
vuna_Vunac_x46_Elab_x46_Meta_x46_isKindWithCtxFuel:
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
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1145:
  test rbx, rbx
  jg .L1146
  .L1145x:
  mov rax, 0
  jmp .L1147
  .L1146:
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vunac_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L1148
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L1149
  .L1148:
  cmp qword ptr [rbp-56], 1
  jne .L1150
  .L1148x:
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
  call vuna_Vunac_x46_Elab_x46_Meta_x46_isTypeLikeWithCtx
  test rax, rax
  je .L1152
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov qword ptr [rbp-128], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-136], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-152], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-40], rax
  jmp .L1145
  .L1152:
  mov rax, 0
  .L1153:
  jmp .L1151
  .L1150:
  cmp qword ptr [rbp-56], 2
  jne .L1154
  .L1150x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L1155
  .L1154:
  cmp qword ptr [rbp-56], 3
  jne .L1156
  .L1154x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L1157
  .L1156:
  cmp qword ptr [rbp-56], 4
  jne .L1158
  .L1156x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L1159
  .L1158:
  cmp qword ptr [rbp-56], 5
  jne .L1160
  .L1158x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L1161
  .L1160:
  cmp qword ptr [rbp-56], 6
  jne .L1162
  .L1160x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L1163
  .L1162:
  cmp qword ptr [rbp-56], 7
  jne .L1164
  .L1162x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L1165
  .L1164:
  cmp qword ptr [rbp-56], 8
  jne .L1166
  .L1164x:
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
  jmp .L1167
  .L1166:
  cmp qword ptr [rbp-56], 9
  jne .L1168
  .L1166x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L1169
  .L1168:
  cmp qword ptr [rbp-56], 14
  jne .L1170
  .L1168x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L1171
  .L1170:
  cmp qword ptr [rbp-56], 10
  jne .L1172
  .L1170x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L1173
  .L1172:
  cmp qword ptr [rbp-56], 11
  jne .L1174
  .L1172x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L1175
  .L1174:
  cmp qword ptr [rbp-56], 12
  jne .L1176
  .L1174x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L1177
  .L1176:
  cmp qword ptr [rbp-56], 13
  jne .L1178
  .L1176x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L1179
  .L1178:
  call rt_trap_impossible
  .L1179:
  .L1177:
  .L1175:
  .L1173:
  .L1171:
  .L1169:
  .L1167:
  .L1165:
  .L1163:
  .L1161:
  .L1159:
  .L1157:
  .L1155:
  .L1151:
  .L1149:
  .L1147:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isKindWithCtx
vuna_Vunac_x46_Elab_x46_Meta_x46_isKindWithCtx:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L1180:
  mov rdi, 64
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rcx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_isKindWithCtxFuel
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isImplicitDomain
vuna_Vunac_x46_Elab_x46_Meta_x46_isImplicitDomain:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 464
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1181:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_isIndexDomain
  test rax, rax
  je .L1182
  mov rax, 1
  jmp .L1183
  .L1182:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 13
  jne .L1184
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L1185
  .L1184:
  cmp rbx, 12
  jne .L1186
  .L1184x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L1187
  .L1186:
  cmp rbx, 11
  jne .L1188
  .L1186x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L1189
  .L1188:
  cmp rbx, 10
  jne .L1190
  .L1188x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L1191
  .L1190:
  cmp rbx, 14
  jne .L1192
  .L1190x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L1193
  .L1192:
  cmp rbx, 9
  jne .L1194
  .L1192x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L1195
  .L1194:
  cmp rbx, 8
  jne .L1196
  .L1194x:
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
  jmp .L1197
  .L1196:
  cmp rbx, 7
  jne .L1198
  .L1196x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L1199
  .L1198:
  cmp rbx, 6
  jne .L1200
  .L1198x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L1201
  .L1200:
  cmp rbx, 5
  jne .L1202
  .L1200x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L1203
  .L1202:
  cmp rbx, 2
  jne .L1204
  .L1202x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L1205
  .L1204:
  test rbx, rbx
  jne .L1206
  .L1204x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L1207
  .L1206:
  cmp rbx, 1
  jne .L1208
  .L1206x:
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
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-296], rax
  mov rdi, rax
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-288]
  mov rsi, [rbp-296]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_isKindWithCtx
  .L1208:
  cmp rbx, 3
  jne .L1210
  .L1208x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-328], rax
  cmp qword ptr [rbp-328], 1
  jne .L1212
  mov rdx, [rbp-320]
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-320]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  cmp qword ptr [rbp-360], 0
  jne .L1214
  mov rdi, [rbp-336]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_strTypeName]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_eq
  .L1214:
  mov rax, [rbp-312]
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-376], rax
  cmp qword ptr [rbp-376], 0
  jne .L1216
  mov rdx, [rbp-368]
  mov rax, [rdx+8]
  mov rdx, [rbp-368]
  mov rax, [rdx+16]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-368]
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-392]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_neutralBinderIndexDomain
  .L1216:
  mov rax, 0
  .L1217:
  .L1215:
  jmp .L1213
  .L1212:
  mov rax, [rbp-312]
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-416], rax
  cmp qword ptr [rbp-416], 0
  jne .L1218
  mov rdx, [rbp-408]
  mov rax, [rdx+8]
  mov rdx, [rbp-408]
  mov rax, [rdx+16]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-408]
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-432]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_neutralBinderIndexDomain
  .L1218:
  mov rax, 0
  .L1219:
  .L1213:
  jmp .L1211
  .L1210:
  cmp rbx, 4
  jne .L1220
  .L1210x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L1221
  .L1220:
  call rt_trap_impossible
  .L1221:
  .L1211:
  .L1209:
  .L1207:
  .L1205:
  .L1203:
  .L1201:
  .L1199:
  .L1197:
  .L1195:
  .L1193:
  .L1191:
  .L1189:
  .L1187:
  .L1185:
  .L1183:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_instantiateNullaryCtorFuel_lam1231
vuna_Vunac_x46_Elab_x46_Meta_x46_instantiateNullaryCtorFuel_lam1231:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_instantiateNullaryCtorFuel
vuna_Vunac_x46_Elab_x46_Meta_x46_instantiateNullaryCtorFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 432
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1222:
  mov rax, [rbp-16]
  test rax, rax
  jg .L1223
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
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
  jmp .L1224
  .L1223:
  mov rdi, [rbp-24]
  mov rsi, [rbp-40]
  call vuna_Vunac_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1225
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-104]
  mov rax, [rdx+24]
  mov rdx, [rbp-104]
  mov rax, [rdx+32]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-128]
  test rax, rax
  je .L1227
  mov rdi, [rbp-32]
  mov rsi, [rbp-24]
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_isImplicitDomain
  test rax, rax
  je .L1229
  mov rdi, [rbp-32]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Elab_x46_Types_x46_newMeta
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-208], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, rax
  mov qword ptr [rbp-224], 0
  call vuna_Vunac_x46_Elab_x46_Types_x46_ctxEnv
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rsi, rax
  mov qword ptr [rbp-240], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, rax
  mov qword ptr [rbp-248], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rcx, rax
  mov qword ptr [rbp-256], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_instantiateNullaryCtorFuel
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Meta_x46_instantiateNullaryCtorFuel_lam1231]
  mov rdx, [rbp-272]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Check_x46_bind
  .L1229:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-288], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L1230:
  jmp .L1228
  .L1227:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-336], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L1228:
  jmp .L1226
  .L1225:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-384], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-408]
  mov qword ptr [rdx], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-408]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L1226:
  .L1224:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_instantiateNullaryCtor
vuna_Vunac_x46_Elab_x46_Meta_x46_instantiateNullaryCtor:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L1232:
  mov rdi, 64
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rcx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_instantiateNullaryCtorFuel
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_freshVarValue
vuna_Vunac_x46_Elab_x46_Meta_x46_freshVarValue:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1233:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-64], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_neutralHeadName
vuna_Vunac_x46_Elab_x46_Meta_x46_neutralHeadName:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1234:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1235
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  jmp .L1236
  .L1235:
  cmp qword ptr [rbp-32], 0
  jne .L1237
  .L1235x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rax, [rbp-56]
  jmp .L1238
  .L1237:
  call rt_trap_impossible
  .L1238:
  .L1236:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isBoolGlobal
vuna_Vunac_x46_Elab_x46_Meta_x46_isBoolGlobal:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1239:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Intrinsics_x46_isBoolCanonical
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isBoolType
vuna_Vunac_x46_Elab_x46_Meta_x46_isBoolType:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1240:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 3
  jne .L1241
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_neutralHeadName
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_isBoolGlobal
  .L1241:
  mov rax, 0
  .L1242:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isSortVal
vuna_Vunac_x46_Elab_x46_Meta_x46_isSortVal:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1243:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_forceVal
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L1244
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L1245
  .L1244:
  mov rax, 0
  .L1245:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_resolveOverCtor
vuna_Vunac_x46_Elab_x46_Meta_x46_resolveOverCtor:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L1246:
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L1247
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_isSortVal
  test rax, rax
  je .L1249
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_dualFamilyOf
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L1251
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1252
  .L1251:
  cmp qword ptr [rbp-88], 0
  jne .L1253
  .L1251x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_expectedFamilyOf
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov rdx, [rbp-136]
  mov rcx, [rbp-144]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_resolveOverCtorGo
  .L1253:
  call rt_trap_impossible
  .L1254:
  .L1252:
  jmp .L1250
  .L1249:
  mov rax, [rbp-16]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_expectedFamilyOf
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov rdx, [rbp-176]
  mov rcx, [rbp-184]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_resolveOverCtorGo
  .L1250:
  jmp .L1248
  .L1247:
  cmp qword ptr [rbp-64], 0
  jne .L1255
  .L1247x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_defaultOrOver
  .L1255:
  call rt_trap_impossible
  .L1256:
  .L1248:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_mkCtorTerm
vuna_Vunac_x46_Elab_x46_Meta_x46_mkCtorTerm:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1257:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorFamily
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Representation_x46_findDtData
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L1258
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDataIsRecord
  test rax, rax
  je .L1260
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L1261
  .L1260:
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-112]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1261:
  jmp .L1259
  .L1258:
  cmp qword ptr [rbp-72], 0
  jne .L1262
  .L1258x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-136]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L1263
  .L1262:
  call rt_trap_impossible
  .L1263:
  .L1259:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_shiftCtorArgs
vuna_Vunac_x46_Elab_x46_Meta_x46_shiftCtorArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1264:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1265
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
  mov qword ptr [rbp-80], rax
  mov rdi, 0
  mov rsi, [rbp-16]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_shift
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
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_shiftCtorArgs
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L1266
  .L1265:
  cmp qword ptr [rbp-40], 0
  jne .L1267
  .L1265x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1268
  .L1267:
  call rt_trap_impossible
  .L1268:
  .L1266:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_etaCtorLa
vuna_Vunac_x46_Elab_x46_Meta_x46_etaCtorLa:
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1269:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L1270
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
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Reserved_x46_etaBinderName
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-136], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  mov qword ptr [rbp-192], 0
  call rt_nat_to_int
  mov qword ptr [rbp-200], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-208], rax
  mov rax, 0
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
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-272], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-312], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, rax
  mov qword ptr [rbp-336], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rcx, rax
  mov qword ptr [rbp-344], 0
  call vuna_Vunac_x46_Elab_x46_Meta_x46_etaCtorLa
  mov qword ptr [rbp-352], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-360], 0
  jmp .L1271
  .L1270:
  cmp qword ptr [rbp-56], 0
  jne .L1272
  .L1270x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-384], 0
  jmp .L1273
  .L1272:
  call rt_trap_impossible
  .L1273:
  .L1271:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_dropCount
vuna_Vunac_x46_Elab_x46_Meta_x46_dropCount:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L1274:
  test rbx, rbx
  jg .L1275
  .L1274x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1276
  .L1275:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L1277
  lea rax, [rip + rt_zero_ctor]
  jmp .L1278
  .L1277:
  cmp qword ptr [rbp-40], 1
  jne .L1279
  .L1277x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  sub rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-24], rax
  jmp .L1274
  .L1279:
  call rt_trap_impossible
  .L1280:
  .L1278:
  .L1276:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_etaCtorTerm
vuna_Vunac_x46_Elab_x46_Meta_x46_etaCtorTerm:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1281:
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorTelescope
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_dropCount
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorName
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
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_shiftCtorArgs
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_etaCtorLa
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_ctorRefTermOf
vuna_Vunac_x46_Elab_x46_Meta_x46_ctorRefTermOf:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1282:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1283
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorFamily
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_Intrinsics_x46_isBoolCanonical
  test rax, rax
  je .L1285
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorName
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_boolCtorTerm
  .L1285:
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorTelescope
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-88], rax
  mov rax, 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L1287
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L1288
  .L1287:
  mov rax, [rbp-48]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_etaCtorTerm
  .L1288:
  .L1286:
  jmp .L1284
  .L1283:
  cmp qword ptr [rbp-40], 0
  jne .L1289
  .L1283x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1290
  .L1289:
  call rt_trap_impossible
  .L1290:
  .L1284:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_ctorRefTermEc
vuna_Vunac_x46_Elab_x46_Meta_x46_ctorRefTermEc:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L1291:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_dtCtorLookupEc
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_ctorRefTermOf
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_inferCtorRef
vuna_Vunac_x46_Elab_x46_Meta_x46_inferCtorRef:
  push rbp
  mov rbp, rsp
  sub rsp, 400
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1292:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_dtCtorLookupEc
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L1293
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorFamily
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_Intrinsics_x46_isBoolCanonical
  test rax, rax
  je .L1295
  mov rdi, [rbp-64]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorName
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_boolCtorTerm
  mov qword ptr [rbp-88], rax
  mov rax, [rip + rt_caf_Vunac_x46_Elab_x46_BuiltinEnv_x46_boolTyValue]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-120], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1296
  .L1295:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_hasNoExplicitPi
  test rax, rax
  je .L1297
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-152]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_instantiateNullaryCtor
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L1299
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1300
  .L1299:
  cmp qword ptr [rbp-176], 0
  jne .L1301
  .L1299x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-216]
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-232]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_nullaryCtorTerm
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-272]
  mov qword ptr [rdx], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-280], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1302
  .L1301:
  call rt_trap_impossible
  .L1302:
  .L1300:
  jmp .L1298
  .L1297:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_ctorRefTermEc
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-320]
  mov qword ptr [rdx], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-328], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L1298:
  .L1296:
  jmp .L1294
  .L1293:
  cmp qword ptr [rbp-56], 0
  jne .L1303
  .L1293x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Meta_x46_ctorRefTermEc
  mov qword ptr [rbp-344], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-352]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-384]
  mov qword ptr [rdx], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-392], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-392]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1304
  .L1303:
  call rt_trap_impossible
  .L1304:
  .L1294:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_foldAppTerms
vuna_Vunac_x46_Elab_x46_Meta_x46_foldAppTerms:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1305:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1306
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
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-112], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-88]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-16], rdx
  mov rax, [rbp-56]
  mov qword ptr [rbp-24], rax
  jmp .L1305
  .L1306:
  cmp qword ptr [rbp-40], 0
  jne .L1308
  .L1306x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  jmp .L1309
  .L1308:
  call rt_trap_impossible
  .L1309:
  .L1307:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_ctorAppTermEc
vuna_Vunac_x46_Elab_x46_Meta_x46_ctorAppTermEc:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1310:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 2
  jne .L1311
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Meta_x46_dtCtorLookupEc
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L1313
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorFamily
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_Intrinsics_x46_isBoolCanonical
  test rax, rax
  je .L1315
  mov rdi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_boolCtorTerm
  .L1315:
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorTelescope
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L1317
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_ecDatas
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
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_mkCtorTerm
  .L1317:
  mov rdi, [rbp-80]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_etaCtorTerm
  .L1313:
  cmp qword ptr [rbp-72], 0
  jne .L1319
  .L1313x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-184], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_foldAppTerms
  .L1319:
  call rt_trap_impossible
  .L1320:
  .L1314:
  jmp .L1312
  .L1311:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_foldAppTerms
  .L1312:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_isSortExpr
vuna_Vunac_x46_Elab_x46_Meta_x46_isSortExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1321:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L1322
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
  jne .L1324
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_str_eq
  jmp .L1325
  .L1324:
  mov rax, 0
  .L1325:
  jmp .L1323
  .L1322:
  cmp qword ptr [rbp-32], 0
  jne .L1326
  .L1322x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-112]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call rt_str_eq
  jmp .L1327
  .L1326:
  mov rax, 0
  .L1327:
  .L1323:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_hasFamParams
vuna_Vunac_x46_Elab_x46_Meta_x46_hasFamParams:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1328:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 5
  jne .L1329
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
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_neq
  test rax, rax
  je .L1331
  mov rdi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_isSortExpr
  .L1331:
  mov rax, 0
  .L1332:
  jmp .L1330
  .L1329:
  mov rax, 0
  .L1330:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_baseNameOf
vuna_Vunac_x46_Elab_x46_Meta_x46_baseNameOf:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1333:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Loc_x46_lastSeg
.globl vuna_Vunac_x46_Elab_x46_Meta_x46_ctorFamilyTable
vuna_Vunac_x46_Elab_x46_Meta_x46_ctorFamilyTable:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1334:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Types_x46_ecCtorFamily
.globl vuna_gv_Vunac_x46_Elab_x46_Meta_x46_localSigDictName
vuna_gv_Vunac_x46_Elab_x46_Meta_x46_localSigDictName:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_localSigDictName
.globl vuna_gv_Vunac_x46_Elab_x46_Meta_x46_isOpaqueRuntimeTyDecl
vuna_gv_Vunac_x46_Elab_x46_Meta_x46_isOpaqueRuntimeTyDecl:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vunac_x46_Elab_x46_Meta_x46_isOpaqueRuntimeTyDecl
.section .note.GNU-stack,"",@progbits
