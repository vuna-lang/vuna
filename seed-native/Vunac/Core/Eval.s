.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 0
  .ascii ""
.Llit_1:
  .quad 24
  .ascii "vuna.counter.core.reduce"
.Llit_2:
  .quad 23
  .ascii "vuna.counter.core.delta"
.Llit_3:
  .quad 1
  .ascii "\""
.Llit_4:
  .quad 4
  .ascii "Type"
.Llit_5:
  .quad 5
  .ascii "Type "
.Llit_6:
  .quad 1
  .ascii "?"
.align 8
.Lflt_0:
  .double 1.0
.align 8
.Lflt_1:
  .double 0.0
.section .text
.globl vuna_Vunac_x46_Core_x46_Eval_x46_lookupEnv
vuna_Vunac_x46_Core_x46_Eval_x46_lookupEnv:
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
  test rbx, rbx
  jg .L3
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
  jmp .L4
  .L3:
  sub rbx, 1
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
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_evalFuelMax
vuna_Vunac_x46_Core_x46_Eval_x46_evalFuelMax:
  mov rax, 1000000
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_evalAlts
vuna_Vunac_x46_Core_x46_Eval_x46_evalAlts:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L7:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L8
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
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_binderPair_1]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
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
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_evalAlts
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
  jmp .L9
  .L8:
  cmp qword ptr [rbp-40], 0
  jne .L10
  .L8x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L11
  .L10:
  call rt_trap_impossible
  .L11:
  .L9:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_spineAppend
vuna_Vunac_x46_Core_x46_Eval_x46_spineAppend:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L12:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L13
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L14
  .L13:
  cmp qword ptr [rbp-40], 0
  jne .L15
  .L13x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-176], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-208], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L16
  .L15:
  call rt_trap_impossible
  .L16:
  .L14:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_asInt
vuna_Vunac_x46_Core_x46_Eval_x46_asInt:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L17:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 9
  jne .L18
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L19
  .L18:
  lea rax, [rip + rt_zero_ctor]
  .L19:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_natMax
vuna_Vunac_x46_Core_x46_Eval_x46_natMax:
  mov rax, 4611686018427387903
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_evalConValue
vuna_Vunac_x46_Core_x46_Eval_x46_evalConValue:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L20:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L21
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L23
  mov rax, 0
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L24
  .L23:
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L24:
  jmp .L22
  .L21:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  test rax, rax
  je .L25
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L27
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L29
  mov rax, [rbp-104]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 14
  jne .L31
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov qword ptr [rbp-160], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax]
  mov rsi, 1
  call rt_sub
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L33
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax]
  jmp .L34
  .L33:
  mov rax, [rbp-152]
  add rax, 1
  shl rax, 1
  sar rax, 1
  .L34:
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L32
  .L31:
  mov rax, [rbp-16]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-192]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L32:
  jmp .L30
  .L29:
  mov rax, [rbp-16]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-216]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L30:
  jmp .L28
  .L27:
  mov rax, [rbp-16]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-240]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L28:
  jmp .L26
  .L25:
  mov rax, [rbp-16]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-264]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L26:
  .L22:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_natSatMul
vuna_Vunac_x46_Core_x46_Eval_x46_natSatMul:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov r12, rdi
  mov rbx, rsi
  .L35:
  test r12, r12
  jg .L36
  .L35x:
  mov rax, 1
  jmp .L37x
  .L36:
  xor rax, rax
  test rbx, rbx
  setle al
  .L37:
  test rax, rax
  je .L38
  .L37x:
  mov rax, 0
  jmp .L39
  .L38:
  mov qword ptr [rbp-32], r12
  mov rdi, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax]
  mov rsi, rbx
  call rt_div
  mov qword ptr [rbp-40], rax
  mov rdi, r12
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L40
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax]
  jmp .L41
  .L40:
  mov rax, r12
  imul rax, rbx
  shl rax, 1
  sar rax, 1
  .L41:
  .L39:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_natValueMaybe
vuna_Vunac_x46_Core_x46_Eval_x46_natValueMaybe:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  .L42:
  test rbx, rbx
  jg .L43
  .L42x:
  mov rax, 0
  jmp .L44
  .L43:
  mov rdi, rbx
  mov rsi, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax]
  call rt_ge_int
  test rax, rax
  je .L45
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax]
  jmp .L46
  .L45:
  mov rax, rbx
  .L46:
  .L44:
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-40], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_natValueToInt
vuna_Vunac_x46_Core_x46_Eval_x46_natValueToInt:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 416
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L47:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 5
  jne .L48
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
  jne .L50
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L52
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L54
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  test rax, rax
  je .L56
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_natSuccInt
  .L56:
  lea rax, [rip + rt_zero_ctor]
  .L57:
  jmp .L55
  .L54:
  lea rax, [rip + rt_zero_ctor]
  .L55:
  jmp .L53
  .L52:
  lea rax, [rip + rt_zero_ctor]
  .L53:
  jmp .L51
  .L50:
  cmp qword ptr [rbp-64], 6
  jne .L58
  .L50x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 0
  jne .L60
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  test rax, rax
  je .L62
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_natSuccInt
  .L62:
  lea rax, [rip + rt_zero_ctor]
  .L63:
  jmp .L61
  .L60:
  lea rax, [rip + rt_zero_ctor]
  .L61:
  jmp .L59
  .L58:
  lea rax, [rip + rt_zero_ctor]
  .L59:
  .L51:
  jmp .L49
  .L48:
  cmp rbx, 3
  jne .L64
  .L48x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L66
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_natCtorInt
  .L66:
  cmp qword ptr [rbp-176], 0
  jne .L68
  .L66x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+24]
  lea rax, [rip + rt_zero_ctor]
  jmp .L69
  .L68:
  call rt_trap_impossible
  .L69:
  .L67:
  jmp .L65
  .L64:
  cmp rbx, 6
  jne .L70
  .L64x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L72
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  cmp qword ptr [rbp-248], 0
  jne .L74
  mov rax, 0
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  jmp .L75
  .L74:
  lea rax, [rip + rt_zero_ctor]
  .L75:
  jmp .L73
  .L72:
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  test rax, rax
  je .L76
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  cmp qword ptr [rbp-280], 1
  jne .L78
  mov rdx, [rbp-272]
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  cmp qword ptr [rbp-312], 0
  jne .L80
  mov rdi, [rbp-288]
  mov qword ptr [rbp-288], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_natValueToInt
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-328], rax
  cmp qword ptr [rbp-328], 1
  jne .L82
  mov rdx, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov qword ptr [rbp-344], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax]
  mov rsi, 1
  call rt_sub
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L84
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax]
  jmp .L85
  .L84:
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  add rax, 1
  shl rax, 1
  sar rax, 1
  .L85:
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-368], 0
  jmp .L83
  .L82:
  cmp qword ptr [rbp-328], 0
  jne .L86
  .L82x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L87
  .L86:
  call rt_trap_impossible
  .L87:
  .L83:
  jmp .L81
  .L80:
  lea rax, [rip + rt_zero_ctor]
  .L81:
  jmp .L79
  .L78:
  lea rax, [rip + rt_zero_ctor]
  .L79:
  jmp .L77
  .L76:
  lea rax, [rip + rt_zero_ctor]
  .L77:
  .L73:
  jmp .L71
  .L70:
  cmp rbx, 14
  jne .L88
  .L70x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-392], 0
  jmp .L89
  .L88:
  cmp rbx, 9
  jne .L90
  .L88x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-408], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-416], 0
  jmp .L91
  .L90:
  lea rax, [rip + rt_zero_ctor]
  .L91:
  .L89:
  .L71:
  .L65:
  .L49:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_natSuccInt
vuna_Vunac_x46_Core_x46_Eval_x46_natSuccInt:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  .L92:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_natValueToInt
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L93
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax]
  mov rsi, 1
  call rt_sub
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L95
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax]
  jmp .L96
  .L95:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  add rax, 1
  shl rax, 1
  sar rax, 1
  .L96:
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
  jmp .L94
  .L93:
  cmp qword ptr [rbp-32], 0
  jne .L97
  .L93x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L98
  .L97:
  call rt_trap_impossible
  .L98:
  .L94:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_natCtorInt
vuna_Vunac_x46_Core_x46_Eval_x46_natCtorInt:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L99:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L100
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L102
  mov rax, 0
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  jmp .L103
  .L102:
  lea rax, [rip + rt_zero_ctor]
  .L103:
  jmp .L101
  .L100:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  test rax, rax
  je .L104
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L106
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L108
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_natValueToInt
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L110
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov qword ptr [rbp-136], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax]
  mov rsi, 1
  call rt_sub
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L112
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax]
  jmp .L113
  .L112:
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  add rax, 1
  shl rax, 1
  sar rax, 1
  .L113:
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L111
  .L110:
  cmp qword ptr [rbp-120], 0
  jne .L114
  .L110x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L115
  .L114:
  call rt_trap_impossible
  .L115:
  .L111:
  jmp .L109
  .L108:
  lea rax, [rip + rt_zero_ctor]
  .L109:
  jmp .L107
  .L106:
  lea rax, [rip + rt_zero_ctor]
  .L107:
  jmp .L105
  .L104:
  lea rax, [rip + rt_zero_ctor]
  .L105:
  .L101:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_asNat
vuna_Vunac_x46_Core_x46_Eval_x46_asNat:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L116:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_natValueToInt
.globl vuna_Vunac_x46_Core_x46_Eval_x46_floatMantissaGo
vuna_Vunac_x46_Core_x46_Eval_x46_floatMantissaGo:
  push rbx
  push r12
  push r13
  push r14
  push r15
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov r15, rsi
  mov r14, rdx
  mov r13, rcx
  mov r12, r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+64]
  mov rbx, rax
  .L117:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L118
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  cmp rax, 46
  jne .L120
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rax
  mov r15, 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  jmp .L117
  .L120:
  mov rax, [rbp-88]
  cmp rax, 48
  jl .L122
  xor rax, rax
  mov r11, [rbp-88]
  cmp r11, 57
  setle al
  jmp .L123
  .L122:
  mov rax, 0
  .L123:
  test rax, rax
  je .L124
  .L123x:
  mov rax, [rbp-56]
  xor rax, 1
  je .L126
  xor rax, rax
  mov r11, [rbp-88]
  cmp r11, 48
  sete al
  jmp .L127
  .L126:
  mov rax, 0
  .L127:
  test rax, rax
  je .L128
  .L127x:
  test r15, r15
  je .L130
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rax
  mov r15, 1
  mov rax, 0
  mov qword ptr [rbp-56], rax
  jmp .L117
  .L130:
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rax
  mov r15, 0
  add r13, 1
  mov rax, 0
  mov qword ptr [rbp-56], rax
  jmp .L117
  .L128:
  mov rax, r12
  shl rax, 1
  sar rax, 1
  cmp rax, 18
  jge .L132
  test r15, r15
  je .L134
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rax
  mov r15, 1
  imul r14, 10
  mov r11, [rbp-88]
  sub r11, 48
  add r14, r11
  add r12, 1
  mov rax, 1
  mov qword ptr [rbp-56], rax
  jmp .L117
  .L134:
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rax
  mov r15, 0
  imul r14, 10
  mov r11, [rbp-88]
  sub r11, 48
  add r14, r11
  add r13, 1
  add r12, 1
  mov rax, 1
  mov qword ptr [rbp-56], rax
  jmp .L117
  .L132:
  test r15, r15
  je .L136
  .L132x:
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rax
  mov r15, 1
  mov rax, 1
  mov qword ptr [rbp-56], rax
  add rbx, 1
  jmp .L117
  .L136:
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rax
  mov r15, 0
  add r13, 1
  mov rax, 1
  mov qword ptr [rbp-56], rax
  add rbx, 1
  jmp .L117
  .L133:
  .L129:
  jmp .L125
  .L124:
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  jmp .L117
  .L125:
  .L121:
  jmp .L119
  .L118:
  cmp qword ptr [rbp-80], 0
  jne .L138
  .L118x:
  mov rax, r14
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, r13
  sub rax, rbx
  shl rax, 1
  sar rax, 1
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
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L139
  .L138:
  call rt_trap_impossible
  .L139:
  .L119:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_charsAre
vuna_Vunac_x46_Core_x46_Eval_x46_charsAre:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L140:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L141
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
  jne .L143
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  cmp rax, [rbp-80]
  jne .L145
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], rax
  jmp .L140
  .L145:
  mov rax, 0
  .L146:
  jmp .L144
  .L143:
  mov rax, 0
  .L144:
  jmp .L142
  .L141:
  cmp qword ptr [rbp-40], 0
  jne .L147
  .L141x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L149
  mov rax, 1
  jmp .L150
  .L149:
  mov rax, 0
  .L150:
  jmp .L148
  .L147:
  call rt_trap_impossible
  .L148:
  .L142:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_digitsOfChars
vuna_Vunac_x46_Core_x46_Eval_x46_digitsOfChars:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  .L151:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L152
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  cmp rax, 48
  jl .L154
  xor rax, rax
  mov r11, [rbp-48]
  cmp r11, 57
  setle al
  jmp .L155
  .L154:
  mov rax, 0
  .L155:
  test rax, rax
  je .L156
  .L155x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  imul rbx, 10
  mov r11, [rbp-48]
  sub r11, 48
  add rbx, r11
  jmp .L151
  .L156:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  jmp .L151
  .L152:
  cmp qword ptr [rbp-40], 0
  jne .L158
  .L152x:
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  jmp .L159
  .L158:
  call rt_trap_impossible
  .L159:
  .L153:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_expOfChars
vuna_Vunac_x46_Core_x46_Eval_x46_expOfChars:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L160:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L161
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  cmp rax, 45
  jne .L163
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_digitsOfChars
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_sub
  .L163:
  mov rax, [rbp-40]
  cmp rax, 43
  jne .L165
  mov rdi, [rbp-48]
  mov rsi, 0
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_digitsOfChars
  .L165:
  mov rdi, [rbp-16]
  mov rsi, 0
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_digitsOfChars
  .L161:
  mov rdi, [rbp-16]
  mov rsi, 0
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_digitsOfChars
  .L162:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_floatSplitExpGo
vuna_Vunac_x46_Core_x46_Eval_x46_floatSplitExpGo:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L167:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L168
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  cmp rax, 101
  jne .L170
  mov rax, 1
  jmp .L171x
  .L170:
  xor rax, rax
  mov r11, [rbp-48]
  cmp r11, 69
  sete al
  .L171:
  test rax, rax
  je .L172
  .L171x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Data_x46_List_x46_reverseOnto
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_expOfChars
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
  jmp .L173
  .L172:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  jmp .L167
  .L173:
  jmp .L169
  .L168:
  cmp qword ptr [rbp-40], 0
  jne .L174
  .L168x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-128], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, rax
  mov qword ptr [rbp-136], 0
  call vuna_Base_x46_Data_x46_List_x46_reverseOnto
  mov qword ptr [rbp-144], rax
  mov rax, 0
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
  jmp .L175
  .L174:
  call rt_trap_impossible
  .L175:
  .L169:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_pow10Of
vuna_Vunac_x46_Core_x46_Eval_x46_pow10Of:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  .L176:
  test rbx, rbx
  jg .L177
  .L176x:
  mov rax, 1
  jmp .L178
  .L177:
  cmp rbx, 18
  jle .L179
  .L177x:
  mov rax, 1000000000000000000
  jmp .L180
  .L179:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_pow10Of
  mov qword ptr [rbp-32], rax
  mov rax, 10
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_mul
  .L180:
  .L178:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_pow10Float
vuna_Vunac_x46_Core_x46_Eval_x46_pow10Float:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  .L181:
  test rbx, rbx
  jg .L182
  .L181x:
  lea rax, [rip + .Lflt_0]
  jmp .L183
  .L182:
  cmp rbx, 18
  jg .L184
  .L182x:
  mov rdi, rbx
  call vuna_Vunac_x46_Core_x46_Eval_x46_pow10Of
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_float_from_int
  .L184:
  mov rdi, 18
  call vuna_Vunac_x46_Core_x46_Eval_x46_pow10Of
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov qword ptr [rbp-32], 0
  call rt_float_from_int
  mov qword ptr [rbp-40], rax
  mov rax, rbx
  sub rax, 18
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_pow10Float
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_float_mul
  .L183:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_scaleFloatPow10
vuna_Vunac_x46_Core_x46_Eval_x46_scaleFloatPow10:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  movsd xmm8, qword ptr [rsi]
  movsd qword ptr [rbp-24], xmm8
  .L186:
  test rbx, rbx
  jne .L187
  .L186x:
  mov rdi, 8
  movsd qword ptr [rbp-24], xmm8
  call rt_alloc_leaf
  movsd xmm8, qword ptr [rbp-24]
  mov r11, rax
  movsd qword ptr [r11], xmm8
  mov rax, r11
  jmp .L188
  .L187:
  test rbx, rbx
  jle .L189
  .L187x:
  mov rdi, 8
  movsd qword ptr [rbp-24], xmm8
  call rt_alloc_leaf
  movsd xmm8, qword ptr [rbp-24]
  mov r11, rax
  movsd qword ptr [r11], xmm8
  mov qword ptr [rbp-32], r11
  mov rdi, rbx
  movsd qword ptr [rbp-24], xmm8
  call vuna_Vunac_x46_Core_x46_Eval_x46_pow10Float
  movsd xmm8, qword ptr [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_float_mul
  .L189:
  mov rdi, 8
  movsd qword ptr [rbp-24], xmm8
  call rt_alloc_leaf
  movsd xmm8, qword ptr [rbp-24]
  mov r11, rax
  movsd qword ptr [r11], xmm8
  mov qword ptr [rbp-48], r11
  mov rax, 0
  sub rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  movsd qword ptr [rbp-24], xmm8
  call vuna_Vunac_x46_Core_x46_Eval_x46_pow10Float
  movsd xmm8, qword ptr [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_float_div
  .L188:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_floatMagOfChars
vuna_Vunac_x46_Core_x46_Eval_x46_floatMagOfChars:
  push rbp
  mov rbp, rsp
  sub rsp, 640
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L191:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rax, 110
  mov qword ptr [rbp-32], rax
  mov rax, 97
  mov qword ptr [rbp-40], rax
  mov rax, 110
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
  mov qword ptr [rbp-72], rdx
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-88], rdx
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_charsAre
  test rax, rax
  je .L192
  mov rdi, 8
  call rt_alloc_leaf
  mov r11, rax
  movsd xmm0, qword ptr [rip + .Lflt_1]
  divsd xmm0, qword ptr [rip + .Lflt_1]
  movsd qword ptr [r11], xmm0
  mov rax, r11
  jmp .L193
  .L192:
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rax, 105
  mov qword ptr [rbp-120], rax
  mov rax, 110
  mov qword ptr [rbp-128], rax
  mov rax, 102
  mov qword ptr [rbp-136], rax
  mov rax, 105
  mov qword ptr [rbp-144], rax
  mov rax, 110
  mov qword ptr [rbp-152], rax
  mov rax, 105
  mov qword ptr [rbp-160], rax
  mov rax, 116
  mov qword ptr [rbp-168], rax
  mov rax, 121
  mov qword ptr [rbp-176], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-200], rdx
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-216], rdx
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-232], rdx
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-248], rdx
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-264], rdx
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-280], rdx
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-296], rdx
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_charsAre
  test rax, rax
  je .L194
  mov rdi, 8
  call rt_alloc_leaf
  mov r11, rax
  movsd xmm0, qword ptr [rip + .Lflt_0]
  divsd xmm0, qword ptr [rip + .Lflt_1]
  movsd qword ptr [r11], xmm0
  mov rax, r11
  jmp .L195
  .L194:
  mov rax, [rbp-16]
  mov qword ptr [rbp-320], rax
  mov rax, 105
  mov qword ptr [rbp-328], rax
  mov rax, 110
  mov qword ptr [rbp-336], rax
  mov rax, 102
  mov qword ptr [rbp-344], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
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
  mov rax, [rbp-336]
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
  mov rax, [rbp-328]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-320]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_charsAre
  test rax, rax
  je .L196
  mov rdi, 8
  call rt_alloc_leaf
  mov r11, rax
  movsd xmm0, qword ptr [rip + .Lflt_0]
  divsd xmm0, qword ptr [rip + .Lflt_1]
  movsd qword ptr [r11], xmm0
  mov rax, r11
  jmp .L197
  .L196:
  mov rax, [rbp-16]
  mov qword ptr [rbp-408], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_floatSplitExpGo
  mov qword ptr [rbp-424], rax
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-432]
  mov rax, [rdx+8]
  mov rax, [rbp-440]
  mov qword ptr [rbp-456], rax
  mov rax, 1
  mov qword ptr [rbp-464], rax
  mov rax, 0
  mov qword ptr [rbp-472], rax
  mov rax, 0
  mov qword ptr [rbp-480], rax
  mov rax, 0
  mov qword ptr [rbp-488], rax
  mov rax, 0
  mov qword ptr [rbp-496], rax
  mov rax, 0
  mov qword ptr [rbp-504], rax
  sub rsp, 8
  mov rax, [rbp-504]
  push rax
  mov rdi, [rbp-456]
  mov rsi, [rbp-464]
  mov rdx, [rbp-472]
  mov rcx, [rbp-480]
  mov r8, [rbp-488]
  mov r9, [rbp-496]
  call vuna_Vunac_x46_Core_x46_Eval_x46_floatMantissaGo
  add rsp, 16
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-520]
  mov rax, [rdx+8]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-552]
  mov rax, [rdx+8]
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-544]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-608], rax
  mov rdx, [rbp-600]
  mov rax, [rdx+8]
  mov rax, [rbp-608]
  mov qword ptr [rbp-624], rax
  mov rdi, rax
  call rt_float_from_int
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-592]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_scaleFloatPow10
  .L197:
  .L195:
  .L193:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_floatOfRaw
