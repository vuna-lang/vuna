.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 8
  .ascii "@dclause"
.Llit_1:
  .quad 27
  .ascii "Base.Effect.Core.handleCore"
.Llit_2:
  .quad 29
  .ascii "Base.Effect.Core.handleCoreAt"
.Llit_3:
  .quad 30
  .ascii "Base.Effect.Core.handleCoreLin"
.Llit_4:
  .quad 27
  .ascii "Base.Effect.Core.handleWith"
.Llit_5:
  .quad 29
  .ascii "Base.Effect.Core.handleWithAt"
.Llit_6:
  .quad 17
  .ascii "Core.handleCoreId"
.Llit_7:
  .quad 31
  .ascii "Base.Effect.Core.handleCoreAtId"
.Llit_8:
  .quad 32
  .ascii "Base.Effect.Core.handleCoreLinId"
.Llit_9:
  .quad 29
  .ascii "Base.Effect.Core.handleWithId"
.Llit_10:
  .quad 31
  .ascii "Base.Effect.Core.handleWithAtId"
.Llit_11:
  .quad 10
  .ascii "__dHandleF"
.Llit_12:
  .quad 10
  .ascii "__dHandleU"
.Llit_13:
  .quad 8
  .ascii "__dAnsU2"
.Llit_14:
  .quad 7
  .ascii "__dAnsF"
.Llit_15:
  .quad 7
  .ascii "__dAnsU"
