.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 1
  .ascii "#"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_teleAlphaEnvGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_teleAlphaEnvGo:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L0:
  mov rax, [rbp-16]
  test rax, rax
  jg .L1
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L2
  .L1:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_teleProbeBinderName]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 3
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_teleAlphaEnvGo
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_teleAlphaEnv
vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_teleAlphaEnv:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L3:
  mov rdi, [rbp-16]
  mov rsi, 0
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_teleAlphaEnvGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_headsAlphaEqual
vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_headsAlphaEqual:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L4:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDefTbl
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolsP
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_teleAlphaEnv
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_teleAlphaEnv
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, [rbp-88]
  mov r8, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Conv_x46_conv
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L5
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L6
  .L5:
  cmp qword ptr [rbp-128], 1
  jne .L7
  .L5x:
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L8
  .L7:
  call rt_trap_impossible
  .L8:
  .L6:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_anyInstanceExact
vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_anyInstanceExact:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L9:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L10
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
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-88]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-96]
  call rt_nat_to_int
  mov qword ptr [rbp-104], rax
  mov r11, rbx
  mov rdi, [rbp-104]
  mov rsi, r11
  call rt_eq_int
  test rax, rax
  je .L12
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov r11, rbx
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov rax, [rdx+40]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-120]
  mov rsi, r11
  mov rdx, [rbp-136]
  mov rcx, [rbp-152]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_headsAlphaEqual
  test rax, rax
  je .L14
  mov rax, 1
  jmp .L15
  .L14:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L9
  .L15:
  jmp .L13
  .L12:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L9
  .L13:
  jmp .L11
  .L10:
  cmp qword ptr [rbp-56], 0
  jne .L16
  .L10x:
  mov rax, 0
  jmp .L17
  .L16:
  call rt_trap_impossible
  .L17:
  .L11:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_instanceExactQuiet
vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_instanceExactQuiet:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L18:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-64]
  call rt_nat_to_int
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  call rt_eq_int
  test rax, rax
  je .L19
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+40]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rcx, [rbp-120]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_headsAlphaEqual
  .L19:
  mov rax, 0
  .L20:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_instanceKey
vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_instanceKey:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L21:
  mov rdi, [rbp-16]
  mov rsi, 0
  mov rdx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_zonkTerm
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_teleAlphaEnv
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quote
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_0]
  mov rsi, rax
  mov rdi, [rbp-112]
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Canonical_x46_encTerm_2]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Bytes_x46_encTop
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-136]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestOfString
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-144]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Hash_x46_digestHex
  mov rsi, rax
  mov rdi, [rbp-112]
  call rt_str_concat
  mov qword ptr [rbp-112], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_teleGlobalEnvGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_teleGlobalEnvGo:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L22:
  mov rax, [rbp-16]
  test rax, rax
  jg .L23
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L24
  .L23:
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_ovProbeName
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 3
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_teleGlobalEnvGo
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  .L24:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_teleGlobalEnv
vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_teleGlobalEnv:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L25:
  mov rdi, [rbp-16]
  mov rsi, 0
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_teleGlobalEnvGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_headsOverlapOne_lam27
vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_headsOverlapOne_lam27:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 4
  mov rax, [rbp-24]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_headsOverlapOne
vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_headsOverlapOne:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L26:
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_emptyCtx]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Dict_x46_allocTeleMetas
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_headsOverlapOne_lam27_1]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-144]
  call rt_nat_to_int
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-152]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_teleGlobalEnv
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDefTbl
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolsP
  mov qword ptr [rbp-176], rax
  mov rax, 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov rdx, [rbp-184]
  mov rcx, [rbp-192]
  mov r8, [rbp-200]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Conv_x46_conv
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 0
  jne .L28
  mov rdx, [rbp-208]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rax, 1
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-224]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_solsList
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-248]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutSols
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-264]
  mov qword ptr [rdx], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  jmp .L29
  .L28:
  cmp qword ptr [rbp-216], 1
  jne .L30
  .L28x:
  mov rdx, [rbp-208]
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-296]
  mov qword ptr [rdx], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  jmp .L31
  .L30:
  call rt_trap_impossible
  .L31:
  .L29:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_headsOverlap
vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_headsOverlap:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L32:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L33
  mov rdx, [rbp-40]
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L35
  mov rdi, [rbp-16]
  mov rsi, 0
  mov rdx, [rbp-32]
  mov rcx, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_headsAlphaEqual
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  jmp .L36
  .L35:
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, [rbp-24]
  mov r8, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_headsOverlapOne
  .L36:
  jmp .L34
  .L33:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_headsOverlapOne
  .L34:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_anyInstanceOverlap
vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_anyInstanceOverlap:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 656
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L37:
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L38
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L40
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-128]
  call rt_nat_to_int
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-136]
  mov rdx, [rbp-144]
  mov rcx, [rbp-152]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_instanceExactQuiet
  test rax, rax
  je .L42
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-48], rax
  jmp .L37
  .L42:
  test rbx, rbx
  je .L44
  .L42x:
  mov rax, 1
  jmp .L45x
  .L44:
  mov rax, [rbp-104]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov rax, [rdx+24]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-168]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-176]
  call rt_nat_to_int
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov rax, [rdx+40]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-200]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isBlanketInstHead
  .L45:
  test rax, rax
  je .L46
  .L45x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-48], rax
  jmp .L37
  .L46:
  mov rax, [rbp-16]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-232]
  mov rax, [rdx+24]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-248]
  mov rax, [rdx+40]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-216]
  mov rdx, [rbp-224]
  mov rcx, [rbp-240]
  mov r8, [rbp-256]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_headsOverlap
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-272]
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-272]
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-280]
  test rax, rax
  je .L48
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-296]
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-312]
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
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
  jmp .L49
  .L48:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-48], rax
  jmp .L37
  .L49:
  .L47:
  .L43:
  jmp .L41
  .L40:
  cmp qword ptr [rbp-96], 0
  jne .L50
  .L40x:
  call rt_alloc16
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-344]
  mov qword ptr [rdx], 0
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  jmp .L51
  .L50:
  call rt_trap_impossible
  .L51:
  .L41:
  jmp .L39
  .L38:
  cmp qword ptr [rbp-64], 0
  jne .L52
  .L38x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-384], rax
  cmp qword ptr [rbp-384], 1
  jne .L54
  mov rdx, [rbp-376]
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-416]
  call rt_nat_to_int
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-408]
  mov rsi, [rbp-424]
  mov rdx, [rbp-432]
  mov rcx, [rbp-440]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_instanceExactQuiet
  test rax, rax
  je .L56
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-48], rax
  jmp .L37
  .L56:
  test rbx, rbx
  je .L58
  .L56x:
  mov rax, 1
  jmp .L59x
  .L58:
  mov rax, [rbp-392]
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-448]
  mov rax, [rdx+24]
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-456]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-464]
  call rt_nat_to_int
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-480]
  mov rax, [rdx+40]
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-472]
  mov rsi, [rbp-488]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isBlanketInstHead
  .L59:
  test rax, rax
  je .L60
  .L59x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-48], rax
  jmp .L37
  .L60:
  mov rax, [rbp-16]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-520]
  mov rax, [rdx+24]
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-536]
  mov rax, [rdx+40]
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-496]
  mov rsi, [rbp-504]
  mov rdx, [rbp-512]
  mov rcx, [rbp-528]
  mov r8, [rbp-544]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_headsOverlap
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-560]
  mov rax, [rdx]
  mov qword ptr [rbp-568], rax
  mov rdx, [rbp-560]
  mov rax, [rdx+8]
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-568]
  test rax, rax
  je .L62
  call rt_alloc16
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-584]
  mov qword ptr [rdx], 1
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-592], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-600], rax
  mov rdx, [rbp-600]
  mov qword ptr [rdx], 1
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-616], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  jmp .L63
  .L62:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-48], rax
  jmp .L37
  .L63:
  .L61:
  .L57:
  jmp .L55
  .L54:
  cmp qword ptr [rbp-384], 0
  jne .L64
  .L54x:
  call rt_alloc16
  mov qword ptr [rbp-632], rax
  mov rdx, [rbp-632]
  mov qword ptr [rdx], 0
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-648], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rdx, [rbp-656]
  mov qword ptr [rdx], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  jmp .L65
  .L64:
  call rt_trap_impossible
  .L65:
  .L55:
  jmp .L53
  .L52:
  call rt_trap_impossible
  .L53:
  .L39:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_findInstanceClash
vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_findInstanceClash:
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L66:
  mov rdi, [rbp-40]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_hasInstKey
  test rax, rax
  je .L67
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 0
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
  jmp .L68
  .L67:
  mov rdi, [rbp-32]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_hasInstSym
  test rax, rax
  je .L69
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  jmp .L70
  .L69:
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-176]
  call rt_nat_to_int
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-184]
  mov rdx, [rbp-192]
  mov rcx, [rbp-200]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_anyInstanceExact
  test rax, rax
  je .L71
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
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
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-248]
  mov qword ptr [rdx], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  jmp .L72
  .L71:
  mov rax, [rbp-16]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-264]
  call rt_nat_to_int
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov rsi, [rbp-280]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isBlanketInstHead
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-256]
  mov rsi, [rbp-288]
  mov rdx, [rbp-296]
  mov rcx, [rbp-304]
  mov r8, [rbp-312]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_InstCoherence_x46_anyInstanceOverlap
  .L72:
  .L70:
  .L68:
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