vuna_Vunac_x46_Core_x46_Eval_x46_floatOfRaw:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L198:
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L199
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  cmp rax, 45
  jne .L201
  mov rdi, 8
  call rt_alloc_leaf
  mov r11, rax
  movsd xmm0, qword ptr [rip + .Lflt_1]
  subsd xmm0, qword ptr [rip + .Lflt_0]
  movsd qword ptr [r11], xmm0
  mov qword ptr [rbp-64], r11
  mov rdi, [rbp-56]
  call vuna_Vunac_x46_Core_x46_Eval_x46_floatMagOfChars
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_float_mul
  .L201:
  mov rax, [rbp-48]
  cmp rax, 43
  jne .L203
  mov rdi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_floatMagOfChars
  .L203:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_floatMagOfChars
  .L199:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_floatMagOfChars
  .L200:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_floatPrim2
vuna_Vunac_x46_Core_x46_Eval_x46_floatPrim2:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L205:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L206
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L208
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L210
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 13
  jne .L212
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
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
  jmp .L213
  .L212:
  lea rax, [rip + rt_zero_ctor]
  .L213:
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L214
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 13
  jne .L216
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L217
  .L216:
  lea rax, [rip + rt_zero_ctor]
  .L217:
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 1
  jne .L218
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-240]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L220
  mov rsi, [rbp-248]
  mov rdx, [rbp-256]
  mov rdi, [rbp-240]
  mov r11, [rdi]
  call r11
  jmp .L221
  .L220:
  mov rax, [rbp-256]
  push rax
  mov rax, [rbp-248]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-240]
  call rt_apply
  add rsp, 16
  .L221:
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-280], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L219
  .L218:
  cmp qword ptr [rbp-224], 0
  jne .L222
  .L218x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L223
  .L222:
  call rt_trap_impossible
  .L223:
  .L219:
  jmp .L215
  .L214:
  cmp qword ptr [rbp-160], 0
  jne .L224
  .L214x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L225
  .L224:
  call rt_trap_impossible
  .L225:
  .L215:
  jmp .L211
  .L210:
  lea rax, [rip + rt_zero_ctor]
  .L211:
  jmp .L209
  .L208:
  lea rax, [rip + rt_zero_ctor]
  .L209:
  jmp .L207
  .L206:
  lea rax, [rip + rt_zero_ctor]
  .L207:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_floatBool2
vuna_Vunac_x46_Core_x46_Eval_x46_floatBool2:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L226:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L227
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L229
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L231
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 13
  jne .L233
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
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
  jmp .L234
  .L233:
  lea rax, [rip + rt_zero_ctor]
  .L234:
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L235
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 13
  jne .L237
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L238
  .L237:
  lea rax, [rip + rt_zero_ctor]
  .L238:
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 1
  jne .L239
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-240]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L241
  mov rsi, [rbp-248]
  mov rdx, [rbp-256]
  mov rdi, [rbp-240]
  mov r11, [rdi]
  call r11
  jmp .L242
  .L241:
  mov rax, [rbp-256]
  push rax
  mov rax, [rbp-248]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-240]
  call rt_apply
  add rsp, 16
  .L242:
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-280], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L240
  .L239:
  cmp qword ptr [rbp-224], 0
  jne .L243
  .L239x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L244
  .L243:
  call rt_trap_impossible
  .L244:
  .L240:
  jmp .L236
  .L235:
  cmp qword ptr [rbp-160], 0
  jne .L245
  .L235x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L246
  .L245:
  call rt_trap_impossible
  .L246:
  .L236:
  jmp .L232
  .L231:
  lea rax, [rip + rt_zero_ctor]
  .L232:
  jmp .L230
  .L229:
  lea rax, [rip + rt_zero_ctor]
  .L230:
  jmp .L228
  .L227:
  lea rax, [rip + rt_zero_ctor]
  .L228:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_asStr
vuna_Vunac_x46_Core_x46_Eval_x46_asStr:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L247:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 10
  jne .L248
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L249
  .L248:
  lea rax, [rip + rt_zero_ctor]
  .L249:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2
vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L250:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L251
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L253
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L255
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 9
  jne .L257
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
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
  jmp .L258
  .L257:
  lea rax, [rip + rt_zero_ctor]
  .L258:
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L259
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 9
  jne .L261
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L262
  .L261:
  lea rax, [rip + rt_zero_ctor]
  .L262:
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 1
  jne .L263
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-240]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L265
  mov rsi, [rbp-248]
  mov rdx, [rbp-256]
  mov rdi, [rbp-240]
  mov r11, [rdi]
  call r11
  jmp .L266
  .L265:
  mov rax, [rbp-256]
  push rax
  mov rax, [rbp-248]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-240]
  call rt_apply
  add rsp, 16
  .L266:
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L264
  .L263:
  cmp qword ptr [rbp-224], 0
  jne .L267
  .L263x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L268
  .L267:
  call rt_trap_impossible
  .L268:
  .L264:
  jmp .L260
  .L259:
  cmp qword ptr [rbp-160], 0
  jne .L269
  .L259x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L270
  .L269:
  call rt_trap_impossible
  .L270:
  .L260:
  jmp .L256
  .L255:
  lea rax, [rip + rt_zero_ctor]
  .L256:
  jmp .L254
  .L253:
  lea rax, [rip + rt_zero_ctor]
  .L254:
  jmp .L252
  .L251:
  lea rax, [rip + rt_zero_ctor]
  .L252:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2Div
vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2Div:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L271:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L272
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L274
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L276
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 9
  jne .L278
  mov rdx, [rbp-104]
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
  mov rax, rdx
  jmp .L279
  .L278:
  lea rax, [rip + rt_zero_ctor]
  .L279:
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L280
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 9
  jne .L282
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
  jmp .L283
  .L282:
  lea rax, [rip + rt_zero_ctor]
  .L283:
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 1
  jne .L284
  mov rdx, [rbp-208]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  test rax, rax
  jne .L286
  lea rax, [rip + rt_zero_ctor]
  jmp .L287
  .L286:
  mov rdi, [rbp-160]
  mov rsi, [rbp-224]
  call rt_div
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-248], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L287:
  jmp .L285
  .L284:
  cmp qword ptr [rbp-216], 0
  jne .L288
  .L284x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L289
  .L288:
  call rt_trap_impossible
  .L289:
  .L285:
  jmp .L281
  .L280:
  cmp qword ptr [rbp-152], 0
  jne .L290
  .L280x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L291
  .L290:
  call rt_trap_impossible
  .L291:
  .L281:
  jmp .L277
  .L276:
  lea rax, [rip + rt_zero_ctor]
  .L277:
  jmp .L275
  .L274:
  lea rax, [rip + rt_zero_ctor]
  .L275:
  jmp .L273
  .L272:
  lea rax, [rip + rt_zero_ctor]
  .L273:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_boolPrim2
vuna_Vunac_x46_Core_x46_Eval_x46_boolPrim2:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L292:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L293
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L295
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L297
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 11
  jne .L299
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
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
  jmp .L300
  .L299:
  lea rax, [rip + rt_zero_ctor]
  .L300:
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L301
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 11
  jne .L303
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L304
  .L303:
  lea rax, [rip + rt_zero_ctor]
  .L304:
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 1
  jne .L305
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-240]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L307
  mov rsi, [rbp-248]
  mov rdx, [rbp-256]
  mov rdi, [rbp-240]
  mov r11, [rdi]
  call r11
  jmp .L308
  .L307:
  mov rax, [rbp-256]
  push rax
  mov rax, [rbp-248]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-240]
  call rt_apply
  add rsp, 16
  .L308:
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L306
  .L305:
  cmp qword ptr [rbp-224], 0
  jne .L309
  .L305x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L310
  .L309:
  call rt_trap_impossible
  .L310:
  .L306:
  jmp .L302
  .L301:
  cmp qword ptr [rbp-160], 0
  jne .L311
  .L301x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L312
  .L311:
  call rt_trap_impossible
  .L312:
  .L302:
  jmp .L298
  .L297:
  lea rax, [rip + rt_zero_ctor]
  .L298:
  jmp .L296
  .L295:
  lea rax, [rip + rt_zero_ctor]
  .L296:
  jmp .L294
  .L293:
  lea rax, [rip + rt_zero_ctor]
  .L294:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_strPrim2
vuna_Vunac_x46_Core_x46_Eval_x46_strPrim2:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L313:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L314
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L316
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L318
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 10
  jne .L320
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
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
  jmp .L321
  .L320:
  lea rax, [rip + rt_zero_ctor]
  .L321:
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L322
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 10
  jne .L324
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L325
  .L324:
  lea rax, [rip + rt_zero_ctor]
  .L325:
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 1
  jne .L326
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-240]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L328
  mov rsi, [rbp-248]
  mov rdx, [rbp-256]
  mov rdi, [rbp-240]
  mov r11, [rdi]
  call r11
  jmp .L329
  .L328:
  mov rax, [rbp-256]
  push rax
  mov rax, [rbp-248]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-240]
  call rt_apply
  add rsp, 16
  .L329:
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L327
  .L326:
  cmp qword ptr [rbp-224], 0
  jne .L330
  .L326x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L331
  .L330:
  call rt_trap_impossible
  .L331:
  .L327:
  jmp .L323
  .L322:
  cmp qword ptr [rbp-160], 0
  jne .L332
  .L322x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L333
  .L332:
  call rt_trap_impossible
  .L333:
  .L323:
  jmp .L319
  .L318:
  lea rax, [rip + rt_zero_ctor]
  .L319:
  jmp .L317
  .L316:
  lea rax, [rip + rt_zero_ctor]
  .L317:
  jmp .L315
  .L314:
  lea rax, [rip + rt_zero_ctor]
  .L315:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_intPrim1
vuna_Vunac_x46_Core_x46_Eval_x46_intPrim1:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L334:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L335
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L337
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 9
  jne .L339
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L340
  .L339:
  lea rax, [rip + rt_zero_ctor]
  .L340:
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L341
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-144]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L343
  mov rsi, [rbp-152]
  mov rdi, [rbp-144]
  mov r11, [rdi]
  call r11
  jmp .L344
  .L343:
  sub rsp, 8
  mov rax, [rbp-152]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-144]
  call rt_apply
  add rsp, 16
  .L344:
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L342
  .L341:
  cmp qword ptr [rbp-128], 0
  jne .L345
  .L341x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L346
  .L345:
  call rt_trap_impossible
  .L346:
  .L342:
  jmp .L338
  .L337:
  lea rax, [rip + rt_zero_ctor]
  .L338:
  jmp .L336
  .L335:
  lea rax, [rip + rt_zero_ctor]
  .L336:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_natPrim1
vuna_Vunac_x46_Core_x46_Eval_x46_natPrim1:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L347:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L348
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L350
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Core_x46_Eval_x46_natValueToInt
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L352
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L354
  mov rsi, [rbp-112]
  mov rdi, [rbp-104]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L354:
  sub rsp, 8
  mov rax, [rbp-112]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-104]
  call rt_apply
  add rsp, 16
  .L355:
  jmp .L353
  .L352:
  cmp qword ptr [rbp-88], 0
  jne .L356
  .L352x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L357
  .L356:
  call rt_trap_impossible
  .L357:
  .L353:
  jmp .L351
  .L350:
  lea rax, [rip + rt_zero_ctor]
  .L351:
  jmp .L349
  .L348:
  lea rax, [rip + rt_zero_ctor]
  .L349:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_natPrim2
vuna_Vunac_x46_Core_x46_Eval_x46_natPrim2:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L358:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L359
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L361
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L363
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Core_x46_Eval_x46_natValueToInt
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L365
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-80]
  call vuna_Vunac_x46_Core_x46_Eval_x46_natValueToInt
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L367
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L369
  mov rsi, [rbp-168]
  mov rdx, [rbp-176]
  mov rdi, [rbp-160]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L369:
  mov rax, [rbp-176]
  push rax
  mov rax, [rbp-168]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-160]
  call rt_apply
  add rsp, 16
  .L370:
  jmp .L368
  .L367:
  cmp qword ptr [rbp-144], 0
  jne .L371
  .L367x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L372
  .L371:
  call rt_trap_impossible
  .L372:
  .L368:
  jmp .L366
  .L365:
  cmp qword ptr [rbp-120], 0
  jne .L373
  .L365x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L374
  .L373:
  call rt_trap_impossible
  .L374:
  .L366:
  jmp .L364
  .L363:
  lea rax, [rip + rt_zero_ctor]
  .L364:
  jmp .L362
  .L361:
  lea rax, [rip + rt_zero_ctor]
  .L362:
  jmp .L360
  .L359:
  lea rax, [rip + rt_zero_ctor]
  .L360:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_natPrim2Div
vuna_Vunac_x46_Core_x46_Eval_x46_natPrim2Div:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L375:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L376
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L378
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L380
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Core_x46_Eval_x46_natValueToInt
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L382
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vunac_x46_Core_x46_Eval_x46_natValueToInt
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L384
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  test rax, rax
  jg .L386
  lea rax, [rip + rt_zero_ctor]
  jmp .L387
  .L386:
  mov rdi, [rbp-120]
  mov rsi, [rbp-144]
  call rt_div
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_natValueMaybe
  .L387:
  jmp .L385
  .L384:
  cmp qword ptr [rbp-136], 0
  jne .L388
  .L384x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L389
  .L388:
  call rt_trap_impossible
  .L389:
  .L385:
  jmp .L383
  .L382:
  cmp qword ptr [rbp-112], 0
  jne .L390
  .L382x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L391
  .L390:
  call rt_trap_impossible
  .L391:
  .L383:
  jmp .L381
  .L380:
  lea rax, [rip + rt_zero_ctor]
  .L381:
  jmp .L379
  .L378:
  lea rax, [rip + rt_zero_ctor]
  .L379:
  jmp .L377
  .L376:
  lea rax, [rip + rt_zero_ctor]
  .L377:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_strPrim1
vuna_Vunac_x46_Core_x46_Eval_x46_strPrim1:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L392:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L393
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L395
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 10
  jne .L397
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L398
  .L397:
  lea rax, [rip + rt_zero_ctor]
  .L398:
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L399
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-144]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L401
  mov rsi, [rbp-152]
  mov rdi, [rbp-144]
  mov r11, [rdi]
  call r11
  jmp .L402
  .L401:
  sub rsp, 8
  mov rax, [rbp-152]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-144]
  call rt_apply
  add rsp, 16
  .L402:
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L400
  .L399:
  cmp qword ptr [rbp-128], 0
  jne .L403
  .L399x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L404
  .L403:
  call rt_trap_impossible
  .L404:
  .L400:
  jmp .L396
  .L395:
  lea rax, [rip + rt_zero_ctor]
  .L396:
  jmp .L394
  .L393:
  lea rax, [rip + rt_zero_ctor]
  .L394:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_strEq
vuna_Vunac_x46_Core_x46_Eval_x46_strEq:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L405:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
.globl vuna_Vunac_x46_Core_x46_Eval_x46_genericCmp
vuna_Vunac_x46_Core_x46_Eval_x46_genericCmp:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L406:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 14
  jne .L407
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 14
  jne .L409
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  cmp rax, [rbp-72]
  jne .L411
  mov rax, 0
  jmp .L412
  .L411:
  mov rax, [rbp-48]
  cmp rax, [rbp-72]
  jge .L413
  mov rax, 0
  sub rax, 1
  jmp .L414
  .L413:
  mov rax, 1
  .L414:
  .L412:
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L410
  .L409:
  lea rax, [rip + rt_zero_ctor]
  .L410:
  jmp .L408
  .L407:
  cmp rbx, 11
  jne .L415
  .L407x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 11
  jne .L417
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Bool]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L419
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-128]
  mov rax, [rdx+16]
  mov rax, [rbp-144]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L421
  mov rsi, [rbp-168]
  mov rdx, [rbp-176]
  mov rdi, [rbp-160]
  mov r11, [rdi]
  call r11
  jmp .L422
  .L421:
  mov rax, [rbp-176]
  push rax
  mov rax, [rbp-168]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-160]
  call rt_apply
  add rsp, 16
  .L422:
  jmp .L420
  .L419:
  call rt_trap_impossible
  .L420:
  test rax, rax
  je .L423
  .L420x:
  mov rax, 0
  jmp .L424
  .L423:
  mov rax, [rbp-96]
  test rax, rax
  je .L425
  mov rax, 1
  jmp .L426
  .L425:
  mov rax, 0
  sub rax, 1
  .L426:
  .L424:
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L418
  .L417:
  lea rax, [rip + rt_zero_ctor]
  .L418:
  jmp .L416
  .L415:
  cmp rbx, 10
  jne .L427
  .L415x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 10
  jne .L429
  mov rdx, [rbp-208]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L431
  mov rax, 0
  jmp .L432
  .L431:
  mov rdi, [rbp-200]
  mov rsi, [rbp-224]
  call rt_str_lt
  test rax, rax
  je .L433
  mov rax, 0
  sub rax, 1
  jmp .L434
  .L433:
  mov rax, 1
  .L434:
  .L432:
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L430
  .L429:
  lea rax, [rip + rt_zero_ctor]
  .L430:
  jmp .L428
  .L427:
  cmp rbx, 9
  jne .L435
  .L427x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 9
  jne .L437
  mov rdx, [rbp-256]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-248]
  cmp rax, [rbp-272]
  jne .L439
  mov rax, 0
  jmp .L440
  .L439:
  mov rax, [rbp-248]
  cmp rax, [rbp-272]
  jge .L441
  mov rax, 0
  sub rax, 1
  jmp .L442
  .L441:
  mov rax, 1
  .L442:
  .L440:
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L438
  .L437:
  lea rax, [rip + rt_zero_ctor]
  .L438:
  jmp .L436
  .L435:
  lea rax, [rip + rt_zero_ctor]
  .L436:
  .L428:
  .L416:
  .L408:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_genericPrim2
vuna_Vunac_x46_Core_x46_Eval_x46_genericPrim2:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L443:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L444
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L446
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L448
  mov rdi, [rbp-48]
  mov rsi, [rbp-80]
  call vuna_Vunac_x46_Core_x46_Eval_x46_genericCmp
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L450
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-136]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L452
  mov rsi, [rbp-144]
  mov rdi, [rbp-136]
  mov r11, [rdi]
  call r11
  jmp .L453
  .L452:
  sub rsp, 8
  mov rax, [rbp-144]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-136]
  call rt_apply
  add rsp, 16
  .L453:
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L451
  .L450:
  cmp qword ptr [rbp-120], 0
  jne .L454
  .L450x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L455
  .L454:
  call rt_trap_impossible
  .L455:
  .L451:
  jmp .L449
  .L448:
  lea rax, [rip + rt_zero_ctor]
  .L449:
  jmp .L447
  .L446:
  lea rax, [rip + rt_zero_ctor]
  .L447:
  jmp .L445
  .L444:
  lea rax, [rip + rt_zero_ctor]
  .L445:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_valueEqFuel