.section .text
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_directEffectIdBase
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_directEffectIdBase:
  mov rax, 400000000000000000
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_freshBinderAt
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_freshBinderAt:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L0:
  mov rax, 0
  mov qword ptr [rbp-32], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_directEffectIdBase]
  mov rsi, [rbp-16]
  call rt_add
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-72], rdx
  mov rax, 0
  mov qword ptr [rbp-80], rax
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-112], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_cloneNameBump
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_cloneNameBump:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  .L1:
  test rbx, rbx
  jg .L2
  .L1x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_0]
  mov rsi, rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_str_concat
  mov qword ptr [rbp-40], rax
  mov rdi, 1000
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_str_concat
  mov qword ptr [rbp-40], rax
  jmp .L3
  .L2:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_0]
  mov rsi, rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rdi, rbx
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L4
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  sub rbx, 1
  jmp .L1
  .L4:
  mov rax, [rbp-56]
  .L5:
  .L3:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_cloneNameOf
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_cloneNameOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L6:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L7
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, 1000
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_cloneNameBump
  .L7:
  mov rax, [rbp-48]
  .L8:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_findDefByName
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_findDefByName:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L9:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L10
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
  je .L12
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
  jmp .L13
  .L12:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L9
  .L13:
  jmp .L11
  .L10:
  cmp qword ptr [rbp-40], 0
  jne .L14
  .L10x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L15
  .L14:
  call rt_trap_impossible
  .L15:
  .L11:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_cloneFromOf
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_cloneFromOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L16:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_cloneDefOf
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_cloneDefOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L17:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_cloneAnswerOf
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_cloneAnswerOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L18:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_dedupeNames
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_dedupeNames:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  .L19:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L20
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L22
  mov rax, [rbp-48]
  mov qword ptr [rbp-16], rax
  jmp .L19
  .L22:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_dedupeNames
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
  .L23:
  jmp .L21
  .L20:
  cmp qword ptr [rbp-32], 0
  jne .L24
  .L20x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L25
  .L24:
  call rt_trap_impossible
  .L25:
  .L21:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_lookupClone
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_lookupClone:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L26:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L27
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_cloneFromOf
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L29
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
  jmp .L30
  .L29:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L26
  .L30:
  jmp .L28
  .L27:
  cmp qword ptr [rbp-40], 0
  jne .L31
  .L27x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L32
  .L31:
  call rt_trap_impossible
  .L32:
  .L28:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isScalarBinder
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isScalarBinder:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L33:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L34
  mov rdx, [rbp-32]
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L36
  mov rax, 1
  jmp .L37
  .L36:
  cmp qword ptr [rbp-64], 2
  jne .L38
  .L36x:
  mov rax, 1
  jmp .L39
  .L38:
  mov rax, 0
  .L39:
  .L37:
  jmp .L35
  .L34:
  mov rax, 0
  .L35:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_lookupWrapper
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_lookupWrapper:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L40:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L41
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
  mov rdi, [rbp-72]
  mov rsi, [rbp-24]
  call rt_str_eq
  test rax, rax
  je .L43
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
  jmp .L44
  .L43:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L40
  .L44:
  jmp .L42
  .L41:
  cmp qword ptr [rbp-40], 0
  jne .L45
  .L41x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L46
  .L45:
  call rt_trap_impossible
  .L46:
  .L42:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_zipBinderArgs
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_zipBinderArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L47:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L48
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
  jne .L50
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_zipBinderArgs
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L52
  lea rax, [rip + rt_zero_ctor]
  jmp .L53
  .L52:
  cmp qword ptr [rbp-104], 1
  jne .L54
  .L52x:
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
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
  jmp .L55
  .L54:
  call rt_trap_impossible
  .L55:
  .L53:
  jmp .L51
  .L50:
  cmp qword ptr [rbp-72], 0
  jne .L56
  .L50x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L57
  .L56:
  call rt_trap_impossible
  .L57:
  .L51:
  jmp .L49
  .L48:
  cmp qword ptr [rbp-40], 0
  jne .L58
  .L48x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L60
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+16]
  lea rax, [rip + rt_zero_ctor]
  jmp .L61
  .L60:
  cmp qword ptr [rbp-200], 0
  jne .L62
  .L60x:
  lea rax, [rip + rt_zero_ctor]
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
  jmp .L63
  .L62:
  call rt_trap_impossible
  .L63:
  .L61:
  jmp .L59
  .L58:
  call rt_trap_impossible
  .L59:
  .L49:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_lookupArg
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_lookupArg:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  .L64:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L65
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
  jne .L67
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
  jmp .L68
  .L67:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  jmp .L64
  .L68:
  jmp .L66
  .L65:
  cmp qword ptr [rbp-40], 0
  jne .L69
  .L65x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L70
  .L69:
  call rt_trap_impossible
  .L70:
  .L66:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgs
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgs:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 1536
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1536], 0
  mov qword ptr [rbp-1528], 0
  mov qword ptr [rbp-1520], 0
  mov qword ptr [rbp-1512], 0
  mov qword ptr [rbp-1504], 0
  mov qword ptr [rbp-1496], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L71:
  test rbx, rbx
  jg .L72
  .L71x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L73
  .L72:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  test r12, r12
  jne .L74
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_lookupArg
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L76
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  jmp .L77
  .L76:
  cmp qword ptr [rbp-96], 0
  jne .L78
  .L76x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L79
  .L78:
  call rt_trap_impossible
  .L79:
  .L77:
  jmp .L75
  .L74:
  cmp r12, 2
  jne .L80
  .L74x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-160], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, rax
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgsList
  mov qword ptr [rbp-192], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  jmp .L81
  .L80:
  cmp r12, 3
  jne .L82
  .L80x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-232], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, rax
  mov qword ptr [rbp-256], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgs
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-288], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  jmp .L83
  .L82:
  cmp r12, 4
  jne .L84
  .L82x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-328], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-336]
  mov rsi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, rax
  mov qword ptr [rbp-352], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgs
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-368], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-376]
  mov rsi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, rax
  mov qword ptr [rbp-392], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgsFields
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-408], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-416], 0
  jmp .L85
  .L84:
  cmp r12, 6
  jne .L86
  .L84x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-440], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-448]
  mov rsi, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, rax
  mov qword ptr [rbp-464], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgsList
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-480], 0
  jmp .L87
  .L86:
  cmp r12, 7
  jne .L88
  .L86x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-520], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-528]
  mov rsi, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, rax
  mov qword ptr [rbp-544], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgs
  mov qword ptr [rbp-552], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-560], 0
  jmp .L89
  .L88:
  cmp r12, 12
  jne .L90
  .L88x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-568], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-592], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-600]
  mov rsi, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rdx, rax
  mov qword ptr [rbp-616], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgs
  mov qword ptr [rbp-624], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-648], rax
  mov rdi, [rbp-632]
  mov rsi, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rdx, rax
  mov qword ptr [rbp-648], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgs
  mov qword ptr [rbp-656], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rdx, [rbp-664]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rdx, [rbp-664]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-664], 0
  jmp .L91
  .L90:
  cmp r12, 13
  jne .L92
  .L90x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-672], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-680], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-704], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-728], rax
  mov rdi, [rbp-712]
  mov rsi, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdx, rax
  mov qword ptr [rbp-728], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgs
  mov qword ptr [rbp-736], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-744], 0
  jmp .L93
  .L92:
  cmp r12, 14
  jne .L94
  .L92x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-752], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-760], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-776], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-800], rax
  mov rdi, [rbp-784]
  mov rsi, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rdx, rax
  mov qword ptr [rbp-800], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgs
  mov qword ptr [rbp-808], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-816]
  mov rsi, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rdx, rax
  mov qword ptr [rbp-832], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgs
  mov qword ptr [rbp-840], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-848], 0
  jmp .L95
  .L94:
  cmp r12, 15
  jne .L96
  .L94x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-856], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov qword ptr [rbp-880], rax
  mov rdi, [rbp-864]
  mov rsi, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rdx, rax
  mov qword ptr [rbp-880], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgs
  mov qword ptr [rbp-888], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov rdx, [rbp-896]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-896], 0
  jmp .L97
  .L96:
  cmp r12, 16
  jne .L98
  .L96x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-904], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-912], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-920], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-944], rax
  mov rdi, [rbp-928]
  mov rsi, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rdx, rax
  mov qword ptr [rbp-944], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgs
  mov qword ptr [rbp-952], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-960], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-976], rax
  mov rdi, [rbp-960]
  mov rsi, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rdx, rax
  mov qword ptr [rbp-976], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgs
  mov qword ptr [rbp-984], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-992], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-1008], rax
  mov rdi, [rbp-992]
  mov rsi, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rdx, rax
  mov qword ptr [rbp-1008], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgs
  mov qword ptr [rbp-1016], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1024], 0
  jmp .L99
  .L98:
  cmp r12, 17
  jne .L100
  .L98x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1032], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1040], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1048], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1064], rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1072], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rbp-1096], rax
  mov rdi, [rbp-1080]
  mov rsi, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov rdx, rax
  mov qword ptr [rbp-1096], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgs
  mov qword ptr [rbp-1104], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1120], rax
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rbp-1128], rax
  mov rdi, [rbp-1112]
  mov rsi, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov rdx, rax
  mov qword ptr [rbp-1128], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgsAlts
  mov qword ptr [rbp-1136], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1144], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1144], 0
  jmp .L101
  .L100:
  cmp r12, 18
  jne .L102
  .L100x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1152], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1160], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1168], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1176], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1184], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1200], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rbp-1208], rax
  mov rdi, [rbp-1192]
  mov rsi, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov rdx, rax
  mov qword ptr [rbp-1208], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgs
  mov qword ptr [rbp-1216], rax
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1224], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1240], rax
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rbp-1248], rax
  mov rdi, [rbp-1232]
  mov rsi, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov rdx, rax
  mov qword ptr [rbp-1248], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgsAltM
  mov qword ptr [rbp-1256], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1272], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rbp-1280], rax
  mov rdi, [rbp-1264]
  mov rsi, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov rdx, rax
  mov qword ptr [rbp-1280], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgsAltM
  mov qword ptr [rbp-1288], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1312], rax
  mov rdi, [rbp-1296]
  mov rsi, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov rdx, rax
  mov qword ptr [rbp-1312], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgsAltM
  mov qword ptr [rbp-1320], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1224]
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1328], 0
  jmp .L103
  .L102:
  cmp r12, 19
  jne .L104
  .L102x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1336], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1344], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1352], rax
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rbp-1360], rax
  mov rdi, [rbp-1344]
  mov rsi, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov rdx, rax
  mov qword ptr [rbp-1360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgsList
  mov qword ptr [rbp-1368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1376], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov rdx, [rbp-1376]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1376], 0
  jmp .L105
  .L104:
  cmp r12, 20
  jne .L106
  .L104x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1384], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1392], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1400], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1408], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1416], rax
  mov rax, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov qword ptr [rbp-1424], rax
  mov rax, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rbp-1432], rax
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov qword ptr [rbp-1440], rax
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1448], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1456], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1464], rax
  mov rax, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov qword ptr [rbp-1472], rax
  mov rdi, [rbp-1456]
  mov rsi, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rdx, rax
  mov qword ptr [rbp-1472], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgs
  mov qword ptr [rbp-1480], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1488], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1448]
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1488], 0
  jmp .L107
  .L106:
  cmp r12, 1
  jne .L108
  .L106x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L109
  .L108:
  cmp r12, 5
  jne .L110
  .L108x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L111
  .L110:
  cmp r12, 8
  jne .L112
  .L110x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L113
  .L112:
  cmp r12, 9
  jne .L114
  .L112x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L115
  .L114:
  cmp r12, 10
  jne .L116
  .L114x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L117
  .L116:
  cmp r12, 11
  jne .L118
  .L116x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L119
  .L118:
  call rt_trap_impossible
  .L119:
  .L117:
  .L115:
  .L113:
  .L111:
  .L109:
  .L107:
  .L105:
  .L103:
  .L101:
  .L99:
  .L97:
  .L95:
  .L93:
  .L91:
  .L89:
  .L87:
  .L85:
  .L83:
  .L81:
  .L75:
  .L73:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgsList
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgsList:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L120:
  test rbx, rbx
  jg .L121
  .L120x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L122
  .L121:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L123
  lea rax, [rip + rt_zero_ctor]
  jmp .L124
  .L123:
  cmp qword ptr [rbp-48], 1
  jne .L125
  .L123x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgs
  mov qword ptr [rbp-96], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgsList
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L126
  .L125:
  call rt_trap_impossible
  .L126:
  .L124:
  .L122:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgsFields
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgsFields:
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
  .L127:
  test rbx, rbx
  jg .L128
  .L127x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L129
  .L128:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L130
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgs
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, rax
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgsFields
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  jmp .L131
  .L130:
  cmp qword ptr [rbp-48], 0
  jne .L132
  .L130x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L133
  .L132:
  call rt_trap_impossible
  .L133:
  .L131:
  .L129:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgsAlts
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgsAlts:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L134:
  test rbx, rbx
  jg .L135
  .L134x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L136
  .L135:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L137
  lea rax, [rip + rt_zero_ctor]
  jmp .L138
  .L137:
  cmp qword ptr [rbp-48], 1
  jne .L139
  .L137x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgs
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, rax
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgsAlts
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L140
  .L139:
  call rt_trap_impossible
  .L140:
  .L138:
  .L136:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgsAltM
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgsAltM:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L141:
  mov rax, [rbp-16]
  test rax, rax
  jg .L142
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L143
  .L142:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L144
  lea rax, [rip + rt_zero_ctor]
  jmp .L145
  .L144:
  cmp qword ptr [rbp-48], 1
  jne .L146
  .L144x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgs
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  jmp .L147
  .L146:
  call rt_trap_impossible
  .L147:
  .L145:
  .L143:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_irSizeOfList
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_irSizeOfList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L148:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L149
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Ir_x46_Model_x46_irSize
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_irSizeOfList
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L149:
  cmp qword ptr [rbp-32], 0
  jne .L151
  .L149x:
  mov rax, 0
  jmp .L152
  .L151:
  call rt_trap_impossible
  .L152:
  .L150:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineAppIn
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineAppIn:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 416
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L153:
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_flattenApp
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L154
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_lookupWrapper
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L156
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rbp-112], 0
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_zipBinderArgs
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L158
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rax, 64
  mov qword ptr [rbp-160], rax
  mov rax, 8
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Ir_x46_Model_x46_irSize
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_irSizeOfList
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rsi, rax
  mov qword ptr [rbp-200], 0
  call rt_add
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call rt_mul
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rbp-240], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-224]
  mov rsi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, rax
  mov qword ptr [rbp-248], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgs
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-264], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rsi, [rbp-272]
  mov rdx, rax
  mov qword ptr [rbp-280], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineWrappersIn
  mov qword ptr [rbp-288], rax
  mov rdi, rax
  mov qword ptr [rbp-288], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-296], rax
  mov rax, 1
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  jmp .L159
  .L158:
  cmp qword ptr [rbp-144], 0
  jne .L160
  .L158x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-320], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineAppKids
  .L160:
  call rt_trap_impossible
  .L161:
  .L159:
  jmp .L157
  .L156:
  cmp qword ptr [rbp-96], 0
  jne .L162
  .L156x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-352], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rsi, [rbp-360]
  mov rdx, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineAppKids
  .L162:
  call rt_trap_impossible
  .L163:
  .L157:
  jmp .L155
  .L154:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-384], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rsi, [rbp-392]
  mov rdx, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineAppKids
  .L155:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineAppKids
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineAppKids:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L164:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-56]
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineWrappersIn
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-88]
  mov rdx, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineListIn
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  test rax, rax
  je .L165
  mov rax, 1
  jmp .L166
  .L165:
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  .L166:
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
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
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineWrappersIn
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineWrappersIn:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 2112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-2112], 0
  mov qword ptr [rbp-2080], 0
  mov qword ptr [rbp-2048], 0
  mov qword ptr [rbp-2016], 0
  mov qword ptr [rbp-1984], 0
  mov qword ptr [rbp-1952], 0
  mov qword ptr [rbp-1920], 0
  mov qword ptr [rbp-1888], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L167:
  test rbx, rbx
  jg .L168
  .L167x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  jmp .L169
  .L168:
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 14
  jne .L170
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-104], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-112]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineAppIn
  .L170:
  cmp r12, 2
  jne .L172
  .L170x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-160], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, [rbp-168]
  mov rdx, rax
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineListIn
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-184]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-216], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  jmp .L173
  .L172:
  cmp r12, 3
  jne .L174
  .L172x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-288], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rsi, [rbp-296]
  mov rdx, rax
  mov qword ptr [rbp-304], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineWrappersIn
  mov qword ptr [rbp-312], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-344], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-312]
  mov qword ptr [rbp-312], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  jmp .L175
  .L174:
  cmp r12, 4
  jne .L176
  .L174x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-416], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rsi, [rbp-424]
  mov rdx, rax
  mov qword ptr [rbp-432], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineWrappersIn
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-448], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rsi, [rbp-456]
  mov rdx, rax
  mov qword ptr [rbp-464], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineFieldsIn
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-440]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-472]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-504], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-440]
  mov qword ptr [rbp-440], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  test rax, rax
  je .L178
  mov rax, 1
  jmp .L179
  .L178:
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  .L179:
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-536], 0
  jmp .L177
  .L176:
  cmp r12, 6
  jne .L180
  .L176x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-544], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-560], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rsi, [rbp-568]
  mov rdx, rax
  mov qword ptr [rbp-576], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineListIn
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-584]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-600], rax
  call rt_alloc32
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-584]
  mov qword ptr [rbp-584], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-624], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-632]
  mov qword ptr [rdx], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rdx, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-632], 0
  jmp .L181
  .L180:
  cmp r12, 7
  jne .L182
  .L180x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-640], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-648], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-664], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-680], rax
  mov rdi, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rsi, [rbp-672]
  mov rdx, rax
  mov qword ptr [rbp-680], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineWrappersIn
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-688]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-712], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rdx, [rbp-720]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rdx, [rbp-720]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-728], rax
  mov rdi, [rbp-688]
  mov qword ptr [rbp-688], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-736], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-744], 0
  jmp .L183
  .L182:
  cmp r12, 12
  jne .L184
  .L182x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-752], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-760], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-776], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-792], rax
  mov rdi, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rsi, [rbp-784]
  mov rdx, rax
  mov qword ptr [rbp-792], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineWrappersIn
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-808], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-824], rax
  mov rdi, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov rsi, [rbp-816]
  mov rdx, rax
  mov qword ptr [rbp-824], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineWrappersIn
  mov qword ptr [rbp-832], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-800]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-848], rax
  mov rdi, [rbp-832]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-856], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rdx, [rbp-864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov rdx, [rbp-864]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rdx, [rbp-864]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-864], 0
  mov qword ptr [rbp-872], rax
  mov rdi, [rbp-800]
  mov qword ptr [rbp-800], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  test rax, rax
  je .L186
  mov rax, 1
  jmp .L187
  .L186:
  mov rdi, [rbp-832]
  mov qword ptr [rbp-832], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  .L187:
  mov qword ptr [rbp-880], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-888], 0
  jmp .L185
  .L184:
  cmp r12, 13
  jne .L188
  .L184x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-896], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-904], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-920], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-936], rax
  mov rdi, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rsi, [rbp-928]
  mov rdx, rax
  mov qword ptr [rbp-936], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineWrappersIn
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-960], rax
  mov rdi, [rbp-944]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-968], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rdx, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov rdx, [rbp-976]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rdx, [rbp-976]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-984], rax
  mov rdi, [rbp-944]
  mov qword ptr [rbp-944], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-992], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rdx, [rbp-1000]
  mov qword ptr [rdx], rax
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1000], 0
  jmp .L189
  .L188:
  cmp r12, 15
  jne .L190
  .L188x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1008], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1016], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rbp-1032], rax
  mov rdi, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rsi, [rbp-1024]
  mov rdx, rax
  mov qword ptr [rbp-1032], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineWrappersIn
  mov qword ptr [rbp-1040], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1048], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rbp-1064], rax
  mov rdi, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1072], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rdx, [rbp-1080]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1080], 0
  jmp .L191
  .L190:
  cmp r12, 16
  jne .L192
  .L190x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1088], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1096], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1112], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1120], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1128], rax
  mov rdi, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rsi, [rbp-1120]
  mov rdx, rax
  mov qword ptr [rbp-1128], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineWrappersIn
  mov qword ptr [rbp-1136], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1144], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-1160], rax
  mov rdi, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov rsi, [rbp-1152]
  mov rdx, rax
  mov qword ptr [rbp-1160], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineWrappersIn
  mov qword ptr [rbp-1168], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1176], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1184], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1192], rax
  mov rdi, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov rsi, [rbp-1184]
  mov rdx, rax
  mov qword ptr [rbp-1192], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineWrappersIn
  mov qword ptr [rbp-1200], rax
  mov rdi, [rbp-1136]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1208], rax
  mov rdi, [rbp-1168]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1216], rax
  mov rdi, [rbp-1200]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1224], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1232], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov rdx, [rbp-1232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov rdx, [rbp-1232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov rdx, [rbp-1232]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-1240], rax
  mov rdi, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  test rax, rax
  je .L194
  mov rax, 1
  jmp .L195
  .L194:
  mov rdi, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  test rax, rax
  je .L196
  mov rax, 1
  jmp .L197
  .L196:
  mov rdi, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  .L197:
  .L195:
  mov qword ptr [rbp-1248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1256], rax
  mov rax, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov rdx, [rbp-1256]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1256], 0
  jmp .L193
  .L192:
  cmp r12, 17
  jne .L198
  .L192x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1264], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1272], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1280], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1288], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1296], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov qword ptr [rbp-1312], rax
  mov rdi, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov rsi, [rbp-1304]
  mov rdx, rax
  mov qword ptr [rbp-1312], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineWrappersIn
  mov qword ptr [rbp-1320], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1328], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1336], rax
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov qword ptr [rbp-1344], rax
  mov rdi, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov rsi, [rbp-1336]
  mov rdx, rax
  mov qword ptr [rbp-1344], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineAltsIn
  mov qword ptr [rbp-1352], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rbp-1360], rax
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rbp-1368], rax
  mov rdi, [rbp-1320]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1376], rax
  mov rdi, [rbp-1352]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1384], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rbp-1400], rax
  mov rdi, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  test rax, rax
  je .L200
  mov rax, 1
  jmp .L201
  .L200:
  mov rdi, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  .L201:
  mov qword ptr [rbp-1408], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1416], rax
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov rdx, [rbp-1416]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov rdx, [rbp-1416]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1416], 0
  jmp .L199
  .L198:
  cmp r12, 18
  jne .L202
  .L198x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1424], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1432], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1440], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1448], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1456], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1464], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1472], rax
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov qword ptr [rbp-1480], rax
  mov rdi, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rsi, [rbp-1472]
  mov rdx, rax
  mov qword ptr [rbp-1480], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineWrappersIn
  mov qword ptr [rbp-1488], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1496], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1504], rax
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov qword ptr [rbp-1512], rax
  mov rdi, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov rsi, [rbp-1504]
  mov rdx, rax
  mov qword ptr [rbp-1512], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineAltMIn
  mov qword ptr [rbp-1520], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1528], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1536], rax
  mov rax, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov qword ptr [rbp-1544], rax
  mov rdi, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  mov rsi, [rbp-1536]
  mov rdx, rax
  mov qword ptr [rbp-1544], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineAltMIn
  mov qword ptr [rbp-1552], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1560], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1568], rax
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov qword ptr [rbp-1576], rax
  mov rdi, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov rsi, [rbp-1568]
  mov rdx, rax
  mov qword ptr [rbp-1576], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineAltMIn
  mov qword ptr [rbp-1584], rax
  mov rdi, [rbp-1488]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1592], rax
  mov rax, [rbp-1432]
  mov qword ptr [rbp-1600], rax
  mov rdi, [rbp-1520]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1608], rax
  mov rdi, [rbp-1552]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1616], rax
  mov rdi, [rbp-1584]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1624], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1632], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  mov rdx, [rbp-1632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1600]
  mov rdx, [rbp-1632]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  mov rdx, [rbp-1632]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1616]
  mov qword ptr [rbp-1616], 0
  mov rdx, [rbp-1632]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1624]
  mov qword ptr [rbp-1624], 0
  mov rdx, [rbp-1632]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1632], 0
  mov qword ptr [rbp-1640], rax
  mov rdi, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  test rax, rax
  je .L204
  mov rax, 1
  jmp .L205
  .L204:
  mov rdi, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  test rax, rax
  je .L206
  mov rax, 1
  jmp .L207
  .L206:
  mov rdi, [rbp-1552]
  mov qword ptr [rbp-1552], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  test rax, rax
  je .L208
  mov rax, 1
  jmp .L209
  .L208:
  mov rdi, [rbp-1584]
  mov qword ptr [rbp-1584], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  .L209:
  .L207:
  .L205:
  mov qword ptr [rbp-1648], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1656], rax
  mov rax, [rbp-1640]
  mov qword ptr [rbp-1640], 0
  mov rdx, [rbp-1656]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1648]
  mov qword ptr [rbp-1648], 0
  mov rdx, [rbp-1656]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1656], 0
  jmp .L203
  .L202:
  cmp r12, 19
  jne .L210
  .L202x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1664], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1672], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1680], rax
  mov rax, [rbp-1664]
  mov qword ptr [rbp-1664], 0
  mov qword ptr [rbp-1688], rax
  mov rdi, [rbp-1672]
  mov qword ptr [rbp-1672], 0
  mov rsi, [rbp-1680]
  mov rdx, rax
  mov qword ptr [rbp-1688], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineListIn
  mov qword ptr [rbp-1696], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1704], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1712], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov rdx, [rbp-1712]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1712], 0
  mov qword ptr [rbp-1720], rax
  mov rdi, [rbp-1696]
  mov qword ptr [rbp-1696], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1728], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1736], rax
  mov rax, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  mov rdx, [rbp-1736]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  mov rdx, [rbp-1736]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1736], 0
  jmp .L211
  .L210:
  cmp r12, 20
  jne .L212
  .L210x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1744], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1752], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1760], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1768], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1776], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1784], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1792], rax
  mov rax, [rbp-1776]
  mov qword ptr [rbp-1776], 0
  mov qword ptr [rbp-1800], rax
  mov rdi, [rbp-1784]
  mov qword ptr [rbp-1784], 0
  mov rsi, [rbp-1792]
  mov rdx, rax
  mov qword ptr [rbp-1800], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineWrappersIn
  mov qword ptr [rbp-1808], rax
  mov rax, [rbp-1744]
  mov qword ptr [rbp-1744], 0
  mov qword ptr [rbp-1816], rax
  mov rax, [rbp-1752]
  mov qword ptr [rbp-1752], 0
  mov qword ptr [rbp-1824], rax
  mov rax, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  mov qword ptr [rbp-1832], rax
  mov rax, [rbp-1768]
  mov qword ptr [rbp-1840], rax
  mov rdi, [rbp-1808]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1848], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1856], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, [rbp-1816]
  mov qword ptr [rbp-1816], 0
  mov rdx, [rbp-1856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1824]
  mov qword ptr [rbp-1824], 0
  mov rdx, [rbp-1856]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  mov rdx, [rbp-1856]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1840]
  mov rdx, [rbp-1856]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1848]
  mov qword ptr [rbp-1848], 0
  mov rdx, [rbp-1856]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1856], 0
  mov qword ptr [rbp-1864], rax
  mov rdi, [rbp-1808]
  mov qword ptr [rbp-1808], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1872], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1880], rax
  mov rax, [rbp-1864]
  mov qword ptr [rbp-1864], 0
  mov rdx, [rbp-1880]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1872]
  mov qword ptr [rbp-1872], 0
  mov rdx, [rbp-1880]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1880], 0
  jmp .L213
  .L212:
  test r12, r12
  jne .L214
  .L212x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1896], rax
  mov rax, 0
  mov qword ptr [rbp-1904], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1912], rax
  mov rax, [rbp-1896]
  mov qword ptr [rbp-1896], 0
  mov rdx, [rbp-1912]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1904]
  mov rdx, [rbp-1912]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1912], 0
  jmp .L215
  .L214:
  cmp r12, 1
  jne .L216
  .L214x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1928], rax
  mov rax, 0
  mov qword ptr [rbp-1936], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1944], rax
  mov rax, [rbp-1928]
  mov qword ptr [rbp-1928], 0
  mov rdx, [rbp-1944]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1936]
  mov rdx, [rbp-1944]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1944], 0
  jmp .L217
  .L216:
  cmp r12, 5
  jne .L218
  .L216x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1960], rax
  mov rax, 0
  mov qword ptr [rbp-1968], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1976], rax
  mov rax, [rbp-1960]
  mov qword ptr [rbp-1960], 0
  mov rdx, [rbp-1976]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1968]
  mov rdx, [rbp-1976]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1976], 0
  jmp .L219
  .L218:
  cmp r12, 8
  jne .L220
  .L218x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1992], rax
  mov rax, 0
  mov qword ptr [rbp-2000], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2008], rax
  mov rax, [rbp-1992]
  mov qword ptr [rbp-1992], 0
  mov rdx, [rbp-2008]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2000]
  mov rdx, [rbp-2008]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2008], 0
  jmp .L221
  .L220:
  cmp r12, 9
  jne .L222
  .L220x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2024], rax
  mov rax, 0
  mov qword ptr [rbp-2032], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2040], rax
  mov rax, [rbp-2024]
  mov qword ptr [rbp-2024], 0
  mov rdx, [rbp-2040]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2032]
  mov rdx, [rbp-2040]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2040], 0
  jmp .L223
  .L222:
  cmp r12, 10
  jne .L224
  .L222x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2056], rax
  mov rax, 0
  mov qword ptr [rbp-2064], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2072], rax
  mov rax, [rbp-2056]
  mov qword ptr [rbp-2056], 0
  mov rdx, [rbp-2072]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2064]
  mov rdx, [rbp-2072]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2072], 0
  jmp .L225
  .L224:
  cmp r12, 11
  jne .L226
  .L224x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2088], rax
  mov rax, 0
  mov qword ptr [rbp-2096], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2104], rax
  mov rax, [rbp-2088]
  mov qword ptr [rbp-2088], 0
  mov rdx, [rbp-2104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2096]
  mov rdx, [rbp-2104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2104], 0
  jmp .L227
  .L226:
  call rt_trap_impossible
  .L227:
  .L225:
  .L223:
  .L221:
  .L219:
  .L217:
  .L215:
  .L213:
  .L211:
  .L203:
  .L199:
  .L193:
  .L191:
  .L189:
  .L185:
  .L183:
  .L181:
  .L177:
  .L175:
  .L173:
  .L171:
  .L169:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineListIn
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineListIn:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L228:
  test rbx, rbx
  jg .L229
  .L228x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  jmp .L230
  .L229:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L231
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  mov rax, 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L232
  .L231:
  cmp qword ptr [rbp-72], 1
  jne .L233
  .L231x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-128]
  mov rdx, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineWrappersIn
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-152], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-160]
  mov rdx, rax
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineListIn
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-144]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  test rax, rax
  je .L235
  mov rax, 1
  jmp .L236
  .L235:
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  .L236:
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  jmp .L234
  .L233:
  call rt_trap_impossible
  .L234:
  .L232:
  .L230:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineFieldsIn
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineFieldsIn:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L237:
  test rbx, rbx
  jg .L238
  .L237x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  jmp .L239
  .L238:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L240
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-128]
  mov rdx, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineWrappersIn
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-152], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-160]
  mov rdx, rax
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineFieldsIn
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-144]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-176]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  test rax, rax
  je .L242
  mov rax, 1
  jmp .L243
  .L242:
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  .L243:
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  jmp .L241
  .L240:
  cmp qword ptr [rbp-72], 0
  jne .L244
  .L240x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-256], rax
  mov rax, 0
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  jmp .L245
  .L244:
  call rt_trap_impossible
  .L245:
  .L241:
  .L239:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineAltsIn
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineAltsIn:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L246:
  test rbx, rbx
  jg .L247
  .L246x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  jmp .L248
  .L247:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L249
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  mov rax, 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L250
  .L249:
  cmp qword ptr [rbp-72], 1
  jne .L251
  .L249x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-128]
  mov rdx, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineWrappersIn
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-160], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, [rbp-168]
  mov rdx, rax
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineAltsIn
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rbp-192], 0
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-152]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-184]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  test rax, rax
  je .L253
  mov rax, 1
  jmp .L254
  .L253:
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  .L254:
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  jmp .L252
  .L251:
  call rt_trap_impossible
  .L252:
  .L250:
  .L248:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineAltMIn
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineAltMIn:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L255:
  mov rax, [rbp-24]
  test rax, rax
  jg .L256
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  jmp .L257
  .L256:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L258
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  mov rax, 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L259
  .L258:
  cmp qword ptr [rbp-72], 1
  jne .L260
  .L258x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  sub rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, [rbp-120]
  mov rdx, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineWrappersIn
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rbp-152], 0
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-144]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  jmp .L261
  .L260:
  call rt_trap_impossible
  .L261:
  .L259:
  .L257:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineDefOnce
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineDefOnce:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L262:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L263
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+48]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+64]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rax, 64
  mov qword ptr [rbp-120], rax
  mov rax, 8
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irSize
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call rt_mul
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-152]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineWrappersIn
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-168]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-232], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-176]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+64], rax
  mov qword ptr [rbp-248], rdx
  mov rdi, [rbp-168]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-264]
  mov qword ptr [rdx], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L264
  .L263:
  call rt_trap_impossible
  .L264:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineDefsOnceGo
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineDefsOnceGo:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L265:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L266
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineDefOnce
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineDefsOnceGo
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  test rax, rax
  je .L268
  mov rax, 1
  jmp .L269
  .L268:
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  .L269:
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  jmp .L267
  .L266:
  cmp qword ptr [rbp-48], 0
  jne .L270
  .L266x:
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-160], rax
  mov rax, 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L271
  .L270:
  call rt_trap_impossible
  .L271:
  .L267:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineDefsOnce
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineDefsOnce:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L272:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineDefsOnceGo
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isHandlerCombinator
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isHandlerCombinator:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L273:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L274
  mov rax, 1
  jmp .L275x
  .L274:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  .L275:
  test rax, rax
  je .L276
  .L275x:
  mov rax, 1
  jmp .L277x
  .L276:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  .L277:
  test rax, rax
  je .L278
  .L277x:
  mov rax, 1
  jmp .L279x
  .L278:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  .L279:
  test rax, rax
  je .L280
  .L279x:
  mov rax, 1
  jmp .L281x
  .L280:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  .L281:
  test rax, rax
  je .L282
  .L281x:
  mov rax, 1
  jmp .L283x
  .L282:
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_str_eq
  .L283:
  test rax, rax
  je .L284
  .L283x:
  mov rax, 1
  jmp .L285x
  .L284:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_str_eq
  .L285:
  test rax, rax
  je .L286
  .L285x:
  mov rax, 1
  jmp .L287x
  .L286:
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call rt_str_eq
  .L287:
  test rax, rax
  je .L288
  .L287x:
  mov rax, 1
  jmp .L289x
  .L288:
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_str_eq
  .L289:
  test rax, rax
  je .L290
  .L289x:
  mov rax, 1
  jmp .L291
  .L290:
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L291:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isExpandableCombinator
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isExpandableCombinator:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L292:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L293
  mov rax, 1
  jmp .L294x
  .L293:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  .L294:
  test rax, rax
  je .L295
  .L294x:
  mov rax, 1
  jmp .L296x
  .L295:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  .L296:
  test rax, rax
  je .L297
  .L296x:
  mov rax, 1
  jmp .L298x
  .L297:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  .L298:
  test rax, rax
  je .L299
  .L298x:
  mov rax, 1
  jmp .L300
  .L299:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L300:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_opHIndex
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_opHIndex:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L301:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L302
  mov rax, 1
  jmp .L303x
  .L302:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  .L303:
  test rax, rax
  je .L304
  .L303x:
  mov rax, 6
  jmp .L305
  .L304:
  mov rax, 5
  .L305:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_nthIr
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_nthIr:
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
  .L306:
  test rbx, rbx
  jge .L307
  .L306x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L308
  .L307:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L309
  lea rax, [rip + rt_zero_ctor]
  jmp .L310
  .L309:
  cmp qword ptr [rbp-40], 1
  jne .L311
  .L309x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test rbx, rbx
  jne .L313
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
  jmp .L314
  .L313:
  sub rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L306
  .L314:
  jmp .L312
  .L311:
  call rt_trap_impossible
  .L312:
  .L310:
  .L308:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_argIdsOf
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_argIdsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 544
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L315:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L316
  mov rax, 1
  jmp .L317x
  .L316:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_str_eq
  .L317:
  test rax, rax
  je .L318
  .L317x:
  mov rdi, 2
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_nthIr
  mov qword ptr [rbp-64], rax
  mov rdi, 3
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_nthIr
  mov qword ptr [rbp-72], rax
  mov rdi, 4
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_nthIr
  mov qword ptr [rbp-80], rax
  mov rdi, 5
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_nthIr
  mov qword ptr [rbp-88], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+24]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L320
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 1
  jne .L322
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 1
  jne .L324
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 1
  jne .L326
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-272], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-280]
  mov qword ptr [rdx], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-288], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L327
  .L326:
  lea rax, [rip + rt_zero_ctor]
  .L327:
  jmp .L325
  .L324:
  lea rax, [rip + rt_zero_ctor]
  .L325:
  jmp .L323
  .L322:
  lea rax, [rip + rt_zero_ctor]
  .L323:
  jmp .L321
  .L320:
  lea rax, [rip + rt_zero_ctor]
  .L321:
  jmp .L319
  .L318:
  mov rdi, 2
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_nthIr
  mov qword ptr [rbp-304], rax
  mov rdi, 3
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_nthIr
  mov qword ptr [rbp-312], rax
  mov rdi, 4
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_nthIr
  mov qword ptr [rbp-320], rax
  mov rdi, 6
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_nthIr
  mov qword ptr [rbp-328], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-336]
  mov qword ptr [rdx], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-352]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-352]
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-352]
  mov rax, [rdx+24]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-400], rax
  cmp qword ptr [rbp-400], 1
  jne .L328
  mov rdx, [rbp-392]
  mov rax, [rdx+8]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-424], rax
  cmp qword ptr [rbp-424], 1
  jne .L330
  mov rdx, [rbp-416]
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-448], rax
  cmp qword ptr [rbp-448], 1
  jne .L332
  mov rdx, [rbp-440]
  mov rax, [rdx+8]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-472], rax
  cmp qword ptr [rbp-472], 1
  jne .L334
  mov rdx, [rbp-464]
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-512], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-488]
  mov rdx, [rbp-520]
  mov qword ptr [rdx], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-504]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-512]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-528], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-528]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L335
  .L334:
  lea rax, [rip + rt_zero_ctor]
  .L335:
  jmp .L333
  .L332:
  lea rax, [rip + rt_zero_ctor]
  .L333:
  jmp .L331
  .L330:
  lea rax, [rip + rt_zero_ctor]
  .L331:
  jmp .L329
  .L328:
  lea rax, [rip + rt_zero_ctor]
  .L329:
  .L319:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_buildHandle
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_buildHandle:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 688
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov rbx, r9
  .L336:
  mov qword ptr [rbp-64], rbx
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-72], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov rdi, rbx
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_freshBinderAt
  mov qword ptr [rbp-96], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  call rt_str_from_int
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_freshBinderAt
  mov qword ptr [rbp-144], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffTypeName]
  mov qword ptr [rbp-152], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffMkCtor]
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-176], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-192], rdx
  mov rax, [rbp-144]
  mov qword ptr [rbp-200], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-224], rdx
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov qword ptr [rbp-240], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-256], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-312], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-336], rdx
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-352], rdx
  call rt_alloc32
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-368], rdx
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-384], rdx
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-400], rdx
  call rt_alloc32
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-256]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-416], rdx
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-424]
  mov qword ptr [rdx], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-432], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffTypeName]
  mov qword ptr [rbp-440], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-440]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-464], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-464]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-480], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-504], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-504]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-528], rdx
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-480]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-488]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-528]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-544], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffTypeName]
  mov qword ptr [rbp-552], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffMkCtor]
  mov qword ptr [rbp-560], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-576], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-584], rax
  call rt_alloc32
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-576]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-584]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-600], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-616], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-600]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-608]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-616]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-632], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-640], rax
  call rt_alloc32
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-632]
  mov rdx, [rbp-648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-640]
  mov rdx, [rbp-648]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-656], rdx
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-552]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-560]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-568]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-656]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-672], rdx
  mov rax, rbx
  add rax, 2
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-680], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-672]
  mov rdx, [rbp-688]
  mov qword ptr [rdx], rax
  mov rax, [rbp-680]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_buildHandleAnswer
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_buildHandleAnswer:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 864
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov rbx, r9
  .L337:
  mov qword ptr [rbp-64], rbx
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-72], rax
  mov rdi, rbx
  call rt_str_from_int
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov rdi, rbx
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_freshBinderAt
  mov qword ptr [rbp-96], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  call rt_str_from_int
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_freshBinderAt
  mov qword ptr [rbp-144], rax
  mov rax, rbx
  add rax, 2
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-152], rax
  mov qword ptr [rbp-160], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  call rt_str_from_int
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_freshBinderAt
  mov qword ptr [rbp-192], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffTypeName]
  mov qword ptr [rbp-200], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffMkCtor]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-224], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-240], rdx
  mov rax, [rbp-144]
  mov qword ptr [rbp-248], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-272], rdx
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov qword ptr [rbp-288], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-304], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-360], rdx
  lea rax, [rip + rt_zero_ctor]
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
  mov qword ptr [rbp-384], rdx
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-400], rdx
  call rt_alloc32
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-416], rdx
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-432], rdx
  call rt_alloc32
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-448], rdx
  call rt_alloc32
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-304]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-464], rdx
  call rt_alloc32
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-472]
  mov qword ptr [rdx], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-480], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffTypeName]
  mov qword ptr [rbp-488], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-488]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-512], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-512]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-528], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-552], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-560], rax
  call rt_alloc32
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-552]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-560]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-576], rdx
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-528]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-536]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-544]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-576]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-592], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffTypeName]
  mov qword ptr [rbp-600], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffMkCtor]
  mov qword ptr [rbp-608], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-624], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-624]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-632]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-648], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-664], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-648]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-656]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-664]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-680], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-688], rax
  call rt_alloc32
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-680]
  mov rdx, [rbp-696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  mov rdx, [rbp-696]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-704], rdx
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-600]
  mov rdx, [rbp-712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-608]
  mov rdx, [rbp-712]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-616]
  mov rdx, [rbp-712]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-704]
  mov rdx, [rbp-712]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-720], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffTypeName]
  mov qword ptr [rbp-728], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffMkCtor]
  mov qword ptr [rbp-736], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-752], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-760], rax
  call rt_alloc32
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-752]
  mov rdx, [rbp-768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-760]
  mov rdx, [rbp-768]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-776], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-792], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-776]
  mov rdx, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-784]
  mov rdx, [rbp-800]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-792]
  mov rdx, [rbp-800]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-808], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-816], rax
  call rt_alloc32
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-808]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-816]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-832], rdx
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-728]
  mov rdx, [rbp-840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-736]
  mov rdx, [rbp-840]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-744]
  mov rdx, [rbp-840]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-832]
  mov rdx, [rbp-840]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-848], rdx
  mov rax, rbx
  add rax, 3
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-856], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-848]
  mov rdx, [rbp-864]
  mov qword ptr [rdx], rax
  mov rax, [rbp-856]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_buildHandleFor
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_buildHandleFor:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L338:
  mov rax, [rbp-16]
  test rax, rax
  je .L339
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  mov r8, [rbp-56]
  mov r9, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_buildHandleAnswer
  .L339:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  mov r8, [rbp-56]
  mov r9, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_buildHandle
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isAnswerTy
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isAnswerTy:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L341:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L342
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 8
  jne .L344
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdi, [rbp-64]
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffTypeName]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L344:
  mov rax, 0
  .L345:
  jmp .L343
  .L342:
  mov rax, 0
  .L343:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isAbortResult
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isAbortResult:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L346:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L347
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 7
  jne .L349
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L350
  .L349:
  cmp rbx, 6
  jne .L351
  .L349x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L352
  .L351:
  cmp rbx, 4
  jne .L353
  .L351x:
  mov rax, 1
  jmp .L354
  .L353:
  cmp rbx, 3
  jne .L355
  .L353x:
  mov rax, 1
  jmp .L356
  .L355:
  cmp rbx, 2
  jne .L357
  .L355x:
  mov rax, 1
  jmp .L358
  .L357:
  cmp rbx, 1
  jne .L359
  .L357x:
  mov rax, 1
  jmp .L360
  .L359:
  cmp rbx, 8
  jne .L361
  .L359x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdi, [rbp-80]
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffTypeName]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_neq
  .L361:
  mov rax, 0
  .L362:
  .L360:
  .L358:
  .L356:
  .L354:
  .L352:
  .L350:
  jmp .L348
  .L347:
  mov rax, 0
  .L348:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_stripClauseWrap
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_stripClauseWrap:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L363:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 14
  jne .L364
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 5
  jne .L366
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L368
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 20
  jne .L370
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  jmp .L363
  .L370:
  mov rax, [rbp-16]
  .L371:
  jmp .L369
  .L368:
  mov rax, [rbp-16]
  .L369:
  jmp .L367
  .L366:
  mov rax, [rbp-16]
  .L367:
  jmp .L365
  .L364:
  cmp qword ptr [rbp-32], 7
  jne .L372
  .L364x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-16], rax
  jmp .L363
  .L372:
  mov rax, [rbp-16]
  .L373:
  .L365:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_globalClauseOf
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_globalClauseOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L374:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_stripClauseWrap
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L375
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L376
  .L375:
  lea rax, [rip + rt_zero_ctor]
  .L376:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOf
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOf:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1024
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-984], 0
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-952], 0
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-936], 0
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L377:
  test rbx, rbx
  jg .L378
  .L377x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L379
  .L378:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 14
  jne .L380
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_flattenApp
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-88], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOfList
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L382
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isExpandableCombinator
  test rax, rax
  je .L384
  mov rdi, [rbp-88]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  mov qword ptr [rbp-144], 0
  call rt_nat_to_int
  mov qword ptr [rbp-152], rax
  mov rax, 7
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_eq_int
  jmp .L385
  .L384:
  mov rax, 0
  .L385:
  test rax, rax
  je .L386
  .L385x:
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_opHIndex
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, rax
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_nthIr
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 1
  jne .L388
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdi, rax
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_globalClauseOf
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L388:
  cmp qword ptr [rbp-192], 0
  jne .L390
  .L388x:
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  jmp .L391
  .L390:
  call rt_trap_impossible
  .L391:
  .L389:
  jmp .L387
  .L386:
  mov rax, [rbp-112]
  .L387:
  jmp .L383
  .L382:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  mov qword ptr [rbp-232], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOf
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L383:
  jmp .L381
  .L380:
  cmp qword ptr [rbp-40], 2
  jne .L392
  .L380x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-280], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOfList
  .L392:
  cmp qword ptr [rbp-40], 3
  jne .L394
  .L392x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  sub rbx, 1
  mov rax, [rbp-304]
  mov qword ptr [rbp-24], rax
  jmp .L377
  .L394:
  cmp qword ptr [rbp-40], 4
  jne .L396
  .L394x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-368]
  mov rsi, rax
  mov qword ptr [rbp-376], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOf
  mov qword ptr [rbp-384], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-392]
  mov rsi, rax
  mov qword ptr [rbp-400], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOfFields
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L396:
  cmp qword ptr [rbp-40], 6
  jne .L398
  .L396x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-424], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-432]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOfList
  .L398:
  cmp qword ptr [rbp-40], 7
  jne .L400
  .L398x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-464], rax
  sub rbx, 1
  mov rax, [rbp-464]
  mov qword ptr [rbp-24], rax
  jmp .L377
  .L400:
  cmp qword ptr [rbp-40], 12
  jne .L402
  .L400x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-488], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-496]
  mov rsi, rax
  mov qword ptr [rbp-504], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOf
  mov qword ptr [rbp-512], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-520]
  mov rsi, rax
  mov qword ptr [rbp-528], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOf
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L402:
  cmp qword ptr [rbp-40], 13
  jne .L404
  .L402x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-560], rax
  sub rbx, 1
  mov rax, [rbp-560]
  mov qword ptr [rbp-24], rax
  jmp .L377
  .L404:
  cmp qword ptr [rbp-40], 15
  jne .L406
  .L404x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-568], rax
  sub rbx, 1
  mov rax, [rbp-568]
  mov qword ptr [rbp-24], rax
  jmp .L377
  .L406:
  cmp qword ptr [rbp-40], 16
  jne .L408
  .L406x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-592], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-600]
  mov rsi, rax
  mov qword ptr [rbp-608], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOf
  mov qword ptr [rbp-616], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-624]
  mov rsi, rax
  mov qword ptr [rbp-632], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOf
  mov qword ptr [rbp-640], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-656], rax
  mov rdi, [rbp-648]
  mov rsi, rax
  mov qword ptr [rbp-656], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOf
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rsi, rax
  mov qword ptr [rbp-664], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-672], rax
  mov rdi, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L408:
  cmp qword ptr [rbp-40], 17
  jne .L410
  .L408x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-696], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-704], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-720], rax
  mov rdi, [rbp-712]
  mov rsi, rax
  mov qword ptr [rbp-720], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOf
  mov qword ptr [rbp-728], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-744], rax
  mov rdi, [rbp-736]
  mov rsi, rax
  mov qword ptr [rbp-744], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOfAlts
  mov qword ptr [rbp-752], rax
  mov rdi, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L410:
  cmp qword ptr [rbp-40], 18
  jne .L412
  .L410x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-760], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-776], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-784], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-792], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-808], rax
  mov rdi, [rbp-800]
  mov rsi, rax
  mov qword ptr [rbp-808], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOf
  mov qword ptr [rbp-816], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-824]
  mov rsi, rax
  mov qword ptr [rbp-832], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOfAltM
  mov qword ptr [rbp-840], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-856], rax
  mov rdi, [rbp-848]
  mov rsi, rax
  mov qword ptr [rbp-856], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOfAltM
  mov qword ptr [rbp-864], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-880], rax
  mov rdi, [rbp-872]
  mov rsi, rax
  mov qword ptr [rbp-880], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOfAltM
  mov qword ptr [rbp-888], rax
  mov rdi, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rsi, rax
  mov qword ptr [rbp-888], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-896], rax
  mov rdi, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rsi, rax
  mov qword ptr [rbp-896], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-904], rax
  mov rdi, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L412:
  cmp qword ptr [rbp-40], 19
  jne .L414
  .L412x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-912], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-928], rax
  mov rdi, [rbp-920]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOfList
  .L414:
  cmp qword ptr [rbp-40], 20
  jne .L416
  .L414x:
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
  mov qword ptr [rbp-968], rax
  sub rbx, 1
  mov rax, [rbp-968]
  mov qword ptr [rbp-24], rax
  jmp .L377
  .L416:
  cmp qword ptr [rbp-40], 0
  jne .L418
  .L416x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L419
  .L418:
  cmp qword ptr [rbp-40], 1
  jne .L420
  .L418x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L421
  .L420:
  cmp qword ptr [rbp-40], 5
  jne .L422
  .L420x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L423
  .L422:
  cmp qword ptr [rbp-40], 8
  jne .L424
  .L422x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L425
  .L424:
  cmp qword ptr [rbp-40], 9
  jne .L426
  .L424x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L427
  .L426:
  cmp qword ptr [rbp-40], 10
  jne .L428
  .L426x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L429
  .L428:
  cmp qword ptr [rbp-40], 11
  jne .L430
  .L428x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L431
  .L430:
  call rt_trap_impossible
  .L431:
  .L429:
  .L427:
  .L425:
  .L423:
  .L421:
  .L419:
  .L417:
  .L415:
  .L413:
  .L411:
  .L409:
  .L407:
  .L405:
  .L403:
  .L401:
  .L399:
  .L397:
  .L395:
  .L393:
  .L381:
  .L379:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOfList
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOfList:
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
  .L432:
  test rbx, rbx
  jg .L433
  .L432x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L434
  .L433:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L435
  lea rax, [rip + rt_zero_ctor]
  jmp .L436
  .L435:
  cmp qword ptr [rbp-40], 1
  jne .L437
  .L435x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOf
  mov qword ptr [rbp-80], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOfList
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L437:
  call rt_trap_impossible
  .L438:
  .L436:
  .L434:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOfFields
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOfFields:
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
  .L439:
  test rbx, rbx
  jg .L440
  .L439x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L441
  .L440:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L442
  lea rax, [rip + rt_zero_ctor]
  jmp .L443
  .L442:
  cmp qword ptr [rbp-40], 1
  jne .L444
  .L442x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOf
  mov qword ptr [rbp-80], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOfFields
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L444:
  call rt_trap_impossible
  .L445:
  .L443:
  .L441:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOfAlts
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOfAlts:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L446:
  test rbx, rbx
  jg .L447
  .L446x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L448
  .L447:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L449
  lea rax, [rip + rt_zero_ctor]
  jmp .L450
  .L449:
  cmp qword ptr [rbp-40], 1
  jne .L451
  .L449x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOf
  mov qword ptr [rbp-88], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOfAlts
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L451:
  call rt_trap_impossible
  .L452:
  .L450:
  .L448:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOfAltM
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOfAltM:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L453:
  mov rax, [rbp-16]
  test rax, rax
  jg .L454
  lea rax, [rip + rt_zero_ctor]
  jmp .L455
  .L454:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L456
  lea rax, [rip + rt_zero_ctor]
  jmp .L457
  .L456:
  cmp qword ptr [rbp-40], 1
  jne .L458
  .L456x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOf
  .L458:
  call rt_trap_impossible
  .L459:
  .L457:
  .L455:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOfDef
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOfDef:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L460:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefBody
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L461
  lea rax, [rip + rt_zero_ctor]
  jmp .L462
  .L461:
  cmp qword ptr [rbp-32], 1
  jne .L463
  .L461x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, 64
  mov qword ptr [rbp-48], rax
  mov rax, 8
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irSize
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_mul
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOf
  .L463:
  call rt_trap_impossible
  .L464:
  .L462:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isRuntimeBinder
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isRuntimeBinder:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L465:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46_not
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isRuntimeBinder
vuna_gv_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isRuntimeBinder:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isRuntimeBinder
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_runtimeBindersOf
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_runtimeBindersOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L466:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isRuntimeBinder_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_filter
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isFunBinder
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isFunBinder:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L467:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L468
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 9
  jne .L470
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L471
  .L470:
  mov rax, 0
  .L471:
  jmp .L469
  .L468:
  mov rax, 0
  .L469:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isVarOf
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isVarOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L472:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_stripClauseWrap
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L473
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Model_x46_sameBinderId
  .L473:
  mov rax, 0
  .L474:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_addUses
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_addUses:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L475:
  mov rax, [rbp-16]
  mov r11, [rbp-24]
  add rax, r11
  shl rax, 1
  sar rax, 1
  cmp rax, 1
  jg .L476
  mov rax, [rbp-16]
  mov r11, [rbp-24]
  add rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L477
  .L476:
  lea rax, [rip + rt_zero_ctor]
  .L477:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_maxUses
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_maxUses:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L478:
  cmp rdi, rsi
  jl .L479
  .L478x:
  mov rax, rdi
  jmp .L480
  .L479:
  mov rax, rsi
  .L480:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_resumeArgsOf
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_resumeArgsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L481:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_flattenApp
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 5
  jne .L482
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L484
  mov rdx, [rbp-80]
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 20
  jne .L486
  mov rax, [rbp-48]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L488
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-120]
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-136]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isVarOf
  test rax, rax
  je .L490
  mov rax, [rbp-144]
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
  jmp .L491
  .L490:
  lea rax, [rip + rt_zero_ctor]
  .L491:
  jmp .L489
  .L488:
  cmp qword ptr [rbp-128], 0
  jne .L492
  .L488x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L493
  .L492:
  call rt_trap_impossible
  .L493:
  .L489:
  jmp .L487
  .L486:
  lea rax, [rip + rt_zero_ctor]
  .L487:
  jmp .L485
  .L484:
  lea rax, [rip + rt_zero_ctor]
  .L485:
  jmp .L483
  .L482:
  cmp qword ptr [rbp-64], 0
  jne .L494
  .L482x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Model_x46_sameBinderId
  test rax, rax
  je .L496
  mov rax, [rbp-48]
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
  jmp .L497
  .L496:
  lea rax, [rip + rt_zero_ctor]
  .L497:
  jmp .L495
  .L494:
  lea rax, [rip + rt_zero_ctor]
  .L495:
  .L483:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_residualContract
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_residualContract:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L498:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 41
  jne .L499
  mov rax, 1
  jmp .L500
  .L499:
  cmp rbx, 40
  jne .L501
  .L499x:
  mov rax, 1
  jmp .L502
  .L501:
  cmp rbx, 39
  jne .L503
  .L501x:
  mov rax, 1
  jmp .L504
  .L503:
  mov rax, 0
  .L504:
  .L502:
  .L500:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_residualExpr
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_residualExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 496
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L505:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 11
  jne .L506
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L507
  .L506:
  cmp qword ptr [rbp-32], 10
  jne .L508
  .L506x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L509
  .L508:
  cmp qword ptr [rbp-32], 9
  jne .L510
  .L508x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L511
  .L510:
  cmp qword ptr [rbp-32], 8
  jne .L512
  .L510x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L513
  .L512:
  cmp qword ptr [rbp-32], 5
  jne .L514
  .L512x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L516
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_residualContract
  .L516:
  mov rax, 0
  .L517:
  jmp .L515
  .L514:
  cmp qword ptr [rbp-32], 0
  jne .L518
  .L514x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L519
  .L518:
  cmp qword ptr [rbp-32], 20
  jne .L520
  .L518x:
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
  jmp .L505
  .L520:
  cmp qword ptr [rbp-32], 19
  jne .L522
  .L520x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_anyResidual
  .L522:
  cmp qword ptr [rbp-32], 18
  jne .L524
  .L522x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_residualExpr
  test rax, rax
  je .L526
  mov rax, 1
  jmp .L527
  .L526:
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_residualAltM
  test rax, rax
  je .L528
  mov rax, 1
  jmp .L529
  .L528:
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_residualAltM
  test rax, rax
  je .L530
  mov rax, 1
  jmp .L531
  .L530:
  mov rdi, [rbp-192]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_residualAltM
  .L531:
  .L529:
  .L527:
  jmp .L525
  .L524:
  cmp qword ptr [rbp-32], 17
  jne .L532
  .L524x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_residualExpr
  test rax, rax
  je .L534
  mov rax, 1
  jmp .L535
  .L534:
  mov rdi, [rbp-224]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_anyResidualAlts
  .L535:
  jmp .L533
  .L532:
  cmp qword ptr [rbp-32], 16
  jne .L536
  .L532x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-232]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_residualExpr
  test rax, rax
  je .L538
  mov rax, 1
  jmp .L539
  .L538:
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_residualExpr
  test rax, rax
  je .L540
  mov rax, 1
  jmp .L541
  .L540:
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-16], rax
  jmp .L505
  .L541:
  .L539:
  jmp .L537
  .L536:
  cmp qword ptr [rbp-32], 15
  jne .L542
  .L536x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-16], rax
  jmp .L505
  .L542:
  cmp qword ptr [rbp-32], 14
  jne .L544
  .L542x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_residualExpr
  test rax, rax
  je .L546
  mov rax, 1
  jmp .L547
  .L546:
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-16], rax
  jmp .L505
  .L547:
  jmp .L545
  .L544:
  cmp qword ptr [rbp-32], 13
  jne .L548
  .L544x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-16], rax
  jmp .L505
  .L548:
  cmp qword ptr [rbp-32], 12
  jne .L550
  .L548x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-320]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_residualExpr
  test rax, rax
  je .L552
  mov rax, 1
  jmp .L553
  .L552:
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-16], rax
  jmp .L505
  .L553:
  jmp .L551
  .L550:
  cmp qword ptr [rbp-32], 7
  jne .L554
  .L550x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-16], rax
  jmp .L505
  .L554:
  cmp qword ptr [rbp-32], 4
  jne .L556
  .L554x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_residualExpr
  test rax, rax
  je .L558
  mov rax, 1
  jmp .L559
  .L558:
  mov rdi, [rbp-376]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_anyResidualFields
  .L559:
  jmp .L557
  .L556:
  cmp qword ptr [rbp-32], 3
  jne .L560
  .L556x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov rax, [rbp-392]
  mov qword ptr [rbp-16], rax
  jmp .L505
  .L560:
  cmp qword ptr [rbp-32], 2
  jne .L562
  .L560x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-448], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_anyResidual
  .L562:
  cmp qword ptr [rbp-32], 6
  jne .L564
  .L562x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-480], rax
  cmp qword ptr [rbp-480], 0
  jne .L566
  mov rdx, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-488], rax
  mov rdi, rax
  mov qword ptr [rbp-488], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_residualContract
  test rax, rax
  je .L568
  mov rax, 1
  jmp .L569
  .L568:
  mov rdi, [rbp-464]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_anyResidual
  .L569:
  jmp .L567
  .L566:
  mov rdi, [rbp-464]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_anyResidual
  .L567:
  jmp .L565
  .L564:
  cmp qword ptr [rbp-32], 1
  jne .L570
  .L564x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isHandlerCombinator
  .L570:
  call rt_trap_impossible
  .L571:
  .L565:
  .L563:
  .L561:
  .L557:
  .L555:
  .L551:
  .L549:
  .L545:
  .L543:
  .L537:
  .L533:
  .L525:
  .L523:
  .L521:
  .L519:
  .L515:
  .L513:
  .L511:
  .L509:
  .L507:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_anyResidual
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_anyResidual:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L572:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L573
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_residualExpr
  test rax, rax
  je .L575
  mov rax, 1
  jmp .L576
  .L575:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L572
  .L576:
  jmp .L574
  .L573:
  cmp qword ptr [rbp-32], 0
  jne .L577
  .L573x:
  mov rax, 0
  jmp .L578
  .L577:
  call rt_trap_impossible
  .L578:
  .L574:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_anyResidualFields
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_anyResidualFields:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  .L579:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L580
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_residualExpr
  test rax, rax
  je .L582
  mov rax, 1
  jmp .L583
  .L582:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L579
  .L583:
  jmp .L581
  .L580:
  cmp qword ptr [rbp-32], 0
  jne .L584
  .L580x:
  mov rax, 0
  jmp .L585
  .L584:
  call rt_trap_impossible
  .L585:
  .L581:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_anyResidualAlts
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_anyResidualAlts:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L586:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L587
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
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_residualExpr
  test rax, rax
  je .L589
  mov rax, 1
  jmp .L590
  .L589:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L586
  .L590:
  jmp .L588
  .L587:
  cmp qword ptr [rbp-32], 0
  jne .L591
  .L587x:
  mov rax, 0
  jmp .L592
  .L591:
  call rt_trap_impossible
  .L592:
  .L588:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_residualAltM
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_residualAltM:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L593:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L594
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_residualExpr
  .L594:
  cmp qword ptr [rbp-32], 0
  jne .L596
  .L594x:
  mov rax, 0
  jmp .L597
  .L596:
  call rt_trap_impossible
  .L597:
  .L595:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_anyDefResidual
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_anyDefResidual:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  .L598:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L599
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefBody
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L601
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L598
  .L601:
  cmp qword ptr [rbp-64], 1
  jne .L603
  .L601x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_residualExpr
  test rax, rax
  je .L605
  mov rax, 1
  jmp .L606
  .L605:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L598
  .L606:
  jmp .L604
  .L603:
  call rt_trap_impossible
  .L604:
  .L602:
  jmp .L600
  .L599:
  cmp qword ptr [rbp-32], 0
  jne .L607
  .L599x:
  mov rax, 0
  jmp .L608
  .L607:
  call rt_trap_impossible
  .L608:
  .L600:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesBinder
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesBinder:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1040
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rbp-984], 0
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L609:
  test rbx, rbx
  jg .L610
  .L609x:
  mov rax, 0
  jmp .L611
  .L610:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L612
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Ir_x46_Model_x46_sameBinderId
  jmp .L613
  .L612:
  cmp qword ptr [rbp-48], 2
  jne .L614
  .L612x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-88], rax
  mov rax, rbx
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
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesList
  .L614:
  cmp qword ptr [rbp-48], 3
  jne .L616
  .L614x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-32], rax
  jmp .L609
  .L616:
  cmp qword ptr [rbp-48], 4
  jne .L618
  .L616x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, rax
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesBinder
  mov qword ptr [rbp-208], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, rax
  mov qword ptr [rbp-232], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesFields
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L618:
  cmp qword ptr [rbp-48], 6
  jne .L620
  .L618x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-256], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-264]
  mov rsi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesList
  .L620:
  cmp qword ptr [rbp-48], 7
  jne .L622
  .L620x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-304], rax
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-32], rax
  jmp .L609
  .L622:
  cmp qword ptr [rbp-48], 12
  jne .L624
  .L622x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-328], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-336]
  mov rsi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, rax
  mov qword ptr [rbp-352], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesBinder
  mov qword ptr [rbp-360], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-368]
  mov rsi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, rax
  mov qword ptr [rbp-384], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesBinder
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L624:
  cmp qword ptr [rbp-48], 13
  jne .L626
  .L624x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-416], rax
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-32], rax
  jmp .L609
  .L626:
  cmp qword ptr [rbp-48], 14
  jne .L628
  .L626x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-440], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-448]
  mov rsi, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, rax
  mov qword ptr [rbp-464], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesBinder
  mov qword ptr [rbp-472], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-480]
  mov rsi, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, rax
  mov qword ptr [rbp-496], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesBinder
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L628:
  cmp qword ptr [rbp-48], 15
  jne .L630
  .L628x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-512], rax
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-32], rax
  jmp .L609
  .L630:
  cmp qword ptr [rbp-48], 16
  jne .L632
  .L630x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-536], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-544]
  mov rsi, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, rax
  mov qword ptr [rbp-560], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesBinder
  mov qword ptr [rbp-568], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-576]
  mov rsi, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, rax
  mov qword ptr [rbp-592], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesBinder
  mov qword ptr [rbp-600], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-608]
  mov rsi, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, rax
  mov qword ptr [rbp-624], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesBinder
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rsi, rax
  mov qword ptr [rbp-632], 0
  call rt_add
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L632:
  cmp qword ptr [rbp-48], 17
  jne .L634
  .L632x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-664], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-672], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-696], rax
  mov rdi, [rbp-680]
  mov rsi, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rdx, rax
  mov qword ptr [rbp-696], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesBinder
  mov qword ptr [rbp-704], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-728], rax
  mov rdi, [rbp-712]
  mov rsi, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdx, rax
  mov qword ptr [rbp-728], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesAlts
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L634:
  cmp qword ptr [rbp-48], 18
  jne .L636
  .L634x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-744], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-760], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-768], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-776], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-800], rax
  mov rdi, [rbp-784]
  mov rsi, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rdx, rax
  mov qword ptr [rbp-800], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesBinder
  mov qword ptr [rbp-808], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-816]
  mov rsi, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rdx, rax
  mov qword ptr [rbp-832], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesAltM
  mov qword ptr [rbp-840], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-864], rax
  mov rdi, [rbp-848]
  mov rsi, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rdx, rax
  mov qword ptr [rbp-864], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesAltM
  mov qword ptr [rbp-872], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-896], rax
  mov rdi, [rbp-880]
  mov rsi, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov rdx, rax
  mov qword ptr [rbp-896], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesAltM
  mov qword ptr [rbp-904], rax
  mov rdi, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rsi, rax
  mov qword ptr [rbp-904], 0
  call rt_add
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-920], rax
  mov rdi, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L636:
  cmp qword ptr [rbp-48], 19
  jne .L638
  .L636x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-928], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-952], rax
  mov rdi, [rbp-936]
  mov rsi, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesList
  .L638:
  cmp qword ptr [rbp-48], 20
  jne .L640
  .L638x:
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
  mov qword ptr [rbp-992], rax
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-992]
  mov qword ptr [rbp-32], rax
  jmp .L609
  .L640:
  cmp qword ptr [rbp-48], 1
  jne .L642
  .L640x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L643
  .L642:
  cmp qword ptr [rbp-48], 5
  jne .L644
  .L642x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L645
  .L644:
  cmp qword ptr [rbp-48], 8
  jne .L646
  .L644x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L647
  .L646:
  cmp qword ptr [rbp-48], 9
  jne .L648
  .L646x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L649
  .L648:
  cmp qword ptr [rbp-48], 10
  jne .L650
  .L648x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L651
  .L650:
  cmp qword ptr [rbp-48], 11
  jne .L652
  .L650x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L653
  .L652:
  call rt_trap_impossible
  .L653:
  .L651:
  .L649:
  .L647:
  .L645:
  .L643:
  .L641:
  .L639:
  .L637:
  .L635:
  .L633:
  .L631:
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
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesList
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesList:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L654:
  test rbx, rbx
  jg .L655
  .L654x:
  mov rax, 0
  jmp .L656
  .L655:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L657
  mov rax, 0
  jmp .L658
  .L657:
  cmp qword ptr [rbp-48], 1
  jne .L659
  .L657x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesBinder
  mov qword ptr [rbp-96], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesList
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L659:
  call rt_trap_impossible
  .L660:
  .L658:
  .L656:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesFields
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesFields:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L661:
  test rbx, rbx
  jg .L662
  .L661x:
  mov rax, 0
  jmp .L663
  .L662:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L664
  mov rax, 0
  jmp .L665
  .L664:
  cmp qword ptr [rbp-48], 1
  jne .L666
  .L664x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesBinder
  mov qword ptr [rbp-96], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesFields
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L666:
  call rt_trap_impossible
  .L667:
  .L665:
  .L663:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesAlts
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesAlts:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L668:
  test rbx, rbx
  jg .L669
  .L668x:
  mov rax, 0
  jmp .L670
  .L669:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L671
  mov rax, 0
  jmp .L672
  .L671:
  cmp qword ptr [rbp-48], 1
  jne .L673
  .L671x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesBinder
  mov qword ptr [rbp-104], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesAlts
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L673:
  call rt_trap_impossible
  .L674:
  .L672:
  .L670:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesAltM
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesAltM:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L675:
  mov rax, [rbp-16]
  test rax, rax
  jg .L676
  mov rax, 0
  jmp .L677
  .L676:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L678
  mov rax, 0
  jmp .L679
  .L678:
  cmp qword ptr [rbp-48], 1
  jne .L680
  .L678x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesBinder
  .L680:
  call rt_trap_impossible
  .L681:
  .L679:
  .L677:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_allForwardable
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_allForwardable:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L682:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L683
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, 64
  mov qword ptr [rbp-64], rax
  mov rax, 8
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irSize
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_mul
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesBinder
  mov qword ptr [rbp-120], rax
  cmp rax, 1
  jg .L685
  mov rax, 1
  jmp .L686x
  .L685:
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isScalarBinder
  test rax, rax
  je .L687
  xor rax, rax
  mov r11, [rbp-120]
  mov qword ptr [rbp-120], 0
  cmp r11, 4
  setle al
  jmp .L688
  .L687:
  mov rax, 0
  .L688:
  .L686:
  test rax, rax
  je .L689
  .L686x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L682
  .L689:
  mov rax, 0
  .L690:
  jmp .L684
  .L683:
  cmp qword ptr [rbp-40], 0
  jne .L691
  .L683x:
  mov rax, 1
  jmp .L692
  .L691:
  call rt_trap_impossible
  .L692:
  .L684:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_wrapperOfDef
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_wrapperOfDef:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L693:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefBody
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L694
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 13
  jne .L696
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_runtimeBindersOf
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_flattenApp
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L698
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isHandlerCombinator
  test rax, rax
  je .L700
  mov rdi, [rbp-96]
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_allForwardable
  jmp .L701
  .L700:
  mov rax, 0
  .L701:
  test rax, rax
  je .L702
  .L701x:
  mov rax, [rbp-96]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-160], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L703
  .L702:
  lea rax, [rip + rt_zero_ctor]
  .L703:
  jmp .L699
  .L698:
  lea rax, [rip + rt_zero_ctor]
  .L699:
  jmp .L697
  .L696:
  lea rax, [rip + rt_zero_ctor]
  .L697:
  jmp .L695
  .L694:
  cmp qword ptr [rbp-40], 0
  jne .L704
  .L694x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L705
  .L704:
  call rt_trap_impossible
  .L705:
  .L695:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_collectWrappers
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_collectWrappers:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  .L706:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L707
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_wrapperOfDef
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L709
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefName
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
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
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_collectWrappers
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
  jmp .L710
  .L709:
  cmp qword ptr [rbp-64], 0
  jne .L711
  .L709x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L706
  .L711:
  call rt_trap_impossible
  .L712:
  .L710:
  jmp .L708
  .L707:
  cmp qword ptr [rbp-32], 0
  jne .L713
  .L707x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L714
  .L713:
  call rt_trap_impossible
  .L714:
  .L708:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineWrappers
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineWrappers:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L715:
  test rbx, rbx
  jg .L716
  .L715x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L717
  .L716:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_collectWrappers
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineDefsOnce
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  test rax, rax
  je .L718
  sub rbx, 1
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-24], rax
  jmp .L715
  .L718:
  mov rax, [rbp-24]
  .L719:
  .L717:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceAll
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceAll:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1456
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1456], 0
  mov qword ptr [rbp-1448], 0
  mov qword ptr [rbp-1440], 0
  mov qword ptr [rbp-1432], 0
  mov qword ptr [rbp-1424], 0
  mov qword ptr [rbp-1416], 0
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L720:
  test rbx, rbx
  jg .L721
  .L720x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L722
  .L721:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 14
  jne .L723
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_flattenApp
  mov qword ptr [rbp-72], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceAll
  mov qword ptr [rbp-96], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceList
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 13
  jne .L725
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-128]
  mov rax, [rdx+16]
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_runtimeBindersOf
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_zipBinderArgs
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 1
  jne .L727
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-144]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_runtimeBindersOf
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_allForwardable
  test rax, rax
  je .L729
  sub rbx, 1
  mov rax, 64
  mov qword ptr [rbp-224], rax
  mov rax, 8
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-160]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irSize
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_irSizeOfList
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  call rt_mul
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-272]
  mov rsi, [rbp-280]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_substArgs
  mov qword ptr [rbp-24], rax
  jmp .L720
  .L729:
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-120]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  .L727:
  cmp qword ptr [rbp-192], 0
  jne .L731
  .L727x:
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-120]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  .L731:
  call rt_trap_impossible
  .L732:
  .L728:
  jmp .L726
  .L725:
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-120]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  .L726:
  jmp .L724
  .L723:
  cmp qword ptr [rbp-40], 2
  jne .L733
  .L723x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-344], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-352]
  mov rsi, rax
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceList
  mov qword ptr [rbp-368], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  jmp .L734
  .L733:
  cmp qword ptr [rbp-40], 3
  jne .L735
  .L733x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-408], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-416]
  mov rsi, rax
  mov qword ptr [rbp-424], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceAll
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-456], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-464]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-464]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-464]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-464], 0
  jmp .L736
  .L735:
  cmp qword ptr [rbp-40], 4
  jne .L737
  .L735x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-496], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-504]
  mov rsi, rax
  mov qword ptr [rbp-512], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceAll
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-528], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-536]
  mov rsi, rax
  mov qword ptr [rbp-544], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceFields
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-560], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-568], 0
  jmp .L738
  .L737:
  cmp qword ptr [rbp-40], 6
  jne .L739
  .L737x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-592], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-600]
  mov rsi, rax
  mov qword ptr [rbp-608], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceList
  mov qword ptr [rbp-616], rax
  call rt_alloc32
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-624], 0
  jmp .L740
  .L739:
  cmp qword ptr [rbp-40], 7
  jne .L741
  .L739x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-632], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-640], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-664], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-680], rax
  mov rdi, [rbp-672]
  mov rsi, rax
  mov qword ptr [rbp-680], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceAll
  mov qword ptr [rbp-688], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rdx, [rbp-696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rdx, [rbp-696]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rdx, [rbp-696]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-696], 0
  jmp .L742
  .L741:
  cmp qword ptr [rbp-40], 12
  jne .L743
  .L741x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-704], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-712], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-728], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-744], rax
  mov rdi, [rbp-736]
  mov rsi, rax
  mov qword ptr [rbp-744], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceAll
  mov qword ptr [rbp-752], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-768], rax
  mov rdi, [rbp-760]
  mov rsi, rax
  mov qword ptr [rbp-768], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceAll
  mov qword ptr [rbp-776], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rdx, [rbp-784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rdx, [rbp-784]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rdx, [rbp-784]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-784], 0
  jmp .L744
  .L743:
  cmp qword ptr [rbp-40], 13
  jne .L745
  .L743x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-792], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-800], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-824], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-832], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-832]
  mov rsi, rax
  mov qword ptr [rbp-840], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceAll
  mov qword ptr [rbp-848], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rdx, [rbp-856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rdx, [rbp-856]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov rdx, [rbp-856]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-856], 0
  jmp .L746
  .L745:
  cmp qword ptr [rbp-40], 15
  jne .L747
  .L745x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-864], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov qword ptr [rbp-880], rax
  mov rdi, [rbp-872]
  mov rsi, rax
  mov qword ptr [rbp-880], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceAll
  mov qword ptr [rbp-888], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov rdx, [rbp-896]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-896], 0
  jmp .L748
  .L747:
  cmp qword ptr [rbp-40], 16
  jne .L749
  .L747x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-904], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-912], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-920], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-936], rax
  mov rdi, [rbp-928]
  mov rsi, rax
  mov qword ptr [rbp-936], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceAll
  mov qword ptr [rbp-944], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-960], rax
  mov rdi, [rbp-952]
  mov rsi, rax
  mov qword ptr [rbp-960], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceAll
  mov qword ptr [rbp-968], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-976], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-984], rax
  mov rdi, [rbp-976]
  mov rsi, rax
  mov qword ptr [rbp-984], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceAll
  mov qword ptr [rbp-992], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1000], 0
  jmp .L750
  .L749:
  cmp qword ptr [rbp-40], 17
  jne .L751
  .L749x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1008], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1016], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1024], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1048], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rbp-1064], rax
  mov rdi, [rbp-1056]
  mov rsi, rax
  mov qword ptr [rbp-1064], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceAll
  mov qword ptr [rbp-1072], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1088], rax
  mov rdi, [rbp-1080]
  mov rsi, rax
  mov qword ptr [rbp-1088], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceAlts
  mov qword ptr [rbp-1096], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1104], 0
  jmp .L752
  .L751:
  cmp qword ptr [rbp-40], 18
  jne .L753
  .L751x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1112], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1120], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1128], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1136], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1144], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov qword ptr [rbp-1160], rax
  mov rdi, [rbp-1152]
  mov rsi, rax
  mov qword ptr [rbp-1160], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceAll
  mov qword ptr [rbp-1168], rax
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1176], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1184], rax
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov qword ptr [rbp-1192], rax
  mov rdi, [rbp-1184]
  mov rsi, rax
  mov qword ptr [rbp-1192], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceAltM
  mov qword ptr [rbp-1200], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rbp-1216], rax
  mov rdi, [rbp-1208]
  mov rsi, rax
  mov qword ptr [rbp-1216], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceAltM
  mov qword ptr [rbp-1224], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1232], rax
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rbp-1240], rax
  mov rdi, [rbp-1232]
  mov rsi, rax
  mov qword ptr [rbp-1240], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceAltM
  mov qword ptr [rbp-1248], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1176]
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1256], 0
  jmp .L754
  .L753:
  cmp qword ptr [rbp-40], 19
  jne .L755
  .L753x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1264], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1272], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rbp-1280], rax
  mov rdi, [rbp-1272]
  mov rsi, rax
  mov qword ptr [rbp-1280], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceList
  mov qword ptr [rbp-1288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov rdx, [rbp-1296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1296], 0
  jmp .L756
  .L755:
  cmp qword ptr [rbp-40], 20
  jne .L757
  .L755x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1304], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1312], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1320], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1328], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1336], rax
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov qword ptr [rbp-1344], rax
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov qword ptr [rbp-1352], rax
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov qword ptr [rbp-1360], rax
  mov rax, [rbp-1328]
  mov qword ptr [rbp-1368], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1376], rax
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rbp-1384], rax
  mov rdi, [rbp-1376]
  mov rsi, rax
  mov qword ptr [rbp-1384], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceAll
  mov qword ptr [rbp-1392], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1400], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov rdx, [rbp-1400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov rdx, [rbp-1400]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov rdx, [rbp-1400]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1368]
  mov rdx, [rbp-1400]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov rdx, [rbp-1400]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1400], 0
  jmp .L758
  .L757:
  cmp qword ptr [rbp-40], 0
  jne .L759
  .L757x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L760
  .L759:
  cmp qword ptr [rbp-40], 1
  jne .L761
  .L759x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L762
  .L761:
  cmp qword ptr [rbp-40], 5
  jne .L763
  .L761x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L764
  .L763:
  cmp qword ptr [rbp-40], 8
  jne .L765
  .L763x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L766
  .L765:
  cmp qword ptr [rbp-40], 9
  jne .L767
  .L765x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L768
  .L767:
  cmp qword ptr [rbp-40], 10
  jne .L769
  .L767x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L770
  .L769:
  cmp qword ptr [rbp-40], 11
  jne .L771
  .L769x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  .L746:
  .L744:
  .L742:
  .L740:
  .L738:
  .L736:
  .L734:
  .L724:
  .L722:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceList
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceList:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L773:
  test rbx, rbx
  jg .L774
  .L773x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L775
  .L774:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L776
  lea rax, [rip + rt_zero_ctor]
  jmp .L777
  .L776:
  cmp qword ptr [rbp-40], 1
  jne .L778
  .L776x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceAll
  mov qword ptr [rbp-80], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceList
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L779
  .L778:
  call rt_trap_impossible
  .L779:
  .L777:
  .L775:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceFields
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceFields:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L780:
  test rbx, rbx
  jg .L781
  .L780x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L782
  .L781:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L783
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
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceAll
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceFields
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L784
  .L783:
  cmp qword ptr [rbp-40], 0
  jne .L785
  .L783x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L786
  .L785:
  call rt_trap_impossible
  .L786:
  .L784:
  .L782:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceAlts
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceAlts:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L787:
  test rbx, rbx
  jg .L788
  .L787x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L789
  .L788:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L790
  lea rax, [rip + rt_zero_ctor]
  jmp .L791
  .L790:
  cmp qword ptr [rbp-40], 1
  jne .L792
  .L790x:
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
  mov qword ptr [rbp-64], 0
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceAll
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceAlts
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  jmp .L793
  .L792:
  call rt_trap_impossible
  .L793:
  .L791:
  .L789:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceAltM
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceAltM:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L794:
  mov rax, [rbp-16]
  test rax, rax
  jg .L795
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L796
  .L795:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L797
  lea rax, [rip + rt_zero_ctor]
  jmp .L798
  .L797:
  cmp qword ptr [rbp-40], 1
  jne .L799
  .L797x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceAll
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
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
  jmp .L800
  .L799:
  call rt_trap_impossible
  .L800:
  .L798:
  .L796:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_kFreeAt
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_kFreeAt:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L801:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_usesBinder
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_eq_int
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGo
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGo:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 3616
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-3616], 0
  mov qword ptr [rbp-3536], 0
  mov qword ptr [rbp-3528], 0
  mov qword ptr [rbp-3520], 0
  mov qword ptr [rbp-3512], 0
  mov qword ptr [rbp-3504], 0
  mov qword ptr [rbp-3424], 0
  mov qword ptr [rbp-3416], 0
  mov qword ptr [rbp-3408], 0
  mov qword ptr [rbp-2096], 0
  mov qword ptr [rbp-1752], 0
  mov qword ptr [rbp-1696], 0
  mov qword ptr [rbp-1640], 0
  mov qword ptr [rbp-1312], 0
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov r13, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L802:
  test rbx, rbx
  jg .L803
  .L802x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L804
  .L803:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  test r12, r12
  jne .L805
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Ir_x46_Model_x46_sameBinderId
  test rax, rax
  je .L807
  lea rax, [rip + rt_zero_ctor]
  jmp .L808
  .L807:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rax, 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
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
  .L808:
  jmp .L806
  .L805:
  cmp r12, 1
  jne .L809
  .L805x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-128], rax
  mov rax, 0
  mov qword ptr [rbp-136], rax
  mov rax, 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  jmp .L810
  .L809:
  cmp r12, 5
  jne .L811
  .L809x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-184], rax
  mov rax, 0
  mov qword ptr [rbp-192], rax
  mov rax, 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  jmp .L812
  .L811:
  cmp r12, 8
  jne .L813
  .L811x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-240], rax
  mov rax, 0
  mov qword ptr [rbp-248], rax
  mov rax, 0
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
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
  jmp .L814
  .L813:
  cmp r12, 9
  jne .L815
  .L813x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-296], rax
  mov rax, 0
  mov qword ptr [rbp-304], rax
  mov rax, 0
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-336], 0
  jmp .L816
  .L815:
  cmp r12, 10
  jne .L817
  .L815x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-352], rax
  mov rax, 0
  mov qword ptr [rbp-360], rax
  mov rax, 0
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx], rax
  mov rax, [rbp-360]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-392], 0
  jmp .L818
  .L817:
  cmp r12, 11
  jne .L819
  .L817x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-408], rax
  mov rax, 0
  mov qword ptr [rbp-416], rax
  mov rax, 0
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-448], 0
  jmp .L820
  .L819:
  cmp r12, 14
  jne .L821
  .L819x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-480], rax
  mov r11, r13
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-480]
  mov rsi, r11
  mov rdx, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseApp
  .L821:
  cmp r12, 12
  jne .L823
  .L821x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-512], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-528], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-536], rax
  mov rax, 0
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-536]
  mov rsi, [rbp-544]
  mov rdx, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rcx, rax
  mov qword ptr [rbp-560], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGo
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-576], rax
  cmp qword ptr [rbp-576], 0
  jne .L825
  lea rax, [rip + rt_zero_ctor]
  jmp .L826
  .L825:
  cmp qword ptr [rbp-576], 1
  jne .L827
  .L825x:
  mov rdx, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-584], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-592], rax
  mov r11, r13
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-592]
  mov rsi, r11
  mov rdx, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rcx, rax
  mov qword ptr [rbp-616], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGo
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-632], rax
  cmp qword ptr [rbp-632], 0
  jne .L829
  lea rax, [rip + rt_zero_ctor]
  jmp .L830
  .L829:
  cmp qword ptr [rbp-632], 1
  jne .L831
  .L829x:
  mov rdx, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rbp-648], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rbp-664], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-672], rax
  mov rdi, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rsi, rax
  mov qword ptr [rbp-672], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_addUses
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-688], rax
  cmp qword ptr [rbp-688], 0
  jne .L833
  lea rax, [rip + rt_zero_ctor]
  jmp .L834
  .L833:
  cmp qword ptr [rbp-688], 1
  jne .L835
  .L833x:
  mov rdx, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rbp-712], 0
  mov rax, [rdx]
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rbp-728], 0
  mov rax, [rdx]
  mov qword ptr [rbp-736], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rbp-768], 0
  mov rax, [rdx+16]
  test rax, rax
  je .L837
  mov rax, 1
  jmp .L838
  .L837:
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rbp-776], 0
  mov rax, [rdx+16]
  .L838:
  mov qword ptr [rbp-784], rax
  call rt_alloc32
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rdx, [rbp-792]
  mov qword ptr [rdx], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rdx, [rbp-792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rdx, [rbp-792]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-800], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rdx, [rbp-808]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-808], 0
  jmp .L836
  .L835:
  call rt_trap_impossible
  .L836:
  .L834:
  jmp .L832
  .L831:
  call rt_trap_impossible
  .L832:
  .L830:
  jmp .L828
  .L827:
  call rt_trap_impossible
  .L828:
  .L826:
  jmp .L824
  .L823:
  cmp r12, 16
  jne .L839
  .L823x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-816], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-824], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-832], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-840], rax
  mov rax, 0
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-864], rax
  mov rdi, [rbp-840]
  mov rsi, [rbp-848]
  mov rdx, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rcx, rax
  mov qword ptr [rbp-864], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGo
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-880], rax
  cmp qword ptr [rbp-880], 0
  jne .L841
  lea rax, [rip + rt_zero_ctor]
  jmp .L842
  .L841:
  cmp qword ptr [rbp-880], 1
  jne .L843
  .L841x:
  mov rdx, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-888], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-896], rax
  mov r11, r13
  mov rax, [rbp-32]
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-920], rax
  mov rdi, [rbp-896]
  mov rsi, r11
  mov rdx, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov rcx, rax
  mov qword ptr [rbp-920], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGo
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-936], rax
  cmp qword ptr [rbp-936], 0
  jne .L845
  lea rax, [rip + rt_zero_ctor]
  jmp .L846
  .L845:
  cmp qword ptr [rbp-936], 1
  jne .L847
  .L845x:
  mov rdx, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-944], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-952], rax
  mov r11, r13
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-976], rax
  mov rdi, [rbp-952]
  mov rsi, r11
  mov rdx, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rcx, rax
  mov qword ptr [rbp-976], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGo
  mov qword ptr [rbp-984], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-992], rax
  cmp qword ptr [rbp-992], 0
  jne .L849
  lea rax, [rip + rt_zero_ctor]
  jmp .L850
  .L849:
  cmp qword ptr [rbp-992], 1
  jne .L851
  .L849x:
  mov rdx, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rbp-1008], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1016], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rbp-1024], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov qword ptr [rbp-1040], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1048], rax
  mov rdi, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov rsi, rax
  mov qword ptr [rbp-1048], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_maxUses
  mov qword ptr [rbp-1056], rax
  mov rdi, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rsi, rax
  mov qword ptr [rbp-1056], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_addUses
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1072], rax
  cmp qword ptr [rbp-1072], 0
  jne .L853
  lea rax, [rip + rt_zero_ctor]
  jmp .L854
  .L853:
  cmp qword ptr [rbp-1072], 1
  jne .L855
  .L853x:
  mov rdx, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov qword ptr [rbp-1088], 0
  mov rax, [rdx]
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov qword ptr [rbp-1104], 0
  mov rax, [rdx]
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov qword ptr [rbp-1120], 0
  mov rax, [rdx]
  mov qword ptr [rbp-1128], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rbp-1144], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov qword ptr [rbp-1160], 0
  mov rax, [rdx+16]
  test rax, rax
  je .L857
  mov rax, 1
  jmp .L858
  .L857:
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rbp-1168], 0
  mov rax, [rdx+16]
  test rax, rax
  je .L859
  mov rax, 1
  jmp .L860
  .L859:
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov qword ptr [rbp-1176], 0
  mov rax, [rdx+16]
  .L860:
  .L858:
  mov qword ptr [rbp-1184], rax
  call rt_alloc32
  mov qword ptr [rbp-1192], rax
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov rdx, [rbp-1192]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rdx, [rbp-1192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov rdx, [rbp-1192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov rdx, [rbp-1208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1208], 0
  jmp .L856
  .L855:
  call rt_trap_impossible
  .L856:
  .L854:
  jmp .L852
  .L851:
  call rt_trap_impossible
  .L852:
  .L850:
  jmp .L848
  .L847:
  call rt_trap_impossible
  .L848:
  .L846:
  jmp .L844
  .L843:
  call rt_trap_impossible
  .L844:
  .L842:
  jmp .L840
  .L839:
  cmp r12, 17
  jne .L861
  .L839x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1216], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1224], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1232], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1240], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1248], rax
  mov rax, 0
  mov qword ptr [rbp-1256], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-1272], rax
  mov rdi, [rbp-1248]
  mov rsi, [rbp-1256]
  mov rdx, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov rcx, rax
  mov qword ptr [rbp-1272], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGo
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1288], rax
  cmp qword ptr [rbp-1288], 0
  jne .L863
  lea rax, [rip + rt_zero_ctor]
  jmp .L864
  .L863:
  cmp qword ptr [rbp-1288], 1
  jne .L865
  .L863x:
  mov rdx, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1296], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1304], rax
  mov r11, r13
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1320], rax
  mov rax, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov qword ptr [rbp-1328], rax
  mov rdi, [rbp-1304]
  mov rsi, r11
  mov rdx, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov rcx, rax
  mov qword ptr [rbp-1328], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseAlts
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1344], rax
  cmp qword ptr [rbp-1344], 0
  jne .L867
  lea rax, [rip + rt_zero_ctor]
  jmp .L868
  .L867:
  cmp qword ptr [rbp-1344], 1
  jne .L869
  .L867x:
  mov rdx, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1352], rax
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1360], rax
  mov rdx, rax
  mov qword ptr [rbp-1360], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1368], rax
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1376], rax
  mov rdx, rax
  mov qword ptr [rbp-1376], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1384], rax
  mov rdi, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov rsi, rax
  mov qword ptr [rbp-1384], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_addUses
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1400], rax
  cmp qword ptr [rbp-1400], 0
  jne .L871
  lea rax, [rip + rt_zero_ctor]
  jmp .L872
  .L871:
  cmp qword ptr [rbp-1400], 1
  jne .L873
  .L871x:
  mov rdx, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1408], rax
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rbp-1416], rax
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1424], rax
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rbp-1432], 0
  mov rax, [rdx]
  mov qword ptr [rbp-1440], rax
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov qword ptr [rbp-1448], 0
  mov rax, [rdx]
  mov qword ptr [rbp-1456], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1464], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1464], 0
  mov qword ptr [rbp-1472], rax
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rbp-1480], rax
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov qword ptr [rbp-1488], rax
  mov rdx, rax
  mov qword ptr [rbp-1488], 0
  mov rax, [rdx+16]
  test rax, rax
  je .L875
  mov rax, 1
  jmp .L876
  .L875:
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rbp-1496], rax
  mov rdx, rax
  mov qword ptr [rbp-1496], 0
  mov rax, [rdx+16]
  .L876:
  mov qword ptr [rbp-1504], rax
  call rt_alloc32
  mov qword ptr [rbp-1512], rax
  mov rax, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov rdx, [rbp-1512]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov rdx, [rbp-1512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov rdx, [rbp-1512]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1512], 0
  mov qword ptr [rbp-1520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  mov rdx, [rbp-1528]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1528], 0
  jmp .L874
  .L873:
  call rt_trap_impossible
  .L874:
  .L872:
  jmp .L870
  .L869:
  call rt_trap_impossible
  .L870:
  .L868:
  jmp .L866
  .L865:
  call rt_trap_impossible
  .L866:
  .L864:
  jmp .L862
  .L861:
  cmp r12, 18
  jne .L877
  .L861x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1536], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1544], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1552], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1560], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1568], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1576], rax
  mov rax, 0
  mov qword ptr [rbp-1584], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1592], rax
  mov rax, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov qword ptr [rbp-1600], rax
  mov rdi, [rbp-1576]
  mov rsi, [rbp-1584]
  mov rdx, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  mov rcx, rax
  mov qword ptr [rbp-1600], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGo
  mov qword ptr [rbp-1608], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1616], rax
  cmp qword ptr [rbp-1616], 0
  jne .L879
  lea rax, [rip + rt_zero_ctor]
  jmp .L880
  .L879:
  cmp qword ptr [rbp-1616], 1
  jne .L881
  .L879x:
  mov rdx, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1624], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1632], rax
  mov r11, r13
  mov rax, [rbp-32]
  mov qword ptr [rbp-1648], rax
  mov rax, [rbp-1552]
  mov qword ptr [rbp-1552], 0
  mov qword ptr [rbp-1656], rax
  mov rdi, [rbp-1632]
  mov rsi, r11
  mov rdx, [rbp-1648]
  mov qword ptr [rbp-1648], 0
  mov rcx, rax
  mov qword ptr [rbp-1656], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseAltM
  mov qword ptr [rbp-1664], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1672], rax
  cmp qword ptr [rbp-1672], 0
  jne .L883
  lea rax, [rip + rt_zero_ctor]
  jmp .L884
  .L883:
  cmp qword ptr [rbp-1672], 1
  jne .L885
  .L883x:
  mov rdx, [rbp-1664]
  mov qword ptr [rbp-1664], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1680], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1688], rax
  mov r11, r13
  mov rax, [rbp-32]
  mov qword ptr [rbp-1704], rax
  mov rax, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov qword ptr [rbp-1712], rax
  mov rdi, [rbp-1688]
  mov rsi, r11
  mov rdx, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov rcx, rax
  mov qword ptr [rbp-1712], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseAltM
  mov qword ptr [rbp-1720], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1728], rax
  cmp qword ptr [rbp-1728], 0
  jne .L887
  lea rax, [rip + rt_zero_ctor]
  jmp .L888
  .L887:
  cmp qword ptr [rbp-1728], 1
  jne .L889
  .L887x:
  mov rdx, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1736], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1744], rax
  mov r11, r13
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1760], rax
  mov rax, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  mov qword ptr [rbp-1768], rax
  mov rdi, [rbp-1744]
  mov rsi, r11
  mov rdx, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  mov rcx, rax
  mov qword ptr [rbp-1768], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseAltM
  mov qword ptr [rbp-1776], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1784], rax
  cmp qword ptr [rbp-1784], 0
  jne .L891
  lea rax, [rip + rt_zero_ctor]
  jmp .L892
  .L891:
  cmp qword ptr [rbp-1784], 1
  jne .L893
  .L891x:
  mov rdx, [rbp-1776]
  mov qword ptr [rbp-1776], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1792], rax
  mov rax, [rbp-1624]
  mov qword ptr [rbp-1800], rax
  mov rdx, rax
  mov qword ptr [rbp-1800], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1808], rax
  mov rax, [rbp-1680]
  mov qword ptr [rbp-1816], rax
  mov rdx, rax
  mov qword ptr [rbp-1816], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1824], rax
  mov rax, [rbp-1736]
  mov qword ptr [rbp-1832], rax
  mov rdx, rax
  mov qword ptr [rbp-1832], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1840], rax
  mov rax, [rbp-1792]
  mov qword ptr [rbp-1848], rax
  mov rdx, rax
  mov qword ptr [rbp-1848], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1856], rax
  mov rdi, [rbp-1840]
  mov qword ptr [rbp-1840], 0
  mov rsi, rax
  mov qword ptr [rbp-1856], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_maxUses
  mov qword ptr [rbp-1864], rax
  mov rdi, [rbp-1824]
  mov qword ptr [rbp-1824], 0
  mov rsi, rax
  mov qword ptr [rbp-1864], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_maxUses
  mov qword ptr [rbp-1872], rax
  mov rdi, [rbp-1808]
  mov qword ptr [rbp-1808], 0
  mov rsi, rax
  mov qword ptr [rbp-1872], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_addUses
  mov qword ptr [rbp-1880], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1888], rax
  cmp qword ptr [rbp-1888], 0
  jne .L895
  lea rax, [rip + rt_zero_ctor]
  jmp .L896
  .L895:
  cmp qword ptr [rbp-1888], 1
  jne .L897
  .L895x:
  mov rdx, [rbp-1880]
  mov qword ptr [rbp-1880], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1896], rax
  mov rax, [rbp-1624]
  mov qword ptr [rbp-1904], rax
  mov rdx, rax
  mov qword ptr [rbp-1904], 0
  mov rax, [rdx]
  mov qword ptr [rbp-1912], rax
  mov rax, [rbp-1544]
  mov qword ptr [rbp-1920], rax
  mov rax, [rbp-1680]
  mov qword ptr [rbp-1928], rax
  mov rdx, rax
  mov qword ptr [rbp-1928], 0
  mov rax, [rdx]
  mov qword ptr [rbp-1936], rax
  mov rax, [rbp-1736]
  mov qword ptr [rbp-1944], rax
  mov rdx, rax
  mov qword ptr [rbp-1944], 0
  mov rax, [rdx]
  mov qword ptr [rbp-1952], rax
  mov rax, [rbp-1792]
  mov qword ptr [rbp-1960], rax
  mov rdx, rax
  mov qword ptr [rbp-1960], 0
  mov rax, [rdx]
  mov qword ptr [rbp-1968], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1976], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1912]
  mov qword ptr [rbp-1912], 0
  mov rdx, [rbp-1976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1920]
  mov rdx, [rbp-1976]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  mov rdx, [rbp-1976]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1952]
  mov qword ptr [rbp-1952], 0
  mov rdx, [rbp-1976]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1968]
  mov qword ptr [rbp-1968], 0
  mov rdx, [rbp-1976]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1976], 0
  mov qword ptr [rbp-1984], rax
  mov rax, [rbp-1896]
  mov qword ptr [rbp-1896], 0
  mov qword ptr [rbp-1992], rax
  mov rax, [rbp-1624]
  mov qword ptr [rbp-1624], 0
  mov qword ptr [rbp-2000], rax
  mov rdx, rax
  mov qword ptr [rbp-2000], 0
  mov rax, [rdx+16]
  test rax, rax
  je .L899
  mov rax, 1
  jmp .L900
  .L899:
  mov rax, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov qword ptr [rbp-2008], rax
  mov rdx, rax
  mov qword ptr [rbp-2008], 0
  mov rax, [rdx+16]
  test rax, rax
  je .L901
  mov rax, 1
  jmp .L902
  .L901:
  mov rax, [rbp-1736]
  mov qword ptr [rbp-1736], 0
  mov qword ptr [rbp-2016], rax
  mov rdx, rax
  mov qword ptr [rbp-2016], 0
  mov rax, [rdx+16]
  test rax, rax
  je .L903
  mov rax, 1
  jmp .L904
  .L903:
  mov rax, [rbp-1792]
  mov qword ptr [rbp-1792], 0
  mov qword ptr [rbp-2024], rax
  mov rdx, rax
  mov qword ptr [rbp-2024], 0
  mov rax, [rdx+16]
  .L904:
  .L902:
  .L900:
  mov qword ptr [rbp-2032], rax
  call rt_alloc32
  mov qword ptr [rbp-2040], rax
  mov rax, [rbp-1984]
  mov qword ptr [rbp-1984], 0
  mov rdx, [rbp-2040]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1992]
  mov qword ptr [rbp-1992], 0
  mov rdx, [rbp-2040]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2032]
  mov qword ptr [rbp-2032], 0
  mov rdx, [rbp-2040]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2040], 0
  mov qword ptr [rbp-2048], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2056], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2048]
  mov qword ptr [rbp-2048], 0
  mov rdx, [rbp-2056]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2056], 0
  jmp .L898
  .L897:
  call rt_trap_impossible
  .L898:
  .L896:
  jmp .L894
  .L893:
  call rt_trap_impossible
  .L894:
  .L892:
  jmp .L890
  .L889:
  call rt_trap_impossible
  .L890:
  .L888:
  jmp .L886
  .L885:
  call rt_trap_impossible
  .L886:
  .L884:
  jmp .L882
  .L881:
  call rt_trap_impossible
  .L882:
  .L880:
  jmp .L878
  .L877:
  cmp r12, 7
  jne .L905
  .L877x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2064], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2072], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2080], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2088], rax
  mov r11, r13
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2104], rax
  mov rax, [rbp-2080]
  mov qword ptr [rbp-2080], 0
  mov qword ptr [rbp-2112], rax
  mov rdi, [rbp-2088]
  mov rsi, r11
  mov rdx, [rbp-2104]
  mov qword ptr [rbp-2104], 0
  mov rcx, rax
  mov qword ptr [rbp-2112], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGo
  mov qword ptr [rbp-2120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2128], rax
  cmp qword ptr [rbp-2128], 0
  jne .L907
  lea rax, [rip + rt_zero_ctor]
  jmp .L908
  .L907:
  cmp qword ptr [rbp-2128], 1
  jne .L909
  .L907x:
  mov rdx, [rbp-2120]
  mov qword ptr [rbp-2120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2136], rax
  mov rax, [rbp-2064]
  mov qword ptr [rbp-2064], 0
  mov qword ptr [rbp-2144], rax
  mov rax, [rbp-2072]
  mov qword ptr [rbp-2072], 0
  mov qword ptr [rbp-2152], rax
  mov rax, [rbp-2136]
  mov qword ptr [rbp-2160], rax
  mov rdx, rax
  mov qword ptr [rbp-2160], 0
  mov rax, [rdx]
  mov qword ptr [rbp-2168], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2176], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-2144]
  mov qword ptr [rbp-2144], 0
  mov rdx, [rbp-2176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2152]
  mov qword ptr [rbp-2152], 0
  mov rdx, [rbp-2176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2168]
  mov qword ptr [rbp-2168], 0
  mov rdx, [rbp-2176]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2176], 0
  mov qword ptr [rbp-2184], rax
  mov rax, [rbp-2136]
  mov qword ptr [rbp-2192], rax
  mov rdx, rax
  mov qword ptr [rbp-2192], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2200], rax
  mov rax, [rbp-2136]
  mov qword ptr [rbp-2136], 0
  mov qword ptr [rbp-2208], rax
  mov rdx, rax
  mov qword ptr [rbp-2208], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2216], rax
  call rt_alloc32
  mov qword ptr [rbp-2224], rax
  mov rax, [rbp-2184]
  mov qword ptr [rbp-2184], 0
  mov rdx, [rbp-2224]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2200]
  mov qword ptr [rbp-2200], 0
  mov rdx, [rbp-2224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2216]
  mov qword ptr [rbp-2216], 0
  mov rdx, [rbp-2224]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2224], 0
  mov qword ptr [rbp-2232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2232]
  mov qword ptr [rbp-2232], 0
  mov rdx, [rbp-2240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2240], 0
  jmp .L910
  .L909:
  call rt_trap_impossible
  .L910:
  .L908:
  jmp .L906
  .L905:
  cmp r12, 15
  jne .L911
  .L905x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2248], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2256], rax
  mov rax, 1
  mov qword ptr [rbp-2264], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2272], rax
  mov rax, [rbp-2248]
  mov qword ptr [rbp-2248], 0
  mov qword ptr [rbp-2280], rax
  mov rdi, [rbp-2256]
  mov rsi, [rbp-2264]
  mov rdx, [rbp-2272]
  mov qword ptr [rbp-2272], 0
  mov rcx, rax
  mov qword ptr [rbp-2280], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGo
  mov qword ptr [rbp-2288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2296], rax
  cmp qword ptr [rbp-2296], 0
  jne .L913
  lea rax, [rip + rt_zero_ctor]
  jmp .L914
  .L913:
  cmp qword ptr [rbp-2296], 1
  jne .L915
  .L913x:
  mov rdx, [rbp-2288]
  mov qword ptr [rbp-2288], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2304], rax
  mov qword ptr [rbp-2312], rax
  mov rdx, rax
  mov qword ptr [rbp-2312], 0
  mov rax, [rdx]
  mov qword ptr [rbp-2320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2328], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-2320]
  mov qword ptr [rbp-2320], 0
  mov rdx, [rbp-2328]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2328], 0
  mov qword ptr [rbp-2336], rax
  mov rax, [rbp-2304]
  mov qword ptr [rbp-2344], rax
  mov rdx, rax
  mov qword ptr [rbp-2344], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2352], rax
  mov rax, [rbp-2304]
  mov qword ptr [rbp-2304], 0
  mov qword ptr [rbp-2360], rax
  mov rdx, rax
  mov qword ptr [rbp-2360], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2368], rax
  call rt_alloc32
  mov qword ptr [rbp-2376], rax
  mov rax, [rbp-2336]
  mov qword ptr [rbp-2336], 0
  mov rdx, [rbp-2376]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2352]
  mov qword ptr [rbp-2352], 0
  mov rdx, [rbp-2376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2368]
  mov qword ptr [rbp-2368], 0
  mov rdx, [rbp-2376]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2376], 0
  mov qword ptr [rbp-2384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2384]
  mov qword ptr [rbp-2384], 0
  mov rdx, [rbp-2392]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2392], 0
  jmp .L916
  .L915:
  call rt_trap_impossible
  .L916:
  .L914:
  jmp .L912
  .L911:
  cmp r12, 2
  jne .L917
  .L911x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2400], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2408], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2416], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-2424], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2432], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2440], rax
  mov rax, [rbp-2424]
  mov qword ptr [rbp-2424], 0
  mov qword ptr [rbp-2448], rax
  mov rdi, [rbp-2432]
  mov rsi, [rbp-2440]
  mov qword ptr [rbp-2440], 0
  mov rdx, rax
  mov qword ptr [rbp-2448], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseList
  mov qword ptr [rbp-2456], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2464], rax
  cmp qword ptr [rbp-2464], 0
  jne .L919
  lea rax, [rip + rt_zero_ctor]
  jmp .L920
  .L919:
  cmp qword ptr [rbp-2464], 1
  jne .L921
  .L919x:
  mov rdx, [rbp-2456]
  mov qword ptr [rbp-2456], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2472], rax
  mov rax, [rbp-2400]
  mov qword ptr [rbp-2400], 0
  mov qword ptr [rbp-2480], rax
  mov rax, [rbp-2408]
  mov qword ptr [rbp-2408], 0
  mov qword ptr [rbp-2488], rax
  mov rax, [rbp-2416]
  mov qword ptr [rbp-2416], 0
  mov qword ptr [rbp-2496], rax
  mov rax, [rbp-2472]
  mov qword ptr [rbp-2504], rax
  mov rdx, rax
  mov qword ptr [rbp-2504], 0
  mov rax, [rdx]
  mov qword ptr [rbp-2512], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2520], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2480]
  mov qword ptr [rbp-2480], 0
  mov rdx, [rbp-2520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2488]
  mov qword ptr [rbp-2488], 0
  mov rdx, [rbp-2520]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2496]
  mov qword ptr [rbp-2496], 0
  mov rdx, [rbp-2520]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2512]
  mov qword ptr [rbp-2512], 0
  mov rdx, [rbp-2520]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2520], 0
  mov qword ptr [rbp-2528], rax
  mov rax, [rbp-2472]
  mov qword ptr [rbp-2536], rax
  mov rdx, rax
  mov qword ptr [rbp-2536], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2544], rax
  mov rax, [rbp-2472]
  mov qword ptr [rbp-2472], 0
  mov qword ptr [rbp-2552], rax
  mov rdx, rax
  mov qword ptr [rbp-2552], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2560], rax
  call rt_alloc32
  mov qword ptr [rbp-2568], rax
  mov rax, [rbp-2528]
  mov qword ptr [rbp-2528], 0
  mov rdx, [rbp-2568]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2544]
  mov qword ptr [rbp-2544], 0
  mov rdx, [rbp-2568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2560]
  mov qword ptr [rbp-2560], 0
  mov rdx, [rbp-2568]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2568], 0
  mov qword ptr [rbp-2576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2576]
  mov qword ptr [rbp-2576], 0
  mov rdx, [rbp-2584]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2584], 0
  jmp .L922
  .L921:
  call rt_trap_impossible
  .L922:
  .L920:
  jmp .L918
  .L917:
  cmp r12, 3
  jne .L923
  .L917x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2592], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2600], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2608], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-2616], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2624], rax
  mov rax, 0
  mov qword ptr [rbp-2632], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2640], rax
  mov rax, [rbp-2592]
  mov qword ptr [rbp-2592], 0
  mov qword ptr [rbp-2648], rax
  mov rdi, [rbp-2624]
  mov rsi, [rbp-2632]
  mov rdx, [rbp-2640]
  mov qword ptr [rbp-2640], 0
  mov rcx, rax
  mov qword ptr [rbp-2648], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGo
  mov qword ptr [rbp-2656], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2664], rax
  cmp qword ptr [rbp-2664], 0
  jne .L925
  lea rax, [rip + rt_zero_ctor]
  jmp .L926
  .L925:
  cmp qword ptr [rbp-2664], 1
  jne .L927
  .L925x:
  mov rdx, [rbp-2656]
  mov qword ptr [rbp-2656], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2672], rax
  mov qword ptr [rbp-2680], rax
  mov rdx, rax
  mov qword ptr [rbp-2680], 0
  mov rax, [rdx]
  mov qword ptr [rbp-2688], rax
  mov rax, [rbp-2600]
  mov qword ptr [rbp-2600], 0
  mov qword ptr [rbp-2696], rax
  mov rax, [rbp-2608]
  mov qword ptr [rbp-2608], 0
  mov qword ptr [rbp-2704], rax
  mov rax, [rbp-2616]
  mov qword ptr [rbp-2616], 0
  mov qword ptr [rbp-2712], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2720], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-2688]
  mov qword ptr [rbp-2688], 0
  mov rdx, [rbp-2720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2696]
  mov qword ptr [rbp-2696], 0
  mov rdx, [rbp-2720]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2704]
  mov qword ptr [rbp-2704], 0
  mov rdx, [rbp-2720]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2712]
  mov qword ptr [rbp-2712], 0
  mov rdx, [rbp-2720]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2720], 0
  mov qword ptr [rbp-2728], rax
  mov rax, [rbp-2672]
  mov qword ptr [rbp-2736], rax
  mov rdx, rax
  mov qword ptr [rbp-2736], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2744], rax
  mov rax, [rbp-2672]
  mov qword ptr [rbp-2672], 0
  mov qword ptr [rbp-2752], rax
  mov rdx, rax
  mov qword ptr [rbp-2752], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2760], rax
  call rt_alloc32
  mov qword ptr [rbp-2768], rax
  mov rax, [rbp-2728]
  mov qword ptr [rbp-2728], 0
  mov rdx, [rbp-2768]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2744]
  mov qword ptr [rbp-2744], 0
  mov rdx, [rbp-2768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2760]
  mov qword ptr [rbp-2760], 0
  mov rdx, [rbp-2768]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2768], 0
  mov qword ptr [rbp-2776], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2776]
  mov qword ptr [rbp-2776], 0
  mov rdx, [rbp-2784]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2784], 0
  jmp .L928
  .L927:
  call rt_trap_impossible
  .L928:
  .L926:
  jmp .L924
  .L923:
  cmp r12, 4
  jne .L929
  .L923x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2792], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2800], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2808], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-2816], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2824], rax
  mov rax, 0
  mov qword ptr [rbp-2832], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-2840], rax
  mov rax, [rbp-2792]
  mov qword ptr [rbp-2792], 0
  mov qword ptr [rbp-2848], rax
  mov rdi, [rbp-2824]
  mov rsi, [rbp-2832]
  mov rdx, [rbp-2840]
  mov qword ptr [rbp-2840], 0
  mov rcx, rax
  mov qword ptr [rbp-2848], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGo
  mov qword ptr [rbp-2856], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2864], rax
  cmp qword ptr [rbp-2864], 0
  jne .L931
  lea rax, [rip + rt_zero_ctor]
  jmp .L932
  .L931:
  cmp qword ptr [rbp-2864], 1
  jne .L933
  .L931x:
  mov rdx, [rbp-2856]
  mov qword ptr [rbp-2856], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2872], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2880], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2888], rax
  mov rax, [rbp-2808]
  mov qword ptr [rbp-2808], 0
  mov qword ptr [rbp-2896], rax
  mov rdi, [rbp-2880]
  mov rsi, [rbp-2888]
  mov qword ptr [rbp-2888], 0
  mov rdx, rax
  mov qword ptr [rbp-2896], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseFields
  mov qword ptr [rbp-2904], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2912], rax
  cmp qword ptr [rbp-2912], 0
  jne .L935
  lea rax, [rip + rt_zero_ctor]
  jmp .L936
  .L935:
  cmp qword ptr [rbp-2912], 1
  jne .L937
  .L935x:
  mov rdx, [rbp-2904]
  mov qword ptr [rbp-2904], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2920], rax
  mov rax, [rbp-2872]
  mov qword ptr [rbp-2928], rax
  mov rdx, rax
  mov qword ptr [rbp-2928], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2936], rax
  mov rax, [rbp-2920]
  mov qword ptr [rbp-2944], rax
  mov rdx, rax
  mov qword ptr [rbp-2944], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2952], rax
  mov rdi, [rbp-2936]
  mov qword ptr [rbp-2936], 0
  mov rsi, rax
  mov qword ptr [rbp-2952], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_addUses
  mov qword ptr [rbp-2960], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2968], rax
  cmp qword ptr [rbp-2968], 0
  jne .L939
  lea rax, [rip + rt_zero_ctor]
  jmp .L940
  .L939:
  cmp qword ptr [rbp-2968], 1
  jne .L941
  .L939x:
  mov rdx, [rbp-2960]
  mov qword ptr [rbp-2960], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2976], rax
  mov rax, [rbp-2872]
  mov qword ptr [rbp-2984], rax
  mov rdx, rax
  mov qword ptr [rbp-2984], 0
  mov rax, [rdx]
  mov qword ptr [rbp-2992], rax
  mov rax, [rbp-2800]
  mov qword ptr [rbp-2800], 0
  mov qword ptr [rbp-3000], rax
  mov rax, [rbp-2920]
  mov qword ptr [rbp-3008], rax
  mov rdx, rax
  mov qword ptr [rbp-3008], 0
  mov rax, [rdx]
  mov qword ptr [rbp-3016], rax
  mov rax, [rbp-2816]
  mov qword ptr [rbp-2816], 0
  mov qword ptr [rbp-3024], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3032], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-2992]
  mov qword ptr [rbp-2992], 0
  mov rdx, [rbp-3032]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3000]
  mov qword ptr [rbp-3000], 0
  mov rdx, [rbp-3032]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3016]
  mov qword ptr [rbp-3016], 0
  mov rdx, [rbp-3032]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-3024]
  mov qword ptr [rbp-3024], 0
  mov rdx, [rbp-3032]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-3032], 0
  mov qword ptr [rbp-3040], rax
  mov rax, [rbp-2976]
  mov qword ptr [rbp-2976], 0
  mov qword ptr [rbp-3048], rax
  mov rax, [rbp-2872]
  mov qword ptr [rbp-2872], 0
  mov qword ptr [rbp-3056], rax
  mov rdx, rax
  mov qword ptr [rbp-3056], 0
  mov rax, [rdx+16]
  test rax, rax
  je .L943
  mov rax, 1
  jmp .L944
  .L943:
  mov rax, [rbp-2920]
  mov qword ptr [rbp-2920], 0
  mov qword ptr [rbp-3064], rax
  mov rdx, rax
  mov qword ptr [rbp-3064], 0
  mov rax, [rdx+16]
  .L944:
  mov qword ptr [rbp-3072], rax
  call rt_alloc32
  mov qword ptr [rbp-3080], rax
  mov rax, [rbp-3040]
  mov qword ptr [rbp-3040], 0
  mov rdx, [rbp-3080]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3048]
  mov qword ptr [rbp-3048], 0
  mov rdx, [rbp-3080]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3072]
  mov qword ptr [rbp-3072], 0
  mov rdx, [rbp-3080]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3080], 0
  mov qword ptr [rbp-3088], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3096], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3088]
  mov qword ptr [rbp-3088], 0
  mov rdx, [rbp-3096]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3096], 0
  jmp .L942
  .L941:
  call rt_trap_impossible
  .L942:
  .L940:
  jmp .L938
  .L937:
  call rt_trap_impossible
  .L938:
  .L936:
  jmp .L934
  .L933:
  call rt_trap_impossible
  .L934:
  .L932:
  jmp .L930
  .L929:
  cmp r12, 19
  jne .L945
  .L929x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3104], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-3120], rax
  mov rax, [rbp-3104]
  mov qword ptr [rbp-3104], 0
  mov qword ptr [rbp-3128], rax
  mov rdi, [rbp-3112]
  mov rsi, [rbp-3120]
  mov qword ptr [rbp-3120], 0
  mov rdx, rax
  mov qword ptr [rbp-3128], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseList
  mov qword ptr [rbp-3136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3144], rax
  cmp qword ptr [rbp-3144], 0
  jne .L947
  lea rax, [rip + rt_zero_ctor]
  jmp .L948
  .L947:
  cmp qword ptr [rbp-3144], 1
  jne .L949
  .L947x:
  mov rdx, [rbp-3136]
  mov qword ptr [rbp-3136], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3152], rax
  mov qword ptr [rbp-3160], rax
  mov rdx, rax
  mov qword ptr [rbp-3160], 0
  mov rax, [rdx]
  mov qword ptr [rbp-3168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3176], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, [rbp-3168]
  mov qword ptr [rbp-3168], 0
  mov rdx, [rbp-3176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3176], 0
  mov qword ptr [rbp-3184], rax
  mov rax, [rbp-3152]
  mov qword ptr [rbp-3192], rax
  mov rdx, rax
  mov qword ptr [rbp-3192], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3200], rax
  mov rax, [rbp-3152]
  mov qword ptr [rbp-3152], 0
  mov qword ptr [rbp-3208], rax
  mov rdx, rax
  mov qword ptr [rbp-3208], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-3216], rax
  call rt_alloc32
  mov qword ptr [rbp-3224], rax
  mov rax, [rbp-3184]
  mov qword ptr [rbp-3184], 0
  mov rdx, [rbp-3224]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3200]
  mov qword ptr [rbp-3200], 0
  mov rdx, [rbp-3224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3216]
  mov qword ptr [rbp-3216], 0
  mov rdx, [rbp-3224]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3224], 0
  mov qword ptr [rbp-3232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3232]
  mov qword ptr [rbp-3232], 0
  mov rdx, [rbp-3240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3240], 0
  jmp .L950
  .L949:
  call rt_trap_impossible
  .L950:
  .L948:
  jmp .L946
  .L945:
  cmp r12, 6
  jne .L951
  .L945x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3248], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-3256], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3264], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-3272], rax
  mov rax, [rbp-3256]
  mov qword ptr [rbp-3256], 0
  mov qword ptr [rbp-3280], rax
  mov rdi, [rbp-3264]
  mov rsi, [rbp-3272]
  mov qword ptr [rbp-3272], 0
  mov rdx, rax
  mov qword ptr [rbp-3280], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseList
  mov qword ptr [rbp-3288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3296], rax
  cmp qword ptr [rbp-3296], 0
  jne .L953
  lea rax, [rip + rt_zero_ctor]
  jmp .L954
  .L953:
  cmp qword ptr [rbp-3296], 1
  jne .L955
  .L953x:
  mov rdx, [rbp-3288]
  mov qword ptr [rbp-3288], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3304], rax
  mov rax, [rbp-3248]
  mov qword ptr [rbp-3248], 0
  mov qword ptr [rbp-3312], rax
  mov rax, [rbp-3304]
  mov qword ptr [rbp-3320], rax
  mov rdx, rax
  mov qword ptr [rbp-3320], 0
  mov rax, [rdx]
  mov qword ptr [rbp-3328], rax
  call rt_alloc32
  mov qword ptr [rbp-3336], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-3312]
  mov qword ptr [rbp-3312], 0
  mov rdx, [rbp-3336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3328]
  mov qword ptr [rbp-3328], 0
  mov rdx, [rbp-3336]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3336], 0
  mov qword ptr [rbp-3344], rax
  mov rax, [rbp-3304]
  mov qword ptr [rbp-3352], rax
  mov rdx, rax
  mov qword ptr [rbp-3352], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3360], rax
  mov rax, [rbp-3304]
  mov qword ptr [rbp-3304], 0
  mov qword ptr [rbp-3368], rax
  mov rdx, rax
  mov qword ptr [rbp-3368], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-3376], rax
  call rt_alloc32
  mov qword ptr [rbp-3384], rax
  mov rax, [rbp-3344]
  mov qword ptr [rbp-3344], 0
  mov rdx, [rbp-3384]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3360]
  mov qword ptr [rbp-3360], 0
  mov rdx, [rbp-3384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3376]
  mov qword ptr [rbp-3376], 0
  mov rdx, [rbp-3384]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3384], 0
  mov qword ptr [rbp-3392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3392]
  mov qword ptr [rbp-3392], 0
  mov rdx, [rbp-3400]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3400], 0
  jmp .L956
  .L955:
  call rt_trap_impossible
  .L956:
  .L954:
  jmp .L952
  .L951:
  cmp r12, 13
  jne .L957
  .L951x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3432], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-3440], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-3448], rax
  mov rdi, [rbp-3432]
  mov rsi, [rbp-3440]
  mov qword ptr [rbp-3440], 0
  mov rdx, rax
  mov qword ptr [rbp-3448], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_kFreeAt
  test rax, rax
  je .L959
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3456], rax
  mov rax, 0
  mov qword ptr [rbp-3464], rax
  mov rax, 0
  mov qword ptr [rbp-3472], rax
  call rt_alloc32
  mov qword ptr [rbp-3480], rax
  mov rax, [rbp-3456]
  mov qword ptr [rbp-3456], 0
  mov rdx, [rbp-3480]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3464]
  mov rdx, [rbp-3480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3472]
  mov rdx, [rbp-3480]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3480], 0
  mov qword ptr [rbp-3488], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3488]
  mov qword ptr [rbp-3488], 0
  mov rdx, [rbp-3496]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3496], 0
  jmp .L960
  .L959:
  lea rax, [rip + rt_zero_ctor]
  .L960:
  jmp .L958
  .L957:
  cmp r12, 20
  jne .L961
  .L957x:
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
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3544], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-3552], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-3560], rax
  mov rdi, [rbp-3544]
  mov rsi, [rbp-3552]
  mov qword ptr [rbp-3552], 0
  mov rdx, rax
  mov qword ptr [rbp-3560], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_kFreeAt
  test rax, rax
  je .L963
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3568], rax
  mov rax, 0
  mov qword ptr [rbp-3576], rax
  mov rax, 0
  mov qword ptr [rbp-3584], rax
  call rt_alloc32
  mov qword ptr [rbp-3592], rax
  mov rax, [rbp-3568]
  mov qword ptr [rbp-3568], 0
  mov rdx, [rbp-3592]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3576]
  mov rdx, [rbp-3592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3584]
  mov rdx, [rbp-3592]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3592], 0
  mov qword ptr [rbp-3600], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3600]
  mov qword ptr [rbp-3600], 0
  mov rdx, [rbp-3608]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3608], 0
  jmp .L964
  .L963:
  lea rax, [rip + rt_zero_ctor]
  .L964:
  jmp .L962
  .L961:
  call rt_trap_impossible
  .L962:
  .L958:
  .L952:
  .L946:
  .L930:
  .L924:
  .L918:
  .L912:
  .L906:
  .L878:
  .L862:
  .L840:
  .L824:
  .L822:
  .L820:
  .L818:
  .L816:
  .L814:
  .L812:
  .L810:
  .L806:
  .L804:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseApp
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseApp:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L965:
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_resumeArgsOf
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L966
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L968
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L970
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_kFreeAt
  test rax, rax
  je .L972
  mov rax, [rbp-24]
  test rax, rax
  je .L974
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L975
  .L974:
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, rdx
  .L975:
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
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-216], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-272], rax
  mov rax, 1
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-24]
  call vuna_Core_x46_not
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  jmp .L973
  .L972:
  lea rax, [rip + rt_zero_ctor]
  .L973:
  jmp .L971
  .L970:
  lea rax, [rip + rt_zero_ctor]
  .L971:
  jmp .L969
  .L968:
  lea rax, [rip + rt_zero_ctor]
  .L969:
  jmp .L967
  .L966:
  cmp qword ptr [rbp-56], 0
  jne .L976
  .L966x:
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-320]
  mov rsi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseListApp
  .L976:
  call rt_trap_impossible
  .L977:
  .L967:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseListApp
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseListApp:
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L978:
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_flattenApp
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rcx, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGo
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L979
  lea rax, [rip + rt_zero_ctor]
  jmp .L980
  .L979:
  cmp qword ptr [rbp-104], 1
  jne .L981
  .L979x:
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseList
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 0
  jne .L983
  lea rax, [rip + rt_zero_ctor]
  jmp .L984
  .L983:
  cmp qword ptr [rbp-152], 1
  jne .L985
  .L983x:
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, rax
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_addUses
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 0
  jne .L987
  lea rax, [rip + rt_zero_ctor]
  jmp .L988
  .L987:
  cmp qword ptr [rbp-208], 1
  jne .L989
  .L987x:
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rbp-224], 0
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rbp-240], 0
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rsi, rax
  mov qword ptr [rbp-248], 0
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+16]
  test rax, rax
  je .L991
  mov rax, 1
  jmp .L992
  .L991:
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+16]
  .L992:
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  jmp .L990
  .L989:
  call rt_trap_impossible
  .L990:
  .L988:
  jmp .L986
  .L985:
  call rt_trap_impossible
  .L986:
  .L984:
  jmp .L982
  .L981:
  call rt_trap_impossible
  .L982:
  .L980:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseList
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseList:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L993:
  test rbx, rbx
  jg .L994
  .L993x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L995
  .L994:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L996
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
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
  jmp .L997
  .L996:
  cmp qword ptr [rbp-48], 1
  jne .L998
  .L996x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rcx, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGo
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 0
  jne .L1000
  lea rax, [rip + rt_zero_ctor]
  jmp .L1001
  .L1000:
  cmp qword ptr [rbp-160], 1
  jne .L1002
  .L1000x:
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, rax
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseList
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 0
  jne .L1004
  lea rax, [rip + rt_zero_ctor]
  jmp .L1005
  .L1004:
  cmp qword ptr [rbp-208], 1
  jne .L1006
  .L1004x:
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rbp-240], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rsi, rax
  mov qword ptr [rbp-248], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_addUses
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 0
  jne .L1008
  lea rax, [rip + rt_zero_ctor]
  jmp .L1009
  .L1008:
  cmp qword ptr [rbp-264], 1
  jne .L1010
  .L1008x:
  mov rdx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rbp-280], 0
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rbp-296], 0
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rbp-336], 0
  mov rax, [rdx+16]
  test rax, rax
  je .L1012
  mov rax, 1
  jmp .L1013
  .L1012:
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rbp-344], 0
  mov rax, [rdx+16]
  .L1013:
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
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
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  jmp .L1011
  .L1010:
  call rt_trap_impossible
  .L1011:
  .L1009:
  jmp .L1007
  .L1006:
  call rt_trap_impossible
  .L1007:
  .L1005:
  jmp .L1003
  .L1002:
  call rt_trap_impossible
  .L1003:
  .L1001:
  jmp .L999
  .L998:
  call rt_trap_impossible
  .L999:
  .L997:
  .L995:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseFields
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseFields:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 432
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1014:
  test rbx, rbx
  jg .L1015
  .L1014x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1016
  .L1015:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L1017
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rcx, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGo
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L1019
  lea rax, [rip + rt_zero_ctor]
  jmp .L1020
  .L1019:
  cmp qword ptr [rbp-136], 1
  jne .L1021
  .L1019x:
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, rax
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseFields
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 0
  jne .L1023
  lea rax, [rip + rt_zero_ctor]
  jmp .L1024
  .L1023:
  cmp qword ptr [rbp-184], 1
  jne .L1025
  .L1023x:
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rbp-216], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, rax
  mov qword ptr [rbp-224], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_addUses
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 0
  jne .L1027
  lea rax, [rip + rt_zero_ctor]
  jmp .L1028
  .L1027:
  cmp qword ptr [rbp-240], 1
  jne .L1029
  .L1027x:
  mov rdx, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rbp-264], 0
  mov rax, [rdx]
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
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rbp-296], 0
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rbp-336], 0
  mov rax, [rdx+16]
  test rax, rax
  je .L1031
  mov rax, 1
  jmp .L1032
  .L1031:
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rbp-344], 0
  mov rax, [rdx+16]
  .L1032:
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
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
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  jmp .L1030
  .L1029:
  call rt_trap_impossible
  .L1030:
  .L1028:
  jmp .L1026
  .L1025:
  call rt_trap_impossible
  .L1026:
  .L1024:
  jmp .L1022
  .L1021:
  call rt_trap_impossible
  .L1022:
  .L1020:
  jmp .L1018
  .L1017:
  cmp qword ptr [rbp-48], 0
  jne .L1033
  .L1017x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-384], rax
  mov rax, 0
  mov qword ptr [rbp-392], rax
  mov rax, 0
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-408]
  mov qword ptr [rdx], rax
  mov rax, [rbp-392]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-424], 0
  jmp .L1034
  .L1033:
  call rt_trap_impossible
  .L1034:
  .L1018:
  .L1016:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseAlts
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseAlts:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 432
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1035:
  test rbx, rbx
  jg .L1036
  .L1035x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1037
  .L1036:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L1038
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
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
  jmp .L1039
  .L1038:
  cmp qword ptr [rbp-56], 1
  jne .L1040
  .L1038x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rcx, rax
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGo
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 0
  jne .L1042
  lea rax, [rip + rt_zero_ctor]
  jmp .L1043
  .L1042:
  cmp qword ptr [rbp-176], 1
  jne .L1044
  .L1042x:
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rcx, rax
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseAlts
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 0
  jne .L1046
  lea rax, [rip + rt_zero_ctor]
  jmp .L1047
  .L1046:
  cmp qword ptr [rbp-232], 1
  jne .L1048
  .L1046x:
  mov rdx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rbp-248], 0
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rbp-264], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rbp-280], 0
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rbp-312], 0
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rbp-344], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rbp-360], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rsi, rax
  mov qword ptr [rbp-368], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_maxUses
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rbp-384], 0
  mov rax, [rdx+16]
  test rax, rax
  je .L1050
  mov rax, 1
  jmp .L1051
  .L1050:
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rbp-392], 0
  mov rax, [rdx+16]
  .L1051:
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-408]
  mov qword ptr [rdx], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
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
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-424], 0
  jmp .L1049
  .L1048:
  call rt_trap_impossible
  .L1049:
  .L1047:
  jmp .L1045
  .L1044:
  call rt_trap_impossible
  .L1045:
  .L1043:
  jmp .L1041
  .L1040:
  call rt_trap_impossible
  .L1041:
  .L1039:
  .L1037:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseAltM
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseAltM:
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1052:
  mov rax, [rbp-16]
  test rax, rax
  jg .L1053
  lea rax, [rip + rt_zero_ctor]
  jmp .L1054
  .L1053:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L1055
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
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
  jmp .L1056
  .L1055:
  cmp qword ptr [rbp-56], 1
  jne .L1057
  .L1055x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rcx, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGo
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 0
  jne .L1059
  lea rax, [rip + rt_zero_ctor]
  jmp .L1060
  .L1059:
  cmp qword ptr [rbp-168], 1
  jne .L1061
  .L1059x:
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rbp-184], 0
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rbp-216], 0
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rbp-264], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  jmp .L1062
  .L1061:
  call rt_trap_impossible
  .L1062:
  .L1060:
  jmp .L1058
  .L1057:
  call rt_trap_impossible
  .L1058:
  .L1056:
  .L1054:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_transformAnswerBare
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_transformAnswerBare:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1063:
  mov rax, 64
  mov qword ptr [rbp-48], rax
  mov rax, 8
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irSize
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_mul
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-80], rax
  mov rax, 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rcx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGo
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L1064
  lea rax, [rip + rt_zero_ctor]
  jmp .L1065
  .L1064:
  cmp qword ptr [rbp-120], 1
  jne .L1066
  .L1064x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-136]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-176], rdx
  mov rax, 1
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-200], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1067
  .L1066:
  call rt_trap_impossible
  .L1067:
  .L1065:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_transformAnswerClause
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_transformAnswerClause:
  push rbp
  mov rbp, rsp
  sub rsp, 560
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1068:
  mov rax, 64
  mov qword ptr [rbp-48], rax
  mov rax, 8
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irSize
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_mul
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_betaReduceAll
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_stripClauseWrap
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 2
  jne .L1069
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+24]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+32]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 1
  jne .L1071
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-160]
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 13
  jne .L1073
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-192]
  mov rax, [rdx+16]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-192]
  mov rax, [rdx+24]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-184]
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 0
  jne .L1075
  mov rdi, [rbp-208]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_runtimeBindersOf
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 1
  jne .L1077
  mov rdx, [rbp-256]
  mov rax, [rdx+8]
  mov rdx, [rbp-256]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  cmp qword ptr [rbp-296], 0
  jne .L1079
  mov rdi, [rbp-128]
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffTypeName]
  call rt_str_eq
  test rax, rax
  je .L1081
  mov rdi, [rbp-136]
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffMkCtor]
  call rt_str_eq
  jmp .L1082
  .L1081:
  mov rax, 0
  .L1082:
  test rax, rax
  je .L1083
  .L1082x:
  mov rax, 64
  mov qword ptr [rbp-304], rax
  mov rax, 8
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-224]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irSize
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-312]
  mov rsi, rax
  call rt_mul
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-304]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-336], rax
  mov rax, 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-336]
  mov rsi, [rbp-344]
  mov rdx, [rbp-352]
  mov rcx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGo
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-376], rax
  cmp qword ptr [rbp-376], 0
  jne .L1085
  lea rax, [rip + rt_zero_ctor]
  jmp .L1086
  .L1085:
  cmp qword ptr [rbp-376], 1
  jne .L1087
  .L1085x:
  mov rdx, [rbp-368]
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-456], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-432]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-440]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-472], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-472]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-496], rdx
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-408]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-512], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-392]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-512]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-528], rdx
  mov rax, 1
  mov qword ptr [rbp-536], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-528]
  mov rdx, [rbp-544]
  mov qword ptr [rdx], rax
  mov rax, [rbp-536]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-552], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-552]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1088
  .L1087:
  call rt_trap_impossible
  .L1088:
  .L1086:
  jmp .L1084
  .L1083:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_transformAnswerBare
  .L1084:
  jmp .L1080
  .L1079:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_transformAnswerBare
  .L1080:
  jmp .L1078
  .L1077:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_transformAnswerBare
  .L1078:
  jmp .L1076
  .L1075:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_transformAnswerBare
  .L1076:
  jmp .L1074
  .L1073:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_transformAnswerBare
  .L1074:
  jmp .L1072
  .L1071:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_transformAnswerBare
  .L1072:
  jmp .L1070
  .L1069:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_transformAnswerBare
  .L1070:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_transformClause
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_transformClause:
  push rbp
  mov rbp, rsp
  sub rsp, 512
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1089:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_stripClauseWrap
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 13
  jne .L1090
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_runtimeBindersOf
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L1092
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1094
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-104]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 0
  jne .L1096
  mov rdi, [rbp-120]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isFunBinder
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  call vuna_Core_x46_not
  test rax, rax
  je .L1098
  lea rax, [rip + rt_zero_ctor]
  jmp .L1099
  .L1098:
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isAnswerTy
  test rax, rax
  je .L1100
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-120]
  mov rcx, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_transformAnswerClause
  .L1100:
  mov rax, 64
  mov qword ptr [rbp-160], rax
  mov rax, 8
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irSize
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call rt_mul
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-192], rax
  mov rax, 1
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-200]
  mov rdx, [rbp-208]
  mov rcx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGo
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 0
  jne .L1102
  lea rax, [rip + rt_zero_ctor]
  jmp .L1103
  .L1102:
  cmp qword ptr [rbp-232], 1
  jne .L1104
  .L1102x:
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rax, 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L1106
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isAbortResult
  test rax, rax
  je .L1108
  mov rax, [rbp-40]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-272]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-312], rdx
  mov rax, 0
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-328]
  mov qword ptr [rdx], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-336], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1109
  .L1108:
  lea rax, [rip + rt_zero_ctor]
  .L1109:
  jmp .L1107
  .L1106:
  mov rax, [rbp-240]
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx+16]
  test rax, rax
  je .L1110
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isAbortResult
  test rax, rax
  je .L1112
  mov rax, [rbp-40]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-384], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-360]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-400], rdx
  mov rax, 0
  mov qword ptr [rbp-408], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-416]
  mov qword ptr [rdx], rax
  mov rax, [rbp-408]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-424], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-424]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1113
  .L1112:
  lea rax, [rip + rt_zero_ctor]
  .L1113:
  jmp .L1111
  .L1110:
  mov rax, [rbp-40]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-464], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-440]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-480], rdx
  mov rax, 0
  mov qword ptr [rbp-488], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-496]
  mov qword ptr [rdx], rax
  mov rax, [rbp-488]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-504], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-504]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L1111:
  .L1107:
  jmp .L1105
  .L1104:
  call rt_trap_impossible
  .L1105:
  .L1103:
  .L1101:
  .L1099:
  jmp .L1097
  .L1096:
  lea rax, [rip + rt_zero_ctor]
  .L1097:
  jmp .L1095
  .L1094:
  lea rax, [rip + rt_zero_ctor]
  .L1095:
  jmp .L1093
  .L1092:
  lea rax, [rip + rt_zero_ctor]
  .L1093:
  jmp .L1091
  .L1090:
  lea rax, [rip + rt_zero_ctor]
  .L1091:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_collectClauseClonesGo
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_collectClauseClonesGo:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1114:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L1115
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_findDefByName
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L1117
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L1114
  .L1117:
  cmp qword ptr [rbp-88], 1
  jne .L1119
  .L1117x:
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefBody
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L1121
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L1114
  .L1121:
  cmp qword ptr [rbp-112], 1
  jne .L1123
  .L1121x:
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_transformClause
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L1125
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L1114
  .L1125:
  cmp qword ptr [rbp-136], 1
  jne .L1127
  .L1125x:
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_cloneNameOf
  mov qword ptr [rbp-152], rax
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-96]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefArity
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-96]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefDeps
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-96]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefTy
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-96]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefRecValueOk
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-96]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefInitGuard
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-96]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefSpan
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
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+64], rax
  mov qword ptr [rbp-240], rdx
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-304]
  mov qword ptr [rdx], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-312], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  jmp .L1114
  .L1127:
  call rt_trap_impossible
  .L1128:
  .L1126:
  jmp .L1124
  .L1123:
  call rt_trap_impossible
  .L1124:
  .L1122:
  jmp .L1120
  .L1119:
  call rt_trap_impossible
  .L1120:
  .L1118:
  jmp .L1116
  .L1115:
  cmp qword ptr [rbp-56], 0
  jne .L1129
  .L1115x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L1130
  .L1129:
  call rt_trap_impossible
  .L1130:
  .L1116:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOfDef
vuna_gv_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOfDef:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOfDef
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_collectClauseClones
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_collectClauseClones:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1131:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_clauseGlobalsOfDef_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_dedupeNames
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Ir_x46_Model_x46_irDefName_1]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_collectClauseClonesGo
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_expandOpH
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_expandOpH:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1132:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_stripClauseWrap
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1133
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_lookupClone
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L1135
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_cloneDefOf
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefName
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
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_cloneAnswerOf
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-128], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1136
  .L1135:
  cmp qword ptr [rbp-64], 0
  jne .L1137
  .L1135x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1138
  .L1137:
  call rt_trap_impossible
  .L1138:
  .L1136:
  jmp .L1134
  .L1133:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_transformClause
  .L1134:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_expandHandlerCall
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_expandHandlerCall:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1139:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_isExpandableCombinator
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Core_x46_not
  test rax, rax
  je .L1140
  lea rax, [rip + rt_zero_ctor]
  jmp .L1141
  .L1140:
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-64], rax
  mov rax, 7
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_neq_int
  test rax, rax
  je .L1142
  lea rax, [rip + rt_zero_ctor]
  jmp .L1143
  .L1142:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_opHIndex
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_nthIr
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L1144
  lea rax, [rip + rt_zero_ctor]
  jmp .L1145
  .L1144:
  cmp qword ptr [rbp-104], 1
  jne .L1146
  .L1144x:
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_expandOpH
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L1148
  lea rax, [rip + rt_zero_ctor]
  jmp .L1149
  .L1148:
  cmp qword ptr [rbp-128], 1
  jne .L1150
  .L1148x:
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_argIdsOf
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 0
  jne .L1152
  lea rax, [rip + rt_zero_ctor]
  jmp .L1153
  .L1152:
  cmp qword ptr [rbp-152], 1
  jne .L1154
  .L1152x:
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-264], rax
  sub rsp, 8
  mov rax, [rbp-264]
  push rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-192]
  mov rdx, [rbp-208]
  mov rcx, [rbp-224]
  mov r8, [rbp-240]
  mov r9, [rbp-256]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_buildHandleFor
  add rsp, 16
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1155
  .L1154:
  call rt_trap_impossible
  .L1155:
  .L1153:
  jmp .L1151
  .L1150:
  call rt_trap_impossible
  .L1151:
  .L1149:
  jmp .L1147
  .L1146:
  call rt_trap_impossible
  .L1147:
  .L1145:
  .L1143:
  .L1141:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteExpr
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteExpr:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 4688
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-4640], 0
  mov qword ptr [rbp-4592], 0
  mov qword ptr [rbp-4576], 0
  mov qword ptr [rbp-4496], 0
  mov qword ptr [rbp-4432], 0
  mov qword ptr [rbp-4416], 0
  mov qword ptr [rbp-4336], 0
  mov qword ptr [rbp-4320], 0
  mov qword ptr [rbp-4248], 0
  mov qword ptr [rbp-4232], 0
  mov qword ptr [rbp-3576], 0
  mov qword ptr [rbp-3568], 0
  mov qword ptr [rbp-3536], 0
  mov qword ptr [rbp-3504], 0
  mov qword ptr [rbp-3472], 0
  mov qword ptr [rbp-3464], 0
  mov qword ptr [rbp-3440], 0
  mov qword ptr [rbp-3432], 0
  mov qword ptr [rbp-3408], 0
  mov qword ptr [rbp-3392], 0
  mov qword ptr [rbp-3376], 0
  mov qword ptr [rbp-3088], 0
  mov qword ptr [rbp-3080], 0
  mov qword ptr [rbp-3048], 0
  mov qword ptr [rbp-3032], 0
  mov qword ptr [rbp-3016], 0
  mov qword ptr [rbp-2984], 0
  mov qword ptr [rbp-2976], 0
  mov qword ptr [rbp-2952], 0
  mov qword ptr [rbp-2904], 0
  mov qword ptr [rbp-2896], 0
  mov qword ptr [rbp-2888], 0
  mov qword ptr [rbp-2808], 0
  mov qword ptr [rbp-2792], 0
  mov qword ptr [rbp-2664], 0
  mov qword ptr [rbp-2648], 0
  mov qword ptr [rbp-2520], 0
  mov qword ptr [rbp-2472], 0
  mov qword ptr [rbp-2456], 0
  mov qword ptr [rbp-2336], 0
  mov qword ptr [rbp-2320], 0
  mov qword ptr [rbp-2208], 0
  mov qword ptr [rbp-2160], 0
  mov qword ptr [rbp-2144], 0
  mov qword ptr [rbp-2032], 0
  mov qword ptr [rbp-2016], 0
  mov qword ptr [rbp-1920], 0
  mov qword ptr [rbp-1904], 0
  mov qword ptr [rbp-1808], 0
  mov qword ptr [rbp-1760], 0
  mov qword ptr [rbp-1712], 0
  mov qword ptr [rbp-1696], 0
  mov qword ptr [rbp-1576], 0
  mov qword ptr [rbp-1528], 0
  mov qword ptr [rbp-1512], 0
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rbp-1280], 0
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov r12, rdx
  mov qword ptr [rbp-40], rcx
  .L1156:
  test rbx, rbx
  jg .L1157
  .L1156x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], r12
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, r12
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  jmp .L1158
  .L1157:
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r13, rax
  cmp r13, 11
  jne .L1159
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-104], r12
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, r12
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L1160
  .L1159:
  cmp r13, 10
  jne .L1161
  .L1159x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-128], rax
  mov qword ptr [rbp-136], r12
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, r12
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L1162
  .L1161:
  cmp r13, 9
  jne .L1163
  .L1161x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-160], rax
  mov qword ptr [rbp-168], r12
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, r12
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L1164
  .L1163:
  cmp r13, 8
  jne .L1165
  .L1163x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-192], rax
  mov qword ptr [rbp-200], r12
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rax, r12
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  jmp .L1166
  .L1165:
  cmp r13, 5
  jne .L1167
  .L1165x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-224], rax
  mov qword ptr [rbp-232], r12
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx], rax
  mov rax, r12
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  jmp .L1168
  .L1167:
  cmp r13, 1
  jne .L1169
  .L1167x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-256], rax
  mov qword ptr [rbp-264], r12
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx], rax
  mov rax, r12
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  jmp .L1170
  .L1169:
  test r13, r13
  jne .L1171
  .L1169x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-288], rax
  mov qword ptr [rbp-296], r12
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx], rax
  mov rax, r12
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  jmp .L1172
  .L1171:
  cmp r13, 6
  jne .L1173
  .L1171x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  cmp qword ptr [rbp-336], 0
  jne .L1175
  mov rdx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  cmp qword ptr [rbp-360], 41
  jne .L1177
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-368], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-376], rax
  mov r11, r12
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rsi, [rbp-376]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-392], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteList
  mov qword ptr [rbp-408], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-432], rax
  cmp qword ptr [rbp-432], 1
  jne .L1179
  mov rdx, [rbp-424]
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-464], rax
  cmp qword ptr [rbp-464], 0
  jne .L1181
  call rt_alloc16
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, rdx
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-504], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-408]
  mov qword ptr [rbp-408], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-560], 0
  jmp .L1182
  .L1181:
  call rt_alloc16
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 41
  mov rax, rdx
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-408]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-600], rax
  call rt_alloc32
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-408]
  mov qword ptr [rbp-408], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-624], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-632]
  mov qword ptr [rdx], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rdx, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L1182:
  jmp .L1180
  .L1179:
  call rt_alloc16
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 41
  mov rax, rdx
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-648], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-408]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-672], rax
  call rt_alloc32
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-688], rax
  mov rdi, [rbp-408]
  mov qword ptr [rbp-408], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-696], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rdx, [rbp-704]
  mov qword ptr [rdx], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L1180:
  jmp .L1178
  .L1177:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-712], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-720], rax
  mov r11, r12
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rsi, [rbp-720]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-736], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteList
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-760], rax
  mov rdi, [rbp-752]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-768], rax
  call rt_alloc32
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rdx, [rbp-776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rdx, [rbp-776]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-784], rax
  mov rdi, [rbp-752]
  mov qword ptr [rbp-752], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-792], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rdx, [rbp-800]
  mov qword ptr [rdx], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rdx, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L1178:
  jmp .L1176
  .L1175:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-808], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-816], rax
  mov r11, r12
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov rsi, [rbp-816]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-832], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteList
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-856], rax
  mov rdi, [rbp-848]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-864], rax
  call rt_alloc32
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rdx, [rbp-872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rdx, [rbp-872]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-880], rax
  mov rdi, [rbp-848]
  mov qword ptr [rbp-848], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-888], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, [rbp-896]
  mov qword ptr [rdx], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov rdx, [rbp-896]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L1176:
  jmp .L1174
  .L1173:
  cmp r13, 20
  jne .L1183
  .L1173x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-904], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-912], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov qword ptr [rbp-920], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+32]
  mov qword ptr [rbp-928], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-944], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-952], rax
  mov r11, r12
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov qword ptr [rbp-968], rax
  mov rdi, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rsi, [rbp-952]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-968], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteExpr
  mov qword ptr [rbp-984], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-992], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-1008], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-1016], rax
  mov rdi, [rbp-984]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1024], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rdx, [rbp-1032]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rdx, [rbp-1032]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov rdx, [rbp-1032]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1016]
  mov rdx, [rbp-1032]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov rdx, [rbp-1032]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1040], rax
  mov rdi, [rbp-984]
  mov qword ptr [rbp-984], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1048], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1056], 0
  jmp .L1184
  .L1183:
  cmp r13, 19
  jne .L1185
  .L1183x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1064], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1072], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1080], rax
  mov r11, r12
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rbp-1096], rax
  mov rdi, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rsi, [rbp-1080]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-1096], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteList
  mov qword ptr [rbp-1112], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1128], 0
  mov qword ptr [rbp-1136], rax
  mov rdi, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov rdx, [rbp-1152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1152], 0
  jmp .L1186
  .L1185:
  cmp r13, 18
  jne .L1187
  .L1185x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1160], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1168], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1176], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1184], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1192], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1200], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1208], rax
  mov r11, r12
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov qword ptr [rbp-1224], rax
  mov rdi, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov rsi, [rbp-1208]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-1224], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteExpr
  mov qword ptr [rbp-1240], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1248], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1256], rax
  mov rdi, [rbp-1240]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rbp-1272], rax
  mov rdi, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov rsi, [rbp-1256]
  mov rdx, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov rcx, rax
  mov qword ptr [rbp-1272], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteAltM
  mov qword ptr [rbp-1288], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1296], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1304], rax
  mov rdi, [rbp-1288]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1312], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1320], rax
  mov rdi, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov rsi, [rbp-1304]
  mov rdx, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov rcx, rax
  mov qword ptr [rbp-1320], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteAltM
  mov qword ptr [rbp-1336], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1344], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1352], rax
  mov rdi, [rbp-1336]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1360], rax
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1368], rax
  mov rdi, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov rsi, [rbp-1352]
  mov rdx, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov rcx, rax
  mov qword ptr [rbp-1368], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteAltM
  mov qword ptr [rbp-1384], rax
  mov rdi, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1392], rax
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1400], rax
  mov rdi, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1408], rax
  mov rdi, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1416], rax
  mov rdi, [rbp-1384]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1424], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov rdx, [rbp-1432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1400]
  mov rdx, [rbp-1432]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov rdx, [rbp-1432]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov rdx, [rbp-1432]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov rdx, [rbp-1432]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1432], 0
  mov qword ptr [rbp-1440], rax
  mov rdi, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1448], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1456], rax
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov rdx, [rbp-1456]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov rdx, [rbp-1456]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1456], 0
  jmp .L1188
  .L1187:
  cmp r13, 17
  jne .L1189
  .L1187x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1464], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1472], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1480], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1488], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1496], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1504], rax
  mov r11, r12
  mov rax, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov qword ptr [rbp-1520], rax
  mov rdi, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov rsi, [rbp-1504]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-1520], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteExpr
  mov qword ptr [rbp-1536], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1544], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1552], rax
  mov rdi, [rbp-1536]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1560], rax
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  mov qword ptr [rbp-1568], rax
  mov rdi, [rbp-1544]
  mov qword ptr [rbp-1544], 0
  mov rsi, [rbp-1552]
  mov rdx, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov rcx, rax
  mov qword ptr [rbp-1568], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteAlts
  mov qword ptr [rbp-1584], rax
  mov rax, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov qword ptr [rbp-1592], rax
  mov rax, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov qword ptr [rbp-1600], rax
  mov rdi, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1608], rax
  mov rdi, [rbp-1584]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1616], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1624], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  mov rdx, [rbp-1624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1600]
  mov qword ptr [rbp-1600], 0
  mov rdx, [rbp-1624]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  mov rdx, [rbp-1624]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1616]
  mov qword ptr [rbp-1616], 0
  mov rdx, [rbp-1624]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1624], 0
  mov qword ptr [rbp-1632], rax
  mov rdi, [rbp-1584]
  mov qword ptr [rbp-1584], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1640], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1648], rax
  mov rax, [rbp-1632]
  mov qword ptr [rbp-1632], 0
  mov rdx, [rbp-1648]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1640]
  mov qword ptr [rbp-1640], 0
  mov rdx, [rbp-1648]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1648], 0
  jmp .L1190
  .L1189:
  cmp r13, 16
  jne .L1191
  .L1189x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1656], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1664], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1672], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1680], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1688], rax
  mov r11, r12
  mov rax, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov qword ptr [rbp-1704], rax
  mov rdi, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rsi, [rbp-1688]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-1704], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteExpr
  mov qword ptr [rbp-1720], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1728], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1736], rax
  mov rdi, [rbp-1720]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1744], rax
  mov rax, [rbp-1664]
  mov qword ptr [rbp-1664], 0
  mov qword ptr [rbp-1752], rax
  mov rdi, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  mov rsi, [rbp-1736]
  mov rdx, [rbp-1744]
  mov qword ptr [rbp-1744], 0
  mov rcx, rax
  mov qword ptr [rbp-1752], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteExpr
  mov qword ptr [rbp-1768], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1776], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1784], rax
  mov rdi, [rbp-1768]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1792], rax
  mov rax, [rbp-1672]
  mov qword ptr [rbp-1672], 0
  mov qword ptr [rbp-1800], rax
  mov rdi, [rbp-1776]
  mov qword ptr [rbp-1776], 0
  mov rsi, [rbp-1784]
  mov rdx, [rbp-1792]
  mov qword ptr [rbp-1792], 0
  mov rcx, rax
  mov qword ptr [rbp-1800], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteExpr
  mov qword ptr [rbp-1816], rax
  mov rdi, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1824], rax
  mov rdi, [rbp-1768]
  mov qword ptr [rbp-1768], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1832], rax
  mov rdi, [rbp-1816]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1840], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1848], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-1824]
  mov qword ptr [rbp-1824], 0
  mov rdx, [rbp-1848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  mov rdx, [rbp-1848]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1840]
  mov qword ptr [rbp-1840], 0
  mov rdx, [rbp-1848]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1848], 0
  mov qword ptr [rbp-1856], rax
  mov rdi, [rbp-1816]
  mov qword ptr [rbp-1816], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1864], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1872], rax
  mov rax, [rbp-1856]
  mov qword ptr [rbp-1856], 0
  mov rdx, [rbp-1872]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1864]
  mov qword ptr [rbp-1864], 0
  mov rdx, [rbp-1872]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1872], 0
  jmp .L1192
  .L1191:
  cmp r13, 15
  jne .L1193
  .L1191x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1880], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1888], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1896], rax
  mov r11, r12
  mov rax, [rbp-1880]
  mov qword ptr [rbp-1880], 0
  mov qword ptr [rbp-1912], rax
  mov rdi, [rbp-1888]
  mov qword ptr [rbp-1888], 0
  mov rsi, [rbp-1896]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-1912], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteExpr
  mov qword ptr [rbp-1928], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1936], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1944], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  mov rdx, [rbp-1944]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1944], 0
  mov qword ptr [rbp-1952], rax
  mov rdi, [rbp-1928]
  mov qword ptr [rbp-1928], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1960], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1968], rax
  mov rax, [rbp-1952]
  mov qword ptr [rbp-1952], 0
  mov rdx, [rbp-1968]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1960]
  mov qword ptr [rbp-1960], 0
  mov rdx, [rbp-1968]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1968], 0
  jmp .L1194
  .L1193:
  cmp r13, 13
  jne .L1195
  .L1193x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1976], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1984], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1992], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-2000], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2008], rax
  mov r11, r12
  mov rax, [rbp-1992]
  mov qword ptr [rbp-1992], 0
  mov qword ptr [rbp-2024], rax
  mov rdi, [rbp-2000]
  mov qword ptr [rbp-2000], 0
  mov rsi, [rbp-2008]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-2024], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteExpr
  mov qword ptr [rbp-2040], rax
  mov rax, [rbp-1976]
  mov qword ptr [rbp-1976], 0
  mov qword ptr [rbp-2048], rax
  mov rax, [rbp-1984]
  mov qword ptr [rbp-1984], 0
  mov qword ptr [rbp-2056], rax
  mov rdi, [rbp-2040]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-2064], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2072], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-2048]
  mov qword ptr [rbp-2048], 0
  mov rdx, [rbp-2072]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2056]
  mov qword ptr [rbp-2056], 0
  mov rdx, [rbp-2072]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2064]
  mov qword ptr [rbp-2064], 0
  mov rdx, [rbp-2072]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2072], 0
  mov qword ptr [rbp-2080], rax
  mov rdi, [rbp-2040]
  mov qword ptr [rbp-2040], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-2088], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2096], rax
  mov rax, [rbp-2080]
  mov qword ptr [rbp-2080], 0
  mov rdx, [rbp-2096]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2088]
  mov qword ptr [rbp-2088], 0
  mov rdx, [rbp-2096]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2096], 0
  jmp .L1196
  .L1195:
  cmp r13, 12
  jne .L1197
  .L1195x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2104], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2112], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-2128], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2136], rax
  mov r11, r12
  mov rax, [rbp-2112]
  mov qword ptr [rbp-2112], 0
  mov qword ptr [rbp-2152], rax
  mov rdi, [rbp-2128]
  mov qword ptr [rbp-2128], 0
  mov rsi, [rbp-2136]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-2152], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteExpr
  mov qword ptr [rbp-2168], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-2176], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2184], rax
  mov rdi, [rbp-2168]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-2192], rax
  mov rax, [rbp-2120]
  mov qword ptr [rbp-2120], 0
  mov qword ptr [rbp-2200], rax
  mov rdi, [rbp-2176]
  mov qword ptr [rbp-2176], 0
  mov rsi, [rbp-2184]
  mov rdx, [rbp-2192]
  mov qword ptr [rbp-2192], 0
  mov rcx, rax
  mov qword ptr [rbp-2200], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteExpr
  mov qword ptr [rbp-2216], rax
  mov rax, [rbp-2104]
  mov qword ptr [rbp-2104], 0
  mov qword ptr [rbp-2224], rax
  mov rdi, [rbp-2168]
  mov qword ptr [rbp-2168], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-2232], rax
  mov rdi, [rbp-2216]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-2240], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2248], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-2224]
  mov qword ptr [rbp-2224], 0
  mov rdx, [rbp-2248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2232]
  mov qword ptr [rbp-2232], 0
  mov rdx, [rbp-2248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2240]
  mov qword ptr [rbp-2240], 0
  mov rdx, [rbp-2248]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2248], 0
  mov qword ptr [rbp-2256], rax
  mov rdi, [rbp-2216]
  mov qword ptr [rbp-2216], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-2264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2272], rax
  mov rax, [rbp-2256]
  mov qword ptr [rbp-2256], 0
  mov rdx, [rbp-2272]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2264]
  mov qword ptr [rbp-2264], 0
  mov rdx, [rbp-2272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2272], 0
  jmp .L1198
  .L1197:
  cmp r13, 7
  jne .L1199
  .L1197x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2280], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2288], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2296], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-2304], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2312], rax
  mov r11, r12
  mov rax, [rbp-2296]
  mov qword ptr [rbp-2296], 0
  mov qword ptr [rbp-2328], rax
  mov rdi, [rbp-2304]
  mov qword ptr [rbp-2304], 0
  mov rsi, [rbp-2312]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-2328], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteExpr
  mov qword ptr [rbp-2344], rax
  mov rax, [rbp-2280]
  mov qword ptr [rbp-2280], 0
  mov qword ptr [rbp-2352], rax
  mov rax, [rbp-2288]
  mov qword ptr [rbp-2288], 0
  mov qword ptr [rbp-2360], rax
  mov rdi, [rbp-2344]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-2368], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2376], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-2352]
  mov qword ptr [rbp-2352], 0
  mov rdx, [rbp-2376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2360]
  mov qword ptr [rbp-2360], 0
  mov rdx, [rbp-2376]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2368]
  mov qword ptr [rbp-2368], 0
  mov rdx, [rbp-2376]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2376], 0
  mov qword ptr [rbp-2384], rax
  mov rdi, [rbp-2344]
  mov qword ptr [rbp-2344], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-2392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2400], rax
  mov rax, [rbp-2384]
  mov qword ptr [rbp-2384], 0
  mov rdx, [rbp-2400]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2392]
  mov qword ptr [rbp-2392], 0
  mov rdx, [rbp-2400]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2400], 0
  jmp .L1200
  .L1199:
  cmp r13, 4
  jne .L1201
  .L1199x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2408], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2416], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2424], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-2432], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-2440], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2448], rax
  mov r11, r12
  mov rax, [rbp-2408]
  mov qword ptr [rbp-2408], 0
  mov qword ptr [rbp-2464], rax
  mov rdi, [rbp-2440]
  mov qword ptr [rbp-2440], 0
  mov rsi, [rbp-2448]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-2464], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteExpr
  mov qword ptr [rbp-2480], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-2488], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2496], rax
  mov rdi, [rbp-2480]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-2504], rax
  mov rax, [rbp-2424]
  mov qword ptr [rbp-2424], 0
  mov qword ptr [rbp-2512], rax
  mov rdi, [rbp-2488]
  mov qword ptr [rbp-2488], 0
  mov rsi, [rbp-2496]
  mov rdx, [rbp-2504]
  mov qword ptr [rbp-2504], 0
  mov rcx, rax
  mov qword ptr [rbp-2512], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteFields
  mov qword ptr [rbp-2528], rax
  mov rdi, [rbp-2480]
  mov qword ptr [rbp-2480], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-2536], rax
  mov rax, [rbp-2416]
  mov qword ptr [rbp-2416], 0
  mov qword ptr [rbp-2544], rax
  mov rdi, [rbp-2528]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-2552], rax
  mov rax, [rbp-2432]
  mov qword ptr [rbp-2432], 0
  mov qword ptr [rbp-2560], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2568], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-2536]
  mov qword ptr [rbp-2536], 0
  mov rdx, [rbp-2568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2544]
  mov qword ptr [rbp-2544], 0
  mov rdx, [rbp-2568]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2552]
  mov qword ptr [rbp-2552], 0
  mov rdx, [rbp-2568]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2560]
  mov qword ptr [rbp-2560], 0
  mov rdx, [rbp-2568]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2568], 0
  mov qword ptr [rbp-2576], rax
  mov rdi, [rbp-2528]
  mov qword ptr [rbp-2528], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-2584], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2592], rax
  mov rax, [rbp-2576]
  mov qword ptr [rbp-2576], 0
  mov rdx, [rbp-2592]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2584]
  mov qword ptr [rbp-2584], 0
  mov rdx, [rbp-2592]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2592], 0
  jmp .L1202
  .L1201:
  cmp r13, 3
  jne .L1203
  .L1201x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2600], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2608], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2616], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-2624], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-2632], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2640], rax
  mov r11, r12
  mov rax, [rbp-2600]
  mov qword ptr [rbp-2600], 0
  mov qword ptr [rbp-2656], rax
  mov rdi, [rbp-2632]
  mov qword ptr [rbp-2632], 0
  mov rsi, [rbp-2640]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-2656], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteExpr
  mov qword ptr [rbp-2672], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-2680], rax
  mov rax, [rbp-2608]
  mov qword ptr [rbp-2608], 0
  mov qword ptr [rbp-2688], rax
  mov rax, [rbp-2616]
  mov qword ptr [rbp-2616], 0
  mov qword ptr [rbp-2696], rax
  mov rax, [rbp-2624]
  mov qword ptr [rbp-2624], 0
  mov qword ptr [rbp-2704], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2712], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-2680]
  mov qword ptr [rbp-2680], 0
  mov rdx, [rbp-2712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2688]
  mov qword ptr [rbp-2688], 0
  mov rdx, [rbp-2712]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2696]
  mov qword ptr [rbp-2696], 0
  mov rdx, [rbp-2712]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2704]
  mov qword ptr [rbp-2704], 0
  mov rdx, [rbp-2712]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2712], 0
  mov qword ptr [rbp-2720], rax
  mov rdi, [rbp-2672]
  mov qword ptr [rbp-2672], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-2728], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2736], rax
  mov rax, [rbp-2720]
  mov qword ptr [rbp-2720], 0
  mov rdx, [rbp-2736]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2728]
  mov qword ptr [rbp-2728], 0
  mov rdx, [rbp-2736]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2736], 0
  jmp .L1204
  .L1203:
  cmp r13, 2
  jne .L1205
  .L1203x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2744], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2752], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2760], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-2768], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-2776], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2784], rax
  mov r11, r12
  mov rax, [rbp-2768]
  mov qword ptr [rbp-2768], 0
  mov qword ptr [rbp-2800], rax
  mov rdi, [rbp-2776]
  mov qword ptr [rbp-2776], 0
  mov rsi, [rbp-2784]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-2800], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteList
  mov qword ptr [rbp-2816], rax
  mov rax, [rbp-2744]
  mov qword ptr [rbp-2744], 0
  mov qword ptr [rbp-2824], rax
  mov rax, [rbp-2752]
  mov qword ptr [rbp-2752], 0
  mov qword ptr [rbp-2832], rax
  mov rax, [rbp-2760]
  mov qword ptr [rbp-2760], 0
  mov qword ptr [rbp-2840], rax
  mov rdi, [rbp-2816]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-2848], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2856], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2824]
  mov qword ptr [rbp-2824], 0
  mov rdx, [rbp-2856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2832]
  mov qword ptr [rbp-2832], 0
  mov rdx, [rbp-2856]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2840]
  mov qword ptr [rbp-2840], 0
  mov rdx, [rbp-2856]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2848]
  mov qword ptr [rbp-2848], 0
  mov rdx, [rbp-2856]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2856], 0
  mov qword ptr [rbp-2864], rax
  mov rdi, [rbp-2816]
  mov qword ptr [rbp-2816], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-2872], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2880], rax
  mov rax, [rbp-2864]
  mov qword ptr [rbp-2864], 0
  mov rdx, [rbp-2880]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2872]
  mov qword ptr [rbp-2872], 0
  mov rdx, [rbp-2880]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2880], 0
  jmp .L1206
  .L1205:
  cmp r13, 14
  jne .L1207
  .L1205x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_flattenApp
  mov qword ptr [rbp-2912], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-2920], rax
  mov rdi, [rbp-2912]
  mov qword ptr [rbp-2912], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-2928], rax
  mov rax, [rbp-2920]
  mov qword ptr [rbp-2936], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2944], rax
  cmp qword ptr [rbp-2944], 5
  jne .L1209
  mov rdx, [rbp-2936]
  mov qword ptr [rbp-2936], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2960], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2968], rax
  cmp qword ptr [rbp-2968], 0
  jne .L1211
  mov rdx, [rbp-2960]
  mov qword ptr [rbp-2960], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-2992], rax
  cmp qword ptr [rbp-2992], 41
  jne .L1213
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-3000], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3008], rax
  mov r11, r12
  mov rax, [rbp-2928]
  mov qword ptr [rbp-2928], 0
  mov qword ptr [rbp-3024], rax
  mov rdi, [rbp-3000]
  mov qword ptr [rbp-3000], 0
  mov rsi, [rbp-3008]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-3024], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteList
  mov qword ptr [rbp-3040], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-3056], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3064], rax
  cmp qword ptr [rbp-3064], 1
  jne .L1215
  mov rdx, [rbp-3056]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3072], rax
  mov rdx, [rbp-3056]
  mov qword ptr [rbp-3056], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-3096], rax
  cmp qword ptr [rbp-3096], 0
  jne .L1217
  call rt_alloc16
  mov qword ptr [rbp-3104], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, rdx
  mov qword ptr [rbp-3104], 0
  mov qword ptr [rbp-3112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3112]
  mov qword ptr [rbp-3112], 0
  mov rdx, [rbp-3120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3120], 0
  mov qword ptr [rbp-3128], rax
  mov rax, [rbp-3072]
  mov qword ptr [rbp-3072], 0
  mov qword ptr [rbp-3136], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3144], rax
  call rt_alloc32
  mov qword ptr [rbp-3152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3136]
  mov qword ptr [rbp-3136], 0
  mov rdx, [rbp-3152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3144]
  mov qword ptr [rbp-3144], 0
  mov rdx, [rbp-3152]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3152], 0
  mov qword ptr [rbp-3160], rax
  call rt_alloc32
  mov qword ptr [rbp-3168], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-3128]
  mov qword ptr [rbp-3128], 0
  mov rdx, [rbp-3168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3160]
  mov qword ptr [rbp-3160], 0
  mov rdx, [rbp-3168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3168], 0
  mov qword ptr [rbp-3176], rax
  mov rdi, [rbp-3040]
  mov qword ptr [rbp-3040], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-3184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3192], rax
  mov rax, [rbp-3176]
  mov qword ptr [rbp-3176], 0
  mov rdx, [rbp-3192]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3184]
  mov qword ptr [rbp-3184], 0
  mov rdx, [rbp-3192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3192], 0
  jmp .L1218
  .L1217:
  call rt_alloc16
  mov qword ptr [rbp-3200], rax
  mov rdx, rax
  mov qword ptr [rdx], 41
  mov rax, rdx
  mov qword ptr [rbp-3200], 0
  mov qword ptr [rbp-3208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3208]
  mov qword ptr [rbp-3208], 0
  mov rdx, [rbp-3216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3216], 0
  mov qword ptr [rbp-3224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3232], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-3224]
  mov qword ptr [rbp-3224], 0
  mov rdx, [rbp-3232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3232], 0
  mov qword ptr [rbp-3240], rax
  mov rdi, [rbp-3040]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-3248], rax
  mov rdi, [rbp-3240]
  mov qword ptr [rbp-3240], 0
  mov rsi, rax
  mov qword ptr [rbp-3248], 0
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  mov qword ptr [rbp-3256], rax
  mov rdi, [rbp-3040]
  mov qword ptr [rbp-3040], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-3264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3272], rax
  mov rax, [rbp-3256]
  mov qword ptr [rbp-3256], 0
  mov rdx, [rbp-3272]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3264]
  mov qword ptr [rbp-3264], 0
  mov rdx, [rbp-3272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L1218:
  jmp .L1216
  .L1215:
  call rt_alloc16
  mov qword ptr [rbp-3280], rax
  mov rdx, rax
  mov qword ptr [rdx], 41
  mov rax, rdx
  mov qword ptr [rbp-3280], 0
  mov qword ptr [rbp-3288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3288]
  mov qword ptr [rbp-3288], 0
  mov rdx, [rbp-3296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3296], 0
  mov qword ptr [rbp-3304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3312], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-3304]
  mov qword ptr [rbp-3304], 0
  mov rdx, [rbp-3312]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3312], 0
  mov qword ptr [rbp-3320], rax
  mov rdi, [rbp-3040]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-3328], rax
  mov rdi, [rbp-3320]
  mov qword ptr [rbp-3320], 0
  mov rsi, rax
  mov qword ptr [rbp-3328], 0
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  mov qword ptr [rbp-3336], rax
  mov rdi, [rbp-3040]
  mov qword ptr [rbp-3040], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-3344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3352], rax
  mov rax, [rbp-3336]
  mov qword ptr [rbp-3336], 0
  mov rdx, [rbp-3352]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3344]
  mov qword ptr [rbp-3344], 0
  mov rdx, [rbp-3352]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L1216:
  jmp .L1214
  .L1213:
  cmp qword ptr [rbp-2992], 39
  jne .L1219
  .L1213x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-3360], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-3368], rax
  mov r11, r12
  mov rax, [rbp-2928]
  mov qword ptr [rbp-2928], 0
  mov qword ptr [rbp-3384], rax
  mov rdi, [rbp-3360]
  mov qword ptr [rbp-3360], 0
  mov rsi, [rbp-3368]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-3384], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteList
  mov qword ptr [rbp-3400], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-3416], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3424], rax
  cmp qword ptr [rbp-3424], 1
  jne .L1221
  mov rdx, [rbp-3416]
  mov rax, [rdx+8]
  mov rdx, [rbp-3416]
  mov qword ptr [rbp-3416], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-3448], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3456], rax
  cmp qword ptr [rbp-3456], 1
  jne .L1223
  mov rdx, [rbp-3448]
  mov rax, [rdx+8]
  mov rdx, [rbp-3448]
  mov qword ptr [rbp-3448], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-3480], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3488], rax
  cmp qword ptr [rbp-3488], 1
  jne .L1225
  mov rdx, [rbp-3480]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3496], rax
  mov rdx, [rbp-3480]
  mov qword ptr [rbp-3480], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-3512], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3520], rax
  cmp qword ptr [rbp-3520], 1
  jne .L1227
  mov rdx, [rbp-3512]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3528], rax
  mov rdx, [rbp-3512]
  mov qword ptr [rbp-3512], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-3544], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3552], rax
  cmp qword ptr [rbp-3552], 1
  jne .L1229
  mov rdx, [rbp-3544]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3560], rax
  mov rdx, [rbp-3544]
  mov qword ptr [rbp-3544], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-3584], rax
  cmp qword ptr [rbp-3584], 0
  jne .L1231
  call rt_alloc16
  mov qword ptr [rbp-3592], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, rdx
  mov qword ptr [rbp-3592], 0
  mov qword ptr [rbp-3600], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3600]
  mov qword ptr [rbp-3600], 0
  mov rdx, [rbp-3608]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3608], 0
  mov qword ptr [rbp-3616], rax
  mov rax, [rbp-3496]
  mov qword ptr [rbp-3496], 0
  mov qword ptr [rbp-3624], rax
  mov rax, [rbp-3528]
  mov qword ptr [rbp-3528], 0
  mov qword ptr [rbp-3632], rax
  mov rax, [rbp-3560]
  mov qword ptr [rbp-3560], 0
  mov qword ptr [rbp-3640], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-3648], rax
  call rt_alloc32
  mov qword ptr [rbp-3656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3640]
  mov qword ptr [rbp-3640], 0
  mov rdx, [rbp-3656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3648]
  mov qword ptr [rbp-3648], 0
  mov rdx, [rbp-3656]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3656], 0
  mov qword ptr [rbp-3664], rax
  call rt_alloc32
  mov qword ptr [rbp-3672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3632]
  mov qword ptr [rbp-3632], 0
  mov rdx, [rbp-3672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3664]
  mov qword ptr [rbp-3664], 0
  mov rdx, [rbp-3672]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3672], 0
  mov qword ptr [rbp-3680], rax
  call rt_alloc32
  mov qword ptr [rbp-3688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3624]
  mov qword ptr [rbp-3624], 0
  mov rdx, [rbp-3688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3680]
  mov qword ptr [rbp-3680], 0
  mov rdx, [rbp-3688]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3688], 0
  mov qword ptr [rbp-3696], rax
  call rt_alloc32
  mov qword ptr [rbp-3704], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-3616]
  mov qword ptr [rbp-3616], 0
  mov rdx, [rbp-3704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3696]
  mov qword ptr [rbp-3696], 0
  mov rdx, [rbp-3704]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3704], 0
  mov qword ptr [rbp-3712], rax
  mov rdi, [rbp-3400]
  mov qword ptr [rbp-3400], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-3720], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3728], rax
  mov rax, [rbp-3712]
  mov qword ptr [rbp-3712], 0
  mov rdx, [rbp-3728]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3720]
  mov qword ptr [rbp-3720], 0
  mov rdx, [rbp-3728]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3728], 0
  jmp .L1232
  .L1231:
  call rt_alloc16
  mov qword ptr [rbp-3736], rax
  mov rdx, rax
  mov qword ptr [rdx], 39
  mov rax, rdx
  mov qword ptr [rbp-3736], 0
  mov qword ptr [rbp-3744], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3752], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3744]
  mov qword ptr [rbp-3744], 0
  mov rdx, [rbp-3752]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3752], 0
  mov qword ptr [rbp-3760], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3768], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-3760]
  mov qword ptr [rbp-3760], 0
  mov rdx, [rbp-3768]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3768], 0
  mov qword ptr [rbp-3776], rax
  mov rdi, [rbp-3400]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-3784], rax
  mov rdi, [rbp-3776]
  mov qword ptr [rbp-3776], 0
  mov rsi, rax
  mov qword ptr [rbp-3784], 0
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  mov qword ptr [rbp-3792], rax
  mov rdi, [rbp-3400]
  mov qword ptr [rbp-3400], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-3800], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3808], rax
  mov rax, [rbp-3792]
  mov qword ptr [rbp-3792], 0
  mov rdx, [rbp-3808]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3800]
  mov qword ptr [rbp-3800], 0
  mov rdx, [rbp-3808]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L1232:
  jmp .L1230
  .L1229:
  call rt_alloc16
  mov qword ptr [rbp-3816], rax
  mov rdx, rax
  mov qword ptr [rdx], 39
  mov rax, rdx
  mov qword ptr [rbp-3816], 0
  mov qword ptr [rbp-3824], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3832], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3824]
  mov qword ptr [rbp-3824], 0
  mov rdx, [rbp-3832]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3832], 0
  mov qword ptr [rbp-3840], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3848], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-3840]
  mov qword ptr [rbp-3840], 0
  mov rdx, [rbp-3848]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3848], 0
  mov qword ptr [rbp-3856], rax
  mov rdi, [rbp-3400]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-3864], rax
  mov rdi, [rbp-3856]
  mov qword ptr [rbp-3856], 0
  mov rsi, rax
  mov qword ptr [rbp-3864], 0
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  mov qword ptr [rbp-3872], rax
  mov rdi, [rbp-3400]
  mov qword ptr [rbp-3400], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-3880], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3888], rax
  mov rax, [rbp-3872]
  mov qword ptr [rbp-3872], 0
  mov rdx, [rbp-3888]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3880]
  mov qword ptr [rbp-3880], 0
  mov rdx, [rbp-3888]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L1230:
  jmp .L1228
  .L1227:
  call rt_alloc16
  mov qword ptr [rbp-3896], rax
  mov rdx, rax
  mov qword ptr [rdx], 39
  mov rax, rdx
  mov qword ptr [rbp-3896], 0
  mov qword ptr [rbp-3904], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3912], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3904]
  mov qword ptr [rbp-3904], 0
  mov rdx, [rbp-3912]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3912], 0
  mov qword ptr [rbp-3920], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3928], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-3920]
  mov qword ptr [rbp-3920], 0
  mov rdx, [rbp-3928]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3928], 0
  mov qword ptr [rbp-3936], rax
  mov rdi, [rbp-3400]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-3944], rax
  mov rdi, [rbp-3936]
  mov qword ptr [rbp-3936], 0
  mov rsi, rax
  mov qword ptr [rbp-3944], 0
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  mov qword ptr [rbp-3952], rax
  mov rdi, [rbp-3400]
  mov qword ptr [rbp-3400], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-3960], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3968], rax
  mov rax, [rbp-3952]
  mov qword ptr [rbp-3952], 0
  mov rdx, [rbp-3968]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3960]
  mov qword ptr [rbp-3960], 0
  mov rdx, [rbp-3968]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L1228:
  jmp .L1226
  .L1225:
  call rt_alloc16
  mov qword ptr [rbp-3976], rax
  mov rdx, rax
  mov qword ptr [rdx], 39
  mov rax, rdx
  mov qword ptr [rbp-3976], 0
  mov qword ptr [rbp-3984], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3992], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3984]
  mov qword ptr [rbp-3984], 0
  mov rdx, [rbp-3992]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3992], 0
  mov qword ptr [rbp-4000], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4008], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-4000]
  mov qword ptr [rbp-4000], 0
  mov rdx, [rbp-4008]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4008], 0
  mov qword ptr [rbp-4016], rax
  mov rdi, [rbp-3400]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-4024], rax
  mov rdi, [rbp-4016]
  mov qword ptr [rbp-4016], 0
  mov rsi, rax
  mov qword ptr [rbp-4024], 0
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  mov qword ptr [rbp-4032], rax
  mov rdi, [rbp-3400]
  mov qword ptr [rbp-3400], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-4040], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4048], rax
  mov rax, [rbp-4032]
  mov qword ptr [rbp-4032], 0
  mov rdx, [rbp-4048]
  mov qword ptr [rdx], rax
  mov rax, [rbp-4040]
  mov qword ptr [rbp-4040], 0
  mov rdx, [rbp-4048]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L1226:
  jmp .L1224
  .L1223:
  call rt_alloc16
  mov qword ptr [rbp-4056], rax
  mov rdx, rax
  mov qword ptr [rdx], 39
  mov rax, rdx
  mov qword ptr [rbp-4056], 0
  mov qword ptr [rbp-4064], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4072], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4064]
  mov qword ptr [rbp-4064], 0
  mov rdx, [rbp-4072]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4072], 0
  mov qword ptr [rbp-4080], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4088], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-4080]
  mov qword ptr [rbp-4080], 0
  mov rdx, [rbp-4088]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4088], 0
  mov qword ptr [rbp-4096], rax
  mov rdi, [rbp-3400]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-4104], rax
  mov rdi, [rbp-4096]
  mov qword ptr [rbp-4096], 0
  mov rsi, rax
  mov qword ptr [rbp-4104], 0
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  mov qword ptr [rbp-4112], rax
  mov rdi, [rbp-3400]
  mov qword ptr [rbp-3400], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-4120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4128], rax
  mov rax, [rbp-4112]
  mov qword ptr [rbp-4112], 0
  mov rdx, [rbp-4128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-4120]
  mov qword ptr [rbp-4120], 0
  mov rdx, [rbp-4128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L1224:
  jmp .L1222
  .L1221:
  call rt_alloc16
  mov qword ptr [rbp-4136], rax
  mov rdx, rax
  mov qword ptr [rdx], 39
  mov rax, rdx
  mov qword ptr [rbp-4136], 0
  mov qword ptr [rbp-4144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-4144]
  mov qword ptr [rbp-4144], 0
  mov rdx, [rbp-4152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4152], 0
  mov qword ptr [rbp-4160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4168], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-4160]
  mov qword ptr [rbp-4160], 0
  mov rdx, [rbp-4168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4168], 0
  mov qword ptr [rbp-4176], rax
  mov rdi, [rbp-3400]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-4184], rax
  mov rdi, [rbp-4176]
  mov qword ptr [rbp-4176], 0
  mov rsi, rax
  mov qword ptr [rbp-4184], 0
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  mov qword ptr [rbp-4192], rax
  mov rdi, [rbp-3400]
  mov qword ptr [rbp-3400], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-4200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4208], rax
  mov rax, [rbp-4192]
  mov qword ptr [rbp-4192], 0
  mov rdx, [rbp-4208]
  mov qword ptr [rdx], rax
  mov rax, [rbp-4200]
  mov qword ptr [rbp-4200], 0
  mov rdx, [rbp-4208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L1222:
  jmp .L1220
  .L1219:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-4216], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-4224], rax
  mov r11, r12
  mov rax, [rbp-2928]
  mov qword ptr [rbp-2928], 0
  mov qword ptr [rbp-4240], rax
  mov rdi, [rbp-4216]
  mov qword ptr [rbp-4216], 0
  mov rsi, [rbp-4224]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-4240], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteList
  mov qword ptr [rbp-4256], rax
  mov rax, [rbp-2920]
  mov qword ptr [rbp-2920], 0
  mov qword ptr [rbp-4264], rax
  mov rdi, [rbp-4256]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-4272], rax
  mov rdi, [rbp-4264]
  mov qword ptr [rbp-4264], 0
  mov rsi, rax
  mov qword ptr [rbp-4272], 0
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  mov qword ptr [rbp-4280], rax
  mov rdi, [rbp-4256]
  mov qword ptr [rbp-4256], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-4288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4296], rax
  mov rax, [rbp-4280]
  mov qword ptr [rbp-4280], 0
  mov rdx, [rbp-4296]
  mov qword ptr [rdx], rax
  mov rax, [rbp-4288]
  mov qword ptr [rbp-4288], 0
  mov rdx, [rbp-4296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L1220:
  .L1214:
  jmp .L1212
  .L1211:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-4304], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-4312], rax
  mov r11, r12
  mov rax, [rbp-2928]
  mov qword ptr [rbp-2928], 0
  mov qword ptr [rbp-4328], rax
  mov rdi, [rbp-4304]
  mov qword ptr [rbp-4304], 0
  mov rsi, [rbp-4312]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-4328], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteList
  mov qword ptr [rbp-4344], rax
  mov rax, [rbp-2920]
  mov qword ptr [rbp-2920], 0
  mov qword ptr [rbp-4352], rax
  mov rdi, [rbp-4344]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-4360], rax
  mov rdi, [rbp-4352]
  mov qword ptr [rbp-4352], 0
  mov rsi, rax
  mov qword ptr [rbp-4360], 0
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  mov qword ptr [rbp-4368], rax
  mov rdi, [rbp-4344]
  mov qword ptr [rbp-4344], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-4376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4384], rax
  mov rax, [rbp-4368]
  mov qword ptr [rbp-4368], 0
  mov rdx, [rbp-4384]
  mov qword ptr [rdx], rax
  mov rax, [rbp-4376]
  mov qword ptr [rbp-4376], 0
  mov rdx, [rbp-4384]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L1212:
  jmp .L1210
  .L1209:
  cmp qword ptr [rbp-2944], 1
  jne .L1233
  .L1209x:
  mov rdx, [rbp-2936]
  mov qword ptr [rbp-2936], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4392], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-4400], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-4408], rax
  mov r11, r12
  mov rax, [rbp-2928]
  mov qword ptr [rbp-2928], 0
  mov qword ptr [rbp-4424], rax
  mov rdi, [rbp-4400]
  mov qword ptr [rbp-4400], 0
  mov rsi, [rbp-4408]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-4424], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteList
  mov qword ptr [rbp-4440], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-4448], rax
  mov rax, [rbp-4392]
  mov qword ptr [rbp-4456], rax
  mov rdi, [rbp-4440]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-4464], rax
  mov rdi, [rbp-4440]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-4472], rax
  mov rdi, [rbp-4448]
  mov qword ptr [rbp-4448], 0
  mov rsi, [rbp-4456]
  mov qword ptr [rbp-4456], 0
  mov rdx, [rbp-4464]
  mov qword ptr [rbp-4464], 0
  mov rcx, rax
  mov qword ptr [rbp-4472], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_expandHandlerCall
  mov qword ptr [rbp-4480], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4488], rax
  cmp qword ptr [rbp-4488], 1
  jne .L1235
  mov rdx, [rbp-4480]
  mov qword ptr [rbp-4480], 0
  mov rax, [rdx+8]
  jmp .L1236
  .L1235:
  cmp qword ptr [rbp-4488], 0
  jne .L1237
  .L1235x:
  mov rax, [rbp-4392]
  mov qword ptr [rbp-4392], 0
  mov qword ptr [rbp-4504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4504]
  mov qword ptr [rbp-4504], 0
  mov rdx, [rbp-4512]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4512], 0
  mov qword ptr [rbp-4520], rax
  mov rdi, [rbp-4440]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-4528], rax
  mov rdi, [rbp-4520]
  mov qword ptr [rbp-4520], 0
  mov rsi, rax
  mov qword ptr [rbp-4528], 0
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  mov qword ptr [rbp-4536], rax
  mov rdi, [rbp-4440]
  mov qword ptr [rbp-4440], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-4544], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4552], rax
  mov rax, [rbp-4536]
  mov qword ptr [rbp-4536], 0
  mov rdx, [rbp-4552]
  mov qword ptr [rdx], rax
  mov rax, [rbp-4544]
  mov qword ptr [rbp-4544], 0
  mov rdx, [rbp-4552]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4552], 0
  jmp .L1238
  .L1237:
  call rt_trap_impossible
  .L1238:
  .L1236:
  jmp .L1234
  .L1233:
  mov rax, [rbp-16]
  mov qword ptr [rbp-4560], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-4568], rax
  mov r11, r12
  mov rax, [rbp-2920]
  mov qword ptr [rbp-2920], 0
  mov qword ptr [rbp-4584], rax
  mov rdi, [rbp-4560]
  mov qword ptr [rbp-4560], 0
  mov rsi, [rbp-4568]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-4584], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteExpr
  mov qword ptr [rbp-4600], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-4608], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-4616], rax
  mov rdi, [rbp-4600]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-4624], rax
  mov rax, [rbp-2928]
  mov qword ptr [rbp-2928], 0
  mov qword ptr [rbp-4632], rax
  mov rdi, [rbp-4608]
  mov qword ptr [rbp-4608], 0
  mov rsi, [rbp-4616]
  mov rdx, [rbp-4624]
  mov qword ptr [rbp-4624], 0
  mov rcx, rax
  mov qword ptr [rbp-4632], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteList
  mov qword ptr [rbp-4648], rax
  mov rdi, [rbp-4600]
  mov qword ptr [rbp-4600], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-4656], rax
  mov rdi, [rbp-4648]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-4664], rax
  mov rdi, [rbp-4656]
  mov qword ptr [rbp-4656], 0
  mov rsi, rax
  mov qword ptr [rbp-4664], 0
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  mov qword ptr [rbp-4672], rax
  mov rdi, [rbp-4648]
  mov qword ptr [rbp-4648], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-4680], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4688], rax
  mov rax, [rbp-4672]
  mov qword ptr [rbp-4672], 0
  mov rdx, [rbp-4688]
  mov qword ptr [rdx], rax
  mov rax, [rbp-4680]
  mov qword ptr [rbp-4680], 0
  mov rdx, [rbp-4688]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L1234:
  .L1210:
  jmp .L1208
  .L1207:
  call rt_trap_impossible
  .L1208:
  .L1206:
  .L1204:
  .L1202:
  .L1200:
  .L1198:
  .L1196:
  .L1194:
  .L1192:
  .L1190:
  .L1188:
  .L1186:
  .L1184:
  .L1174:
  .L1172:
  .L1170:
  .L1168:
  .L1166:
  .L1164:
  .L1162:
  .L1160:
  .L1158:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteList
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteList:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov r12, rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L1239:
  test r12, r12
  jg .L1240
  .L1239x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, rbx
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  jmp .L1241
  .L1240:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L1242
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-96], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, rbx
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L1243
  .L1242:
  cmp qword ptr [rbp-80], 1
  jne .L1244
  .L1242x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-136], rax
  mov r11, rbx
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, [rbp-136]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteExpr
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-176], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rcx, rax
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteList
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  jmp .L1245
  .L1244:
  call rt_trap_impossible
  .L1245:
  .L1243:
  .L1241:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteFields
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteFields:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov r12, rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L1246:
  test r12, r12
  jg .L1247
  .L1246x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, rbx
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  jmp .L1248
  .L1247:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L1249
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-136], rax
  mov r11, rbx
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, [rbp-136]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteExpr
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-176], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rcx, rax
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteFields
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-216]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  jmp .L1250
  .L1249:
  cmp qword ptr [rbp-80], 0
  jne .L1251
  .L1249x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-296], rax
  mov qword ptr [rbp-304], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx], rax
  mov rax, rbx
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  jmp .L1252
  .L1251:
  call rt_trap_impossible
  .L1252:
  .L1250:
  .L1248:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteAlts
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteAlts:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov r12, rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L1253:
  test r12, r12
  jg .L1254
  .L1253x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, rbx
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  jmp .L1255
  .L1254:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L1256
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-96], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, rbx
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L1257
  .L1256:
  cmp qword ptr [rbp-80], 1
  jne .L1258
  .L1256x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-136], rax
  mov r11, rbx
  mov rax, [rbp-112]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, [rbp-136]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteExpr
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-184], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-176]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rcx, rax
  mov qword ptr [rbp-208], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteAlts
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rbp-232], 0
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-224]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  jmp .L1259
  .L1258:
  call rt_trap_impossible
  .L1259:
  .L1257:
  .L1255:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteAltM
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteAltM:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L1260:
  mov rax, [rbp-24]
  test rax, rax
  jg .L1261
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, rbx
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  jmp .L1262
  .L1261:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L1263
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-96], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, rbx
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L1264
  .L1263:
  cmp qword ptr [rbp-80], 1
  jne .L1265
  .L1263x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  sub rax, 1
  mov qword ptr [rbp-128], rax
  mov r11, rbx
  mov rax, [rbp-112]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-128]
  mov rdx, r11
  mov rcx, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteExpr
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rbp-176], 0
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-168]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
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
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  jmp .L1266
  .L1265:
  call rt_trap_impossible
  .L1266:
  .L1264:
  .L1262:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteDef
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteDef:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1267:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L1268
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+40]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+48]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+56]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+64]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rax, 64
  mov qword ptr [rbp-128], rax
  mov rax, 8
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irSize
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call rt_mul
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-160]
  mov rdx, [rbp-168]
  mov rcx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteExpr
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-184]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-112]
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
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+64], rax
  mov qword ptr [rbp-264], rdx
  mov rdi, [rbp-184]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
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
  mov rax, rdx
  jmp .L1269
  .L1268:
  call rt_trap_impossible
  .L1269:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteDefsGo
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteDefsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1270:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L1271
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteDef
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteDefsGo
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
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
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  jmp .L1272
  .L1271:
  cmp qword ptr [rbp-48], 0
  jne .L1273
  .L1271x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L1274
  .L1273:
  call rt_trap_impossible
  .L1274:
  .L1272:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteDefs
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteDefs:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L1275:
  mov rdi, [rbp-16]
  mov rsi, 0
  mov rdx, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteDefsGo
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_cloneDefOf
vuna_gv_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_cloneDefOf:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_cloneDefOf
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_lowerFromSeeds_lam1277
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_lowerFromSeeds_lam1277:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov rax, 0
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_lowerFromSeeds
vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_lowerFromSeeds:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1276:
  mov rdi, 16
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_inlineWrappers
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_collectClauseClones
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_rewriteDefs
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_cloneDefOf_1]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_lowerFromSeeds_lam1277_1]
  mov qword ptr [rbp-96], rax
  mov rax, 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov rdx, [rbp-112]
  mov rcx, rax
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_reachableDefsByRefs
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_DirectEffect_x46_anyDefResidual
  test rax, rax
  je .L1278
  lea rax, [rip + rt_zero_ctor]
  jmp .L1279
  .L1278:
  mov rax, [rbp-128]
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
  .L1279:
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