vuna_Vunac_x46_Core_x46_Eval_x46_valueEqFuel:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 848
  mov qword ptr [rbp-8], 0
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
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L456:
  test r12, r12
  jg .L457
  .L456x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L458
  .L457:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L459
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L461
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  xor rax, rax
  mov r11, [rbp-56]
  mov r10, [rbp-80]
  cmp r11, r10
  sete al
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
  mov qword ptr [rbp-96], 0
  jmp .L462
  .L461:
  mov rax, 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L462:
  jmp .L460
  .L459:
  cmp rbx, 9
  jne .L463
  .L459x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 9
  jne .L465
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  xor rax, rax
  mov r11, [rbp-120]
  mov r10, [rbp-144]
  cmp r11, r10
  sete al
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
  jmp .L466
  .L465:
  mov rax, 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L466:
  jmp .L464
  .L463:
  cmp rbx, 14
  jne .L467
  .L463x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 14
  jne .L469
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  xor rax, rax
  mov r11, [rbp-184]
  mov r10, [rbp-208]
  cmp r11, r10
  sete al
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  jmp .L470
  .L469:
  mov rax, 0
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L470:
  jmp .L468
  .L467:
  cmp rbx, 10
  jne .L471
  .L467x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 10
  jne .L473
  mov rdx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rsi, rax
  mov qword ptr [rbp-272], 0
  call rt_str_eq
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  jmp .L474
  .L473:
  mov rax, 0
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L474:
  jmp .L472
  .L471:
  cmp rbx, 13
  jne .L475
  .L471x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-328], rax
  cmp qword ptr [rbp-328], 13
  jne .L477
  mov rdx, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  movsd xmm0, qword ptr [rax]
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  movsd xmm1, qword ptr [rax]
  ucomisd xmm0, xmm1
  setnp al
  movzx rax, al
  sete dl
  and rdx, 1
  and rax, rdx
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  jmp .L478
  .L477:
  mov rax, 0
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L478:
  jmp .L476
  .L475:
  cmp rbx, 11
  jne .L479
  .L475x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-392], rax
  cmp qword ptr [rbp-392], 11
  jne .L481
  mov rdx, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Bool]
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-416], rax
  cmp qword ptr [rbp-416], 0
  jne .L483
  mov rdx, [rbp-408]
  mov rax, [rdx+8]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rax, [rdx+16]
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-440]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L485
  mov rsi, [rbp-448]
  mov rdx, [rbp-456]
  mov rdi, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov r11, [rdi]
  call r11
  jmp .L486
  .L485:
  mov rax, [rbp-456]
  push rax
  mov rax, [rbp-448]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-440]
  call rt_apply
  add rsp, 16
  .L486:
  jmp .L484
  .L483:
  call rt_trap_impossible
  .L484:
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-472], 0
  jmp .L482
  .L481:
  mov rax, 0
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-480]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L482:
  jmp .L480
  .L479:
  cmp rbx, 6
  jne .L487
  .L479x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-520], rax
  cmp qword ptr [rbp-520], 6
  jne .L489
  mov rdx, [rbp-512]
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rsi, [rbp-528]
  mov qword ptr [rbp-528], 0
  call rt_str_eq
  test rax, rax
  je .L491
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-544]
  mov rsi, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_valueListEqFuel
  .L491:
  mov rax, 0
  mov qword ptr [rbp-568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-568]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L492:
  jmp .L490
  .L489:
  mov rax, 0
  mov qword ptr [rbp-584], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-584]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L490:
  jmp .L488
  .L487:
  cmp rbx, 3
  jne .L493
  .L487x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-616], rax
  cmp qword ptr [rbp-616], 3
  jne .L495
  mov rdx, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-624], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-648], rax
  mov rdi, [rbp-632]
  mov rsi, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_neutralEqFuel
  .L495:
  mov rax, 0
  mov qword ptr [rbp-656], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-656]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L496:
  jmp .L494
  .L493:
  cmp rbx, 1
  jne .L497
  .L493x:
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
  lea rax, [rip + rt_zero_ctor]
  jmp .L498
  .L497:
  cmp rbx, 2
  jne .L499
  .L497x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  lea rax, [rip + rt_zero_ctor]
  jmp .L500
  .L499:
  cmp rbx, 4
  jne .L501
  .L499x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  lea rax, [rip + rt_zero_ctor]
  jmp .L502
  .L501:
  cmp rbx, 5
  jne .L503
  .L501x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  lea rax, [rip + rt_zero_ctor]
  jmp .L504
  .L503:
  cmp rbx, 7
  jne .L505
  .L503x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  lea rax, [rip + rt_zero_ctor]
  jmp .L506
  .L505:
  cmp rbx, 8
  jne .L507
  .L505x:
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
  lea rax, [rip + rt_zero_ctor]
  jmp .L508
  .L507:
  cmp rbx, 12
  jne .L509
  .L507x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  lea rax, [rip + rt_zero_ctor]
  jmp .L510
  .L509:
  call rt_trap_impossible
  .L510:
  .L508:
  .L506:
  .L504:
  .L502:
  .L500:
  .L498:
  .L494:
  .L488:
  .L480:
  .L476:
  .L472:
  .L468:
  .L464:
  .L460:
  .L458:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_neutralEqFuel
vuna_Vunac_x46_Core_x46_Eval_x46_neutralEqFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L511:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L512
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L514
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
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_str_eq
  test rax, rax
  je .L516
  xor rax, rax
  mov r11, [rbp-64]
  mov r10, [rbp-104]
  cmp r11, r10
  sete al
  jmp .L517
  .L516:
  mov rax, 0
  .L517:
  test rax, rax
  je .L518
  .L517x:
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_valueListEqFuel
  .L518:
  mov rax, 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L519:
  jmp .L515
  .L514:
  mov rax, 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L515:
  jmp .L513
  .L512:
  cmp qword ptr [rbp-48], 1
  jne .L520
  .L512x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L522
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-208]
  mov qword ptr [rbp-208], 0
  call rt_str_eq
  test rax, rax
  je .L524
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-224]
  mov rsi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_valueListEqFuel
  .L524:
  mov rax, 0
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L525:
  jmp .L523
  .L522:
  mov rax, 0
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L523:
  jmp .L521
  .L520:
  call rt_trap_impossible
  .L521:
  .L513:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_valueListEqFuel
vuna_Vunac_x46_Core_x46_Eval_x46_valueListEqFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L526:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L527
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
  jne .L529
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdi, rbx
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-88]
  call vuna_Vunac_x46_Core_x46_Eval_x46_valueEqFuel
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L531
  lea rax, [rip + rt_zero_ctor]
  jmp .L532
  .L531:
  cmp qword ptr [rbp-120], 1
  jne .L533
  .L531x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  test rax, rax
  je .L535
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-32], rax
  jmp .L526
  .L535:
  mov rax, 0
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
  .L536:
  jmp .L534
  .L533:
  call rt_trap_impossible
  .L534:
  .L532:
  jmp .L530
  .L529:
  mov rax, 0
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
  .L530:
  jmp .L528
  .L527:
  cmp qword ptr [rbp-48], 0
  jne .L537
  .L527x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 0
  jne .L539
  mov rax, 1
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L540
  .L539:
  mov rax, 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L540:
  jmp .L538
  .L537:
  call rt_trap_impossible
  .L538:
  .L528:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_isHostLabel
vuna_Vunac_x46_Core_x46_Eval_x46_isHostLabel:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L541:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 3
  jne .L542
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L544
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L546
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L548
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effNamedName]
  call rt_str_eq
  test rax, rax
  je .L550
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rax
  jmp .L541
  .L550:
  mov rax, 0
  .L551:
  jmp .L549
  .L548:
  mov rax, 0
  .L549:
  jmp .L547
  .L546:
  cmp qword ptr [rbp-88], 0
  jne .L552
  .L546x:
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effHostOpName]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L552:
  call rt_trap_impossible
  .L553:
  .L547:
  jmp .L545
  .L544:
  mov rax, 0
  .L545:
  jmp .L543
  .L542:
  mov rax, 0
  .L543:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_strHashChars
vuna_Vunac_x46_Core_x46_Eval_x46_strHashChars:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  .L554:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L555
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-16], rax
  imul rbx, 131
  mov r11, [rbp-48]
  add rbx, r11
  jmp .L554
  .L555:
  cmp qword ptr [rbp-40], 0
  jne .L557
  .L555x:
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  jmp .L558
  .L557:
  call rt_trap_impossible
  .L558:
  .L556:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_nthByte
vuna_Vunac_x46_Core_x46_Eval_x46_nthByte:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  .L559:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L560
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test rbx, rbx
  jg .L562
  mov rax, [rbp-48]
  jmp .L563
  .L562:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  sub rbx, 1
  jmp .L559
  .L563:
  jmp .L561
  .L560:
  cmp qword ptr [rbp-40], 0
  jne .L564
  .L560x:
  mov rax, -1
  jmp .L565
  .L564:
  call rt_trap_impossible
  .L565:
  .L561:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_strAtBytes
vuna_Vunac_x46_Core_x46_Eval_x46_strAtBytes:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  .L566:
  test rbx, rbx
  jge .L567
  .L566x:
  mov rax, 1
  jmp .L568x
  .L567:
  mov r11, rbx
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-40], rax
  mov rdi, r11
  mov rsi, rax
  call rt_ge_int
  .L568:
  test rax, rax
  je .L569
  .L568x:
  mov rax, -1
  jmp .L570
  .L569:
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-48], rax
  mov r11, rbx
  mov rdi, rax
  mov rsi, r11
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_nthByte
  .L570:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_atPrim
vuna_Vunac_x46_Core_x46_Eval_x46_atPrim:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L571:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L572
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L574
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L576
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 10
  jne .L578
  mov rdx, [rbp-104]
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
  mov rax, rdx
  jmp .L579
  .L578:
  lea rax, [rip + rt_zero_ctor]
  .L579:
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L580
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 9
  jne .L582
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
  jmp .L583
  .L582:
  lea rax, [rip + rt_zero_ctor]
  .L583:
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 1
  jne .L584
  mov rdx, [rbp-208]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_strAtBytes
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-248], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L585
  .L584:
  cmp qword ptr [rbp-216], 0
  jne .L586
  .L584x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L587
  .L586:
  call rt_trap_impossible
  .L587:
  .L585:
  jmp .L581
  .L580:
  cmp qword ptr [rbp-152], 0
  jne .L588
  .L580x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L589
  .L588:
  call rt_trap_impossible
  .L589:
  .L581:
  jmp .L577
  .L576:
  lea rax, [rip + rt_zero_ctor]
  .L577:
  jmp .L575
  .L574:
  lea rax, [rip + rt_zero_ctor]
  .L575:
  jmp .L573
  .L572:
  lea rax, [rip + rt_zero_ctor]
  .L573:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_takeBytes
vuna_Vunac_x46_Core_x46_Eval_x46_takeBytes:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L590:
  mov rax, [rbp-16]
  test rax, rax
  jg .L591
  lea rax, [rip + rt_zero_ctor]
  jmp .L592
  .L591:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L593
  lea rax, [rip + rt_zero_ctor]
  jmp .L594
  .L593:
  cmp qword ptr [rbp-40], 1
  jne .L595
  .L593x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_takeBytes
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L596
  .L595:
  call rt_trap_impossible
  .L596:
  .L594:
  .L592:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_dropBytes
vuna_Vunac_x46_Core_x46_Eval_x46_dropBytes:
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
  .L597:
  test rbx, rbx
  jg .L598
  .L597x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L599
  .L598:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L600
  lea rax, [rip + rt_zero_ctor]
  jmp .L601
  .L600:
  cmp qword ptr [rbp-40], 1
  jne .L602
  .L600x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  sub rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-24], rax
  jmp .L597
  .L602:
  call rt_trap_impossible
  .L603:
  .L601:
  .L599:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_substringBytes
vuna_Vunac_x46_Core_x46_Eval_x46_substringBytes:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov r13, rdi
  mov r12, rsi
  mov qword ptr [rbp-32], rdx
  .L604:
  mov rax, [rbp-32]
  mov rbx, [rax]
  test r13, r13
  jge .L605
  mov rax, 0
  jmp .L606
  .L605:
  cmp r13, rbx
  jle .L607
  .L605x:
  mov rax, rbx
  jmp .L608
  .L607:
  mov rax, r13
  .L608:
  .L606:
  mov qword ptr [rbp-48], rax
  test r12, r12
  jge .L609
  mov rax, 0
  jmp .L610
  .L609:
  mov rax, [rbp-48]
  add rax, r12
  shl rax, 1
  sar rax, 1
  cmp rax, rbx
  jle .L611
  mov rax, rbx
  mov r11, [rbp-48]
  sub rax, r11
  shl rax, 1
  sar rax, 1
  jmp .L612
  .L611:
  mov rax, r12
  .L612:
  .L610:
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  call rt_strUnpack
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_dropBytes
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_takeBytes
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp rt_strPack
.globl vuna_Vunac_x46_Core_x46_Eval_x46_substringPrim
vuna_Vunac_x46_Core_x46_Eval_x46_substringPrim:
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L613:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L614
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L616
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L618
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L620
  mov rax, [rbp-40]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 9
  jne .L622
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L623
  .L622:
  lea rax, [rip + rt_zero_ctor]
  .L623:
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 1
  jne .L624
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 9
  jne .L626
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L627
  .L626:
  lea rax, [rip + rt_zero_ctor]
  .L627:
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  cmp qword ptr [rbp-248], 1
  jne .L628
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 10
  jne .L630
  mov rdx, [rbp-264]
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L631
  .L630:
  lea rax, [rip + rt_zero_ctor]
  .L631:
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  cmp qword ptr [rbp-312], 1
  jne .L632
  mov rdx, [rbp-304]
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-256]
  mov rdx, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_substringBytes
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-344], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L633
  .L632:
  cmp qword ptr [rbp-312], 0
  jne .L634
  .L632x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L635
  .L634:
  call rt_trap_impossible
  .L635:
  .L633:
  jmp .L629
  .L628:
  cmp qword ptr [rbp-248], 0
  jne .L636
  .L628x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L637
  .L636:
  call rt_trap_impossible
  .L637:
  .L629:
  jmp .L625
  .L624:
  cmp qword ptr [rbp-184], 0
  jne .L638
  .L624x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L639
  .L638:
  call rt_trap_impossible
  .L639:
  .L625:
  jmp .L621
  .L620:
  lea rax, [rip + rt_zero_ctor]
  .L621:
  jmp .L619
  .L618:
  lea rax, [rip + rt_zero_ctor]
  .L619:
  jmp .L617
  .L616:
  lea rax, [rip + rt_zero_ctor]
  .L617:
  jmp .L615
  .L614:
  lea rax, [rip + rt_zero_ctor]
  .L615:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_argAt
vuna_Vunac_x46_Core_x46_Eval_x46_argAt:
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
  .L640:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L641
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test rbx, rbx
  jg .L643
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
  jmp .L644
  .L643:
  sub rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L640
  .L644:
  jmp .L642
  .L641:
  cmp qword ptr [rbp-40], 0
  jne .L645
  .L641x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L646
  .L645:
  call rt_trap_impossible
  .L646:
  .L642:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_evalProjFuel
vuna_Vunac_x46_Core_x46_Eval_x46_evalProjFuel:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov rbx, r8
  mov r12, r9
  .L647:
  mov rax, [rbp-16]
  test rax, rax
  jg .L648
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rbx
  mov qword ptr [rbp-96], r12
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-64]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-104]
  mov qword ptr [rdx+32], rax
  mov rax, r12
  mov rdx, [rbp-104]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  jmp .L649
  .L648:
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 6
  jne .L650
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdi, rbx
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_argAt
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L652
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  jmp .L653
  .L652:
  cmp qword ptr [rbp-152], 0
  jne .L654
  .L652x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-184], rax
  mov qword ptr [rbp-192], rbx
  mov qword ptr [rbp-200], r12
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-168]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-208]
  mov qword ptr [rdx+32], rax
  mov rax, r12
  mov rdx, [rbp-208]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  jmp .L655
  .L654:
  call rt_trap_impossible
  .L655:
  .L653:
  jmp .L651
  .L650:
  mov rax, [rbp-24]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-232], rax
  mov qword ptr [rbp-240], rbx
  mov qword ptr [rbp-248], r12
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-216]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-256]
  mov qword ptr [rdx+32], rax
  mov rax, r12
  mov rdx, [rbp-256]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  .L651:
  .L649:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_evalFuel
vuna_Vunac_x46_Core_x46_Eval_x46_evalFuel:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 1488
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1488], 0
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rbp-1288], 0
  mov qword ptr [rbp-1240], 0
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L656:
  test r12, r12
  jg .L657
  .L656x:
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_levelZero]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  jmp .L658
  .L657:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L659
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-80]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_lookupEnv
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L661
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  jmp .L662
  .L661:
  cmp qword ptr [rbp-104], 0
  jne .L663
  .L661x:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-80]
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
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L664
  .L663:
  call rt_trap_impossible
  .L664:
  .L662:
  jmp .L660
  .L659:
  cmp rbx, 1
  jne .L665
  .L659x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-176]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L666
  .L665:
  cmp rbx, 2
  jne .L667
  .L665x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + rt_zero_ctor]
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
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  jmp .L668
  .L667:
  cmp rbx, 3
  jne .L669
  .L667x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  jmp .L670
  .L669:
  cmp rbx, 4
  jne .L671
  .L669x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-328], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-336]
  mov rsi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, rax
  mov qword ptr [rbp-352], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_evalFuel
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-392], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-400], 0
  jmp .L672
  .L671:
  cmp rbx, 5
  jne .L673
  .L671x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-488], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-496], 0
  jmp .L674
  .L673:
  cmp rbx, 6
  jne .L675
  .L673x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-512], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-536], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-544]
  mov rsi, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, rax
  mov qword ptr [rbp-560], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_evalFuel
  mov qword ptr [rbp-568], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-576]
  mov rsi, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, rax
  mov qword ptr [rbp-592], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_evalFuel
  mov qword ptr [rbp-600], rax
  mov rdi, [rbp-536]
  mov rsi, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_applyValueFuel
  .L675:
  cmp rbx, 7
  jne .L677
  .L675x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-608], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-624], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-648], rax
  mov rdi, [rbp-632]
  mov rsi, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rdx, rax
  mov qword ptr [rbp-648], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_evalArgTermsFuel
  mov qword ptr [rbp-656], rax
  mov rdi, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_evalConValue
  .L677:
  cmp rbx, 8
  jne .L679
  .L677x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-664], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-680], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-688]
  mov rsi, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rdx, rax
  mov qword ptr [rbp-704], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_evalArgTermsFuel
  mov qword ptr [rbp-712], rax
  mov rdi, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_evalConValue
  .L679:
  cmp rbx, 17
  jne .L681
  .L679x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-720], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-736], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-760], rax
  mov rdi, [rbp-744]
  mov rsi, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rdx, rax
  mov qword ptr [rbp-760], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_evalArgTermsFuel
  mov qword ptr [rbp-768], rax
  call rt_alloc32
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov rdx, [rbp-776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rdx, [rbp-776]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-784], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rdx, [rbp-792]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-792], 0
  jmp .L682
  .L681:
  cmp rbx, 9
  jne .L683
  .L681x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-800], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-808], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-816], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-832], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-824]
  mov rsi, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rdx, rax
  mov qword ptr [rbp-840], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_evalFuel
  mov qword ptr [rbp-848], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-808]
  mov qword ptr [rbp-808], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_evalAlts
  mov qword ptr [rbp-856], rax
  mov rdi, [rbp-816]
  mov rsi, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_evalCaseFuel
  .L683:
  cmp rbx, 10
  jne .L685
  .L683x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-864], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-872], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov qword ptr [rbp-880], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov qword ptr [rbp-888], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-896], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-904], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov qword ptr [rbp-928], rax
  mov rdi, [rbp-912]
  mov rsi, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rdx, rax
  mov qword ptr [rbp-928], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_evalFuel
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-960], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-968], rax
  mov rdi, [rbp-904]
  mov rsi, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rdx, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rcx, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov r8, [rbp-960]
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_evalProjFuel
  .L685:
  cmp rbx, 11
  jne .L687
  .L685x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-976], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-984], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov qword ptr [rbp-992], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1008], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1016], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-1040], rax
  mov rdi, [rbp-1024]
  mov rsi, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov rdx, rax
  mov qword ptr [rbp-1040], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_evalFuel
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov qword ptr [rbp-1056], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_binderOfPair_1]
  mov qword ptr [rbp-1064], rax
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-1072], rax
  mov rdi, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rsi, rax
  mov qword ptr [rbp-1072], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rbp-1088], rax
  call rt_alloc32
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov rdx, [rbp-1096]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1112], rax
  mov rdx, [rbp-1104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1120], rax
  mov rdx, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1128], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov qword ptr [rbp-1136], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_binderPair_1]
  mov qword ptr [rbp-1144], rax
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov qword ptr [rbp-1152], rax
  mov rdi, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov rsi, rax
  mov qword ptr [rbp-1152], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1168], rax
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov qword ptr [rbp-1176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1184], rax
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov rdx, [rbp-1184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov rdx, [rbp-1184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1192], rax
  call rt_alloc32
  mov qword ptr [rbp-1200], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov rdx, [rbp-1200]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1208], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1216], rax
  call rt_alloc32
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov rdx, [rbp-1224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov rdx, [rbp-1224]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1232], rax
  mov rdi, [rbp-1016]
  mov rsi, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_evalCaseFuel
  .L687:
  cmp rbx, 12
  jne .L689
  .L687x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-1248]
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1256], 0
  jmp .L690
  .L689:
  cmp rbx, 18
  jne .L691
  .L689x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1264], rax
  test rax, rax
  jg .L693
  mov rax, 0
  jmp .L694
  .L693:
  mov rdi, [rbp-1264]
  mov rsi, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax]
  call rt_ge_int
  test rax, rax
  je .L695
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax]
  jmp .L696
  .L695:
  mov rax, [rbp-1264]
  .L696:
  .L694:
  mov qword ptr [rbp-1272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov rdx, [rbp-1280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1280], 0
  jmp .L692
  .L691:
  cmp rbx, 13
  jne .L697
  .L691x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1304], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov rdx, [rbp-1304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1304], 0
  jmp .L698
  .L697:
  cmp rbx, 16
  jne .L699
  .L697x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1312], rax
  mov rdi, rax
  mov qword ptr [rbp-1312], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_floatOfRaw
  mov qword ptr [rbp-1320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1328], 0
  jmp .L700
  .L699:
  cmp rbx, 14
  jne .L701
  .L699x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1352], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-1344]
  mov rdx, [rbp-1352]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1352], 0
  jmp .L702
  .L701:
  cmp rbx, 15
  jne .L703
  .L701x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1360], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1368], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1376], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1384], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1392], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1400], rax
  mov rax, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov qword ptr [rbp-1408], rax
  mov rdi, [rbp-1392]
  mov rsi, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov rdx, rax
  mov qword ptr [rbp-1408], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_evalFuel
  mov qword ptr [rbp-1416], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1424], rax
  mov rax, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov qword ptr [rbp-1432], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1440], rax
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov rdx, [rbp-1440]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov rdx, [rbp-1440]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1440], 0
  mov qword ptr [rbp-1448], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1456], rax
  mov rax, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rbp-1464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1472], rax
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov rdx, [rbp-1472]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1472], 0
  mov qword ptr [rbp-1480], rax
  mov rdi, [rbp-1384]
  mov rsi, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov rdx, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_evalIfFuel
  .L703:
  call rt_trap_impossible
  .L704:
  .L702:
  .L700:
  .L698:
  .L692:
  .L690:
  .L688:
  .L686:
  .L684:
  .L682:
  .L680:
  .L678:
  .L676:
  .L674:
  .L672:
  .L670:
  .L668:
  .L666:
  .L660:
  .L658:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_evalArgTermsFuel
vuna_Vunac_x46_Core_x46_Eval_x46_evalArgTermsFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L705:
  mov rax, [rbp-16]
  test rax, rax
  jg .L706
  lea rax, [rip + rt_zero_ctor]
  jmp .L707
  .L706:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L708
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
  mov rdi, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_evalFuelMax]
  mov rsi, [rbp-24]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_evalFuel
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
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
  call vuna_Vunac_x46_Core_x46_Eval_x46_evalArgTermsFuel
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
  jmp .L709
  .L708:
  cmp qword ptr [rbp-48], 0
  jne .L710
  .L708x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L711
  .L710:
  call rt_trap_impossible
  .L711:
  .L709:
  .L707:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_evalCaseFuel
vuna_Vunac_x46_Core_x46_Eval_x46_evalCaseFuel:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L712:
  test r12, r12
  jg .L713
  .L712x:
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_levelZero]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  jmp .L714
  .L713:
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 6
  jne .L715
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_applyCaseAltFuel
  .L715:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Core_x46_NatView_x46_natView
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 2
  jne .L717
  lea rax, [rip + rt_zero_ctor]
  jmp .L718
  .L717:
  cmp rbx, 1
  jne .L719
  .L717x:
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + rt_zero_ctor]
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
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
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
  mov qword ptr [rbp-200], 0
  jmp .L720
  .L719:
  test rbx, rbx
  jne .L721
  .L719x:
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + rt_zero_ctor]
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
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  jmp .L722
  .L721:
  call rt_trap_impossible
  .L722:
  .L720:
  .L718:
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 0
  jne .L723
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  jmp .L724
  .L723:
  cmp qword ptr [rbp-264], 1
  jne .L725
  .L723x:
  mov rdx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-328]
  mov rsi, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rcx, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_applyCaseAltScrutFuel
  .L725:
  call rt_trap_impossible
  .L726:
  .L724:
  .L716:
  .L714:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_applyCaseAltFuel
vuna_Vunac_x46_Core_x46_Eval_x46_applyCaseAltFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 464
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L727:
  mov rax, [rbp-16]
  test rax, rax
  jg .L728
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_levelZero]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  jmp .L729
  .L728:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L730
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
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
  mov qword ptr [rbp-104], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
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
  jmp .L731
  .L730:
  cmp qword ptr [rbp-72], 1
  jne .L732
  .L730x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rbp-144], 0
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, rax
  mov qword ptr [rbp-160], 0
  call rt_str_eq
  test rax, rax
  je .L734
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_evalFuelMax]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-208], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, rax
  mov qword ptr [rbp-216], 0
  call vuna_Base_x46_Data_x46_List_x46_reverseOnto
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, rax
  mov qword ptr [rbp-232], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_evalFuel
  .L734:
  mov rax, [rbp-128]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rbp-256], 0
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rsi, rax
  mov qword ptr [rbp-272], 0
  call rt_str_eq
  test rax, rax
  je .L736
  mov rax, [rbp-128]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_evalFuelMax]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rbp-320], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  cmp qword ptr [rbp-336], 0
  jne .L738
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  jmp .L739
  .L738:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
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
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L739:
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-312]
  mov rsi, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_evalFuel
  .L736:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-408]
  mov rsi, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rcx, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_applyCaseAltScrutFuel
  .L732:
  call rt_trap_impossible
  .L733:
  .L731:
  .L729:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_applyCaseAltScrutFuel
vuna_Vunac_x46_Core_x46_Eval_x46_applyCaseAltScrutFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L740:
  test rbx, rbx
  jg .L741
  .L740x:
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_levelZero]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  jmp .L742
  .L741:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L743
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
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
  jmp .L744
  .L743:
  cmp qword ptr [rbp-80], 1
  jne .L745
  .L743x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L747
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_evalFuelMax]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-192], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rsi, rax
  mov qword ptr [rbp-200], 0
  call vuna_Base_x46_Data_x46_List_x46_reverseOnto
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, rax
  mov qword ptr [rbp-216], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_evalFuel
  .L747:
  mov rax, [rbp-112]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L749
  mov rax, [rbp-112]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rbp-264], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_evalFuelMax]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rbp-304], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  cmp qword ptr [rbp-320], 0
  jne .L751
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  jmp .L752
  .L751:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L752:
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-296]
  mov rsi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_evalFuel
  .L749:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-48], rax
  jmp .L740
  .L745:
  call rt_trap_impossible
  .L746:
  .L744:
  .L742:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_evalIfFuel
vuna_Vunac_x46_Core_x46_Eval_x46_evalIfFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L753:
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 11
  jne .L754
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  test rax, rax
  je .L756
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L757
  .L756:
  mov rax, [rbp-40]
  .L757:
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_evalClosureFuel
  .L754:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-104], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L755:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_evalClosureFuel
vuna_Vunac_x46_Core_x46_Eval_x46_evalClosureFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L758:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_evalFuel
.globl vuna_Vunac_x46_Core_x46_Eval_x46_applyValueFuel
vuna_Vunac_x46_Core_x46_Eval_x46_applyValueFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1216
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rbp-1128], 0
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L759:
  test rbx, rbx
  jg .L760
  .L759x:
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_levelZero]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  jmp .L761
  .L760:
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 13
  jne .L762
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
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
  jmp .L763
  .L762:
  cmp qword ptr [rbp-64], 12
  jne .L764
  .L762x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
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
  jmp .L765
  .L764:
  cmp qword ptr [rbp-64], 11
  jne .L766
  .L764x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L767
  .L766:
  cmp qword ptr [rbp-64], 10
  jne .L768
  .L766x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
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
  jmp .L769
  .L768:
  cmp qword ptr [rbp-64], 14
  jne .L770
  .L768x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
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
  jmp .L771
  .L770:
  cmp qword ptr [rbp-64], 9
  jne .L772
  .L770x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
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
  jmp .L773
  .L772:
  cmp qword ptr [rbp-64], 8
  jne .L774
  .L772x:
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
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-336], 0
  jmp .L775
  .L774:
  cmp qword ptr [rbp-64], 7
  jne .L776
  .L774x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  jmp .L777
  .L776:
  cmp qword ptr [rbp-64], 6
  jne .L778
  .L776x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-408], rax
  cmp qword ptr [rbp-408], 0
  jne .L780
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  test rax, rax
  je .L782
  mov rax, [rbp-32]
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-424], rax
  cmp qword ptr [rbp-424], 14
  jne .L784
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov qword ptr [rbp-440], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax]
  mov rsi, 1
  call rt_sub
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-440]
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L786
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax]
  jmp .L787
  .L786:
  mov rax, [rbp-432]
  add rax, 1
  shl rax, 1
  sar rax, 1
  .L787:
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-464], 0
  jmp .L785
  .L784:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L785:
  jmp .L783
  .L782:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L783:
  jmp .L781
  .L780:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L781:
  jmp .L779
  .L778:
  cmp qword ptr [rbp-64], 5
  jne .L788
  .L778x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-568], rax
  call rt_alloc32
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rdx, [rbp-576]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-576], 0
  jmp .L789
  .L788:
  cmp qword ptr [rbp-64], 1
  jne .L790
  .L788x:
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
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rdx, [rbp-640]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-640], 0
  jmp .L791
  .L790:
  cmp qword ptr [rbp-64], 0
  jne .L792
  .L790x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-664], rax
  call rt_alloc32
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rdx, [rbp-672]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-672], 0
  jmp .L793
  .L792:
  cmp qword ptr [rbp-64], 4
  jne .L794
  .L792x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-680], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-712], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-720], rax
  call rt_alloc32
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rdx, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdx, [rbp-728]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rsi, rax
  mov qword ptr [rbp-736], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-744], rax
  call rt_alloc32
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-696]
  mov rdx, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rdx, [rbp-752]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-752], 0
  jmp .L795
  .L794:
  cmp qword ptr [rbp-64], 3
  jne .L796
  .L794x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-760], rax
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-776], rax
  cmp qword ptr [rbp-776], 1
  jne .L798
  mov rdx, [rbp-768]
  mov rax, [rdx+8]
  mov qword ptr [rbp-784], rax
  mov rdx, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-808], rax
  cmp qword ptr [rbp-808], 1
  jne .L800
  mov rdx, [rbp-800]
  mov rax, [rdx+8]
  mov qword ptr [rbp-816], rax
  mov rdx, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-840], rax
  cmp qword ptr [rbp-840], 0
  jne .L802
  mov rdi, [rbp-784]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_primEraseName]
  call rt_str_eq
  test rax, rax
  je .L804
  sub rbx, 1
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L759
  .L804:
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-856], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-864], rax
  call rt_alloc32
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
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
  call rt_alloc32
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-904], rax
  mov rdi, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rsi, rax
  mov qword ptr [rbp-904], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_spineAppend
  mov qword ptr [rbp-912], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov rdx, [rbp-920]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L805:
  jmp .L803
  .L802:
  mov rdi, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_spineAppend
  mov qword ptr [rbp-928], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rdx, [rbp-936]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L803:
  jmp .L801
  .L800:
  cmp qword ptr [rbp-808], 0
  jne .L806
  .L800x:
  mov rdi, [rbp-784]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_primEraseName]
  call rt_str_eq
  test rax, rax
  je .L808
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L809
  .L808:
  mov rdi, [rbp-784]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  test rax, rax
  je .L810
  mov rax, [rbp-32]
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-952], rax
  cmp qword ptr [rbp-952], 14
  jne .L812
  mov rdx, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-960], rax
  mov qword ptr [rbp-968], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax]
  mov rsi, 1
  call rt_sub
  mov qword ptr [rbp-976], rax
  mov rdi, [rbp-968]
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L814
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax]
  jmp .L815
  .L814:
  mov rax, [rbp-960]
  add rax, 1
  shl rax, 1
  sar rax, 1
  .L815:
  mov qword ptr [rbp-984], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rdx, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-992], 0
  jmp .L813
  .L812:
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-1000], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1008], rax
  call rt_alloc32
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1032], rax
  mov rdi, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov rsi, rax
  mov qword ptr [rbp-1032], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_spineAppend
  mov qword ptr [rbp-1040], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L813:
  jmp .L811
  .L810:
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-1056], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1064], rax
  call rt_alloc32
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1088], rax
  mov rdi, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov rsi, rax
  mov qword ptr [rbp-1088], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_spineAppend
  mov qword ptr [rbp-1096], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L811:
  .L809:
  jmp .L807
  .L806:
  call rt_trap_impossible
  .L807:
  .L801:
  jmp .L799
  .L798:
  mov rdi, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_spineAppend
  mov qword ptr [rbp-1112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L799:
  jmp .L797
  .L796:
  cmp qword ptr [rbp-64], 2
  jne .L816
  .L796x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1160], rax
  mov rdx, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1168], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1176], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1184], rax
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov qword ptr [rbp-1192], rax
  call rt_alloc32
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rbp-1216], rax
  mov rdi, [rbp-1176]
  mov rsi, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_evalFuel
  .L816:
  call rt_trap_impossible
  .L817:
  .L797:
  .L795:
  .L793:
  .L791:
  .L789:
  .L779:
  .L777:
  .L775:
  .L773:
  .L771:
  .L769:
  .L767:
  .L765:
  .L763:
  .L761:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_eval
vuna_Vunac_x46_Core_x46_Eval_x46_eval:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L818:
  mov rdi, 0
  call rt_obs_level
  mov qword ptr [rbp-32], rax
  mov rax, 3
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L819
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-48], rax
  mov rax, 1
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_obs_counter
  jmp .L820
  .L819:
  mov rax, 0
  .L820:
  mov rdi, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_evalFuelMax]
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_evalFuel
.globl vuna_Vunac_x46_Core_x46_Eval_x46_evalClosure
vuna_Vunac_x46_Core_x46_Eval_x46_evalClosure:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L821:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_eval
.globl vuna_Vunac_x46_Core_x46_Eval_x46_applyValue
vuna_Vunac_x46_Core_x46_Eval_x46_applyValue:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L822:
  mov rdi, 128
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_applyValueFuel
.globl vuna_Vunac_x46_Core_x46_Eval_x46_applyClosure
vuna_Vunac_x46_Core_x46_Eval_x46_applyClosure:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L823:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-80], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_eval
.globl vuna_Vunac_x46_Core_x46_Eval_x46_applySpine
vuna_Vunac_x46_Core_x46_Eval_x46_applySpine:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L824:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L825
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, 128
  mov rsi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-48]
  call vuna_Vunac_x46_Core_x46_Eval_x46_applyValueFuel
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-24], rax
  jmp .L824
  .L825:
  cmp qword ptr [rbp-40], 0
  jne .L827
  .L825x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  jmp .L828
  .L827:
  call rt_trap_impossible
  .L828:
  .L826:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_obsReduce
vuna_Vunac_x46_Core_x46_Eval_x46_obsReduce:
  push rbp
  mov rbp, rsp
  sub rsp, 816
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L829:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_obsLevelIntrinsicName]
  call rt_str_eq
  test rax, rax
  je .L830
  mov rax, 0
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-48], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L831
  .L830:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_obsCounterIntrinsicName]
  call rt_str_eq
  test rax, rax
  je .L832
  mov rax, 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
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
  jmp .L833
  .L832:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_obsMarkIntrinsicName]
  call rt_str_eq
  test rax, rax
  je .L834
  mov rax, 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-112], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L835
  .L834:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_obsSpanBeginIntrinsicName]
  call rt_str_eq
  test rax, rax
  je .L836
  mov rax, 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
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
  jmp .L837
  .L836:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_obsSpanEndIntrinsicName]
  call rt_str_eq
  test rax, rax
  je .L838
  mov rax, 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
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
  mov rax, rdx
  jmp .L839
  .L838:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_obsSampleStartIntrinsicName]
  call rt_str_eq
  test rax, rax
  je .L840
  mov rax, 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-208], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L841
  .L840:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_obsSampleStopIntrinsicName]
  call rt_str_eq
  test rax, rax
  je .L842
  mov rax, 0
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-240], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L843
  .L842:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_obsSpanIntrinsicName]
  call rt_str_eq
  test rax, rax
  je .L844
  mov rax, [rbp-24]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 1
  jne .L846
  mov rdx, [rbp-256]
  mov rax, [rdx+8]
  mov rdx, [rbp-256]
  mov rax, [rdx+16]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  cmp qword ptr [rbp-296], 1
  jne .L848
  mov rdx, [rbp-288]
  mov rax, [rdx+8]
  mov rdx, [rbp-288]
  mov rax, [rdx+16]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-328], rax
  cmp qword ptr [rbp-328], 1
  jne .L850
  mov rdx, [rbp-320]
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-320]
  mov rax, [rdx+16]
  mov rax, 128
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-360], rax
  mov rax, 0
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-352]
  mov rsi, [rbp-360]
  mov rdx, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_applyValueFuel
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L851
  .L850:
  mov rax, 0
  mov qword ptr [rbp-408], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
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
  .L851:
  jmp .L849
  .L848:
  mov rax, 0
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-440]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-456], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-456]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L849:
  jmp .L847
  .L846:
  mov rax, 0
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-472]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-488], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-488]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L847:
  jmp .L845
  .L844:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_obsSpanLabIntrinsicName]
  call rt_str_eq
  test rax, rax
  je .L852
  mov rax, [rbp-24]
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-512], rax
  cmp qword ptr [rbp-512], 1
  jne .L854
  mov rdx, [rbp-504]
  mov rax, [rdx+8]
  mov rdx, [rbp-504]
  mov rax, [rdx+16]
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-544], rax
  cmp qword ptr [rbp-544], 1
  jne .L856
  mov rdx, [rbp-536]
  mov rax, [rdx+8]
  mov rdx, [rbp-536]
  mov rax, [rdx+16]
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-576], rax
  cmp qword ptr [rbp-576], 1
  jne .L858
  mov rdx, [rbp-568]
  mov rax, [rdx+8]
  mov rdx, [rbp-568]
  mov rax, [rdx+16]
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-608], rax
  cmp qword ptr [rbp-608], 1
  jne .L860
  mov rdx, [rbp-600]
  mov rax, [rdx+8]
  mov qword ptr [rbp-616], rax
  mov rdx, [rbp-600]
  mov rax, [rdx+16]
  mov rax, 128
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-640], rax
  mov rax, 0
  mov qword ptr [rbp-648], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-648]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-632]
  mov rsi, [rbp-640]
  mov rdx, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_applyValueFuel
  mov qword ptr [rbp-672], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-672]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L861
  .L860:
  mov rax, 0
  mov qword ptr [rbp-688], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-688]
  mov rdx, [rbp-696]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-704], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-704]
  mov rdx, [rbp-712]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L861:
  jmp .L859
  .L858:
  mov rax, 0
  mov qword ptr [rbp-720], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-720]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-736], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-736]
  mov rdx, [rbp-744]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L859:
  jmp .L857
  .L856:
  mov rax, 0
  mov qword ptr [rbp-752], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-752]
  mov rdx, [rbp-760]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-768], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-768]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L857:
  jmp .L855
  .L854:
  mov rax, 0
  mov qword ptr [rbp-784], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-784]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-800], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-800]
  mov rdx, [rbp-808]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L855:
  jmp .L853
  .L852:
  lea rax, [rip + rt_zero_ctor]
  .L853:
  .L845:
  .L843:
  .L841:
  .L839:
  .L837:
  .L835:
  .L833:
  .L831:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_force
vuna_Vunac_x46_Core_x46_Eval_x46_force:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 2096
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-2096], 0
  mov qword ptr [rbp-2088], 0
  mov qword ptr [rbp-2080], 0
  mov qword ptr [rbp-2072], 0
  mov qword ptr [rbp-2064], 0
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
  mov qword ptr [rbp-1848], 0
  mov qword ptr [rbp-1752], 0
  mov qword ptr [rbp-1672], 0
  mov qword ptr [rbp-1664], 0
  mov qword ptr [rbp-1528], 0
  mov qword ptr [rbp-1496], 0
  mov qword ptr [rbp-1488], 0
  mov qword ptr [rbp-1480], 0
  mov qword ptr [rbp-1472], 0
  mov qword ptr [rbp-1464], 0
  mov qword ptr [rbp-1432], 0
  mov qword ptr [rbp-1424], 0
  mov qword ptr [rbp-1280], 0
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rbp-1160], 0
  mov qword ptr [rbp-1128], 0
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-984], 0
  mov qword ptr [rbp-952], 0
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L862:
  test rbx, rbx
  jg .L863
  .L862x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L864
  .L863:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 4
  jne .L865
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_Int]
  mov rsi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rdx, [rbp-64]
  mov rcx, [rbp-88]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L867
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  sub rbx, 1
  mov rdi, [rbp-128]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_applySpine
  mov qword ptr [rbp-40], rax
  jmp .L862
  .L867:
  cmp qword ptr [rbp-120], 0
  jne .L869
  .L867x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L870
  .L869:
  call rt_trap_impossible
  .L870:
  .L868:
  jmp .L866
  .L865:
  cmp qword ptr [rbp-56], 8
  jne .L871
  .L865x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-184]
  mov rdx, [rbp-192]
  mov rcx, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_force
  mov qword ptr [rbp-208], rax
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 6
  jne .L873
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_argAt
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 1
  jne .L875
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  sub rbx, 1
  mov rax, [rbp-264]
  mov qword ptr [rbp-40], rax
  jmp .L862
  .L875:
  cmp qword ptr [rbp-256], 0
  jne .L877
  .L875x:
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-304], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  jmp .L878
  .L877:
  call rt_trap_impossible
  .L878:
  .L876:
  jmp .L874
  .L873:
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-352], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  .L874:
  jmp .L872
  .L871:
  cmp qword ptr [rbp-56], 7
  jne .L879
  .L871x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-392], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-384]
  mov rsi, [rbp-392]
  mov rdx, [rbp-400]
  mov rcx, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_force
  mov qword ptr [rbp-416], rax
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-432], rax
  cmp qword ptr [rbp-432], 6
  jne .L881
  mov rdx, [rbp-424]
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-376]
  mov rax, [rdx]
  mov qword ptr [rbp-464], rax
  cmp qword ptr [rbp-464], 0
  jne .L883
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-472], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-488], 0
  jmp .L884
  .L883:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  sub rbx, 1
  mov rdi, [rbp-376]
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-496], rax
  mov rdi, rax
  call rt_nat_from_int
  mov qword ptr [rbp-504], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-512], rax
  mov rax, 1
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-512]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-528]
  mov rsi, [rbp-536]
  mov rdx, [rbp-544]
  mov rcx, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_applyCaseAltFuel
  mov qword ptr [rbp-40], rax
  jmp .L862
  .L884:
  jmp .L882
  .L881:
  mov rdi, [rbp-416]
  call vuna_Vunac_x46_Core_x46_NatView_x46_natView
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-568], rax
  cmp qword ptr [rbp-568], 2
  jne .L885
  lea rax, [rip + rt_zero_ctor]
  jmp .L886
  .L885:
  cmp qword ptr [rbp-568], 1
  jne .L887
  .L885x:
  mov rdx, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-576], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-592], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-600], rax
  call rt_alloc32
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-592]
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-600]
  mov rdx, [rbp-608]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-616], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-584]
  mov rdx, [rbp-624]
  mov qword ptr [rdx], rax
  mov rax, [rbp-616]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-632], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-632]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L888
  .L887:
  cmp qword ptr [rbp-568], 0
  jne .L889
  .L887x:
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  mov qword ptr [rbp-648], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-656], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-648]
  mov rdx, [rbp-664]
  mov qword ptr [rdx], rax
  mov rax, [rbp-656]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-672], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-672]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L890
  .L889:
  call rt_trap_impossible
  .L890:
  .L888:
  .L886:
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-704], rax
  cmp qword ptr [rbp-704], 0
  jne .L891
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-720], rax
  call rt_alloc32
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rdx, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdx, [rbp-728]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-728], 0
  jmp .L892
  .L891:
  cmp qword ptr [rbp-704], 1
  jne .L893
  .L891x:
  mov rdx, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-752], rax
  mov rdx, [rbp-744]
  mov rax, [rdx+8]
  mov qword ptr [rbp-760], rax
  mov rdx, [rbp-376]
  mov rax, [rdx]
  mov qword ptr [rbp-776], rax
  cmp qword ptr [rbp-776], 0
  jne .L895
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-784], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-792], rax
  call rt_alloc32
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rdx, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rdx, [rbp-800]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-800], 0
  jmp .L896
  .L895:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  sub rbx, 1
  mov rdi, [rbp-376]
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-808], rax
  mov rdi, rax
  call rt_nat_from_int
  mov qword ptr [rbp-816], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-824], rax
  mov rax, 1
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-824]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-840], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-872], rax
  mov rdi, [rbp-840]
  mov rsi, [rbp-848]
  mov rdx, [rbp-856]
  mov rcx, [rbp-864]
  mov r8, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_applyCaseAltScrutFuel
  mov qword ptr [rbp-40], rax
  jmp .L862
  .L896:
  jmp .L894
  .L893:
  call rt_trap_impossible
  .L894:
  .L892:
  .L882:
  jmp .L880
  .L879:
  cmp qword ptr [rbp-56], 5
  jne .L897
  .L879x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-880], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-904], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-920], rax
  mov rdi, [rbp-896]
  mov rsi, [rbp-904]
  mov rdx, [rbp-912]
  mov rcx, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_force
  mov qword ptr [rbp-928], rax
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-944], rax
  cmp qword ptr [rbp-944], 13
  jne .L899
  mov rdx, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rax, [rdx+8]
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-960], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-968], rax
  call rt_alloc32
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov rdx, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rdx, [rbp-976]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-976], 0
  jmp .L900
  .L899:
  cmp qword ptr [rbp-944], 12
  jne .L901
  .L899x:
  mov rdx, [rbp-936]
  mov rax, [rdx+8]
  mov rdx, [rbp-936]
  mov rax, [rdx+16]
  mov rdx, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rax, [rdx+24]
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-1008], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-1016], rax
  call rt_alloc32
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1024], 0
  jmp .L902
  .L901:
  cmp qword ptr [rbp-944], 11
  jne .L903
  .L901x:
  mov rdx, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rax, [rdx+8]
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-1048], rax
  call rt_alloc32
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1056], 0
  jmp .L904
  .L903:
  cmp qword ptr [rbp-944], 10
  jne .L905
  .L903x:
  mov rdx, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rax, [rdx+8]
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-1072], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-1080], rax
  call rt_alloc32
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1088], 0
  jmp .L906
  .L905:
  cmp qword ptr [rbp-944], 14
  jne .L907
  .L905x:
  mov rdx, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rax, [rdx+8]
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-1112], rax
  call rt_alloc32
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1120], 0
  jmp .L908
  .L907:
  cmp qword ptr [rbp-944], 9
  jne .L909
  .L907x:
  mov rdx, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rax, [rdx+8]
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-1136], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-1144], rax
  call rt_alloc32
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1152], 0
  jmp .L910
  .L909:
  cmp qword ptr [rbp-944], 8
  jne .L911
  .L909x:
  mov rdx, [rbp-936]
  mov rax, [rdx+8]
  mov rdx, [rbp-936]
  mov rax, [rdx+16]
  mov rdx, [rbp-936]
  mov rax, [rdx+24]
  mov rdx, [rbp-936]
  mov rax, [rdx+32]
  mov rdx, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rax, [rdx+40]
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-1200], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-1208], rax
  call rt_alloc32
  mov qword ptr [rbp-1216], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1216], 0
  jmp .L912
  .L911:
  cmp qword ptr [rbp-944], 7
  jne .L913
  .L911x:
  mov rdx, [rbp-936]
  mov rax, [rdx+8]
  mov rdx, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rax, [rdx+16]
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-1240], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-1248], rax
  call rt_alloc32
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1256], 0
  jmp .L914
  .L913:
  cmp qword ptr [rbp-944], 6
  jne .L915
  .L913x:
  mov rdx, [rbp-936]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1264], rax
  mov rdx, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-1288], rax
  cmp qword ptr [rbp-1288], 0
  jne .L917
  mov rdi, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  test rax, rax
  je .L919
  mov rax, [rbp-888]
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1304], rax
  cmp qword ptr [rbp-1304], 14
  jne .L921
  mov rdx, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1312], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  sub rbx, 1
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1320], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax]
  mov rsi, 1
  call rt_sub
  mov qword ptr [rbp-1328], rax
  mov rdi, [rbp-1320]
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L923
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax]
  jmp .L924
  .L923:
  mov rax, [rbp-1312]
  add rax, 1
  shl rax, 1
  sar rax, 1
  .L924:
  mov qword ptr [rbp-1336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1344], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1336]
  mov rdx, [rbp-1344]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-40], rdx
  jmp .L862
  .L921:
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-1352], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-1360], rax
  call rt_alloc32
  mov qword ptr [rbp-1368], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov rdx, [rbp-1368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov rdx, [rbp-1368]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L922:
  jmp .L920
  .L919:
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-1376], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-1384], rax
  call rt_alloc32
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L920:
  jmp .L918
  .L917:
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-1400], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-1408], rax
  call rt_alloc32
  mov qword ptr [rbp-1416], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov rdx, [rbp-1416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov rdx, [rbp-1416]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L918:
  jmp .L916
  .L915:
  cmp qword ptr [rbp-944], 5
  jne .L925
  .L915x:
  mov rdx, [rbp-936]
  mov rax, [rdx+8]
  mov rdx, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rax, [rdx+16]
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-1440], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-1448], rax
  call rt_alloc32
  mov qword ptr [rbp-1456], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov rdx, [rbp-1456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov rdx, [rbp-1456]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1456], 0
  jmp .L926
  .L925:
  cmp qword ptr [rbp-944], 1
  jne .L927
  .L925x:
  mov rdx, [rbp-936]
  mov rax, [rdx+8]
  mov rdx, [rbp-936]
  mov rax, [rdx+16]
  mov rdx, [rbp-936]
  mov rax, [rdx+24]
  mov rdx, [rbp-936]
  mov rax, [rdx+32]
  mov rdx, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rax, [rdx+40]
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-1504], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-1512], rax
  call rt_alloc32
  mov qword ptr [rbp-1520], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov rdx, [rbp-1520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1512]
  mov qword ptr [rbp-1512], 0
  mov rdx, [rbp-1520]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1520], 0
  jmp .L928
  .L927:
  cmp qword ptr [rbp-944], 0
  jne .L929
  .L927x:
  mov rdx, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rax, [rdx+8]
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-1536], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-1544], rax
  call rt_alloc32
  mov qword ptr [rbp-1552], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov rdx, [rbp-1552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1544]
  mov qword ptr [rbp-1544], 0
  mov rdx, [rbp-1552]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1552], 0
  jmp .L930
  .L929:
  cmp qword ptr [rbp-944], 3
  jne .L931
  .L929x:
  mov rdx, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1560], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  sub rbx, 1
  mov rdi, [rbp-1560]
  mov rsi, [rbp-888]
  mov qword ptr [rbp-888], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_spineAppend
  mov qword ptr [rbp-1568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1576], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-1568]
  mov rdx, [rbp-1576]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-40], rdx
  jmp .L862
  .L931:
  cmp qword ptr [rbp-944], 4
  jne .L933
  .L931x:
  mov rdx, [rbp-936]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1584], rax
  mov rdx, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1592], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  sub rbx, 1
  mov rax, [rbp-1584]
  mov qword ptr [rbp-1600], rax
  mov rax, [rbp-1592]
  mov qword ptr [rbp-1608], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-1616], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1624], rax
  call rt_alloc32
  mov qword ptr [rbp-1632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1616]
  mov rdx, [rbp-1632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1624]
  mov rdx, [rbp-1632]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1640], rax
  mov rdi, [rbp-1608]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-1648], rax
  call rt_alloc32
  mov qword ptr [rbp-1656], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-1600]
  mov rdx, [rbp-1656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1648]
  mov rdx, [rbp-1656]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  jmp .L862
  .L933:
  cmp qword ptr [rbp-944], 2
  jne .L935
  .L933x:
  mov rdx, [rbp-936]
  mov rax, [rdx+8]
  mov rdx, [rbp-936]
  mov rax, [rdx+16]
  mov rdx, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1680], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  sub rbx, 1
  mov rax, [rbp-1680]
  mov qword ptr [rbp-1688], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1696], rax
  mov rdx, [rbp-1688]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1704], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-1712], rax
  mov rax, [rbp-1696]
  mov qword ptr [rbp-1720], rax
  call rt_alloc32
  mov qword ptr [rbp-1728], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1712]
  mov rdx, [rbp-1728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1720]
  mov rdx, [rbp-1728]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1736], rdx
  mov rax, [rbp-1704]
  mov qword ptr [rbp-1744], rax
  mov rdi, [rbp-1736]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-40], rax
  jmp .L862
  .L935:
  call rt_trap_impossible
  .L936:
  .L934:
  .L932:
  .L930:
  .L928:
  .L926:
  .L916:
  .L914:
  .L912:
  .L910:
  .L908:
  .L906:
  .L904:
  .L902:
  .L900:
  jmp .L898
  .L897:
  cmp qword ptr [rbp-56], 3
  jne .L937
  .L897x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1760], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1768], rax
  cmp qword ptr [rbp-1768], 1
  jne .L939
  mov rdx, [rbp-1760]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1776], rax
  mov rdx, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1784], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov rsi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rdx, [rbp-1776]
  mov rcx, [rbp-16]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-1792], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1800], rax
  cmp qword ptr [rbp-1800], 1
  jne .L941
  mov rdx, [rbp-1792]
  mov qword ptr [rbp-1792], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1808], rax
  mov rdi, 0
  call rt_obs_level
  mov qword ptr [rbp-1816], rax
  mov rax, 3
  mov qword ptr [rbp-1824], rax
  mov rdi, [rbp-1816]
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L943
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-1832], rax
  mov rax, 1
  mov qword ptr [rbp-1840], rax
  mov rdi, [rbp-1832]
  mov rsi, rax
  call rt_obs_counter
  jmp .L944
  .L943:
  mov rax, 0
  .L944:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  sub rbx, 1
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1856], rax
  mov rax, [rbp-1808]
  mov qword ptr [rbp-1808], 0
  mov qword ptr [rbp-1864], rax
  mov rdi, [rbp-1856]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-1872], rax
  mov rax, [rbp-1784]
  mov qword ptr [rbp-1784], 0
  mov qword ptr [rbp-1880], rax
  mov rdi, [rbp-1872]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_applySpine
  mov qword ptr [rbp-40], rax
  jmp .L862
  .L941:
  cmp qword ptr [rbp-1800], 0
  jne .L945
  .L941x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-1888], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1896], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1904], rax
  mov rax, [rbp-1776]
  mov qword ptr [rbp-1912], rax
  mov rax, [rbp-1784]
  mov qword ptr [rbp-1784], 0
  mov qword ptr [rbp-1920], rax
  mov rdi, [rbp-1888]
  mov rsi, [rbp-1896]
  mov rdx, [rbp-1904]
  mov rcx, [rbp-1912]
  mov r8, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_primReduce
  mov qword ptr [rbp-1928], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1936], rax
  cmp qword ptr [rbp-1936], 1
  jne .L947
  mov rdx, [rbp-1928]
  mov qword ptr [rbp-1928], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1944], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  sub rbx, 1
  mov rax, [rbp-1944]
  mov qword ptr [rbp-40], rax
  jmp .L862
  .L947:
  cmp qword ptr [rbp-1936], 0
  jne .L949
  .L947x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L950
  .L949:
  call rt_trap_impossible
  .L950:
  .L948:
  jmp .L946
  .L945:
  call rt_trap_impossible
  .L946:
  .L942:
  jmp .L940
  .L939:
  mov rax, [rbp-40]
  .L940:
  jmp .L938
  .L937:
  cmp qword ptr [rbp-56], 0
  jne .L951
  .L937x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L952
  .L951:
  cmp qword ptr [rbp-56], 1
  jne .L953
  .L951x:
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
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L954
  .L953:
  cmp qword ptr [rbp-56], 2
  jne .L955
  .L953x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L956
  .L955:
  cmp qword ptr [rbp-56], 6
  jne .L957
  .L955x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L958
  .L957:
  cmp qword ptr [rbp-56], 9
  jne .L959
  .L957x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L960
  .L959:
  cmp qword ptr [rbp-56], 14
  jne .L961
  .L959x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L962
  .L961:
  cmp qword ptr [rbp-56], 10
  jne .L963
  .L961x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L964
  .L963:
  cmp qword ptr [rbp-56], 11
  jne .L965
  .L963x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L966
  .L965:
  cmp qword ptr [rbp-56], 12
  jne .L967
  .L965x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L968
  .L967:
  cmp qword ptr [rbp-56], 13
  jne .L969
  .L967x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L970
  .L969:
  call rt_trap_impossible
  .L970:
  .L968:
  .L966:
  .L964:
  .L962:
  .L960:
  .L958:
  .L956:
  .L954:
  .L952:
  .L938:
  .L898:
  .L880:
  .L872:
  .L866:
  .L864:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_rowRemReduce
vuna_Vunac_x46_Core_x46_Eval_x46_rowRemReduce:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 496
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L971:
  test rbx, rbx
  jg .L972
  .L971x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L973
  .L972:
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Core_x46_Eval_x46_isHostLabel
  test rax, rax
  je .L974
  lea rax, [rip + rt_zero_ctor]
  jmp .L975
  .L974:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov rcx, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_force
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 6
  jne .L976
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L978
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 1
  jne .L980
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-112]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effRowConsCtor]
  call rt_str_eq
  test rax, rax
  je .L982
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, rax
  mov qword ptr [rbp-208], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_valueEqFuel
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 0
  jne .L984
  lea rax, [rip + rt_zero_ctor]
  jmp .L985
  .L984:
  cmp qword ptr [rbp-232], 1
  jne .L986
  .L984x:
  mov rdx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+8]
  test rax, rax
  je .L988
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  jmp .L989
  .L988:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-272], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rsi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov rcx, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov r8, rax
  mov qword ptr [rbp-296], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_rowRemReduce
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  cmp qword ptr [rbp-312], 1
  jne .L990
  mov rdx, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-344], rax
  lea rax, [rip + rt_zero_ctor]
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
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-408], 0
  jmp .L991
  .L990:
  cmp qword ptr [rbp-312], 0
  jne .L992
  .L990x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L993
  .L992:
  call rt_trap_impossible
  .L993:
  .L991:
  .L989:
  jmp .L987
  .L986:
  call rt_trap_impossible
  .L987:
  .L985:
  jmp .L983
  .L982:
  lea rax, [rip + rt_zero_ctor]
  .L983:
  jmp .L981
  .L980:
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effRowNilCtor]
  call rt_str_eq
  test rax, rax
  je .L994
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effRowNilCtor]
  mov qword ptr [rbp-416], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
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
  jmp .L995
  .L994:
  lea rax, [rip + rt_zero_ctor]
  .L995:
  .L981:
  jmp .L979
  .L978:
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effRowNilCtor]
  call rt_str_eq
  test rax, rax
  je .L996
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effRowNilCtor]
  mov qword ptr [rbp-456], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-472]
  mov qword ptr [rdx+16], rax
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
  jmp .L997
  .L996:
  lea rax, [rip + rt_zero_ctor]
  .L997:
  .L979:
  jmp .L977
  .L976:
  lea rax, [rip + rt_zero_ctor]
  .L977:
  .L975:
  .L973:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_appendReduce
vuna_Vunac_x46_Core_x46_Eval_x46_appendReduce:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 528
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L998:
  test rbx, rbx
  jg .L999
  .L998x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1000
  .L999:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov rcx, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_force
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 6
  jne .L1001
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effRowNilCtor]
  call rt_str_eq
  test rax, rax
  je .L1003
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-128], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov rcx, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_force
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L1004
  .L1003:
  mov rdi, [rbp-104]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effRowConsCtor]
  call rt_str_eq
  test rax, rax
  je .L1005
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L1007
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 1
  jne .L1009
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-240], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rsi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov rcx, rax
  mov qword ptr [rbp-256], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_force
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 6
  jne .L1011
  mov rdx, [rbp-264]
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effRowNilCtor]
  call rt_str_eq
  test rax, rax
  je .L1013
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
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
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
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
  jmp .L1014
  .L1013:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-392], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rsi, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-400]
  mov rcx, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov r8, rax
  mov qword ptr [rbp-416], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_appendReduce
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-432], rax
  cmp qword ptr [rbp-432], 1
  jne .L1015
  mov rdx, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-464], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-488], rax
  call rt_alloc32
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-528], 0
  jmp .L1016
  .L1015:
  cmp qword ptr [rbp-432], 0
  jne .L1017
  .L1015x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1018
  .L1017:
  call rt_trap_impossible
  .L1018:
  .L1016:
  .L1014:
  jmp .L1012
  .L1011:
  lea rax, [rip + rt_zero_ctor]
  .L1012:
  jmp .L1010
  .L1009:
  lea rax, [rip + rt_zero_ctor]
  .L1010:
  jmp .L1008
  .L1007:
  lea rax, [rip + rt_zero_ctor]
  .L1008:
  jmp .L1006
  .L1005:
  lea rax, [rip + rt_zero_ctor]
  .L1006:
  .L1004:
  jmp .L1002
  .L1001:
  lea rax, [rip + rt_zero_ctor]
  .L1002:
  .L1000:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1062
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1062:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov rax, rdx
  mov qword ptr [rbp-24], rax
  xor rax, rax
  mov r11, rsi
  mov r10, [rbp-24]
  cmp r11, r10
  setge al
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1073
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1073:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov rsi, rax
  xor rax, rax
  test rsi, rsi
  setg al
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1076
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1076:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov rsi, rax
  xor rax, rax
  test rsi, rsi
  setge al
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1079
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1079:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, rsi
  mov qword ptr [rbp-16], 0
  mov rsi, rdx
  mov qword ptr [rbp-24], 0
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1082
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1082:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  test rax, rax
  je .L1083
  mov rax, rdx
  jmp .L1084
  .L1083:
  mov rax, 0
  .L1084:
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1087
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1087:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  test rax, rax
  je .L1088
  mov rax, 1
  jmp .L1089
  .L1088:
  mov rax, [rbp-24]
  .L1089:
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1092
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1092:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call rt_str_from_int
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1095
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1095:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov rax, [rax]
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1098
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1098:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  mov qword ptr [rbp-16], 0
  call rt_strUnpack
  mov qword ptr [rbp-24], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_strHashChars
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1101
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1101:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  mov qword ptr [rbp-16], 0
  call rt_strUnpack
  mov qword ptr [rbp-24], rax
  mov rax, 2166136261
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Intrinsics_x46_dispatchIdChars
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1108
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1108:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-24], rax
  mov rdi, rsi
  mov qword ptr [rbp-16], 0
  call rt_strUnpack
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_showCoreChars
  mov rsi, rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_str_concat
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_3]
  mov rsi, rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_str_concat
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1111
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1111:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov qword ptr [rbp-32], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax]
  mov rsi, rdx
  call rt_sub
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L1112
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax]
  jmp .L1113
  .L1112:
  mov rax, [rbp-16]
  mov r11, [rbp-24]
  add rax, r11
  shl rax, 1
  sar rax, 1
  .L1113:
  mov qword ptr [rbp-48], rax
  test rax, rax
  jg .L1114
  mov rax, 0
  jmp .L1115
  .L1114:
  mov rdi, [rbp-48]
  mov rsi, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax]
  call rt_ge_int
  test rax, rax
  je .L1116
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax]
  jmp .L1117
  .L1116:
  mov rax, [rbp-48]
  .L1117:
  .L1115:
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1120
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1120:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  cmp rax, [rbp-24]
  jg .L1121
  mov rax, 0
  jmp .L1122
  .L1121:
  mov rax, [rbp-16]
  mov r11, [rbp-24]
  sub rax, r11
  shl rax, 1
  sar rax, 1
  .L1122:
  mov qword ptr [rbp-32], rax
  test rax, rax
  jg .L1123
  mov rax, 0
  jmp .L1124
  .L1123:
  mov rdi, [rbp-32]
  mov rsi, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax]
  call rt_ge_int
  test rax, rax
  je .L1125
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax]
  jmp .L1126
  .L1125:
  mov rax, [rbp-32]
  .L1126:
  .L1124:
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1129
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1129:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, rsi
  mov rsi, rdx
  call vuna_Vunac_x46_Core_x46_Eval_x46_natSatMul
  mov qword ptr [rbp-32], rax
  test rax, rax
  jg .L1130
  mov rax, 0
  jmp .L1131
  .L1130:
  mov rdi, [rbp-32]
  mov rsi, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax]
  call rt_ge_int
  test rax, rax
  je .L1132
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax]
  jmp .L1133
  .L1132:
  mov rax, [rbp-32]
  .L1133:
  .L1131:
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1138
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1138:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1153
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1153:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, 8
  call rt_alloc_leaf
  mov r11, rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  movsd xmm0, qword ptr [rax]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  movsd xmm1, qword ptr [rax]
  addsd xmm0, xmm1
  movsd qword ptr [r11], xmm0
  mov rax, r11
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1156
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1156:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, 8
  call rt_alloc_leaf
  mov r11, rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  movsd xmm0, qword ptr [rax]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  movsd xmm1, qword ptr [rax]
  subsd xmm0, xmm1
  movsd qword ptr [r11], xmm0
  mov rax, r11
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1159
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1159:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, 8
  call rt_alloc_leaf
  mov r11, rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  movsd xmm0, qword ptr [rax]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  movsd xmm1, qword ptr [rax]
  mulsd xmm0, xmm1
  movsd qword ptr [r11], xmm0
  mov rax, r11
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1162
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1162:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, 8
  call rt_alloc_leaf
  mov r11, rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  movsd xmm0, qword ptr [rax]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  movsd xmm1, qword ptr [rax]
  divsd xmm0, xmm1
  movsd qword ptr [r11], xmm0
  mov rax, r11
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1165
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1165:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov qword ptr [rbp-16], 0
  movsd xmm0, qword ptr [rax]
  mov rax, rdx
  mov qword ptr [rbp-24], 0
  movsd xmm1, qword ptr [rax]
  ucomisd xmm0, xmm1
  setnp al
  movzx rax, al
  sete dl
  and rdx, 1
  and rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1168
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1168:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov qword ptr [rbp-16], 0
  movsd xmm0, qword ptr [rax]
  mov rax, rdx
  mov qword ptr [rbp-24], 0
  movsd xmm1, qword ptr [rax]
  ucomisd xmm0, xmm1
  setne al
  movzx rax, al
  setp dl
  and rdx, 1
  or rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1171
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1171:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov qword ptr [rbp-16], 0
  movsd xmm0, qword ptr [rax]
  mov rax, rdx
  mov qword ptr [rbp-24], 0
  movsd xmm1, qword ptr [rax]
  ucomisd xmm0, xmm1
  setnp al
  movzx rax, al
  setb dl
  and rdx, 1
  and rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1174
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1174:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov qword ptr [rbp-16], 0
  movsd xmm0, qword ptr [rax]
  mov rax, rdx
  mov qword ptr [rbp-24], 0
  movsd xmm1, qword ptr [rax]
  ucomisd xmm0, xmm1
  setnp al
  movzx rax, al
  setbe dl
  and rdx, 1
  and rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1177
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1177:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov qword ptr [rbp-16], 0
  movsd xmm0, qword ptr [rax]
  mov rax, rdx
  mov qword ptr [rbp-24], 0
  movsd xmm1, qword ptr [rax]
  ucomisd xmm0, xmm1
  setnp al
  movzx rax, al
  seta dl
  and rdx, 1
  and rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1180
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1180:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov qword ptr [rbp-16], 0
  movsd xmm0, qword ptr [rax]
  mov rax, rdx
  mov qword ptr [rbp-24], 0
  movsd xmm1, qword ptr [rax]
  ucomisd xmm0, xmm1
  setnp al
  movzx rax, al
  setae dl
  and rdx, 1
  and rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1215
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1215:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, 8
  call rt_alloc_leaf
  mov r11, rax
  mov rax, [rbp-16]
  cvtsi2sd xmm0, rax
  movsd qword ptr [r11], xmm0
  mov qword ptr [rbp-24], r11
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1240
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1240:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov r11, rdx
  and rax, r11
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1243
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1243:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov r11, rdx
  or rax, r11
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1246
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1246:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov r11, rdx
  xor rax, r11
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1249
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1249:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  xor rax, -1
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1252
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1252:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, rsi
  mov rsi, rdx
  call rt_bit_shl
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1255
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1255:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, rsi
  mov rsi, rdx
  call rt_bit_shr
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_primReduce
vuna_Vunac_x46_Core_x46_Eval_x46_primReduce:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1648
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1648], 0
  mov qword ptr [rbp-1560], 0
  mov qword ptr [rbp-1416], 0
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-936], 0
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov r13, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L1019:
  test r13, r13
  jg .L1020
  .L1019x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1021
  .L1020:
  mov rdi, [rbp-40]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effRowRemName]
  call rt_str_eq
  test rax, rax
  je .L1022
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L1024
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L1026
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-128], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov rcx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_rowRemReduce
  .L1026:
  lea rax, [rip + rt_zero_ctor]
  .L1027:
  jmp .L1025
  .L1024:
  lea rax, [rip + rt_zero_ctor]
  .L1025:
  jmp .L1023
  .L1022:
  mov rdi, [rbp-40]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effRowAppendName]
  call rt_str_eq
  test rax, rax
  je .L1028
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 1
  jne .L1030
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L1032
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-232], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov rcx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_appendReduce
  .L1032:
  lea rax, [rip + rt_zero_ctor]
  .L1033:
  jmp .L1031
  .L1030:
  lea rax, [rip + rt_zero_ctor]
  .L1031:
  jmp .L1029
  .L1028:
  mov rdi, [rbp-40]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_discardLinFunName]
  call rt_str_eq
  test rax, rax
  je .L1034
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-264], rax
  mov rdi, rax
  mov qword ptr [rbp-264], 0
  call rt_nat_from_int
  mov qword ptr [rbp-272], rax
  cmp rax, 1
  jne .L1036
  mov rax, 1
  jmp .L1037x
  .L1036:
  xor rax, rax
  mov r11, [rbp-272]
  mov qword ptr [rbp-272], 0
  cmp r11, 3
  sete al
  .L1037:
  test rax, rax
  je .L1038
  .L1037x:
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_unitCtorName]
  mov qword ptr [rbp-280], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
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
  jmp .L1039
  .L1038:
  lea rax, [rip + rt_zero_ctor]
  .L1039:
  jmp .L1035
  .L1034:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov rsi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rdx, [rbp-40]
  mov rcx, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_intrinsicTbl]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-328], rax
  cmp qword ptr [rbp-328], 1
  jne .L1040
  mov rdx, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rbp-344], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L1042
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2_x36_s52
  .L1042:
  cmp rbx, 2
  jne .L1044
  .L1042x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2_x36_s53
  .L1044:
  cmp rbx, 3
  jne .L1046
  .L1044x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2_x36_s54
  .L1046:
  cmp rbx, 4
  jne .L1048
  .L1046x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2Div
  .L1048:
  cmp rbx, 5
  jne .L1050
  .L1048x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2_x36_s55
  .L1050:
  cmp rbx, 6
  jne .L1052
  .L1050x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2_x36_s56
  .L1052:
  cmp rbx, 7
  jne .L1054
  .L1052x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2_x36_s57
  .L1054:
  cmp rbx, 8
  jne .L1056
  .L1054x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2_x36_s58
  .L1056:
  cmp rbx, 9
  jne .L1058
  .L1056x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2_x36_s59
  .L1058:
  cmp rbx, 10
  jne .L1060
  .L1058x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-368], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1062_2]
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2
  .L1060:
  cmp rbx, 11
  jne .L1063
  .L1060x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_strPrim2_x36_s60
  .L1063:
  cmp rbx, 12
  jne .L1065
  .L1063x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_strPrim2_x36_s61
  .L1065:
  cmp rbx, 13
  jne .L1067
  .L1065x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_genericPrim2_x36_s62
  .L1067:
  cmp rbx, 14
  jne .L1069
  .L1067x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_genericPrim2_x36_s63
  .L1069:
  cmp rbx, 15
  jne .L1071
  .L1069x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-384], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1073_1]
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_genericPrim2
  .L1071:
  cmp rbx, 16
  jne .L1074
  .L1071x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-400], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1076_1]
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_genericPrim2
  .L1074:
  cmp rbx, 17
  jne .L1077
  .L1074x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-416], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1079_2]
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_strPrim2
  .L1077:
  cmp rbx, 18
  jne .L1080
  .L1077x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-432], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1082_2]
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_boolPrim2
  .L1080:
  cmp rbx, 19
  jne .L1085
  .L1080x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-448], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1087_2]
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_boolPrim2
  .L1085:
  cmp rbx, 20
  jne .L1090
  .L1085x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-464], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1092_1]
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_intPrim1
  .L1090:
  cmp rbx, 21
  jne .L1093
  .L1090x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-480], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1095_1]
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_strPrim1
  .L1093:
  cmp rbx, 26
  jne .L1096
  .L1093x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-496], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1098_1]
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_strPrim1
  .L1096:
  cmp rbx, 27
  jne .L1099
  .L1096x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-512], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1101_1]
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_strPrim1
  .L1099:
  cmp rbx, 28
  jne .L1102
  .L1099x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_atPrim
  .L1102:
  cmp rbx, 29
  jne .L1104
  .L1102x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_substringPrim
  .L1104:
  cmp rbx, 30
  jne .L1106
  .L1104x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-528], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1108_1]
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_strPrim1
  .L1106:
  cmp rbx, 31
  jne .L1109
  .L1106x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-544], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1111_2]
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_natPrim2
  .L1109:
  cmp rbx, 32
  jne .L1118
  .L1109x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-560], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1120_2]
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_natPrim2
  .L1118:
  cmp rbx, 33
  jne .L1127
  .L1118x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-576], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1129_2]
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_natPrim2
  .L1127:
  cmp rbx, 34
  jne .L1134
  .L1127x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_natPrim2Div
  .L1134:
  cmp rbx, 35
  jne .L1136
  .L1134x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-592], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1138_1]
  mov qword ptr [rbp-600], rax
  mov rdi, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_natPrim1
  .L1136:
  cmp rbx, 36
  jne .L1139
  .L1136x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-616], rax
  cmp qword ptr [rbp-616], 1
  jne .L1141
  mov rdx, [rbp-608]
  mov rax, [rdx+8]
  mov qword ptr [rbp-624], rax
  mov rdx, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-648], rax
  cmp qword ptr [rbp-648], 9
  jne .L1143
  mov rdx, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov r12, [rdx+8]
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-672], rax
  cmp qword ptr [rbp-672], 0
  jne .L1145
  test r12, r12
  jg .L1147
  mov rax, 0
  jmp .L1148
  .L1147:
  mov rdi, r12
  mov rsi, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax]
  call rt_ge_int
  test rax, rax
  je .L1149
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_natMax]
  jmp .L1150
  .L1149:
  mov rax, r12
  .L1150:
  .L1148:
  mov qword ptr [rbp-680], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-688], 0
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
  jmp .L1146
  .L1145:
  lea rax, [rip + rt_zero_ctor]
  .L1146:
  jmp .L1144
  .L1143:
  lea rax, [rip + rt_zero_ctor]
  .L1144:
  jmp .L1142
  .L1141:
  lea rax, [rip + rt_zero_ctor]
  .L1142:
  jmp .L1140
  .L1139:
  cmp rbx, 37
  jne .L1151
  .L1139x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-712], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1153_2]
  mov qword ptr [rbp-720], rax
  mov rdi, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_floatPrim2
  .L1151:
  cmp rbx, 38
  jne .L1154
  .L1151x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-728], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1156_2]
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_floatPrim2
  .L1154:
  cmp rbx, 39
  jne .L1157
  .L1154x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-744], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1159_2]
  mov qword ptr [rbp-752], rax
  mov rdi, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_floatPrim2
  .L1157:
  cmp rbx, 40
  jne .L1160
  .L1157x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-760], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1162_2]
  mov qword ptr [rbp-768], rax
  mov rdi, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_floatPrim2
  .L1160:
  cmp rbx, 41
  jne .L1163
  .L1160x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-776], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1165_2]
  mov qword ptr [rbp-784], rax
  mov rdi, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_floatBool2
  .L1163:
  cmp rbx, 42
  jne .L1166
  .L1163x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-792], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1168_2]
  mov qword ptr [rbp-800], rax
  mov rdi, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_floatBool2
  .L1166:
  cmp rbx, 43
  jne .L1169
  .L1166x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-808], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1171_2]
  mov qword ptr [rbp-816], rax
  mov rdi, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_floatBool2
  .L1169:
  cmp rbx, 44
  jne .L1172
  .L1169x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-824], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1174_2]
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_floatBool2
  .L1172:
  cmp rbx, 45
  jne .L1175
  .L1172x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-840], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1177_2]
  mov qword ptr [rbp-848], rax
  mov rdi, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_floatBool2
  .L1175:
  cmp rbx, 46
  jne .L1178
  .L1175x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-856], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1180_2]
  mov qword ptr [rbp-864], rax
  mov rdi, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_floatBool2
  .L1178:
  cmp rbx, 47
  jne .L1181
  .L1178x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-880], rax
  cmp qword ptr [rbp-880], 1
  jne .L1183
  mov rdx, [rbp-872]
  mov rax, [rdx+8]
  mov qword ptr [rbp-888], rax
  mov rdx, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-912], rax
  cmp qword ptr [rbp-912], 0
  jne .L1185
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-928], rax
  cmp qword ptr [rbp-928], 13
  jne .L1187
  mov rdx, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rax, [rdx+8]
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
  jmp .L1188
  .L1187:
  lea rax, [rip + rt_zero_ctor]
  .L1188:
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-968], rax
  cmp qword ptr [rbp-968], 1
  jne .L1189
  mov rdx, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-976], rax
  mov rdi, 8
  call rt_alloc_leaf
  mov r11, rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  movsd xmm0, qword ptr [rax]
  movq rax, xmm0
  shl rax, 1
  shr rax, 1
  movq xmm0, rax
  movsd qword ptr [r11], xmm0
  mov qword ptr [rbp-984], r11
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rdx, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-1000], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1008], 0
  jmp .L1190
  .L1189:
  cmp qword ptr [rbp-968], 0
  jne .L1191
  .L1189x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1192
  .L1191:
  call rt_trap_impossible
  .L1192:
  .L1190:
  jmp .L1186
  .L1185:
  lea rax, [rip + rt_zero_ctor]
  .L1186:
  jmp .L1184
  .L1183:
  lea rax, [rip + rt_zero_ctor]
  .L1184:
  jmp .L1182
  .L1181:
  cmp rbx, 48
  jne .L1193
  .L1181x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1024], rax
  cmp qword ptr [rbp-1024], 1
  jne .L1195
  mov rdx, [rbp-1016]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1032], rax
  mov rdx, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-1056], rax
  cmp qword ptr [rbp-1056], 0
  jne .L1197
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1072], rax
  cmp qword ptr [rbp-1072], 13
  jne .L1199
  mov rdx, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1088], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1096], 0
  jmp .L1200
  .L1199:
  lea rax, [rip + rt_zero_ctor]
  .L1200:
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1112], rax
  cmp qword ptr [rbp-1112], 1
  jne .L1201
  mov rdx, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1120], rax
  mov rdi, 8
  call rt_alloc_leaf
  mov r11, rax
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  movsd xmm0, qword ptr [rax]
  sqrtsd xmm0, xmm0
  movsd qword ptr [r11], xmm0
  mov qword ptr [rbp-1128], r11
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rbp-1144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1152], 0
  jmp .L1202
  .L1201:
  cmp qword ptr [rbp-1112], 0
  jne .L1203
  .L1201x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1204
  .L1203:
  call rt_trap_impossible
  .L1204:
  .L1202:
  jmp .L1198
  .L1197:
  lea rax, [rip + rt_zero_ctor]
  .L1198:
  jmp .L1196
  .L1195:
  lea rax, [rip + rt_zero_ctor]
  .L1196:
  jmp .L1194
  .L1193:
  cmp rbx, 49
  jne .L1205
  .L1193x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1168], rax
  cmp qword ptr [rbp-1168], 1
  jne .L1207
  mov rdx, [rbp-1160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1176], rax
  mov rdx, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1184], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1200], rax
  cmp qword ptr [rbp-1200], 13
  jne .L1209
  mov rdx, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1224], rax
  cmp qword ptr [rbp-1224], 0
  jne .L1211
  mov rdi, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  call vuna_Base_x46_Data_x46_Float_x46_floatRender
  mov qword ptr [rbp-1232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rdx, [rbp-1240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1240], 0
  mov qword ptr [rbp-1248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1256], 0
  jmp .L1212
  .L1211:
  lea rax, [rip + rt_zero_ctor]
  .L1212:
  jmp .L1210
  .L1209:
  lea rax, [rip + rt_zero_ctor]
  .L1210:
  jmp .L1208
  .L1207:
  lea rax, [rip + rt_zero_ctor]
  .L1208:
  jmp .L1206
  .L1205:
  cmp rbx, 50
  jne .L1213
  .L1205x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1264], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1215_1]
  mov qword ptr [rbp-1272], rax
  mov rdi, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_intPrim1
  .L1213:
  cmp rbx, 51
  jne .L1216
  .L1213x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1288], rax
  cmp qword ptr [rbp-1288], 1
  jne .L1218
  mov rdx, [rbp-1280]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1296], rax
  mov rdx, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov qword ptr [rbp-1312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1320], rax
  cmp qword ptr [rbp-1320], 13
  jne .L1220
  mov rdx, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1328], rax
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1344], rax
  cmp qword ptr [rbp-1344], 0
  jne .L1222
  mov rax, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  movsd xmm0, qword ptr [rax]
  cvttsd2si rax, xmm0
  mov qword ptr [rbp-1352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1360], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov rdx, [rbp-1360]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1360], 0
  mov qword ptr [rbp-1368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov rdx, [rbp-1376]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1376], 0
  jmp .L1223
  .L1222:
  lea rax, [rip + rt_zero_ctor]
  .L1223:
  jmp .L1221
  .L1220:
  lea rax, [rip + rt_zero_ctor]
  .L1221:
  jmp .L1219
  .L1218:
  lea rax, [rip + rt_zero_ctor]
  .L1219:
  jmp .L1217
  .L1216:
  cmp rbx, 22
  jne .L1224
  .L1216x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1225
  .L1224:
  cmp rbx, 23
  jne .L1226
  .L1224x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1227
  .L1226:
  cmp rbx, 24
  jne .L1228
  .L1226x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1229
  .L1228:
  cmp rbx, 25
  jne .L1230
  .L1228x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1231
  .L1230:
  cmp rbx, 52
  jne .L1232
  .L1230x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1384], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1392], rax
  cmp qword ptr [rbp-1392], 1
  jne .L1234
  mov rdx, [rbp-1384]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1400], rax
  mov rdx, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-1424], rax
  cmp qword ptr [rbp-1424], 0
  jne .L1236
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov qword ptr [rbp-1432], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov rdx, [rbp-1440]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1440], 0
  jmp .L1237
  .L1236:
  lea rax, [rip + rt_zero_ctor]
  .L1237:
  jmp .L1235
  .L1234:
  lea rax, [rip + rt_zero_ctor]
  .L1235:
  jmp .L1233
  .L1232:
  cmp rbx, 53
  jne .L1238
  .L1232x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1448], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1240_2]
  mov qword ptr [rbp-1456], rax
  mov rdi, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2
  .L1238:
  cmp rbx, 54
  jne .L1241
  .L1238x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1464], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1243_2]
  mov qword ptr [rbp-1472], rax
  mov rdi, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2
  .L1241:
  cmp rbx, 55
  jne .L1244
  .L1241x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1480], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1246_2]
  mov qword ptr [rbp-1488], rax
  mov rdi, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2
  .L1244:
  cmp rbx, 56
  jne .L1247
  .L1244x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1496], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1249_1]
  mov qword ptr [rbp-1504], rax
  mov rdi, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_intPrim1
  .L1247:
  cmp rbx, 57
  jne .L1250
  .L1247x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1512], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1252_2]
  mov qword ptr [rbp-1520], rax
  mov rdi, [rbp-1512]
  mov qword ptr [rbp-1512], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2
  .L1250:
  cmp rbx, 58
  jne .L1253
  .L1250x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1528], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Core_x46_Eval_x46_primReduce_lam1255_2]
  mov qword ptr [rbp-1536], rax
  mov rdi, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2
  .L1253:
  test rbx, rbx
  jne .L1256
  .L1253x:
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_obsReduce
  mov qword ptr [rbp-1544], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1552], rax
  cmp qword ptr [rbp-1552], 1
  jne .L1258
  mov rdx, [rbp-1544]
  mov qword ptr [rbp-1544], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  mov rdx, [rbp-1576]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1576], 0
  jmp .L1259
  .L1258:
  cmp qword ptr [rbp-1552], 0
  jne .L1260
  .L1258x:
  mov rdi, [rbp-40]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_logOnIntrinsicName]
  call rt_str_eq
  test rax, rax
  je .L1262
  mov rax, 0
  mov qword ptr [rbp-1584], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1592], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-1584]
  mov rdx, [rbp-1592]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1592], 0
  mov qword ptr [rbp-1600], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1600]
  mov qword ptr [rbp-1600], 0
  mov rdx, [rbp-1608]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1608], 0
  jmp .L1263
  .L1262:
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_logEmitIntrinsicName]
  call rt_str_eq
  test rax, rax
  je .L1264
  mov rax, 0
  mov qword ptr [rbp-1616], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1624], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-1616]
  mov rdx, [rbp-1624]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1624], 0
  mov qword ptr [rbp-1632], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1632]
  mov qword ptr [rbp-1632], 0
  mov rdx, [rbp-1640]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1640], 0
  jmp .L1265
  .L1264:
  lea rax, [rip + rt_zero_ctor]
  .L1265:
  .L1263:
  jmp .L1261
  .L1260:
  call rt_trap_impossible
  .L1261:
  .L1259:
  jmp .L1257
  .L1256:
  call rt_trap_impossible
  .L1257:
  .L1254:
  .L1251:
  .L1248:
  .L1245:
  .L1242:
  .L1239:
  .L1233:
  .L1231:
  .L1229:
  .L1227:
  .L1225:
  .L1217:
  .L1214:
  .L1206:
  .L1194:
  .L1182:
  .L1179:
  .L1176:
  .L1173:
  .L1170:
  .L1167:
  .L1164:
  .L1161:
  .L1158:
  .L1155:
  .L1152:
  .L1140:
  .L1137:
  .L1135:
  .L1128:
  .L1119:
  .L1110:
  .L1107:
  .L1105:
  .L1103:
  .L1100:
  .L1097:
  .L1094:
  .L1091:
  .L1086:
  .L1081:
  .L1078:
  .L1075:
  .L1072:
  .L1070:
  .L1068:
  .L1066:
  .L1064:
  .L1061:
  .L1059:
  .L1057:
  .L1055:
  .L1053:
  .L1051:
  .L1049:
  .L1047:
  .L1045:
  .L1043:
  jmp .L1041
  .L1040:
  cmp qword ptr [rbp-328], 0
  jne .L1266
  .L1040x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1267
  .L1266:
  call rt_trap_impossible
  .L1267:
  .L1041:
  .L1035:
  .L1029:
  .L1023:
  .L1021:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_forceLabelArgs_lam1273
vuna_Vunac_x46_Core_x46_Eval_x46_forceLabelArgs_lam1273:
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
  call vuna_Vunac_x46_Core_x46_Eval_x46_force
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_forceLabelArgs_lam1276
vuna_Vunac_x46_Core_x46_Eval_x46_forceLabelArgs_lam1276:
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
  call vuna_Vunac_x46_Core_x46_Eval_x46_force
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_forceLabelArgs
vuna_Vunac_x46_Core_x46_Eval_x46_forceLabelArgs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L1268:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rbx
  mov rcx, [rbp-40]
  call vuna_Vunac_x46_Core_x46_Eval_x46_force
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 3
  jne .L1269
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L1271
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-128], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Eval_x46_forceLabelArgs_lam1273]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-136]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-144], rdx
  mov rax, [rbp-112]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-160], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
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
  jmp .L1272
  .L1271:
  cmp qword ptr [rbp-88], 1
  jne .L1274
  .L1271x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-208], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-216], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Eval_x46_forceLabelArgs_lam1276]
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-216]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-224], rdx
  mov rax, [rbp-200]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-256], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1275
  .L1274:
  call rt_trap_impossible
  .L1275:
  .L1272:
  jmp .L1270
  .L1269:
  mov rax, [rbp-48]
  .L1270:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_quoteFuelBound
vuna_Vunac_x46_Core_x46_Eval_x46_quoteFuelBound:
  mov rax, 262144
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_applyClosureBinder
vuna_Vunac_x46_Core_x46_Eval_x46_applyClosureBinder:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1277:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_reverseOnto
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_eval
.globl vuna_Vunac_x46_Core_x46_Eval_x46_freshVar
vuna_Vunac_x46_Core_x46_Eval_x46_freshVar:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1278:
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
.globl vuna_Vunac_x46_Core_x46_Eval_x46_argValsAt
vuna_Vunac_x46_Core_x46_Eval_x46_argValsAt:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1279:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L1280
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
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov r11, [rbp-32]
  add rax, r11
  shl rax, 1
  sar rax, 1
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
  mov qword ptr [rbp-96], 0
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
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-160]
  mov rdx, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_argValsAt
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
  jmp .L1281
  .L1280:
  cmp qword ptr [rbp-48], 0
  jne .L1282
  .L1280x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1283
  .L1282:
  call rt_trap_impossible
  .L1283:
  .L1281:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_applyTermSpineWith
vuna_Vunac_x46_Core_x46_Eval_x46_applyTermSpineWith:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1284:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L1285
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L1287
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  jmp .L1288
  .L1287:
  cmp qword ptr [rbp-88], 0
  jne .L1289
  .L1287x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1290
  .L1289:
  call rt_trap_impossible
  .L1290:
  .L1288:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1291
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+16]
  mov rax, [rbp-144]
  jmp .L1292
  .L1291:
  cmp qword ptr [rbp-136], 0
  jne .L1293
  .L1291x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L1294
  .L1293:
  call rt_trap_impossible
  .L1294:
  .L1292:
  mov qword ptr [rbp-168], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-176], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-24], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rax
  jmp .L1284
  .L1285:
  cmp qword ptr [rbp-48], 0
  jne .L1295
  .L1285x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1296
  .L1295:
  call rt_trap_impossible
  .L1296:
  .L1286:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Core_x46_Eval_x46_applyTermSpineWith
vuna_gv_Vunac_x46_Core_x46_Eval_x46_applyTermSpineWith:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_applyTermSpineWith
.globl vuna_Vunac_x46_Core_x46_Eval_x46_applyTermSpine
vuna_Vunac_x46_Core_x46_Eval_x46_applyTermSpine:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Eval_x46_applyTermSpineWith_3]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1297
  mov rsi, [rbp-24]
  mov rdi, [rbp-16]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L1297:
  sub rsp, 8
  mov rax, [rbp-24]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-16]
  call rt_apply
  add rsp, 16
  .L1298:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_quoteFuelWith_lam1312
vuna_Vunac_x46_Core_x46_Eval_x46_quoteFuelWith_lam1312:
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
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_quoteFuelWith
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_quoteFuelWith_lam1321
vuna_Vunac_x46_Core_x46_Eval_x46_quoteFuelWith_lam1321:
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
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_quoteCaseAltFuelWith
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_quoteFuelWith
vuna_Vunac_x46_Core_x46_Eval_x46_quoteFuelWith:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1472
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1256], 0
  mov qword ptr [rbp-1208], 0
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1160], 0
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov r13, rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L1299:
  test r13, r13
  jg .L1300
  .L1299x:
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_levelZero]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  jmp .L1301
  .L1300:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  test r12, r12
  jne .L1302
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L1303
  .L1302:
  cmp r12, 1
  jne .L1304
  .L1302x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, [rbp-176]
  mov rdx, [rbp-184]
  mov rcx, rax
  mov qword ptr [rbp-192], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_quoteFuelWith
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-208], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-216], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-256], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-264], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-272], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rsi, rax
  mov qword ptr [rbp-336], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, [rbp-216]
  mov rdx, [rbp-224]
  mov rcx, rax
  mov qword ptr [rbp-344], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_quoteFuelWith
  mov qword ptr [rbp-352], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-360], 0
  jmp .L1305
  .L1304:
  cmp r12, 2
  jne .L1306
  .L1304x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-400], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-408], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-424], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-432], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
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
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-496], 0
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
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rsi, rax
  mov qword ptr [rbp-552], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rsi, [rbp-432]
  mov rdx, [rbp-440]
  mov rcx, rax
  mov qword ptr [rbp-560], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_quoteFuelWith
  mov qword ptr [rbp-568], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-576]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-576]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-576]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rdx, [rbp-576]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-576], 0
  jmp .L1307
  .L1306:
  cmp r12, 3
  jne .L1308
  .L1306x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-592], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-600], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rsi, [rbp-600]
  mov rdx, [rbp-608]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_quoteNeutralFuelWith
  .L1308:
  cmp r12, 4
  jne .L1310
  .L1308x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-624], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-632], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_applyTermSpine]
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-648], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-648]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-664], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-672], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Eval_x46_quoteFuelWith_lam1312]
  mov rdx, [rbp-672]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-672]
  mov qword ptr [rdx+16], rax
  mov rax, r13
  mov rdx, [rbp-672]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-672]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-688], rax
  mov rdi, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rsi, rax
  mov qword ptr [rbp-688], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-696], rax
  mov rsi, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rdx, rax
  mov qword ptr [rbp-696], 0
  mov rdi, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp r11
  .L1310:
  cmp r12, 6
  jne .L1313
  .L1310x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-704], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rbp-736], 0
  mov rax, [rdx]
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-752]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1315
  mov rsi, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rdi, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov r11, [rdi]
  call r11
  jmp .L1316
  .L1315:
  sub rsp, 8
  mov rax, [rbp-760]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-752]
  call rt_apply
  add rsp, 16
  .L1316:
  mov qword ptr [rbp-768], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-776], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-792], rax
  mov rdi, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rsi, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rdx, [rbp-776]
  mov rcx, [rbp-784]
  mov r8, rax
  mov qword ptr [rbp-792], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_quoteArgValuesWith
  mov qword ptr [rbp-800], rax
  call rt_alloc32
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdx, [rbp-808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rdx, [rbp-808]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-808], 0
  jmp .L1314
  .L1313:
  cmp r12, 5
  jne .L1317
  .L1313x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-816], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-832], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-840], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-856], rax
  mov rdi, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rsi, [rbp-840]
  mov rdx, [rbp-848]
  mov rcx, rax
  mov qword ptr [rbp-856], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_quoteFuelWith
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-872], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-880], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-896], rax
  mov rdi, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rsi, [rbp-880]
  mov rdx, [rbp-888]
  mov rcx, rax
  mov qword ptr [rbp-896], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_quoteFuelWith
  mov qword ptr [rbp-904], rax
  call rt_alloc16
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-920], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  mov qword ptr [rbp-928], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rdx, [rbp-936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov rdx, [rbp-936]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rdx, [rbp-936]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rdx, [rbp-936]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-936], 0
  jmp .L1318
  .L1317:
  cmp r12, 7
  jne .L1319
  .L1317x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-944], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-960], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-968], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-976], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-984], rax
  mov rdi, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov rsi, [rbp-968]
  mov rdx, [rbp-976]
  mov rcx, rax
  mov qword ptr [rbp-984], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_quoteFuelWith
  mov qword ptr [rbp-992], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1000], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Eval_x46_quoteFuelWith_lam1321]
  mov rdx, [rbp-1000]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+16], rax
  mov rax, r13
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rbp-1008], rax
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov qword ptr [rbp-1016], rax
  mov rdi, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov rsi, rax
  mov qword ptr [rbp-1016], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1024], rax
  call rt_alloc32
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rdx, [rbp-1032]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov rdx, [rbp-1032]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1032], 0
  jmp .L1320
  .L1319:
  cmp r12, 8
  jne .L1322
  .L1319x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1040], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1048], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1056], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1064], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1072], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1080], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-1088], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1104], rax
  mov rdi, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov rsi, [rbp-1088]
  mov rdx, [rbp-1096]
  mov rcx, rax
  mov qword ptr [rbp-1104], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_quoteFuelWith
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rbp-1120], rax
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rbp-1128], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1136], rax
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1144], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1136]
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1144]
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1152], 0
  jmp .L1323
  .L1322:
  cmp r12, 9
  jne .L1324
  .L1322x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-1168]
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1176], 0
  jmp .L1325
  .L1324:
  cmp r12, 14
  jne .L1326
  .L1324x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1192]
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1200], 0
  jmp .L1327
  .L1326:
  cmp r12, 10
  jne .L1328
  .L1326x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov rdx, [rbp-1224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1224], 0
  jmp .L1329
  .L1328:
  cmp r12, 13
  jne .L1330
  .L1328x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1232], rax
  mov rdi, rax
  mov qword ptr [rbp-1232], 0
  call vuna_Base_x46_Data_x46_Float_x46_floatRender
  mov qword ptr [rbp-1240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1248], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov rdx, [rbp-1248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1248], 0
  jmp .L1331
  .L1330:
  cmp r12, 11
  jne .L1332
  .L1330x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1272], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1264]
  mov rdx, [rbp-1272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1272], 0
  jmp .L1333
  .L1332:
  cmp r12, 12
  jne .L1334
  .L1332x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1280], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1288], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1296], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1304], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-1312], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1320], rax
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov qword ptr [rbp-1328], rax
  mov rdi, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov rsi, [rbp-1312]
  mov rdx, [rbp-1320]
  mov rcx, rax
  mov qword ptr [rbp-1328], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_quoteFuelWith
  mov qword ptr [rbp-1336], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1344], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-1352], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1360], rax
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov qword ptr [rbp-1368], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1376], rax
  mov rdx, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1384], rax
  mov rdi, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov rsi, rax
  mov qword ptr [rbp-1384], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-1392], rax
  mov rdi, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov rsi, [rbp-1352]
  mov rdx, [rbp-1360]
  mov rcx, rax
  mov qword ptr [rbp-1392], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_quoteFuelWith
  mov qword ptr [rbp-1400], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1408], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-1416], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1424], rax
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1440], rax
  mov rdx, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1448], rax
  mov rdi, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov rsi, rax
  mov qword ptr [rbp-1448], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-1456], rax
  mov rdi, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov rsi, [rbp-1416]
  mov rdx, [rbp-1424]
  mov rcx, rax
  mov qword ptr [rbp-1456], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_quoteFuelWith
  mov qword ptr [rbp-1464], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1472], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1472], 0
  jmp .L1335
  .L1334:
  call rt_trap_impossible
  .L1335:
  .L1333:
  .L1331:
  .L1329:
  .L1327:
  .L1325:
  .L1323:
  .L1320:
  .L1318:
  .L1314:
  .L1311:
  .L1309:
  .L1307:
  .L1305:
  .L1303:
  .L1301:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_quoteCaseAltFuelWith
vuna_Vunac_x46_Core_x46_Eval_x46_quoteCaseAltFuelWith:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1336:
  mov rax, [rbp-24]
  test rax, rax
  jg .L1337
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_levelZero]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L1338
  .L1337:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  mov qword ptr [rbp-128], 0
  call rt_nat_from_int
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-32]
  mov rdx, 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_argValsAt
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  sub rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov r11, [rbp-136]
  mov qword ptr [rbp-136], 0
  add rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-200], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, rax
  mov qword ptr [rbp-208], 0
  call vuna_Base_x46_Data_x46_List_x46_reverseOnto
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, rax
  mov qword ptr [rbp-224], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rsi, rax
  mov qword ptr [rbp-240], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-160]
  mov rdx, [rbp-168]
  mov rcx, rax
  mov qword ptr [rbp-248], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_quoteFuelWith
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-264], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Term_x46_binderOfPair_1]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rsi, rax
  mov qword ptr [rbp-280], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1338:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_quoteArgValuesWith
vuna_Vunac_x46_Core_x46_Eval_x46_quoteArgValuesWith:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L1339:
  test rbx, rbx
  jg .L1340
  .L1339x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1341
  .L1340:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L1342
  lea rax, [rip + rt_zero_ctor]
  jmp .L1343
  .L1342:
  cmp qword ptr [rbp-64], 1
  jne .L1344
  .L1342x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rcx, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_quoteFuelWith
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1346
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+16]
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  jmp .L1347
  .L1346:
  cmp qword ptr [rbp-136], 0
  jne .L1348
  .L1346x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L1349
  .L1348:
  call rt_trap_impossible
  .L1349:
  .L1347:
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 1
  jne .L1350
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+16]
  jmp .L1351
  .L1350:
  cmp qword ptr [rbp-208], 0
  jne .L1352
  .L1350x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1353
  .L1352:
  call rt_trap_impossible
  .L1353:
  .L1351:
  mov qword ptr [rbp-232], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rsi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov rcx, [rbp-248]
  mov r8, rax
  mov qword ptr [rbp-256], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_quoteArgValuesWith
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  jmp .L1345
  .L1344:
  call rt_trap_impossible
  .L1345:
  .L1343:
  .L1341:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_quoteNeutralFuelWith_lam1365
vuna_Vunac_x46_Core_x46_Eval_x46_quoteNeutralFuelWith_lam1365:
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
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vunac_x46_Core_x46_Eval_x46_quoteFuelWith
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_quoteNeutralFuelWith_lam1370
vuna_Vunac_x46_Core_x46_Eval_x46_quoteNeutralFuelWith_lam1370:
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
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_quoteFuelWith
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_quoteNeutralFuelWith
vuna_Vunac_x46_Core_x46_Eval_x46_quoteNeutralFuelWith:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 400
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov r12, rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L1354:
  test r12, r12
  jg .L1355
  .L1354x:
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_levelZero]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  jmp .L1356
  .L1355:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L1357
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
  mov rax, [rbp-88]
  cmp rax, rbx
  jge .L1359
  mov rax, rbx
  mov r11, [rbp-88]
  sub rax, r11
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L1360
  .L1359:
  lea rax, [rip + rt_zero_ctor]
  .L1360:
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L1361
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  jmp .L1362
  .L1361:
  cmp qword ptr [rbp-128], 0
  jne .L1363
  .L1361x:
  mov rax, -1
  jmp .L1364
  .L1363:
  call rt_trap_impossible
  .L1364:
  .L1362:
  mov qword ptr [rbp-144], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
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
  mov qword ptr [rbp-176], 0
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
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-256], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-264], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Eval_x46_quoteNeutralFuelWith_lam1365]
  mov rdx, [rbp-264]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, r12
  mov rdx, [rbp-264]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-264]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rsi, rax
  mov qword ptr [rbp-280], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_applyTermSpineWith
  .L1357:
  cmp qword ptr [rbp-72], 1
  jne .L1366
  .L1357x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rbp-312], 0
  mov rax, [rdx]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-328]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1368
  mov rsi, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov r11, [rdi]
  call r11
  jmp .L1369
  .L1368:
  sub rsp, 8
  mov rax, [rbp-336]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-328]
  call rt_apply
  add rsp, 16
  .L1369:
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-368], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-376], rax
  lea rax, [rip + vuna_Vunac_x46_Core_x46_Eval_x46_quoteNeutralFuelWith_lam1370]
  mov rdx, [rbp-376]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov rax, r12
  mov rdx, [rbp-376]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-376]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rsi, rax
  mov qword ptr [rbp-392], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rsi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_applyTermSpineWith
  .L1366:
  call rt_trap_impossible
  .L1367:
  .L1358:
  .L1356:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_quoteWith
vuna_Vunac_x46_Core_x46_Eval_x46_quoteWith:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L1371:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_quoteFuelBound]
  mov rdx, [rbp-24]
  mov rcx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_quoteFuelWith
.globl vuna_gv_Vunac_x46_Core_x46_Eval_x46_quoteWith
vuna_gv_Vunac_x46_Core_x46_Eval_x46_quoteWith:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_quoteWith
.globl vuna_Vunac_x46_Core_x46_Eval_x46_quote
vuna_Vunac_x46_Core_x46_Eval_x46_quote:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Eval_x46_quoteWith_3]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Term_x46_noArgRigs]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1372
  mov rsi, [rbp-24]
  mov rdi, [rbp-16]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L1372:
  sub rsp, 8
  mov rax, [rbp-24]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-16]
  call rt_apply
  add rsp, 16
  .L1373:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_quoteSolvedWith
vuna_Vunac_x46_Core_x46_Eval_x46_quoteSolvedWith:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1374:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_quoteFuelBound]
  mov rdx, [rbp-24]
  mov rcx, [rbp-32]
  call vuna_Vunac_x46_Core_x46_Eval_x46_quoteFuelWith
  mov qword ptr [rbp-40], rax
  mov rdi, 0
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_termAnyScoped_x36_s23
  test rax, rax
  je .L1375
  lea rax, [rip + rt_zero_ctor]
  jmp .L1376
  .L1375:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L1376:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_showValueAt
vuna_Vunac_x46_Core_x46_Eval_x46_showValueAt:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 896
  mov qword ptr [rbp-8], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  .L1377:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L1378
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  test rax, rax
  jne .L1380
  lea rax, [rip + .Llit_4]
  jmp .L1381
  .L1380:
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call rt_str_from_int
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_str_concat
  .L1381:
  jmp .L1379
  .L1378:
  cmp rbx, 3
  jne .L1382
  .L1378x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L1384
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L1386
  mov rax, 1
  jmp .L1387x
  .L1386:
  mov rax, 0
  .L1387:
  test rax, rax
  je .L1388
  .L1387x:
  mov rax, [rbp-96]
  jmp .L1389
  .L1388:
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_quote]
  mov qword ptr [rbp-128], rax
  mov r11, r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rsi, r11
  mov rdx, rax
  mov rdi, [rbp-128]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  .L1389:
  jmp .L1385
  .L1384:
  cmp qword ptr [rbp-88], 0
  jne .L1390
  .L1384x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov rdx, [rbp-80]
  mov rdx, [rdx+24]
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 0
  jne .L1392
  mov rax, 1
  jmp .L1393x
  .L1392:
  mov rax, 0
  .L1393:
  test rax, rax
  je .L1394
  .L1393x:
  mov rax, [rbp-160]
  jmp .L1395
  .L1394:
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_quote]
  mov qword ptr [rbp-200], rax
  mov r11, r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-216], rax
  mov rsi, r11
  mov rdx, rax
  mov rdi, [rbp-200]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-224], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  .L1395:
  jmp .L1391
  .L1390:
  call rt_trap_impossible
  .L1391:
  .L1385:
  jmp .L1383
  .L1382:
  cmp rbx, 4
  jne .L1396
  .L1382x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-32]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 0
  jne .L1398
  mov rax, 1
  jmp .L1399x
  .L1398:
  mov rax, 0
  .L1399:
  test rax, rax
  je .L1400
  .L1399x:
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-232]
  call rt_str_from_int
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_str_concat
  .L1400:
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_quote]
  mov qword ptr [rbp-280], rax
  mov r11, r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-296], rax
  mov rsi, r11
  mov rdx, rax
  mov rdi, [rbp-280]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-304], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  .L1396:
  cmp rbx, 6
  jne .L1402
  .L1396x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-312]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_natCtorInt
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  cmp qword ptr [rbp-336], 1
  jne .L1404
  mov rdx, [rbp-328]
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_str_from_int
  .L1404:
  cmp qword ptr [rbp-336], 0
  jne .L1406
  .L1404x:
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_quote]
  mov qword ptr [rbp-352], rax
  mov r11, r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-368], rax
  mov rsi, r11
  mov rdx, rax
  mov rdi, [rbp-352]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-376], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  .L1406:
  call rt_trap_impossible
  .L1407:
  .L1405:
  jmp .L1403
  .L1402:
  cmp rbx, 14
  jne .L1408
  .L1402x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_str_from_int
  .L1408:
  cmp rbx, 1
  jne .L1410
  .L1408x:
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
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_quote]
  mov qword ptr [rbp-432], rax
  mov r11, r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-448], rax
  mov rsi, r11
  mov rdx, rax
  mov rdi, [rbp-432]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-456], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  .L1410:
  cmp rbx, 2
  jne .L1412
  .L1410x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_quote]
  mov qword ptr [rbp-488], rax
  mov r11, r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-504], rax
  mov rsi, r11
  mov rdx, rax
  mov rdi, [rbp-488]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-512], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  .L1412:
  cmp rbx, 5
  jne .L1414
  .L1412x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_quote]
  mov qword ptr [rbp-536], rax
  mov r11, r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-552], rax
  mov rsi, r11
  mov rdx, rax
  mov rdi, [rbp-536]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-560], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  .L1414:
  cmp rbx, 7
  jne .L1416
  .L1414x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_quote]
  mov qword ptr [rbp-584], rax
  mov r11, r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-600], rax
  mov rsi, r11
  mov rdx, rax
  mov rdi, [rbp-584]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-608], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  .L1416:
  cmp rbx, 8
  jne .L1418
  .L1416x:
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
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_quote]
  mov qword ptr [rbp-656], rax
  mov r11, r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-672], rax
  mov rsi, r11
  mov rdx, rax
  mov rdi, [rbp-656]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-680], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  .L1418:
  cmp rbx, 9
  jne .L1420
  .L1418x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_quote]
  mov qword ptr [rbp-696], rax
  mov r11, r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-712], rax
  mov rsi, r11
  mov rdx, rax
  mov rdi, [rbp-696]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-720], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  .L1420:
  cmp rbx, 10
  jne .L1422
  .L1420x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_quote]
  mov qword ptr [rbp-736], rax
  mov r11, r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-752], rax
  mov rsi, r11
  mov rdx, rax
  mov rdi, [rbp-736]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-760], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  .L1422:
  cmp rbx, 11
  jne .L1424
  .L1422x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_quote]
  mov qword ptr [rbp-776], rax
  mov r11, r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-792], rax
  mov rsi, r11
  mov rdx, rax
  mov rdi, [rbp-776]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-800], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  .L1424:
  cmp rbx, 12
  jne .L1426
  .L1424x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_quote]
  mov qword ptr [rbp-832], rax
  mov r11, r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-848], rax
  mov rsi, r11
  mov rdx, rax
  mov rdi, [rbp-832]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-856], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  .L1426:
  cmp rbx, 13
  jne .L1428
  .L1426x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rip + rt_caf_Vunac_x46_Core_x46_Eval_x46_quote]
  mov qword ptr [rbp-872], rax
  mov r11, r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-888], rax
  mov rsi, r11
  mov rdx, rax
  mov rdi, [rbp-872]
  mov r11, [rdi]
  call r11
  mov qword ptr [rbp-896], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Core_x46_Term_x46_showTerm
  .L1428:
  call rt_trap_impossible
  .L1429:
  .L1427:
  .L1425:
  .L1423:
  .L1421:
  .L1419:
  .L1417:
  .L1415:
  .L1413:
  .L1411:
  .L1409:
  .L1403:
  .L1397:
  .L1383:
  .L1379:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_showValue
vuna_Vunac_x46_Core_x46_Eval_x46_showValue:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1430:
  mov rdi, 0
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_showValueAt
.globl vuna_Vunac_x46_Core_x46_Eval_x46_tblSolvedWith
vuna_Vunac_x46_Core_x46_Eval_x46_tblSolvedWith:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1431:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_Int]
  mov rsi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Int]
  mov rdx, [rbp-40]
  mov rcx, [rbp-24]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L1432
  lea rax, [rip + rt_zero_ctor]
  jmp .L1433
  .L1432:
  cmp qword ptr [rbp-56], 1
  jne .L1434
  .L1432x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_quoteSolvedWith
  .L1434:
  call rt_trap_impossible
  .L1435:
  .L1433:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_substSolvedMetasAtTblWith
vuna_Vunac_x46_Core_x46_Eval_x46_substSolvedMetasAtTblWith:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1436:
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Core_x46_Term_x46_substMetasFuelFor
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Eval_x46_tblSolvedWith_4]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L1437
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rdi, [rbp-56]
  mov r11, [rdi]
  call r11
  jmp .L1438
  .L1437:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-64]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 16
  .L1438:
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_substMetasFuel
.globl vuna_gv_Vunac_x46_Core_x46_Eval_x46_tblSolvedWith
vuna_gv_Vunac_x46_Core_x46_Eval_x46_tblSolvedWith:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  mov rcx, r8
  jmp vuna_Vunac_x46_Core_x46_Eval_x46_tblSolvedWith
.globl vuna_Vunac_x46_Core_x46_Eval_x46_substSolvedMetasAtTblFuelWith
vuna_Vunac_x46_Core_x46_Eval_x46_substSolvedMetasAtTblFuelWith:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L1439:
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Core_x46_Eval_x46_tblSolvedWith_4]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L1440
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rdi, [rbp-64]
  mov r11, [rdi]
  call r11
  jmp .L1441
  .L1440:
  mov rax, [rbp-80]
  push rax
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L1441:
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Core_x46_Term_x46_substMetasFuel
.globl vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2_x36_s52
vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2_x36_s52:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1442:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1443
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L1445
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1447
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1449
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vunac_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1451
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-120]
  mov r11, [rbp-144]
  add rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1452
  .L1451:
  cmp qword ptr [rbp-136], 0
  jne .L1453
  .L1451x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1454
  .L1453:
  call rt_trap_impossible
  .L1454:
  .L1452:
  jmp .L1450
  .L1449:
  cmp qword ptr [rbp-112], 0
  jne .L1455
  .L1449x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1456
  .L1455:
  call rt_trap_impossible
  .L1456:
  .L1450:
  jmp .L1448
  .L1447:
  lea rax, [rip + rt_zero_ctor]
  .L1448:
  jmp .L1446
  .L1445:
  lea rax, [rip + rt_zero_ctor]
  .L1446:
  jmp .L1444
  .L1443:
  lea rax, [rip + rt_zero_ctor]
  .L1444:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2_x36_s53
vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2_x36_s53:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1457:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1458
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L1460
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1462
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1464
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vunac_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1466
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-120]
  mov r11, [rbp-144]
  sub rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1467
  .L1466:
  cmp qword ptr [rbp-136], 0
  jne .L1468
  .L1466x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1469
  .L1468:
  call rt_trap_impossible
  .L1469:
  .L1467:
  jmp .L1465
  .L1464:
  cmp qword ptr [rbp-112], 0
  jne .L1470
  .L1464x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1471
  .L1470:
  call rt_trap_impossible
  .L1471:
  .L1465:
  jmp .L1463
  .L1462:
  lea rax, [rip + rt_zero_ctor]
  .L1463:
  jmp .L1461
  .L1460:
  lea rax, [rip + rt_zero_ctor]
  .L1461:
  jmp .L1459
  .L1458:
  lea rax, [rip + rt_zero_ctor]
  .L1459:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2_x36_s54
vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2_x36_s54:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1472:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1473
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L1475
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1477
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1479
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vunac_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1481
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-120]
  mov r11, [rbp-144]
  imul rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1482
  .L1481:
  cmp qword ptr [rbp-136], 0
  jne .L1483
  .L1481x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1484
  .L1483:
  call rt_trap_impossible
  .L1484:
  .L1482:
  jmp .L1480
  .L1479:
  cmp qword ptr [rbp-112], 0
  jne .L1485
  .L1479x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1486
  .L1485:
  call rt_trap_impossible
  .L1486:
  .L1480:
  jmp .L1478
  .L1477:
  lea rax, [rip + rt_zero_ctor]
  .L1478:
  jmp .L1476
  .L1475:
  lea rax, [rip + rt_zero_ctor]
  .L1476:
  jmp .L1474
  .L1473:
  lea rax, [rip + rt_zero_ctor]
  .L1474:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2_x36_s55
vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2_x36_s55:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1487:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1488
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L1490
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1492
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1494
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vunac_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1496
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  xor rax, rax
  mov r11, [rbp-120]
  mov r10, [rbp-144]
  cmp r11, r10
  sete al
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1497
  .L1496:
  cmp qword ptr [rbp-136], 0
  jne .L1498
  .L1496x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1499
  .L1498:
  call rt_trap_impossible
  .L1499:
  .L1497:
  jmp .L1495
  .L1494:
  cmp qword ptr [rbp-112], 0
  jne .L1500
  .L1494x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1501
  .L1500:
  call rt_trap_impossible
  .L1501:
  .L1495:
  jmp .L1493
  .L1492:
  lea rax, [rip + rt_zero_ctor]
  .L1493:
  jmp .L1491
  .L1490:
  lea rax, [rip + rt_zero_ctor]
  .L1491:
  jmp .L1489
  .L1488:
  lea rax, [rip + rt_zero_ctor]
  .L1489:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2_x36_s56
vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2_x36_s56:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1502:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1503
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L1505
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1507
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1509
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vunac_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1511
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  xor rax, rax
  mov r11, [rbp-120]
  mov r10, [rbp-144]
  cmp r11, r10
  sete al
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  call vuna_Core_x46_not
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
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
  mov rax, rdx
  jmp .L1512
  .L1511:
  cmp qword ptr [rbp-136], 0
  jne .L1513
  .L1511x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1514
  .L1513:
  call rt_trap_impossible
  .L1514:
  .L1512:
  jmp .L1510
  .L1509:
  cmp qword ptr [rbp-112], 0
  jne .L1515
  .L1509x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1516
  .L1515:
  call rt_trap_impossible
  .L1516:
  .L1510:
  jmp .L1508
  .L1507:
  lea rax, [rip + rt_zero_ctor]
  .L1508:
  jmp .L1506
  .L1505:
  lea rax, [rip + rt_zero_ctor]
  .L1506:
  jmp .L1504
  .L1503:
  lea rax, [rip + rt_zero_ctor]
  .L1504:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2_x36_s57
vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2_x36_s57:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1517:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1518
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L1520
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1522
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1524
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vunac_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1526
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  xor rax, rax
  mov r11, [rbp-120]
  mov r10, [rbp-144]
  cmp r11, r10
  setl al
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1527
  .L1526:
  cmp qword ptr [rbp-136], 0
  jne .L1528
  .L1526x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1529
  .L1528:
  call rt_trap_impossible
  .L1529:
  .L1527:
  jmp .L1525
  .L1524:
  cmp qword ptr [rbp-112], 0
  jne .L1530
  .L1524x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1531
  .L1530:
  call rt_trap_impossible
  .L1531:
  .L1525:
  jmp .L1523
  .L1522:
  lea rax, [rip + rt_zero_ctor]
  .L1523:
  jmp .L1521
  .L1520:
  lea rax, [rip + rt_zero_ctor]
  .L1521:
  jmp .L1519
  .L1518:
  lea rax, [rip + rt_zero_ctor]
  .L1519:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2_x36_s58
vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2_x36_s58:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1532:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1533
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L1535
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1537
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1539
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vunac_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1541
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  xor rax, rax
  mov r11, [rbp-120]
  mov r10, [rbp-144]
  cmp r11, r10
  setle al
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1542
  .L1541:
  cmp qword ptr [rbp-136], 0
  jne .L1543
  .L1541x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1544
  .L1543:
  call rt_trap_impossible
  .L1544:
  .L1542:
  jmp .L1540
  .L1539:
  cmp qword ptr [rbp-112], 0
  jne .L1545
  .L1539x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1546
  .L1545:
  call rt_trap_impossible
  .L1546:
  .L1540:
  jmp .L1538
  .L1537:
  lea rax, [rip + rt_zero_ctor]
  .L1538:
  jmp .L1536
  .L1535:
  lea rax, [rip + rt_zero_ctor]
  .L1536:
  jmp .L1534
  .L1533:
  lea rax, [rip + rt_zero_ctor]
  .L1534:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2_x36_s59
vuna_Vunac_x46_Core_x46_Eval_x46_intPrim2_x36_s59:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1547:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1548
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L1550
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1552
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1554
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vunac_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1556
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  xor rax, rax
  mov r11, [rbp-120]
  mov r10, [rbp-144]
  cmp r11, r10
  setg al
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1557
  .L1556:
  cmp qword ptr [rbp-136], 0
  jne .L1558
  .L1556x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1559
  .L1558:
  call rt_trap_impossible
  .L1559:
  .L1557:
  jmp .L1555
  .L1554:
  cmp qword ptr [rbp-112], 0
  jne .L1560
  .L1554x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1561
  .L1560:
  call rt_trap_impossible
  .L1561:
  .L1555:
  jmp .L1553
  .L1552:
  lea rax, [rip + rt_zero_ctor]
  .L1553:
  jmp .L1551
  .L1550:
  lea rax, [rip + rt_zero_ctor]
  .L1551:
  jmp .L1549
  .L1548:
  lea rax, [rip + rt_zero_ctor]
  .L1549:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_strPrim2_x36_s60
vuna_Vunac_x46_Core_x46_Eval_x46_strPrim2_x36_s60:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1562:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1563
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L1565
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1567
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Core_x46_Eval_x46_asStr
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1569
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vunac_x46_Core_x46_Eval_x46_asStr
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1571
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_strEq
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1572
  .L1571:
  cmp qword ptr [rbp-136], 0
  jne .L1573
  .L1571x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1574
  .L1573:
  call rt_trap_impossible
  .L1574:
  .L1572:
  jmp .L1570
  .L1569:
  cmp qword ptr [rbp-112], 0
  jne .L1575
  .L1569x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1576
  .L1575:
  call rt_trap_impossible
  .L1576:
  .L1570:
  jmp .L1568
  .L1567:
  lea rax, [rip + rt_zero_ctor]
  .L1568:
  jmp .L1566
  .L1565:
  lea rax, [rip + rt_zero_ctor]
  .L1566:
  jmp .L1564
  .L1563:
  lea rax, [rip + rt_zero_ctor]
  .L1564:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_strPrim2_x36_s61
vuna_Vunac_x46_Core_x46_Eval_x46_strPrim2_x36_s61:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1577:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1578
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L1580
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1582
  mov rdi, [rbp-40]
  call vuna_Vunac_x46_Core_x46_Eval_x46_asStr
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1584
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vunac_x46_Core_x46_Eval_x46_asStr
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1586
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Vunac_x46_Core_x46_Eval_x46_strEq
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  call vuna_Core_x46_not
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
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
  mov rax, rdx
  jmp .L1587
  .L1586:
  cmp qword ptr [rbp-136], 0
  jne .L1588
  .L1586x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1589
  .L1588:
  call rt_trap_impossible
  .L1589:
  .L1587:
  jmp .L1585
  .L1584:
  cmp qword ptr [rbp-112], 0
  jne .L1590
  .L1584x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1591
  .L1590:
  call rt_trap_impossible
  .L1591:
  .L1585:
  jmp .L1583
  .L1582:
  lea rax, [rip + rt_zero_ctor]
  .L1583:
  jmp .L1581
  .L1580:
  lea rax, [rip + rt_zero_ctor]
  .L1581:
  jmp .L1579
  .L1578:
  lea rax, [rip + rt_zero_ctor]
  .L1579:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_genericPrim2_x36_s62
vuna_Vunac_x46_Core_x46_Eval_x46_genericPrim2_x36_s62:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1592:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1593
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L1595
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1597
  mov rdi, [rbp-40]
  mov rsi, [rbp-72]
  call vuna_Vunac_x46_Core_x46_Eval_x46_genericCmp
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1599
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  xor rax, rax
  mov r11, [rbp-120]
  test r11, r11
  setl al
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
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
  jmp .L1600
  .L1599:
  cmp qword ptr [rbp-112], 0
  jne .L1601
  .L1599x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1602
  .L1601:
  call rt_trap_impossible
  .L1602:
  .L1600:
  jmp .L1598
  .L1597:
  lea rax, [rip + rt_zero_ctor]
  .L1598:
  jmp .L1596
  .L1595:
  lea rax, [rip + rt_zero_ctor]
  .L1596:
  jmp .L1594
  .L1593:
  lea rax, [rip + rt_zero_ctor]
  .L1594:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Core_x46_Eval_x46_genericPrim2_x36_s63
vuna_Vunac_x46_Core_x46_Eval_x46_genericPrim2_x36_s63:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1603:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1604
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L1606
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1608
  mov rdi, [rbp-40]
  mov rsi, [rbp-72]
  call vuna_Vunac_x46_Core_x46_Eval_x46_genericCmp
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1610
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  xor rax, rax
  mov r11, [rbp-120]
  test r11, r11
  setle al
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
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
  jmp .L1611
  .L1610:
  cmp qword ptr [rbp-112], 0
  jne .L1612
  .L1610x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1613
  .L1612:
  call rt_trap_impossible
  .L1613:
  .L1611:
  jmp .L1609
  .L1608:
  lea rax, [rip + rt_zero_ctor]
  .L1609:
  jmp .L1607
  .L1606:
  lea rax, [rip + rt_zero_ctor]
  .L1607:
  jmp .L1605
  .L1604:
  lea rax, [rip + rt_zero_ctor]
  .L1605:
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
