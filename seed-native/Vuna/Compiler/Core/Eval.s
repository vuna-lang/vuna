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
  .quad 4
  .ascii "Type"
.Llit_4:
  .quad 5
  .ascii "Type "
.Llit_5:
  .quad 1
  .ascii "?"
.align 8
.Lflt_0:
  .double 1.0
.align 8
.Lflt_1:
  .double 0.0
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_lookupEnv
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_lookupEnv:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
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
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-80], 0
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
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalFuelMax
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalFuelMax:
  mov rax, 1000000
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalAlts
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalAlts:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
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
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderPair_1]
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalAlts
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
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L11
  .L10:
  call rt_trap_impossible
  .L11:
  .L9:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_spineAppend
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_spineAppend:
  push rbp
  mov rbp, rsp
  sub rsp, 240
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
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L14
  .L13:
  cmp qword ptr [rbp-40], 0
  jne .L15
  .L13x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-200], rdx
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-224], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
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
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asInt
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asInt:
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
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L19:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natMax
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natMax:
  mov rax, 4611686018427387903
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natSatAdd
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natSatAdd:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L20:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natMax]
  mov rsi, [rbp-24]
  call rt_sub
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L21
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natMax]
  jmp .L22
  .L21:
  mov rax, [rbp-16]
  mov r11, [rbp-24]
  add rax, r11
  shl rax, 1
  sar rax, 1
  .L22:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalConValue
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalConValue:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L23:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L24
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L26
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
  jmp .L27
  .L26:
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
  .L27:
  jmp .L25
  .L24:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  test rax, rax
  je .L28
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L30
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L32
  mov rax, [rbp-104]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 14
  jne .L34
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov qword ptr [rbp-160], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natMax]
  mov rsi, 1
  call rt_sub
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L36
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natMax]
  jmp .L37
  .L36:
  mov rax, [rbp-152]
  add rax, 1
  shl rax, 1
  sar rax, 1
  .L37:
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
  jmp .L35
  .L34:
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
  .L35:
  jmp .L33
  .L32:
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
  .L33:
  jmp .L31
  .L30:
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
  .L31:
  jmp .L29
  .L28:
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
  .L29:
  .L25:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natSatMul
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natSatMul:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov r12, rdi
  mov rbx, rsi
  .L38:
  test r12, r12
  jg .L39
  .L38x:
  mov rax, 1
  jmp .L40x
  .L39:
  xor rax, rax
  test rbx, rbx
  setle al
  .L40:
  test rax, rax
  je .L41
  .L40x:
  mov rax, 0
  jmp .L42
  .L41:
  mov qword ptr [rbp-32], r12
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natMax]
  mov rsi, rbx
  call rt_div
  mov qword ptr [rbp-40], rax
  mov rdi, r12
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L43
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natMax]
  jmp .L44
  .L43:
  mov rax, r12
  imul rax, rbx
  shl rax, 1
  sar rax, 1
  .L44:
  .L42:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natTruncSub
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natTruncSub:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L45:
  cmp rdi, rsi
  jg .L46
  .L45x:
  mov rax, 0
  jmp .L47
  .L46:
  mov rax, rdi
  sub rax, rsi
  shl rax, 1
  sar rax, 1
  .L47:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natValueMaybe
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natValueMaybe:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  .L48:
  test rbx, rbx
  jg .L49
  .L48x:
  mov rax, 0
  jmp .L50
  .L49:
  mov rdi, rbx
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natMax]
  call rt_ge_int
  test rax, rax
  je .L51
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natMax]
  jmp .L52
  .L51:
  mov rax, rbx
  .L52:
  .L50:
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
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natValueToInt
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natValueToInt:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 528
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L53:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 5
  jne .L54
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
  jne .L56
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L58
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L60
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  test rax, rax
  je .L62
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natSuccInt
  .L62:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L63:
  jmp .L61
  .L60:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L61:
  jmp .L59
  .L58:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L59:
  jmp .L57
  .L56:
  cmp qword ptr [rbp-64], 6
  jne .L64
  .L56x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 0
  jne .L66
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  test rax, rax
  je .L68
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natSuccInt
  .L68:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L69:
  jmp .L67
  .L66:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L67:
  jmp .L65
  .L64:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L65:
  .L57:
  jmp .L55
  .L54:
  cmp rbx, 3
  jne .L70
  .L54x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 1
  jne .L72
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natCtorInt
  .L72:
  cmp qword ptr [rbp-224], 0
  jne .L74
  .L72x:
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov rdx, [rbp-216]
  mov rax, [rdx+16]
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  jmp .L75
  .L74:
  call rt_trap_impossible
  .L75:
  .L73:
  jmp .L71
  .L70:
  cmp rbx, 6
  jne .L76
  .L70x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-280]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L78
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  cmp qword ptr [rbp-304], 0
  jne .L80
  mov rax, 0
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  jmp .L81
  .L80:
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L81:
  jmp .L79
  .L78:
  mov rdi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  test rax, rax
  je .L82
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-344], rax
  cmp qword ptr [rbp-344], 1
  jne .L84
  mov rdx, [rbp-336]
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-376], rax
  cmp qword ptr [rbp-376], 0
  jne .L86
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natValueToInt
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-392], rax
  cmp qword ptr [rbp-392], 1
  jne .L88
  mov rdx, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov qword ptr [rbp-408], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natMax]
  mov rsi, 1
  call rt_sub
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L90
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natMax]
  jmp .L91
  .L90:
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  add rax, 1
  shl rax, 1
  sar rax, 1
  .L91:
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-432], 0
  jmp .L89
  .L88:
  cmp qword ptr [rbp-392], 0
  jne .L92
  .L88x:
  call rt_alloc16
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-440], 0
  jmp .L93
  .L92:
  call rt_trap_impossible
  .L93:
  .L89:
  jmp .L87
  .L86:
  call rt_alloc16
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L87:
  jmp .L85
  .L84:
  call rt_alloc16
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L85:
  jmp .L83
  .L82:
  call rt_alloc16
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L83:
  .L79:
  jmp .L77
  .L76:
  cmp rbx, 14
  jne .L94
  .L76x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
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
  mov qword ptr [rbp-488], 0
  jmp .L95
  .L94:
  cmp rbx, 9
  jne .L96
  .L94x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-504]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-512], 0
  jmp .L97
  .L96:
  call rt_alloc16
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L97:
  .L95:
  .L77:
  .L71:
  .L55:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natSuccInt
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natSuccInt:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L98:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natValueToInt
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L99
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natMax]
  mov rsi, 1
  call rt_sub
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L101
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natMax]
  jmp .L102
  .L101:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  add rax, 1
  shl rax, 1
  sar rax, 1
  .L102:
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
  jmp .L100
  .L99:
  cmp qword ptr [rbp-32], 0
  jne .L103
  .L99x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L104
  .L103:
  call rt_trap_impossible
  .L104:
  .L100:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natCtorInt
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natCtorInt:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L105:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  call rt_str_eq
  test rax, rax
  je .L106
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L108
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
  jmp .L109
  .L108:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L109:
  jmp .L107
  .L106:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  test rax, rax
  je .L110
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L112
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L114
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natValueToInt
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L116
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov qword ptr [rbp-144], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natMax]
  mov rsi, 1
  call rt_sub
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L118
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natMax]
  jmp .L119
  .L118:
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  add rax, 1
  shl rax, 1
  sar rax, 1
  .L119:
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
  jmp .L117
  .L116:
  cmp qword ptr [rbp-128], 0
  jne .L120
  .L116x:
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L121
  .L120:
  call rt_trap_impossible
  .L121:
  .L117:
  jmp .L115
  .L114:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L115:
  jmp .L113
  .L112:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L113:
  jmp .L111
  .L110:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L111:
  .L107:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asNat
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asNat:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L122:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natValueToInt
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatMantissaGo
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatMantissaGo:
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
  .L123:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L124
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  cmp rax, 46
  jne .L126
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rax
  mov r15, 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  jmp .L123
  .L126:
  mov rax, [rbp-88]
  cmp rax, 48
  jl .L128
  xor rax, rax
  mov r11, [rbp-88]
  cmp r11, 57
  setle al
  jmp .L129
  .L128:
  mov rax, 0
  .L129:
  test rax, rax
  je .L130
  .L129x:
  mov rax, [rbp-56]
  xor rax, 1
  je .L132
  xor rax, rax
  mov r11, [rbp-88]
  cmp r11, 48
  sete al
  jmp .L133
  .L132:
  mov rax, 0
  .L133:
  test rax, rax
  je .L134
  .L133x:
  test r15, r15
  je .L136
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rax
  mov r15, 1
  mov rax, 0
  mov qword ptr [rbp-56], rax
  jmp .L123
  .L136:
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rax
  mov r15, 0
  add r13, 1
  mov rax, 0
  mov qword ptr [rbp-56], rax
  jmp .L123
  .L134:
  mov rax, r12
  shl rax, 1
  sar rax, 1
  cmp rax, 18
  jge .L138
  test r15, r15
  je .L140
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
  jmp .L123
  .L140:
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
  jmp .L123
  .L138:
  test r15, r15
  je .L142
  .L138x:
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rax
  mov r15, 1
  mov rax, 1
  mov qword ptr [rbp-56], rax
  add rbx, 1
  jmp .L123
  .L142:
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rax
  mov r15, 0
  add r13, 1
  mov rax, 1
  mov qword ptr [rbp-56], rax
  add rbx, 1
  jmp .L123
  .L139:
  .L135:
  jmp .L131
  .L130:
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], rax
  jmp .L123
  .L131:
  .L127:
  jmp .L125
  .L124:
  cmp qword ptr [rbp-80], 0
  jne .L144
  .L124x:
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
  jmp .L145
  .L144:
  call rt_trap_impossible
  .L145:
  .L125:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_charsAre
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_charsAre:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L146:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L147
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
  jne .L149
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  cmp rax, [rbp-80]
  jne .L151
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], rax
  jmp .L146
  .L151:
  mov rax, 0
  .L152:
  jmp .L150
  .L149:
  mov rax, 0
  .L150:
  jmp .L148
  .L147:
  cmp qword ptr [rbp-40], 0
  jne .L153
  .L147x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L155
  mov rax, 1
  jmp .L156
  .L155:
  mov rax, 0
  .L156:
  jmp .L154
  .L153:
  call rt_trap_impossible
  .L154:
  .L148:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_digitsOfChars
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_digitsOfChars:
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
  .L157:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L158
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  cmp rax, 48
  jl .L160
  xor rax, rax
  mov r11, [rbp-48]
  cmp r11, 57
  setle al
  jmp .L161
  .L160:
  mov rax, 0
  .L161:
  test rax, rax
  je .L162
  .L161x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  imul rbx, 10
  mov r11, [rbp-48]
  sub r11, 48
  add rbx, r11
  jmp .L157
  .L162:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  jmp .L157
  .L158:
  cmp qword ptr [rbp-40], 0
  jne .L164
  .L158x:
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  jmp .L165
  .L164:
  call rt_trap_impossible
  .L165:
  .L159:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_expOfChars
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_expOfChars:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L166:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L167
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  cmp rax, 45
  jne .L169
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_digitsOfChars
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_sub
  .L169:
  mov rax, [rbp-40]
  cmp rax, 43
  jne .L171
  mov rdi, [rbp-48]
  mov rsi, 0
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_digitsOfChars
  .L171:
  mov rdi, [rbp-16]
  mov rsi, 0
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_digitsOfChars
  .L167:
  mov rdi, [rbp-16]
  mov rsi, 0
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_digitsOfChars
  .L168:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatSplitExpGo
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatSplitExpGo:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L173:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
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
  cmp rax, 101
  jne .L176
  mov rax, 1
  jmp .L177x
  .L176:
  xor rax, rax
  mov r11, [rbp-48]
  cmp r11, 69
  sete al
  .L177:
  test rax, rax
  je .L178
  .L177x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_List_x46_reverseOnto
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_expOfChars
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
  jmp .L179
  .L178:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  mov qword ptr [rbp-24], rdx
  jmp .L173
  .L179:
  jmp .L175
  .L174:
  cmp qword ptr [rbp-40], 0
  jne .L180
  .L174x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov qword ptr [rbp-152], 0
  call vuna_Base_x46_Data_x46_List_x46_reverseOnto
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
  jmp .L181
  .L180:
  call rt_trap_impossible
  .L181:
  .L175:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_pow10Of
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_pow10Of:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  .L182:
  test rbx, rbx
  jg .L183
  .L182x:
  mov rax, 1
  jmp .L184
  .L183:
  cmp rbx, 18
  jle .L185
  .L183x:
  mov rax, 1000000000000000000
  jmp .L186
  .L185:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_pow10Of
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
  .L186:
  .L184:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_pow10Float
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_pow10Float:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  .L187:
  test rbx, rbx
  jg .L188
  .L187x:
  lea rax, [rip + .Lflt_0]
  jmp .L189
  .L188:
  cmp rbx, 18
  jg .L190
  .L188x:
  mov rdi, rbx
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_pow10Of
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_float_from_int
  .L190:
  mov rdi, 18
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_pow10Of
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov qword ptr [rbp-32], 0
  call rt_float_from_int
  mov qword ptr [rbp-40], rax
  mov rax, rbx
  sub rax, 18
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_pow10Float
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_float_mul
  .L189:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_scaleFloatPow10
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_scaleFloatPow10:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  movsd xmm8, qword ptr [rsi]
  movsd qword ptr [rbp-24], xmm8
  .L192:
  test rbx, rbx
  jne .L193
  .L192x:
  mov rdi, 8
  movsd qword ptr [rbp-24], xmm8
  call rt_alloc_leaf
  movsd xmm8, qword ptr [rbp-24]
  mov r11, rax
  movsd qword ptr [r11], xmm8
  mov rax, r11
  jmp .L194
  .L193:
  test rbx, rbx
  jle .L195
  .L193x:
  mov rdi, 8
  movsd qword ptr [rbp-24], xmm8
  call rt_alloc_leaf
  movsd xmm8, qword ptr [rbp-24]
  mov r11, rax
  movsd qword ptr [r11], xmm8
  mov qword ptr [rbp-32], r11
  mov rdi, rbx
  movsd qword ptr [rbp-24], xmm8
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_pow10Float
  movsd xmm8, qword ptr [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_float_mul
  .L195:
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_pow10Float
  movsd xmm8, qword ptr [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_float_div
  .L194:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatMagOfChars
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatMagOfChars:
  push rbp
  mov rbp, rsp
  sub rsp, 672
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L197:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rax, 110
  mov qword ptr [rbp-32], rax
  mov rax, 97
  mov qword ptr [rbp-40], rax
  mov rax, 110
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-64], rdx
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_charsAre
  test rax, rax
  je .L198
  mov rdi, 8
  call rt_alloc_leaf
  mov r11, rax
  movsd xmm0, qword ptr [rip + .Lflt_1]
  divsd xmm0, qword ptr [rip + .Lflt_1]
  movsd qword ptr [r11], xmm0
  mov rax, r11
  jmp .L199
  .L198:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rax, 105
  mov qword ptr [rbp-128], rax
  mov rax, 110
  mov qword ptr [rbp-136], rax
  mov rax, 102
  mov qword ptr [rbp-144], rax
  mov rax, 105
  mov qword ptr [rbp-152], rax
  mov rax, 110
  mov qword ptr [rbp-160], rax
  mov rax, 105
  mov qword ptr [rbp-168], rax
  mov rax, 116
  mov qword ptr [rbp-176], rax
  mov rax, 121
  mov qword ptr [rbp-184], rax
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-200], rdx
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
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
  mov rax, [rbp-176]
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
  mov rax, [rbp-168]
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
  mov rax, [rbp-160]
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
  mov rax, [rbp-152]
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
  mov rax, [rbp-144]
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
  mov rax, [rbp-136]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-312], rdx
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_charsAre
  test rax, rax
  je .L200
  mov rdi, 8
  call rt_alloc_leaf
  mov r11, rax
  movsd xmm0, qword ptr [rip + .Lflt_0]
  divsd xmm0, qword ptr [rip + .Lflt_1]
  movsd qword ptr [r11], xmm0
  mov rax, r11
  jmp .L201
  .L200:
  mov rax, [rbp-16]
  mov qword ptr [rbp-336], rax
  mov rax, 105
  mov qword ptr [rbp-344], rax
  mov rax, 110
  mov qword ptr [rbp-352], rax
  mov rax, 102
  mov qword ptr [rbp-360], rax
  call rt_alloc16
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-376], rdx
  call rt_alloc32
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-392], rdx
  call rt_alloc32
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-392]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-408], rdx
  call rt_alloc32
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-408]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-336]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_charsAre
  test rax, rax
  je .L202
  mov rdi, 8
  call rt_alloc_leaf
  mov r11, rax
  movsd xmm0, qword ptr [rip + .Lflt_0]
  divsd xmm0, qword ptr [rip + .Lflt_1]
  movsd qword ptr [r11], xmm0
  mov rax, r11
  jmp .L203
  .L202:
  mov rax, [rbp-16]
  mov qword ptr [rbp-432], rax
  call rt_alloc16
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-432]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatSplitExpGo
  mov qword ptr [rbp-456], rax
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-464]
  mov rax, [rdx+8]
  mov rax, [rbp-472]
  mov qword ptr [rbp-488], rax
  mov rax, 1
  mov qword ptr [rbp-496], rax
  mov rax, 0
  mov qword ptr [rbp-504], rax
  mov rax, 0
  mov qword ptr [rbp-512], rax
  mov rax, 0
  mov qword ptr [rbp-520], rax
  mov rax, 0
  mov qword ptr [rbp-528], rax
  mov rax, 0
  mov qword ptr [rbp-536], rax
  sub rsp, 8
  mov rax, [rbp-536]
  push rax
  mov rdi, [rbp-488]
  mov rsi, [rbp-496]
  mov rdx, [rbp-504]
  mov rcx, [rbp-512]
  mov r8, [rbp-520]
  mov r9, [rbp-528]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatMantissaGo
  add rsp, 16
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-552]
  mov rax, [rdx+8]
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-584]
  mov rax, [rdx+8]
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-576]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-640], rax
  mov rdx, [rbp-632]
  mov rax, [rdx+8]
  mov rax, [rbp-640]
  mov qword ptr [rbp-656], rax
  mov rdi, rax
  call rt_float_from_int
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-624]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_scaleFloatPow10
  .L203:
  .L201:
  .L199:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatOfRaw
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatOfRaw:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L204:
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L205
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  cmp rax, 45
  jne .L207
  mov rdi, 8
  call rt_alloc_leaf
  mov r11, rax
  movsd xmm0, qword ptr [rip + .Lflt_1]
  subsd xmm0, qword ptr [rip + .Lflt_0]
  movsd qword ptr [r11], xmm0
  mov qword ptr [rbp-64], r11
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatMagOfChars
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_float_mul
  .L207:
  mov rax, [rbp-48]
  cmp rax, 43
  jne .L209
  mov rdi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatMagOfChars
  .L209:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatMagOfChars
  .L205:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatMagOfChars
  .L206:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asFloat
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asFloat:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L211:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 13
  jne .L212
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
  jmp .L213
  .L212:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L213:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asStr
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asStr:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L214:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 10
  jne .L215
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
  jmp .L216
  .L215:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L216:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asBool
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asBool:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L217:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 11
  jne .L218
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
  jmp .L219
  .L218:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L219:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L220:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L221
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
  jne .L223
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L225
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 9
  jne .L227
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
  jmp .L228
  .L227:
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L228:
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 1
  jne .L229
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 9
  jne .L231
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L232
  .L231:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L232:
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 1
  jne .L233
  mov rdx, [rbp-232]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-256]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L235
  mov rsi, [rbp-264]
  mov rdx, [rbp-272]
  mov rdi, [rbp-256]
  mov r11, [rdi]
  call r11
  jmp .L236
  .L235:
  mov rax, [rbp-272]
  push rax
  mov rax, [rbp-264]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-256]
  call rt_apply
  add rsp, 16
  .L236:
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
  jmp .L234
  .L233:
  cmp qword ptr [rbp-240], 0
  jne .L237
  .L233x:
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L238
  .L237:
  call rt_trap_impossible
  .L238:
  .L234:
  jmp .L230
  .L229:
  cmp qword ptr [rbp-168], 0
  jne .L239
  .L229x:
  call rt_alloc16
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L240
  .L239:
  call rt_trap_impossible
  .L240:
  .L230:
  jmp .L226
  .L225:
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L226:
  jmp .L224
  .L223:
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L224:
  jmp .L222
  .L221:
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L222:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2Div
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2Div:
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L241:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L242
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
  jne .L244
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L246
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 9
  jne .L248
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
  jmp .L249
  .L248:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L249:
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L250
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 9
  jne .L252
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
  jmp .L253
  .L252:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L253:
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 1
  jne .L254
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  test rax, rax
  jne .L256
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L257
  .L256:
  mov rdi, [rbp-168]
  mov rsi, [rbp-240]
  call rt_div
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-272], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L257:
  jmp .L255
  .L254:
  cmp qword ptr [rbp-232], 0
  jne .L258
  .L254x:
  call rt_alloc16
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L259
  .L258:
  call rt_trap_impossible
  .L259:
  .L255:
  jmp .L251
  .L250:
  cmp qword ptr [rbp-160], 0
  jne .L260
  .L250x:
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L261
  .L260:
  call rt_trap_impossible
  .L261:
  .L251:
  jmp .L247
  .L246:
  call rt_alloc16
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L247:
  jmp .L245
  .L244:
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L245:
  jmp .L243
  .L242:
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L243:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natPrim2Div
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natPrim2Div:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L262:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L263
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
  jne .L265
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L267
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natValueToInt
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L269
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natValueToInt
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L271
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  test rax, rax
  jg .L273
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L274
  .L273:
  mov rdi, [rbp-120]
  mov rsi, [rbp-144]
  call rt_div
  mov qword ptr [rbp-160], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natValueMaybe
  .L274:
  jmp .L272
  .L271:
  cmp qword ptr [rbp-136], 0
  jne .L275
  .L271x:
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L276
  .L275:
  call rt_trap_impossible
  .L276:
  .L272:
  jmp .L270
  .L269:
  cmp qword ptr [rbp-112], 0
  jne .L277
  .L269x:
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L278
  .L277:
  call rt_trap_impossible
  .L278:
  .L270:
  jmp .L268
  .L267:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L268:
  jmp .L266
  .L265:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L266:
  jmp .L264
  .L263:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L264:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strEq
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strEq:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L279:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_genericCmp
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_genericCmp:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L280:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 14
  jne .L281
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 14
  jne .L283
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  cmp rax, [rbp-72]
  jne .L285
  mov rax, 0
  jmp .L286
  .L285:
  mov rax, [rbp-48]
  cmp rax, [rbp-72]
  jge .L287
  mov rax, 0
  sub rax, 1
  jmp .L288
  .L287:
  mov rax, 1
  .L288:
  .L286:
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
  jmp .L284
  .L283:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L284:
  jmp .L282
  .L281:
  cmp rbx, 11
  jne .L289
  .L281x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 11
  jne .L291
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_Base_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 0
  jne .L293
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-136]
  mov rax, [rdx+16]
  mov rax, [rbp-152]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L295
  mov rsi, [rbp-176]
  mov rdx, [rbp-184]
  mov rdi, [rbp-168]
  mov r11, [rdi]
  call r11
  jmp .L296
  .L295:
  mov rax, [rbp-184]
  push rax
  mov rax, [rbp-176]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-168]
  call rt_apply
  add rsp, 16
  .L296:
  jmp .L294
  .L293:
  call rt_trap_impossible
  .L294:
  test rax, rax
  je .L297
  .L294x:
  mov rax, 0
  jmp .L298
  .L297:
  mov rax, [rbp-104]
  test rax, rax
  je .L299
  mov rax, 1
  jmp .L300
  .L299:
  mov rax, 0
  sub rax, 1
  .L300:
  .L298:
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
  jmp .L292
  .L291:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L292:
  jmp .L290
  .L289:
  cmp rbx, 10
  jne .L301
  .L289x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 10
  jne .L303
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L305
  mov rax, 0
  jmp .L306
  .L305:
  mov rdi, [rbp-216]
  mov rsi, [rbp-240]
  call rt_str_lt
  test rax, rax
  je .L307
  mov rax, 0
  sub rax, 1
  jmp .L308
  .L307:
  mov rax, 1
  .L308:
  .L306:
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
  jmp .L304
  .L303:
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L304:
  jmp .L302
  .L301:
  cmp rbx, 9
  jne .L309
  .L301x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 9
  jne .L311
  mov rdx, [rbp-280]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-272]
  cmp rax, [rbp-296]
  jne .L313
  mov rax, 0
  jmp .L314
  .L313:
  mov rax, [rbp-272]
  cmp rax, [rbp-296]
  jge .L315
  mov rax, 0
  sub rax, 1
  jmp .L316
  .L315:
  mov rax, 1
  .L316:
  .L314:
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L312
  .L311:
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L312:
  jmp .L310
  .L309:
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L310:
  .L302:
  .L290:
  .L282:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_valueEqFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_valueEqFuel:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 912
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-864], 0
  mov qword ptr [rbp-856], 0
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L317:
  test r12, r12
  jg .L318
  .L317x:
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  jmp .L319
  .L318:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L320
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L322
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  xor rax, rax
  mov r11, [rbp-64]
  mov r10, [rbp-88]
  cmp r11, r10
  sete al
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
  mov qword ptr [rbp-104], 0
  jmp .L323
  .L322:
  mov rax, 0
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
  .L323:
  jmp .L321
  .L320:
  cmp rbx, 9
  jne .L324
  .L320x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 9
  jne .L326
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  xor rax, rax
  mov r11, [rbp-128]
  mov r10, [rbp-152]
  cmp r11, r10
  sete al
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
  mov qword ptr [rbp-168], 0
  jmp .L327
  .L326:
  mov rax, 0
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
  .L327:
  jmp .L325
  .L324:
  cmp rbx, 14
  jne .L328
  .L324x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 14
  jne .L330
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  xor rax, rax
  mov r11, [rbp-192]
  mov r10, [rbp-216]
  cmp r11, r10
  sete al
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
  mov qword ptr [rbp-232], 0
  jmp .L331
  .L330:
  mov rax, 0
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L331:
  jmp .L329
  .L328:
  cmp rbx, 10
  jne .L332
  .L328x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 10
  jne .L334
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rsi, rax
  mov qword ptr [rbp-280], 0
  call rt_str_eq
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
  mov qword ptr [rbp-296], 0
  jmp .L335
  .L334:
  mov rax, 0
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L335:
  jmp .L333
  .L332:
  cmp rbx, 13
  jne .L336
  .L332x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  cmp qword ptr [rbp-336], 13
  jne .L338
  mov rdx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  movsd xmm0, qword ptr [rax]
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  movsd xmm1, qword ptr [rax]
  ucomisd xmm0, xmm1
  setnp al
  movzx rax, al
  sete dl
  and rdx, 1
  and rax, rdx
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-360], 0
  jmp .L339
  .L338:
  mov rax, 0
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L339:
  jmp .L337
  .L336:
  cmp rbx, 11
  jne .L340
  .L336x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-400], rax
  cmp qword ptr [rbp-400], 11
  jne .L342
  mov rdx, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-408], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_Base_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool]
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-424], rax
  cmp qword ptr [rbp-424], 0
  jne .L344
  mov rdx, [rbp-416]
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rax, [rdx+16]
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-448]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L346
  mov rsi, [rbp-456]
  mov rdx, [rbp-464]
  mov rdi, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov r11, [rdi]
  call r11
  jmp .L347
  .L346:
  mov rax, [rbp-464]
  push rax
  mov rax, [rbp-456]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-448]
  call rt_apply
  add rsp, 16
  .L347:
  jmp .L345
  .L344:
  call rt_trap_impossible
  .L345:
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-480], 0
  jmp .L343
  .L342:
  mov rax, 0
  mov qword ptr [rbp-488], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-488]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L343:
  jmp .L341
  .L340:
  cmp rbx, 6
  jne .L348
  .L340x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-528], rax
  cmp qword ptr [rbp-528], 6
  jne .L350
  mov rdx, [rbp-520]
  mov rax, [rdx+8]
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rsi, [rbp-536]
  mov qword ptr [rbp-536], 0
  call rt_str_eq
  test rax, rax
  je .L352
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-552]
  mov rsi, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_valueListEqFuel
  .L352:
  mov rax, 0
  mov qword ptr [rbp-576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-576]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L353:
  jmp .L351
  .L350:
  mov rax, 0
  mov qword ptr [rbp-592], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-592]
  mov rdx, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L351:
  jmp .L349
  .L348:
  cmp rbx, 3
  jne .L354
  .L348x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-624], rax
  cmp qword ptr [rbp-624], 3
  jne .L356
  mov rdx, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-632], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-656], rax
  mov rdi, [rbp-640]
  mov rsi, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_neutralEqFuel
  .L356:
  mov rax, 0
  mov qword ptr [rbp-664], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-664]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L357:
  jmp .L355
  .L354:
  cmp rbx, 1
  jne .L358
  .L354x:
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
  call rt_alloc16
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-720], 0
  jmp .L359
  .L358:
  cmp rbx, 2
  jne .L360
  .L358x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-752], 0
  jmp .L361
  .L360:
  cmp rbx, 4
  jne .L362
  .L360x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-776], 0
  jmp .L363
  .L362:
  cmp rbx, 5
  jne .L364
  .L362x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-800], 0
  jmp .L365
  .L364:
  cmp rbx, 7
  jne .L366
  .L364x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-824], 0
  jmp .L367
  .L366:
  cmp rbx, 8
  jne .L368
  .L366x:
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
  call rt_alloc16
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-872], 0
  jmp .L369
  .L368:
  cmp rbx, 12
  jne .L370
  .L368x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-904], 0
  jmp .L371
  .L370:
  call rt_trap_impossible
  .L371:
  .L369:
  .L367:
  .L365:
  .L363:
  .L361:
  .L359:
  .L355:
  .L349:
  .L341:
  .L337:
  .L333:
  .L329:
  .L325:
  .L321:
  .L319:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_neutralEqFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_neutralEqFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L372:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L373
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
  jne .L375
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
  je .L377
  xor rax, rax
  mov r11, [rbp-64]
  mov r10, [rbp-104]
  cmp r11, r10
  sete al
  jmp .L378
  .L377:
  mov rax, 0
  .L378:
  test rax, rax
  je .L379
  .L378x:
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_valueListEqFuel
  .L379:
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
  .L380:
  jmp .L376
  .L375:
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
  .L376:
  jmp .L374
  .L373:
  cmp qword ptr [rbp-48], 1
  jne .L381
  .L373x:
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
  jne .L383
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
  je .L385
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_valueListEqFuel
  .L385:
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
  .L386:
  jmp .L384
  .L383:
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
  .L384:
  jmp .L382
  .L381:
  call rt_trap_impossible
  .L382:
  .L374:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_valueListEqFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_valueListEqFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L387:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L388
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
  jne .L390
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_valueEqFuel
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L392
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L393
  .L392:
  cmp qword ptr [rbp-120], 1
  jne .L394
  .L392x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  test rax, rax
  je .L396
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-32], rax
  jmp .L387
  .L396:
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
  .L397:
  jmp .L395
  .L394:
  call rt_trap_impossible
  .L395:
  .L393:
  jmp .L391
  .L390:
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
  .L391:
  jmp .L389
  .L388:
  cmp qword ptr [rbp-48], 0
  jne .L398
  .L388x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 0
  jne .L400
  mov rax, 1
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
  mov qword ptr [rbp-200], 0
  jmp .L401
  .L400:
  mov rax, 0
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L401:
  jmp .L399
  .L398:
  call rt_trap_impossible
  .L399:
  .L389:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_isHostLabel
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_isHostLabel:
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
  .L402:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 3
  jne .L403
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L405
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
  jne .L407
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
  jne .L409
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effNamedName]
  call rt_str_eq
  test rax, rax
  je .L411
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rax
  jmp .L402
  .L411:
  mov rax, 0
  .L412:
  jmp .L410
  .L409:
  mov rax, 0
  .L410:
  jmp .L408
  .L407:
  cmp qword ptr [rbp-88], 0
  jne .L413
  .L407x:
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effHostOpName]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L413:
  call rt_trap_impossible
  .L414:
  .L408:
  jmp .L406
  .L405:
  mov rax, 0
  .L406:
  jmp .L404
  .L403:
  mov rax, 0
  .L404:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strHashChars
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strHashChars:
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
  .L415:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L416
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
  jmp .L415
  .L416:
  cmp qword ptr [rbp-40], 0
  jne .L418
  .L416x:
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  jmp .L419
  .L418:
  call rt_trap_impossible
  .L419:
  .L417:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strHashOf
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strHashOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L420:
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-24], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strHashChars
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_nthByte
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_nthByte:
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
  .L421:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L422
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test rbx, rbx
  jg .L424
  mov rax, [rbp-48]
  jmp .L425
  .L424:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  sub rbx, 1
  jmp .L421
  .L425:
  jmp .L423
  .L422:
  cmp qword ptr [rbp-40], 0
  jne .L426
  .L422x:
  mov rax, -1
  jmp .L427
  .L426:
  call rt_trap_impossible
  .L427:
  .L423:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strAtBytes
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strAtBytes:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  .L428:
  test rbx, rbx
  jge .L429
  .L428x:
  mov rax, 1
  jmp .L430x
  .L429:
  mov r11, rbx
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-40], rax
  mov rdi, r11
  mov rsi, rax
  call rt_ge_int
  .L430:
  test rax, rax
  je .L431
  .L430x:
  mov rax, -1
  jmp .L432
  .L431:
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_nthByte
  .L432:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_atPrim
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_atPrim:
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L433:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L434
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
  jne .L436
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L438
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 10
  jne .L440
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
  jmp .L441
  .L440:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L441:
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L442
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 9
  jne .L444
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
  jmp .L445
  .L444:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L445:
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 1
  jne .L446
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strAtBytes
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-264], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L447
  .L446:
  cmp qword ptr [rbp-232], 0
  jne .L448
  .L446x:
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L449
  .L448:
  call rt_trap_impossible
  .L449:
  .L447:
  jmp .L443
  .L442:
  cmp qword ptr [rbp-160], 0
  jne .L450
  .L442x:
  call rt_alloc16
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L451
  .L450:
  call rt_trap_impossible
  .L451:
  .L443:
  jmp .L439
  .L438:
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L439:
  jmp .L437
  .L436:
  call rt_alloc16
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L437:
  jmp .L435
  .L434:
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L435:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_takeBytes
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_takeBytes:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L452:
  mov rax, [rbp-16]
  test rax, rax
  jg .L453
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  jmp .L454
  .L453:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L455
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  jmp .L456
  .L455:
  cmp qword ptr [rbp-48], 1
  jne .L457
  .L455x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_takeBytes
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L458
  .L457:
  call rt_trap_impossible
  .L458:
  .L456:
  .L454:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_dropBytes
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_dropBytes:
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
  .L459:
  test rbx, rbx
  jg .L460
  .L459x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L461
  .L460:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L462
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  jmp .L463
  .L462:
  cmp qword ptr [rbp-40], 1
  jne .L464
  .L462x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  sub rbx, 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-24], rax
  jmp .L459
  .L464:
  call rt_trap_impossible
  .L465:
  .L463:
  .L461:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_substringBytes
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_substringBytes:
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
  .L466:
  mov rax, [rbp-32]
  mov rbx, [rax]
  test r13, r13
  jge .L467
  mov rax, 0
  jmp .L468
  .L467:
  cmp r13, rbx
  jle .L469
  .L467x:
  mov rax, rbx
  jmp .L470
  .L469:
  mov rax, r13
  .L470:
  .L468:
  mov qword ptr [rbp-48], rax
  test r12, r12
  jge .L471
  mov rax, 0
  jmp .L472
  .L471:
  mov rax, [rbp-48]
  add rax, r12
  shl rax, 1
  sar rax, 1
  cmp rax, rbx
  jle .L473
  mov rax, rbx
  mov r11, [rbp-48]
  sub rax, r11
  shl rax, 1
  sar rax, 1
  jmp .L474
  .L473:
  mov rax, r12
  .L474:
  .L472:
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  call rt_strUnpack
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_dropBytes
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_takeBytes
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp rt_strPack
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_substringPrim
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_substringPrim:
  push rbp
  mov rbp, rsp
  sub rsp, 432
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L475:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L476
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
  jne .L478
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
  jne .L480
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L482
  mov rax, [rbp-40]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 9
  jne .L484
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
  jmp .L485
  .L484:
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L485:
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 1
  jne .L486
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 9
  jne .L488
  mov rdx, [rbp-208]
  mov rax, [rdx+8]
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
  jmp .L489
  .L488:
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L489:
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 1
  jne .L490
  mov rdx, [rbp-256]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 10
  jne .L492
  mov rdx, [rbp-280]
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L493
  .L492:
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L493:
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  cmp qword ptr [rbp-336], 1
  jne .L494
  mov rdx, [rbp-328]
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-272]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_substringBytes
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-352]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-368], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L495
  .L494:
  cmp qword ptr [rbp-336], 0
  jne .L496
  .L494x:
  call rt_alloc16
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L497
  .L496:
  call rt_trap_impossible
  .L497:
  .L495:
  jmp .L491
  .L490:
  cmp qword ptr [rbp-264], 0
  jne .L498
  .L490x:
  call rt_alloc16
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L499
  .L498:
  call rt_trap_impossible
  .L499:
  .L491:
  jmp .L487
  .L486:
  cmp qword ptr [rbp-192], 0
  jne .L500
  .L486x:
  call rt_alloc16
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L501
  .L500:
  call rt_trap_impossible
  .L501:
  .L487:
  jmp .L483
  .L482:
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L483:
  jmp .L481
  .L480:
  call rt_alloc16
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L481:
  jmp .L479
  .L478:
  call rt_alloc16
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L479:
  jmp .L477
  .L476:
  call rt_alloc16
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L477:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_argAt
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_argAt:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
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
  test rbx, rbx
  jg .L505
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
  jmp .L506
  .L505:
  sub rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L502
  .L506:
  jmp .L504
  .L503:
  cmp qword ptr [rbp-40], 0
  jne .L507
  .L503x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L508
  .L507:
  call rt_trap_impossible
  .L508:
  .L504:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalProjFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalProjFuel:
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
  .L509:
  mov rax, [rbp-16]
  test rax, rax
  jg .L510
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
  jmp .L511
  .L510:
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 6
  jne .L512
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdi, rbx
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_argAt
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L514
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  jmp .L515
  .L514:
  cmp qword ptr [rbp-152], 0
  jne .L516
  .L514x:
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
  jmp .L517
  .L516:
  call rt_trap_impossible
  .L517:
  .L515:
  jmp .L513
  .L512:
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
  .L513:
  .L511:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalFuel:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 1520
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1520], 0
  mov qword ptr [rbp-1368], 0
  mov qword ptr [rbp-1320], 0
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L518:
  test r12, r12
  jg .L519
  .L518x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelZero]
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
  jmp .L520
  .L519:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L521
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_lookupEnv
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L523
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  jmp .L524
  .L523:
  cmp qword ptr [rbp-104], 0
  jne .L525
  .L523x:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-128], rax
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  jmp .L526
  .L525:
  call rt_trap_impossible
  .L526:
  .L524:
  jmp .L522
  .L521:
  cmp rbx, 1
  jne .L527
  .L521x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-184]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  jmp .L528
  .L527:
  cmp rbx, 2
  jne .L529
  .L527x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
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
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  jmp .L530
  .L529:
  cmp rbx, 3
  jne .L531
  .L529x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  jmp .L532
  .L531:
  cmp rbx, 4
  jne .L533
  .L531x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-352], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-360]
  mov rsi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, rax
  mov qword ptr [rbp-376], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalFuel
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-408]
  mov qword ptr [rdx], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-416], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-424], 0
  jmp .L534
  .L533:
  cmp rbx, 5
  jne .L535
  .L533x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-504]
  mov qword ptr [rdx], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-512], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-520], 0
  jmp .L536
  .L535:
  cmp rbx, 6
  jne .L537
  .L535x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-560], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-568]
  mov rsi, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdx, rax
  mov qword ptr [rbp-584], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalFuel
  mov qword ptr [rbp-592], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-600]
  mov rsi, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rdx, rax
  mov qword ptr [rbp-616], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalFuel
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-560]
  mov rsi, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyValueFuel
  .L537:
  cmp rbx, 7
  jne .L539
  .L537x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-632], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-648], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-672], rax
  mov rdi, [rbp-656]
  mov rsi, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rdx, rax
  mov qword ptr [rbp-672], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalArgTermsFuel
  mov qword ptr [rbp-680], rax
  mov rdi, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalConValue
  .L539:
  cmp rbx, 8
  jne .L541
  .L539x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-688], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-704], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-728], rax
  mov rdi, [rbp-712]
  mov rsi, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdx, rax
  mov qword ptr [rbp-728], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalArgTermsFuel
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalConValue
  .L541:
  cmp rbx, 17
  jne .L543
  .L541x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-744], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-760], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-784], rax
  mov rdi, [rbp-768]
  mov rsi, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rdx, rax
  mov qword ptr [rbp-784], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalArgTermsFuel
  mov qword ptr [rbp-792], rax
  call rt_alloc32
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rdx, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rdx, [rbp-800]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-808], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov rdx, [rbp-816]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-816], 0
  jmp .L544
  .L543:
  cmp rbx, 9
  jne .L545
  .L543x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-824], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-832], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-840], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-864], rax
  mov rdi, [rbp-848]
  mov rsi, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rdx, rax
  mov qword ptr [rbp-864], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalFuel
  mov qword ptr [rbp-872], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-832]
  mov qword ptr [rbp-832], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalAlts
  mov qword ptr [rbp-880], rax
  mov rdi, [rbp-840]
  mov rsi, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalCaseFuel
  .L545:
  cmp rbx, 10
  jne .L547
  .L545x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-888], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-896], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov qword ptr [rbp-904], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov qword ptr [rbp-912], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-920], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-928], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-952], rax
  mov rdi, [rbp-936]
  mov rsi, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rdx, rax
  mov qword ptr [rbp-952], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalFuel
  mov qword ptr [rbp-960], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-976], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-984], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-992], rax
  mov rdi, [rbp-928]
  mov rsi, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov rdx, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rcx, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov r8, [rbp-984]
  mov r9, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalProjFuel
  .L547:
  cmp rbx, 11
  jne .L549
  .L547x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1000], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1008], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1016], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1032], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1040], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rbp-1064], rax
  mov rdi, [rbp-1048]
  mov rsi, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov rdx, rax
  mov qword ptr [rbp-1064], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalFuel
  mov qword ptr [rbp-1072], rax
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rbp-1080], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderOfPair_1]
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1096], rax
  mov rdi, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov rsi, rax
  mov qword ptr [rbp-1096], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1112], rax
  call rt_alloc32
  mov qword ptr [rbp-1120], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov rdx, [rbp-1120]
  mov qword ptr [rdx], rax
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
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1136], rax
  mov rdx, [rbp-1128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1144], rax
  mov rdx, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rbp-1160], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderPair_1]
  mov qword ptr [rbp-1168], rax
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rbp-1176], rax
  mov rdi, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov rsi, rax
  mov qword ptr [rbp-1176], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1192], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rbp-1200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov rdx, [rbp-1208]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov rdx, [rbp-1208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1208], 0
  mov qword ptr [rbp-1216], rax
  call rt_alloc32
  mov qword ptr [rbp-1224], rax
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov rdx, [rbp-1224]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov rdx, [rbp-1224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov rdx, [rbp-1224]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1232], rax
  call rt_alloc16
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1240], 0
  mov qword ptr [rbp-1248], rax
  call rt_alloc32
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1256], 0
  mov qword ptr [rbp-1264], rax
  mov rdi, [rbp-1040]
  mov rsi, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalCaseFuel
  .L549:
  cmp rbx, 12
  jne .L551
  .L549x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1288], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-1280]
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1288], 0
  jmp .L552
  .L551:
  cmp rbx, 18
  jne .L553
  .L551x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1296], rax
  test rax, rax
  jg .L555
  mov rax, 0
  jmp .L556
  .L555:
  mov rdi, [rbp-1296]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natMax]
  call rt_ge_int
  test rax, rax
  je .L557
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natMax]
  jmp .L558
  .L557:
  mov rax, [rbp-1296]
  .L558:
  .L556:
  mov qword ptr [rbp-1304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1312], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov rdx, [rbp-1312]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1312], 0
  jmp .L554
  .L553:
  cmp rbx, 13
  jne .L559
  .L553x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov rdx, [rbp-1336]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1336], 0
  jmp .L560
  .L559:
  cmp rbx, 16
  jne .L561
  .L559x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1344], rax
  mov rdi, rax
  mov qword ptr [rbp-1344], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatOfRaw
  mov qword ptr [rbp-1352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1360], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov rdx, [rbp-1360]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1360], 0
  jmp .L562
  .L561:
  cmp rbx, 14
  jne .L563
  .L561x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1384], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-1376]
  mov rdx, [rbp-1384]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1384], 0
  jmp .L564
  .L563:
  cmp rbx, 15
  jne .L565
  .L563x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1392], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1400], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1408], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1416], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1424], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1432], rax
  mov rax, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rbp-1440], rax
  mov rdi, [rbp-1424]
  mov rsi, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov rdx, rax
  mov qword ptr [rbp-1440], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalFuel
  mov qword ptr [rbp-1448], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1456], rax
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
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
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1488], rax
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rbp-1496], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1504], rax
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  mov rdx, [rbp-1504]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov rdx, [rbp-1504]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1504], 0
  mov qword ptr [rbp-1512], rax
  mov rdi, [rbp-1416]
  mov rsi, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov rdx, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalIfFuel
  .L565:
  call rt_trap_impossible
  .L566:
  .L564:
  .L562:
  .L560:
  .L554:
  .L552:
  .L550:
  .L548:
  .L546:
  .L544:
  .L542:
  .L540:
  .L538:
  .L536:
  .L534:
  .L532:
  .L530:
  .L528:
  .L522:
  .L520:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalArgTermsFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalArgTermsFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L567:
  mov rax, [rbp-16]
  test rax, rax
  jg .L568
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  jmp .L569
  .L568:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L570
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
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalFuelMax]
  mov rsi, [rbp-24]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalFuel
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalArgTermsFuel
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L571
  .L570:
  cmp qword ptr [rbp-56], 0
  jne .L572
  .L570x:
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  jmp .L573
  .L572:
  call rt_trap_impossible
  .L573:
  .L571:
  .L569:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalCaseFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalCaseFuel:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L574:
  test r12, r12
  jg .L575
  .L574x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelZero]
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
  jmp .L576
  .L575:
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 6
  jne .L577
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyCaseAltFuel
  .L577:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_NatView_x46_natView
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 2
  jne .L579
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L580
  .L579:
  cmp rbx, 1
  jne .L581
  .L579x:
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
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
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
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
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  jmp .L582
  .L581:
  test rbx, rbx
  jne .L583
  .L581x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  mov qword ptr [rbp-224], rax
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  jmp .L584
  .L583:
  call rt_trap_impossible
  .L584:
  .L582:
  .L580:
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 0
  jne .L585
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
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
  jmp .L586
  .L585:
  cmp qword ptr [rbp-288], 1
  jne .L587
  .L585x:
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-352]
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rcx, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyCaseAltScrutFuel
  .L587:
  call rt_trap_impossible
  .L588:
  .L586:
  .L578:
  .L576:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyCaseAltFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyCaseAltFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 480
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L589:
  mov rax, [rbp-16]
  test rax, rax
  jg .L590
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelZero]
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
  jmp .L591
  .L590:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L592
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
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L593
  .L592:
  cmp qword ptr [rbp-72], 1
  jne .L594
  .L592x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rbp-152], 0
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, rax
  mov qword ptr [rbp-168], 0
  call rt_str_eq
  test rax, rax
  je .L596
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalFuelMax]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-216], rax
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, rax
  mov qword ptr [rbp-232], 0
  call vuna_Base_x46_Data_x46_List_x46_reverseOnto
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rsi, rax
  mov qword ptr [rbp-248], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalFuel
  .L596:
  mov rax, [rbp-136]
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rbp-272], 0
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rsi, rax
  mov qword ptr [rbp-288], 0
  call rt_str_eq
  test rax, rax
  je .L598
  mov rax, [rbp-136]
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rbp-296], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalFuelMax]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rbp-336], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  cmp qword ptr [rbp-352], 0
  jne .L600
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  jmp .L601
  .L600:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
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
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L601:
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-328]
  mov rsi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalFuel
  .L598:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-424]
  mov rsi, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rcx, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyCaseAltScrutFuel
  .L594:
  call rt_trap_impossible
  .L595:
  .L593:
  .L591:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyCaseAltScrutFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyCaseAltScrutFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L602:
  test rbx, rbx
  jg .L603
  .L602x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelZero]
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
  jmp .L604
  .L603:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L605
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L606
  .L605:
  cmp qword ptr [rbp-80], 1
  jne .L607
  .L605x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L609
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalFuelMax]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-200], rax
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, rax
  mov qword ptr [rbp-216], 0
  call vuna_Base_x46_Data_x46_List_x46_reverseOnto
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, rax
  mov qword ptr [rbp-232], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalFuel
  .L609:
  mov rax, [rbp-120]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L611
  mov rax, [rbp-120]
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
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalFuelMax]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rbp-320], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  cmp qword ptr [rbp-336], 0
  jne .L613
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  jmp .L614
  .L613:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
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
  .L614:
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-312]
  mov rsi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalFuel
  .L611:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], rax
  jmp .L602
  .L607:
  call rt_trap_impossible
  .L608:
  .L606:
  .L604:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalIfFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalIfFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L615:
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 11
  jne .L616
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  test rax, rax
  je .L618
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L619
  .L618:
  mov rax, [rbp-40]
  .L619:
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalClosureFuel
  .L616:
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
  .L617:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalClosureFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalClosureFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L620:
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalFuel
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyValueFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyValueFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1264
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-800], 0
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
  .L621:
  test rbx, rbx
  jg .L622
  .L621x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelZero]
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
  jmp .L623
  .L622:
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 13
  jne .L624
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
  jmp .L625
  .L624:
  cmp qword ptr [rbp-64], 12
  jne .L626
  .L624x:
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
  jmp .L627
  .L626:
  cmp qword ptr [rbp-64], 11
  jne .L628
  .L626x:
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
  jmp .L629
  .L628:
  cmp qword ptr [rbp-64], 10
  jne .L630
  .L628x:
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
  jmp .L631
  .L630:
  cmp qword ptr [rbp-64], 14
  jne .L632
  .L630x:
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
  jmp .L633
  .L632:
  cmp qword ptr [rbp-64], 9
  jne .L634
  .L632x:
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
  jmp .L635
  .L634:
  cmp qword ptr [rbp-64], 8
  jne .L636
  .L634x:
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
  jmp .L637
  .L636:
  cmp qword ptr [rbp-64], 7
  jne .L638
  .L636x:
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
  jmp .L639
  .L638:
  cmp qword ptr [rbp-64], 6
  jne .L640
  .L638x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-408], rax
  cmp qword ptr [rbp-408], 0
  jne .L642
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  test rax, rax
  je .L644
  mov rax, [rbp-32]
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-424], rax
  cmp qword ptr [rbp-424], 14
  jne .L646
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov qword ptr [rbp-440], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natMax]
  mov rsi, 1
  call rt_sub
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-440]
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L648
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natMax]
  jmp .L649
  .L648:
  mov rax, [rbp-432]
  add rax, 1
  shl rax, 1
  sar rax, 1
  .L649:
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
  jmp .L647
  .L646:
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
  .L647:
  jmp .L645
  .L644:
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
  .L645:
  jmp .L643
  .L642:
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
  .L643:
  jmp .L641
  .L640:
  cmp qword ptr [rbp-64], 5
  jne .L650
  .L640x:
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
  jmp .L651
  .L650:
  cmp qword ptr [rbp-64], 1
  jne .L652
  .L650x:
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
  jmp .L653
  .L652:
  cmp qword ptr [rbp-64], 0
  jne .L654
  .L652x:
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
  jmp .L655
  .L654:
  cmp qword ptr [rbp-64], 4
  jne .L656
  .L654x:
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
  call rt_alloc16
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-728], rax
  call rt_alloc32
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rdx, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rdx, [rbp-736]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-744], rax
  mov rdi, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rsi, rax
  mov qword ptr [rbp-744], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-752], rax
  call rt_alloc32
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-696]
  mov rdx, [rbp-760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rdx, [rbp-760]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-760], 0
  jmp .L657
  .L656:
  cmp qword ptr [rbp-64], 3
  jne .L658
  .L656x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-768], rax
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-784], rax
  cmp qword ptr [rbp-784], 1
  jne .L660
  mov rdx, [rbp-776]
  mov rax, [rdx+8]
  mov qword ptr [rbp-792], rax
  mov rdx, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-816], rax
  cmp qword ptr [rbp-816], 1
  jne .L662
  mov rdx, [rbp-808]
  mov rax, [rdx+8]
  mov qword ptr [rbp-824], rax
  mov rdx, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-848], rax
  cmp qword ptr [rbp-848], 0
  jne .L664
  mov rdi, [rbp-792]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_primEraseName]
  call rt_str_eq
  test rax, rax
  je .L666
  sub rbx, 1
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L621
  .L666:
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-864], rax
  call rt_alloc16
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-880], rax
  call rt_alloc32
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-896], rax
  call rt_alloc32
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rdx, [rbp-904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rdx, [rbp-904]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-920], rax
  mov rdi, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov rsi, rax
  mov qword ptr [rbp-920], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_spineAppend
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
  .L667:
  jmp .L665
  .L664:
  mov rdi, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_spineAppend
  mov qword ptr [rbp-944], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rdx, [rbp-952]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L665:
  jmp .L663
  .L662:
  cmp qword ptr [rbp-816], 0
  jne .L668
  .L662x:
  mov rdi, [rbp-792]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_primEraseName]
  call rt_str_eq
  test rax, rax
  je .L670
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L671
  .L670:
  mov rdi, [rbp-792]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  test rax, rax
  je .L672
  mov rax, [rbp-32]
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-968], rax
  cmp qword ptr [rbp-968], 14
  jne .L674
  mov rdx, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-976], rax
  mov qword ptr [rbp-984], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natMax]
  mov rsi, 1
  call rt_sub
  mov qword ptr [rbp-992], rax
  mov rdi, [rbp-984]
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L676
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natMax]
  jmp .L677
  .L676:
  mov rax, [rbp-976]
  add rax, 1
  shl rax, 1
  sar rax, 1
  .L677:
  mov qword ptr [rbp-1000], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1008], 0
  jmp .L675
  .L674:
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-1016], rax
  call rt_alloc16
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rbp-1032], rax
  call rt_alloc32
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rdx, [rbp-1040]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov rdx, [rbp-1040]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1056], rax
  mov rdi, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rsi, rax
  mov qword ptr [rbp-1056], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_spineAppend
  mov qword ptr [rbp-1064], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L675:
  jmp .L673
  .L672:
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-1080], rax
  call rt_alloc16
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1096], rax
  call rt_alloc32
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1120], rax
  mov rdi, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rsi, rax
  mov qword ptr [rbp-1120], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_spineAppend
  mov qword ptr [rbp-1128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L673:
  .L671:
  jmp .L669
  .L668:
  mov rdi, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_spineAppend
  mov qword ptr [rbp-1144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L669:
  .L663:
  jmp .L661
  .L660:
  mov rdi, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_spineAppend
  mov qword ptr [rbp-1160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L661:
  jmp .L659
  .L658:
  cmp qword ptr [rbp-64], 2
  jne .L678
  .L658x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1208], rax
  mov rdx, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1216], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1224], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1232], rax
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov qword ptr [rbp-1240], rax
  call rt_alloc32
  mov qword ptr [rbp-1248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rdx, [rbp-1248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov rdx, [rbp-1248]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1248], 0
  mov qword ptr [rbp-1256], rax
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rbp-1264], rax
  mov rdi, [rbp-1224]
  mov rsi, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalFuel
  .L678:
  call rt_trap_impossible
  .L679:
  .L659:
  .L657:
  .L655:
  .L653:
  .L651:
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
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L680:
  mov rdi, 0
  call rt_obs_level
  mov qword ptr [rbp-32], rax
  mov rax, 3
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L681
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-48], rax
  mov rax, 1
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_obs_counter
  jmp .L682
  .L681:
  mov rax, 0
  .L682:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalFuelMax]
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalFuel
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalClosure
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_evalClosure:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L683:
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyValue
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyValue:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L684:
  mov rdi, 128
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyValueFuel
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyClosure
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyClosure:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L685:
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applySpine
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applySpine:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L686:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L687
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyValueFuel
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-24], rax
  jmp .L686
  .L687:
  cmp qword ptr [rbp-40], 0
  jne .L689
  .L687x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  jmp .L690
  .L689:
  call rt_trap_impossible
  .L690:
  .L688:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_obsReduce
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_obsReduce:
  push rbp
  mov rbp, rsp
  sub rsp, 816
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L691:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_obsLevelIntrinsicName]
  call rt_str_eq
  test rax, rax
  je .L692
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
  jmp .L693
  .L692:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_obsCounterIntrinsicName]
  call rt_str_eq
  test rax, rax
  je .L694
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
  jmp .L695
  .L694:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_obsMarkIntrinsicName]
  call rt_str_eq
  test rax, rax
  je .L696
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
  jmp .L697
  .L696:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_obsSpanBeginIntrinsicName]
  call rt_str_eq
  test rax, rax
  je .L698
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
  jmp .L699
  .L698:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_obsSpanEndIntrinsicName]
  call rt_str_eq
  test rax, rax
  je .L700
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
  jmp .L701
  .L700:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_obsSampleStartIntrinsicName]
  call rt_str_eq
  test rax, rax
  je .L702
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
  jmp .L703
  .L702:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_obsSampleStopIntrinsicName]
  call rt_str_eq
  test rax, rax
  je .L704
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
  jmp .L705
  .L704:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_obsSpanIntrinsicName]
  call rt_str_eq
  test rax, rax
  je .L706
  mov rax, [rbp-24]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 1
  jne .L708
  mov rdx, [rbp-256]
  mov rax, [rdx+8]
  mov rdx, [rbp-256]
  mov rax, [rdx+16]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  cmp qword ptr [rbp-296], 1
  jne .L710
  mov rdx, [rbp-288]
  mov rax, [rdx+8]
  mov rdx, [rbp-288]
  mov rax, [rdx+16]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-328], rax
  cmp qword ptr [rbp-328], 1
  jne .L712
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyValueFuel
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
  jmp .L713
  .L712:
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
  .L713:
  jmp .L711
  .L710:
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
  .L711:
  jmp .L709
  .L708:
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
  .L709:
  jmp .L707
  .L706:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_obsSpanLabIntrinsicName]
  call rt_str_eq
  test rax, rax
  je .L714
  mov rax, [rbp-24]
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-512], rax
  cmp qword ptr [rbp-512], 1
  jne .L716
  mov rdx, [rbp-504]
  mov rax, [rdx+8]
  mov rdx, [rbp-504]
  mov rax, [rdx+16]
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-544], rax
  cmp qword ptr [rbp-544], 1
  jne .L718
  mov rdx, [rbp-536]
  mov rax, [rdx+8]
  mov rdx, [rbp-536]
  mov rax, [rdx+16]
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-576], rax
  cmp qword ptr [rbp-576], 1
  jne .L720
  mov rdx, [rbp-568]
  mov rax, [rdx+8]
  mov rdx, [rbp-568]
  mov rax, [rdx+16]
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-608], rax
  cmp qword ptr [rbp-608], 1
  jne .L722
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyValueFuel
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
  jmp .L723
  .L722:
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
  .L723:
  jmp .L721
  .L720:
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
  .L721:
  jmp .L719
  .L718:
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
  .L719:
  jmp .L717
  .L716:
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
  .L717:
  jmp .L715
  .L714:
  call rt_alloc16
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L715:
  .L707:
  .L705:
  .L703:
  .L701:
  .L699:
  .L697:
  .L695:
  .L693:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_force
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_force:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 2160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-2160], 0
  mov qword ptr [rbp-2152], 0
  mov qword ptr [rbp-2144], 0
  mov qword ptr [rbp-2136], 0
  mov qword ptr [rbp-2128], 0
  mov qword ptr [rbp-2120], 0
  mov qword ptr [rbp-2112], 0
  mov qword ptr [rbp-2104], 0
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
  mov qword ptr [rbp-1896], 0
  mov qword ptr [rbp-1800], 0
  mov qword ptr [rbp-1720], 0
  mov qword ptr [rbp-1712], 0
  mov qword ptr [rbp-1568], 0
  mov qword ptr [rbp-1536], 0
  mov qword ptr [rbp-1528], 0
  mov qword ptr [rbp-1520], 0
  mov qword ptr [rbp-1512], 0
  mov qword ptr [rbp-1504], 0
  mov qword ptr [rbp-1472], 0
  mov qword ptr [rbp-1464], 0
  mov qword ptr [rbp-1320], 0
  mov qword ptr [rbp-1312], 0
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rbp-1208], 0
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L724:
  test rbx, rbx
  jg .L725
  .L724x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L726
  .L725:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 4
  jne .L727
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
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov rdx, [rbp-64]
  mov rcx, [rbp-88]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L729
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applySpine
  mov qword ptr [rbp-40], rax
  jmp .L724
  .L729:
  cmp qword ptr [rbp-120], 0
  jne .L731
  .L729x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L732
  .L731:
  call rt_trap_impossible
  .L732:
  .L730:
  jmp .L728
  .L727:
  cmp qword ptr [rbp-56], 8
  jne .L733
  .L727x:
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_force
  mov qword ptr [rbp-208], rax
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 6
  jne .L735
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_argAt
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 1
  jne .L737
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
  jmp .L724
  .L737:
  cmp qword ptr [rbp-256], 0
  jne .L739
  .L737x:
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
  jmp .L740
  .L739:
  call rt_trap_impossible
  .L740:
  .L738:
  jmp .L736
  .L735:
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
  .L736:
  jmp .L734
  .L733:
  cmp qword ptr [rbp-56], 7
  jne .L741
  .L733x:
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_force
  mov qword ptr [rbp-416], rax
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-432], rax
  cmp qword ptr [rbp-432], 6
  jne .L743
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
  jne .L745
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-472], rax
  call rt_alloc16
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-488], rax
  call rt_alloc32
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-496], 0
  jmp .L746
  .L745:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  sub rbx, 1
  mov rdi, [rbp-376]
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-504], rax
  mov rdi, rax
  call rt_nat_from_int
  mov qword ptr [rbp-512], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-520], rax
  mov rax, 1
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-520]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-536]
  mov rsi, [rbp-544]
  mov rdx, [rbp-552]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyCaseAltFuel
  mov qword ptr [rbp-40], rax
  jmp .L724
  .L746:
  jmp .L744
  .L743:
  mov rdi, [rbp-416]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_NatView_x46_natView
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-576], rax
  cmp qword ptr [rbp-576], 2
  jne .L747
  call rt_alloc16
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L748
  .L747:
  cmp qword ptr [rbp-576], 1
  jne .L749
  .L747x:
  mov rdx, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-592], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-608], rax
  call rt_alloc16
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-624], rdx
  call rt_alloc32
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-608]
  mov rdx, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-624]
  mov rdx, [rbp-632]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-640], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-600]
  mov rdx, [rbp-648]
  mov qword ptr [rdx], rax
  mov rax, [rbp-640]
  mov rdx, [rbp-648]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-656], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-656]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L750
  .L749:
  cmp qword ptr [rbp-576], 0
  jne .L751
  .L749x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_natZeroCtor]
  mov qword ptr [rbp-672], rax
  call rt_alloc16
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-688], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-672]
  mov rdx, [rbp-696]
  mov qword ptr [rdx], rax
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
  jmp .L752
  .L751:
  call rt_trap_impossible
  .L752:
  .L750:
  .L748:
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-736], rax
  cmp qword ptr [rbp-736], 0
  jne .L753
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-752], rax
  call rt_alloc32
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rdx, [rbp-760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rdx, [rbp-760]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-760], 0
  jmp .L754
  .L753:
  cmp qword ptr [rbp-736], 1
  jne .L755
  .L753x:
  mov rdx, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-784], rax
  mov rdx, [rbp-776]
  mov rax, [rdx+8]
  mov qword ptr [rbp-792], rax
  mov rdx, [rbp-376]
  mov rax, [rdx]
  mov qword ptr [rbp-808], rax
  cmp qword ptr [rbp-808], 0
  jne .L757
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-816], rax
  call rt_alloc16
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-832], rax
  call rt_alloc32
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rdx, [rbp-840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rdx, [rbp-840]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-840], 0
  jmp .L758
  .L757:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  sub rbx, 1
  mov rdi, [rbp-376]
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-848], rax
  mov rdi, rax
  call rt_nat_from_int
  mov qword ptr [rbp-856], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-864], rax
  mov rax, 1
  mov qword ptr [rbp-872], rax
  mov rdi, [rbp-864]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-880]
  mov rsi, [rbp-888]
  mov rdx, [rbp-896]
  mov rcx, [rbp-904]
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyCaseAltScrutFuel
  mov qword ptr [rbp-40], rax
  jmp .L724
  .L758:
  jmp .L756
  .L755:
  call rt_trap_impossible
  .L756:
  .L754:
  .L744:
  jmp .L742
  .L741:
  cmp qword ptr [rbp-56], 5
  jne .L759
  .L741x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-920], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-944], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-960], rax
  mov rdi, [rbp-936]
  mov rsi, [rbp-944]
  mov rdx, [rbp-952]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_force
  mov qword ptr [rbp-968], rax
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-984], rax
  cmp qword ptr [rbp-984], 13
  jne .L761
  mov rdx, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rax, [rdx+8]
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-1008], rax
  call rt_alloc32
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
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
  jmp .L762
  .L761:
  cmp qword ptr [rbp-984], 12
  jne .L763
  .L761x:
  mov rdx, [rbp-976]
  mov rax, [rdx+8]
  mov rdx, [rbp-976]
  mov rax, [rdx+16]
  mov rdx, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rax, [rdx+24]
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-1056], rax
  call rt_alloc32
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rdx, [rbp-1064]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov rdx, [rbp-1064]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1064], 0
  jmp .L764
  .L763:
  cmp qword ptr [rbp-984], 11
  jne .L765
  .L763x:
  mov rdx, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rax, [rdx+8]
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-1088], rax
  call rt_alloc32
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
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
  jmp .L766
  .L765:
  cmp qword ptr [rbp-984], 10
  jne .L767
  .L765x:
  mov rdx, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rax, [rdx+8]
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-1120], rax
  call rt_alloc32
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1128], 0
  jmp .L768
  .L767:
  cmp qword ptr [rbp-984], 14
  jne .L769
  .L767x:
  mov rdx, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rax, [rdx+8]
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-1144], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-1152], rax
  call rt_alloc32
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov rdx, [rbp-1160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rdx, [rbp-1160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1160], 0
  jmp .L770
  .L769:
  cmp qword ptr [rbp-984], 9
  jne .L771
  .L769x:
  mov rdx, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rax, [rdx+8]
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-1176], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-1184], rax
  call rt_alloc32
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov rdx, [rbp-1192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov rdx, [rbp-1192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1192], 0
  jmp .L772
  .L771:
  cmp qword ptr [rbp-984], 8
  jne .L773
  .L771x:
  mov rdx, [rbp-976]
  mov rax, [rdx+8]
  mov rdx, [rbp-976]
  mov rax, [rdx+16]
  mov rdx, [rbp-976]
  mov rax, [rdx+24]
  mov rdx, [rbp-976]
  mov rax, [rdx+32]
  mov rdx, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rax, [rdx+40]
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-1240], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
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
  jmp .L774
  .L773:
  cmp qword ptr [rbp-984], 7
  jne .L775
  .L773x:
  mov rdx, [rbp-976]
  mov rax, [rdx+8]
  mov rdx, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rax, [rdx+16]
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-1280], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-1288], rax
  call rt_alloc32
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov rdx, [rbp-1296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov rdx, [rbp-1296]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1296], 0
  jmp .L776
  .L775:
  cmp qword ptr [rbp-984], 6
  jne .L777
  .L775x:
  mov rdx, [rbp-976]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1304], rax
  mov rdx, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-1328], rax
  cmp qword ptr [rbp-1328], 0
  jne .L779
  mov rdi, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_natSuccCtor]
  call rt_str_eq
  test rax, rax
  je .L781
  mov rax, [rbp-928]
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1344], rax
  cmp qword ptr [rbp-1344], 14
  jne .L783
  mov rdx, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1352], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  sub rbx, 1
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1360], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natMax]
  mov rsi, 1
  call rt_sub
  mov qword ptr [rbp-1368], rax
  mov rdi, [rbp-1360]
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L785
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natMax]
  jmp .L786
  .L785:
  mov rax, [rbp-1352]
  add rax, 1
  shl rax, 1
  sar rax, 1
  .L786:
  mov qword ptr [rbp-1376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1384], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1376]
  mov rdx, [rbp-1384]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-40], rdx
  jmp .L724
  .L783:
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-1392], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-1400], rax
  call rt_alloc32
  mov qword ptr [rbp-1408], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L784:
  jmp .L782
  .L781:
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-1416], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-1424], rax
  call rt_alloc32
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov rdx, [rbp-1432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov rdx, [rbp-1432]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L782:
  jmp .L780
  .L779:
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-1440], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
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
  .L780:
  jmp .L778
  .L777:
  cmp qword ptr [rbp-984], 5
  jne .L787
  .L777x:
  mov rdx, [rbp-976]
  mov rax, [rdx+8]
  mov rdx, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rax, [rdx+16]
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-1480], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-1488], rax
  call rt_alloc32
  mov qword ptr [rbp-1496], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov rdx, [rbp-1496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  mov rdx, [rbp-1496]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1496], 0
  jmp .L788
  .L787:
  cmp qword ptr [rbp-984], 1
  jne .L789
  .L787x:
  mov rdx, [rbp-976]
  mov rax, [rdx+8]
  mov rdx, [rbp-976]
  mov rax, [rdx+16]
  mov rdx, [rbp-976]
  mov rax, [rdx+24]
  mov rdx, [rbp-976]
  mov rax, [rdx+32]
  mov rdx, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rax, [rdx+40]
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-1544], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-1552], rax
  call rt_alloc32
  mov qword ptr [rbp-1560], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1544]
  mov qword ptr [rbp-1544], 0
  mov rdx, [rbp-1560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1552]
  mov qword ptr [rbp-1552], 0
  mov rdx, [rbp-1560]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1560], 0
  jmp .L790
  .L789:
  cmp qword ptr [rbp-984], 0
  jne .L791
  .L789x:
  mov rdx, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rax, [rdx+8]
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-1576], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-1584], rax
  call rt_alloc32
  mov qword ptr [rbp-1592], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov rdx, [rbp-1592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1584]
  mov qword ptr [rbp-1584], 0
  mov rdx, [rbp-1592]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1592], 0
  jmp .L792
  .L791:
  cmp qword ptr [rbp-984], 3
  jne .L793
  .L791x:
  mov rdx, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1600], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  sub rbx, 1
  mov rdi, [rbp-1600]
  mov rsi, [rbp-928]
  mov qword ptr [rbp-928], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_spineAppend
  mov qword ptr [rbp-1608], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1616], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-1608]
  mov rdx, [rbp-1616]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-40], rdx
  jmp .L724
  .L793:
  cmp qword ptr [rbp-984], 4
  jne .L795
  .L793x:
  mov rdx, [rbp-976]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1624], rax
  mov rdx, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1632], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  sub rbx, 1
  mov rax, [rbp-1624]
  mov qword ptr [rbp-1640], rax
  mov rax, [rbp-1632]
  mov qword ptr [rbp-1648], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-1656], rax
  call rt_alloc16
  mov qword ptr [rbp-1664], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-1672], rdx
  call rt_alloc32
  mov qword ptr [rbp-1680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1656]
  mov rdx, [rbp-1680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1672]
  mov rdx, [rbp-1680]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1688], rax
  mov rdi, [rbp-1648]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-1696], rax
  call rt_alloc32
  mov qword ptr [rbp-1704], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-1640]
  mov rdx, [rbp-1704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1696]
  mov rdx, [rbp-1704]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  jmp .L724
  .L795:
  cmp qword ptr [rbp-984], 2
  jne .L797
  .L795x:
  mov rdx, [rbp-976]
  mov rax, [rdx+8]
  mov rdx, [rbp-976]
  mov rax, [rdx+16]
  mov rdx, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1728], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  sub rbx, 1
  mov rax, [rbp-1728]
  mov qword ptr [rbp-1736], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1744], rax
  mov rdx, [rbp-1736]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1752], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-1760], rax
  mov rax, [rbp-1744]
  mov qword ptr [rbp-1768], rax
  call rt_alloc32
  mov qword ptr [rbp-1776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1760]
  mov rdx, [rbp-1776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1768]
  mov rdx, [rbp-1776]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1784], rdx
  mov rax, [rbp-1752]
  mov qword ptr [rbp-1792], rax
  mov rdi, [rbp-1784]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-40], rax
  jmp .L724
  .L797:
  call rt_trap_impossible
  .L798:
  .L796:
  .L794:
  .L792:
  .L790:
  .L788:
  .L778:
  .L776:
  .L774:
  .L772:
  .L770:
  .L768:
  .L766:
  .L764:
  .L762:
  jmp .L760
  .L759:
  cmp qword ptr [rbp-56], 3
  jne .L799
  .L759x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1808], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1816], rax
  cmp qword ptr [rbp-1816], 1
  jne .L801
  mov rdx, [rbp-1808]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1824], rax
  mov rdx, [rbp-1808]
  mov qword ptr [rbp-1808], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1832], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, [rbp-1824]
  mov rcx, [rbp-16]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-1840], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1848], rax
  cmp qword ptr [rbp-1848], 1
  jne .L803
  mov rdx, [rbp-1840]
  mov qword ptr [rbp-1840], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1856], rax
  mov rdi, 0
  call rt_obs_level
  mov qword ptr [rbp-1864], rax
  mov rax, 3
  mov qword ptr [rbp-1872], rax
  mov rdi, [rbp-1864]
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L805
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-1880], rax
  mov rax, 1
  mov qword ptr [rbp-1888], rax
  mov rdi, [rbp-1880]
  mov rsi, rax
  call rt_obs_counter
  jmp .L806
  .L805:
  mov rax, 0
  .L806:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  sub rbx, 1
  call rt_alloc16
  mov qword ptr [rbp-1904], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-1912], rdx
  mov rax, [rbp-1856]
  mov qword ptr [rbp-1856], 0
  mov qword ptr [rbp-1920], rax
  mov rdi, [rbp-1912]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-1928], rax
  mov rax, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  mov qword ptr [rbp-1936], rax
  mov rdi, [rbp-1928]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applySpine
  mov qword ptr [rbp-40], rax
  jmp .L724
  .L803:
  cmp qword ptr [rbp-1848], 0
  jne .L807
  .L803x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-1944], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1952], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1960], rax
  mov rax, [rbp-1824]
  mov qword ptr [rbp-1968], rax
  mov rax, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  mov qword ptr [rbp-1976], rax
  mov rdi, [rbp-1944]
  mov rsi, [rbp-1952]
  mov rdx, [rbp-1960]
  mov rcx, [rbp-1968]
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_primReduce
  mov qword ptr [rbp-1984], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1992], rax
  cmp qword ptr [rbp-1992], 1
  jne .L809
  mov rdx, [rbp-1984]
  mov qword ptr [rbp-1984], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2000], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  sub rbx, 1
  mov rax, [rbp-2000]
  mov qword ptr [rbp-40], rax
  jmp .L724
  .L809:
  cmp qword ptr [rbp-1992], 0
  jne .L811
  .L809x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L812
  .L811:
  call rt_trap_impossible
  .L812:
  .L810:
  jmp .L808
  .L807:
  call rt_trap_impossible
  .L808:
  .L804:
  jmp .L802
  .L801:
  mov rax, [rbp-40]
  .L802:
  jmp .L800
  .L799:
  cmp qword ptr [rbp-56], 0
  jne .L813
  .L799x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L814
  .L813:
  cmp qword ptr [rbp-56], 1
  jne .L815
  .L813x:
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
  jmp .L816
  .L815:
  cmp qword ptr [rbp-56], 2
  jne .L817
  .L815x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L818
  .L817:
  cmp qword ptr [rbp-56], 6
  jne .L819
  .L817x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L820
  .L819:
  cmp qword ptr [rbp-56], 9
  jne .L821
  .L819x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L822
  .L821:
  cmp qword ptr [rbp-56], 14
  jne .L823
  .L821x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L824
  .L823:
  cmp qword ptr [rbp-56], 10
  jne .L825
  .L823x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L826
  .L825:
  cmp qword ptr [rbp-56], 11
  jne .L827
  .L825x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L828
  .L827:
  cmp qword ptr [rbp-56], 12
  jne .L829
  .L827x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L830
  .L829:
  cmp qword ptr [rbp-56], 13
  jne .L831
  .L829x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L832
  .L831:
  call rt_trap_impossible
  .L832:
  .L830:
  .L828:
  .L826:
  .L824:
  .L822:
  .L820:
  .L818:
  .L816:
  .L814:
  .L800:
  .L760:
  .L742:
  .L734:
  .L728:
  .L726:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_rowRemReduce
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_rowRemReduce:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 576
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L833:
  test rbx, rbx
  jg .L834
  .L833x:
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  jmp .L835
  .L834:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_isHostLabel
  test rax, rax
  je .L836
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  jmp .L837
  .L836:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov rcx, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_force
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 6
  jne .L838
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L840
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 1
  jne .L842
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-128]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effRowConsCtor]
  call rt_str_eq
  test rax, rax
  je .L844
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, rax
  mov qword ptr [rbp-224], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_valueEqFuel
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  cmp qword ptr [rbp-248], 0
  jne .L846
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  jmp .L847
  .L846:
  cmp qword ptr [rbp-248], 1
  jne .L848
  .L846x:
  mov rdx, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rax, [rdx+8]
  test rax, rax
  je .L850
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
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
  jmp .L851
  .L850:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-296], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rsi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov rcx, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov r8, rax
  mov qword ptr [rbp-320], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_rowRemReduce
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  cmp qword ptr [rbp-336], 1
  jne .L852
  mov rdx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-368], rax
  call rt_alloc16
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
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
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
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
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-432], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-440], 0
  jmp .L853
  .L852:
  cmp qword ptr [rbp-336], 0
  jne .L854
  .L852x:
  call rt_alloc16
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-448], 0
  jmp .L855
  .L854:
  call rt_trap_impossible
  .L855:
  .L853:
  .L851:
  jmp .L849
  .L848:
  call rt_trap_impossible
  .L849:
  .L847:
  jmp .L845
  .L844:
  call rt_alloc16
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L845:
  jmp .L843
  .L842:
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effRowNilCtor]
  call rt_str_eq
  test rax, rax
  je .L856
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effRowNilCtor]
  mov qword ptr [rbp-464], rax
  call rt_alloc16
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-504], 0
  jmp .L857
  .L856:
  call rt_alloc16
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L857:
  .L843:
  jmp .L841
  .L840:
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effRowNilCtor]
  call rt_str_eq
  test rax, rax
  je .L858
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effRowNilCtor]
  mov qword ptr [rbp-520], rax
  call rt_alloc16
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-536], rax
  call rt_alloc32
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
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
  mov qword ptr [rdx], 1
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-560], 0
  jmp .L859
  .L858:
  call rt_alloc16
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L859:
  .L841:
  jmp .L839
  .L838:
  call rt_alloc16
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L839:
  .L837:
  .L835:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_appendReduce
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_appendReduce:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 608
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L860:
  test rbx, rbx
  jg .L861
  .L860x:
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  jmp .L862
  .L861:
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov rcx, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_force
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 6
  jne .L863
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effRowNilCtor]
  call rt_str_eq
  test rax, rax
  je .L865
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-136], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov rcx, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_force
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
  jmp .L866
  .L865:
  mov rdi, [rbp-112]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effRowConsCtor]
  call rt_str_eq
  test rax, rax
  je .L867
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 1
  jne .L869
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 1
  jne .L871
  mov rdx, [rbp-208]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-248], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rsi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov rcx, rax
  mov qword ptr [rbp-264], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_force
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  cmp qword ptr [rbp-280], 6
  jne .L873
  mov rdx, [rbp-272]
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effRowNilCtor]
  call rt_str_eq
  test rax, rax
  je .L875
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-320], rax
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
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
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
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
  mov qword ptr [rdx], 6
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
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
  jmp .L876
  .L875:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-408], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rsi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-416]
  mov rcx, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov r8, rax
  mov qword ptr [rbp-432], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_appendReduce
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-448], rax
  cmp qword ptr [rbp-448], 1
  jne .L877
  mov rdx, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-480], rax
  call rt_alloc16
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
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
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-544], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-552], 0
  jmp .L878
  .L877:
  cmp qword ptr [rbp-448], 0
  jne .L879
  .L877x:
  call rt_alloc16
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-560], 0
  jmp .L880
  .L879:
  call rt_trap_impossible
  .L880:
  .L878:
  .L876:
  jmp .L874
  .L873:
  call rt_alloc16
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L874:
  jmp .L872
  .L871:
  call rt_alloc16
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L872:
  jmp .L870
  .L869:
  call rt_alloc16
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L870:
  jmp .L868
  .L867:
  call rt_alloc16
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L868:
  .L866:
  jmp .L864
  .L863:
  call rt_alloc16
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L864:
  .L862:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_primReduce_lam924
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_primReduce_lam924:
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
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_primReduce_lam1057
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_primReduce_lam1057:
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
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_primReduce_lam1060
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_primReduce_lam1060:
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
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_primReduce_lam1063
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_primReduce_lam1063:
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
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_primReduce_lam1068
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_primReduce_lam1068:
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
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_primReduce_lam1071
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_primReduce_lam1071:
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
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_primReduce
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_primReduce:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1488
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1488], 0
  mov qword ptr [rbp-1384], 0
  mov qword ptr [rbp-1240], 0
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov r13, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L881:
  test r13, r13
  jg .L882
  .L881x:
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  jmp .L883
  .L882:
  mov rdi, [rbp-40]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effRowRemName]
  call rt_str_eq
  test rax, rax
  je .L884
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L886
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L888
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-136], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov rcx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_rowRemReduce
  .L888:
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L889:
  jmp .L887
  .L886:
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L887:
  jmp .L885
  .L884:
  mov rdi, [rbp-40]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effRowAppendName]
  call rt_str_eq
  test rax, rax
  je .L890
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 1
  jne .L892
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 1
  jne .L894
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-256], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rsi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov rcx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_appendReduce
  .L894:
  call rt_alloc16
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L895:
  jmp .L893
  .L892:
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L893:
  jmp .L891
  .L890:
  mov rdi, [rbp-40]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_discardLinFunName]
  call rt_str_eq
  test rax, rax
  je .L896
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-304], rax
  mov rdi, rax
  mov qword ptr [rbp-304], 0
  call rt_nat_from_int
  mov qword ptr [rbp-312], rax
  cmp rax, 1
  jne .L898
  mov rax, 1
  jmp .L899x
  .L898:
  xor rax, rax
  mov r11, [rbp-312]
  mov qword ptr [rbp-312], 0
  cmp r11, 3
  sete al
  .L899:
  test rax, rax
  je .L900
  .L899x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_unitCtorName]
  mov qword ptr [rbp-320], rax
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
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
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-360], 0
  jmp .L901
  .L900:
  call rt_alloc16
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L901:
  jmp .L897
  .L896:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, [rbp-40]
  mov rcx, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_intrinsicTbl]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-384], rax
  cmp qword ptr [rbp-384], 1
  jne .L902
  mov rdx, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rbp-400], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L904
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2_x36_s20
  .L904:
  cmp rbx, 2
  jne .L906
  .L904x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2_x36_s21
  .L906:
  cmp rbx, 3
  jne .L908
  .L906x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2_x36_s22
  .L908:
  cmp rbx, 4
  jne .L910
  .L908x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2Div
  .L910:
  cmp rbx, 5
  jne .L912
  .L910x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2_x36_s23
  .L912:
  cmp rbx, 6
  jne .L914
  .L912x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2_x36_s24
  .L914:
  cmp rbx, 7
  jne .L916
  .L914x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2_x36_s25
  .L916:
  cmp rbx, 8
  jne .L918
  .L916x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2_x36_s26
  .L918:
  cmp rbx, 9
  jne .L920
  .L918x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2_x36_s27
  .L920:
  cmp rbx, 10
  jne .L922
  .L920x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-424], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_primReduce_lam924_2]
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2
  .L922:
  cmp rbx, 11
  jne .L925
  .L922x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strPrim2_x36_s28
  .L925:
  cmp rbx, 12
  jne .L927
  .L925x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strPrim2_x36_s29
  .L927:
  cmp rbx, 13
  jne .L929
  .L927x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_genericPrim2_x36_s30
  .L929:
  cmp rbx, 14
  jne .L931
  .L929x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_genericPrim2_x36_s31
  .L931:
  cmp rbx, 15
  jne .L933
  .L931x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_genericPrim2_x36_s32
  .L933:
  cmp rbx, 16
  jne .L935
  .L933x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_genericPrim2_x36_s33
  .L935:
  cmp rbx, 17
  jne .L937
  .L935x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strPrim2_x36_s34
  .L937:
  cmp rbx, 18
  jne .L939
  .L937x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_boolPrim2_x36_s35
  .L939:
  cmp rbx, 19
  jne .L941
  .L939x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_boolPrim2_x36_s36
  .L941:
  cmp rbx, 20
  jne .L943
  .L941x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim1_x36_s37
  .L943:
  cmp rbx, 21
  jne .L945
  .L943x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strPrim1_x36_s38
  .L945:
  cmp rbx, 26
  jne .L947
  .L945x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strPrim1_x36_s39
  .L947:
  cmp rbx, 27
  jne .L949
  .L947x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strPrim1_x36_s40
  .L949:
  cmp rbx, 28
  jne .L951
  .L949x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_atPrim
  .L951:
  cmp rbx, 29
  jne .L953
  .L951x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_substringPrim
  .L953:
  cmp rbx, 30
  jne .L955
  .L953x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strPrim1_x36_s41
  .L955:
  cmp rbx, 31
  jne .L957
  .L955x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natPrim2_x36_s42
  .L957:
  cmp rbx, 32
  jne .L959
  .L957x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natPrim2_x36_s43
  .L959:
  cmp rbx, 33
  jne .L961
  .L959x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natPrim2_x36_s44
  .L961:
  cmp rbx, 34
  jne .L963
  .L961x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natPrim2Div
  .L963:
  cmp rbx, 35
  jne .L965
  .L963x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natPrim1_x36_s45
  .L965:
  cmp rbx, 36
  jne .L967
  .L965x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-448], rax
  cmp qword ptr [rbp-448], 1
  jne .L969
  mov rdx, [rbp-440]
  mov rax, [rdx+8]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-480], rax
  cmp qword ptr [rbp-480], 9
  jne .L971
  mov rdx, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov r12, [rdx+8]
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-504], rax
  cmp qword ptr [rbp-504], 0
  jne .L973
  test r12, r12
  jg .L975
  mov rax, 0
  jmp .L976
  .L975:
  mov rdi, r12
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natMax]
  call rt_ge_int
  test rax, rax
  je .L977
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natMax]
  jmp .L978
  .L977:
  mov rax, r12
  .L978:
  .L976:
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-536], 0
  jmp .L974
  .L973:
  call rt_alloc16
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L974:
  jmp .L972
  .L971:
  call rt_alloc16
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L972:
  jmp .L970
  .L969:
  call rt_alloc16
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L970:
  jmp .L968
  .L967:
  cmp rbx, 37
  jne .L979
  .L967x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatPrim2_x36_s46
  .L979:
  cmp rbx, 38
  jne .L981
  .L979x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatPrim2_x36_s47
  .L981:
  cmp rbx, 39
  jne .L983
  .L981x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatPrim2_x36_s48
  .L983:
  cmp rbx, 40
  jne .L985
  .L983x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatPrim2_x36_s49
  .L985:
  cmp rbx, 41
  jne .L987
  .L985x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatBool2_x36_s50
  .L987:
  cmp rbx, 42
  jne .L989
  .L987x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatBool2_x36_s51
  .L989:
  cmp rbx, 43
  jne .L991
  .L989x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatBool2_x36_s52
  .L991:
  cmp rbx, 44
  jne .L993
  .L991x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatBool2_x36_s53
  .L993:
  cmp rbx, 45
  jne .L995
  .L993x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatBool2_x36_s54
  .L995:
  cmp rbx, 46
  jne .L997
  .L995x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatBool2_x36_s55
  .L997:
  cmp rbx, 47
  jne .L999
  .L997x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-576], rax
  cmp qword ptr [rbp-576], 1
  jne .L1001
  mov rdx, [rbp-568]
  mov rax, [rdx+8]
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-608], rax
  cmp qword ptr [rbp-608], 0
  jne .L1003
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-624], rax
  cmp qword ptr [rbp-624], 13
  jne .L1005
  mov rdx, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-640], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rdx, [rbp-648]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-648], 0
  jmp .L1006
  .L1005:
  call rt_alloc16
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1006:
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-672], rax
  cmp qword ptr [rbp-672], 1
  jne .L1007
  mov rdx, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-680], rax
  mov rdi, 8
  call rt_alloc_leaf
  mov r11, rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  movsd xmm0, qword ptr [rax]
  movq rax, xmm0
  shl rax, 1
  shr rax, 1
  movq xmm0, rax
  movsd qword ptr [r11], xmm0
  mov qword ptr [rbp-688], r11
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rdx, [rbp-696]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-704], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rdx, [rbp-712]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-712], 0
  jmp .L1008
  .L1007:
  cmp qword ptr [rbp-672], 0
  jne .L1009
  .L1007x:
  call rt_alloc16
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-720], 0
  jmp .L1010
  .L1009:
  call rt_trap_impossible
  .L1010:
  .L1008:
  jmp .L1004
  .L1003:
  call rt_alloc16
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1004:
  jmp .L1002
  .L1001:
  call rt_alloc16
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1002:
  jmp .L1000
  .L999:
  cmp rbx, 48
  jne .L1011
  .L999x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-752], rax
  cmp qword ptr [rbp-752], 1
  jne .L1013
  mov rdx, [rbp-744]
  mov rax, [rdx+8]
  mov qword ptr [rbp-760], rax
  mov rdx, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-784], rax
  cmp qword ptr [rbp-784], 0
  jne .L1015
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-800], rax
  cmp qword ptr [rbp-800], 13
  jne .L1017
  mov rdx, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-816], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rdx, [rbp-824]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-824], 0
  jmp .L1018
  .L1017:
  call rt_alloc16
  mov qword ptr [rbp-832], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1018:
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-848], rax
  cmp qword ptr [rbp-848], 1
  jne .L1019
  mov rdx, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-856], rax
  mov rdi, 8
  call rt_alloc_leaf
  mov r11, rax
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  movsd xmm0, qword ptr [rax]
  sqrtsd xmm0, xmm0
  movsd qword ptr [r11], xmm0
  mov qword ptr [rbp-864], r11
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rdx, [rbp-872]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-872], 0
  mov qword ptr [rbp-880], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-888], 0
  jmp .L1020
  .L1019:
  cmp qword ptr [rbp-848], 0
  jne .L1021
  .L1019x:
  call rt_alloc16
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-896], 0
  jmp .L1022
  .L1021:
  call rt_trap_impossible
  .L1022:
  .L1020:
  jmp .L1016
  .L1015:
  call rt_alloc16
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1016:
  jmp .L1014
  .L1013:
  call rt_alloc16
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1014:
  jmp .L1012
  .L1011:
  cmp rbx, 49
  jne .L1023
  .L1011x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-928], rax
  cmp qword ptr [rbp-928], 1
  jne .L1025
  mov rdx, [rbp-920]
  mov rax, [rdx+8]
  mov qword ptr [rbp-936], rax
  mov rdx, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-960], rax
  cmp qword ptr [rbp-960], 13
  jne .L1027
  mov rdx, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-984], rax
  cmp qword ptr [rbp-984], 0
  jne .L1029
  mov rdi, [rbp-968]
  mov qword ptr [rbp-968], 0
  call vuna_Base_x46_Data_x46_Float_x46_floatRender
  mov qword ptr [rbp-992], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rbp-1008], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1016], 0
  jmp .L1030
  .L1029:
  call rt_alloc16
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1030:
  jmp .L1028
  .L1027:
  call rt_alloc16
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1028:
  jmp .L1026
  .L1025:
  call rt_alloc16
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1026:
  jmp .L1024
  .L1023:
  cmp rbx, 50
  jne .L1031
  .L1023x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim1_x36_s58
  .L1031:
  cmp rbx, 51
  jne .L1033
  .L1031x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1056], rax
  cmp qword ptr [rbp-1056], 1
  jne .L1035
  mov rdx, [rbp-1048]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1064], rax
  mov rdx, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1072], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1088], rax
  cmp qword ptr [rbp-1088], 13
  jne .L1037
  mov rdx, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1112], rax
  cmp qword ptr [rbp-1112], 0
  jne .L1039
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  movsd xmm0, qword ptr [rax]
  cvttsd2si rax, xmm0
  mov qword ptr [rbp-1120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1128], 0
  mov qword ptr [rbp-1136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1144], 0
  jmp .L1040
  .L1039:
  call rt_alloc16
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1040:
  jmp .L1038
  .L1037:
  call rt_alloc16
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1038:
  jmp .L1036
  .L1035:
  call rt_alloc16
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1036:
  jmp .L1034
  .L1033:
  cmp rbx, 22
  jne .L1041
  .L1033x:
  call rt_alloc16
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1176], 0
  jmp .L1042
  .L1041:
  cmp rbx, 23
  jne .L1043
  .L1041x:
  call rt_alloc16
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1184], 0
  jmp .L1044
  .L1043:
  cmp rbx, 24
  jne .L1045
  .L1043x:
  call rt_alloc16
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1192], 0
  jmp .L1046
  .L1045:
  cmp rbx, 25
  jne .L1047
  .L1045x:
  call rt_alloc16
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1200], 0
  jmp .L1048
  .L1047:
  cmp rbx, 52
  jne .L1049
  .L1047x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1216], rax
  cmp qword ptr [rbp-1216], 1
  jne .L1051
  mov rdx, [rbp-1208]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1224], rax
  mov rdx, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-1248], rax
  cmp qword ptr [rbp-1248], 0
  jne .L1053
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1264], 0
  jmp .L1054
  .L1053:
  call rt_alloc16
  mov qword ptr [rbp-1272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1054:
  jmp .L1052
  .L1051:
  call rt_alloc16
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1052:
  jmp .L1050
  .L1049:
  cmp rbx, 53
  jne .L1055
  .L1049x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1288], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_primReduce_lam1057_2]
  mov qword ptr [rbp-1296], rax
  mov rdi, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2
  .L1055:
  cmp rbx, 54
  jne .L1058
  .L1055x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1304], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_primReduce_lam1060_2]
  mov qword ptr [rbp-1312], rax
  mov rdi, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2
  .L1058:
  cmp rbx, 55
  jne .L1061
  .L1058x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1320], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_primReduce_lam1063_2]
  mov qword ptr [rbp-1328], rax
  mov rdi, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2
  .L1061:
  cmp rbx, 56
  jne .L1064
  .L1061x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim1_x36_s59
  .L1064:
  cmp rbx, 57
  jne .L1066
  .L1064x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1336], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_primReduce_lam1068_2]
  mov qword ptr [rbp-1344], rax
  mov rdi, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2
  .L1066:
  cmp rbx, 58
  jne .L1069
  .L1066x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1352], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_primReduce_lam1071_2]
  mov qword ptr [rbp-1360], rax
  mov rdi, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2
  .L1069:
  test rbx, rbx
  jne .L1072
  .L1069x:
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_obsReduce
  mov qword ptr [rbp-1368], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1376], rax
  cmp qword ptr [rbp-1376], 1
  jne .L1074
  mov rdx, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov rdx, [rbp-1400]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1400], 0
  jmp .L1075
  .L1074:
  cmp qword ptr [rbp-1376], 0
  jne .L1076
  .L1074x:
  mov rdi, [rbp-40]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_logOnIntrinsicName]
  call rt_str_eq
  test rax, rax
  je .L1078
  mov rax, 0
  mov qword ptr [rbp-1408], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1416], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-1408]
  mov rdx, [rbp-1416]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1416], 0
  mov qword ptr [rbp-1424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov rdx, [rbp-1432]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1432], 0
  jmp .L1079
  .L1078:
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_logEmitIntrinsicName]
  call rt_str_eq
  test rax, rax
  je .L1080
  mov rax, 0
  mov qword ptr [rbp-1440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-1440]
  mov rdx, [rbp-1448]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1448], 0
  mov qword ptr [rbp-1456], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1464], 0
  jmp .L1081
  .L1080:
  call rt_alloc16
  mov qword ptr [rbp-1472], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1081:
  .L1079:
  jmp .L1077
  .L1076:
  call rt_trap_impossible
  .L1077:
  .L1075:
  jmp .L1073
  .L1072:
  call rt_trap_impossible
  .L1073:
  .L1070:
  .L1067:
  .L1065:
  .L1062:
  .L1059:
  .L1056:
  .L1050:
  .L1048:
  .L1046:
  .L1044:
  .L1042:
  .L1034:
  .L1032:
  .L1024:
  .L1012:
  .L1000:
  .L998:
  .L996:
  .L994:
  .L992:
  .L990:
  .L988:
  .L986:
  .L984:
  .L982:
  .L980:
  .L968:
  .L966:
  .L964:
  .L962:
  .L960:
  .L958:
  .L956:
  .L954:
  .L952:
  .L950:
  .L948:
  .L946:
  .L944:
  .L942:
  .L940:
  .L938:
  .L936:
  .L934:
  .L932:
  .L930:
  .L928:
  .L926:
  .L923:
  .L921:
  .L919:
  .L917:
  .L915:
  .L913:
  .L911:
  .L909:
  .L907:
  .L905:
  jmp .L903
  .L902:
  cmp qword ptr [rbp-384], 0
  jne .L1082
  .L902x:
  call rt_alloc16
  mov qword ptr [rbp-1480], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1480], 0
  jmp .L1083
  .L1082:
  call rt_trap_impossible
  .L1083:
  .L903:
  .L897:
  .L891:
  .L885:
  .L883:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_forceLabelArgs_lam1089
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_forceLabelArgs_lam1089:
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_force
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_forceLabelArgs_lam1092
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_forceLabelArgs_lam1092:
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_force
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_forceLabelArgs
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_forceLabelArgs:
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
  .L1084:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rbx
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_force
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 3
  jne .L1085
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L1087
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
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_forceLabelArgs_lam1089]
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
  jmp .L1088
  .L1087:
  cmp qword ptr [rbp-88], 1
  jne .L1090
  .L1087x:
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
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_forceLabelArgs_lam1092]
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
  jmp .L1091
  .L1090:
  call rt_trap_impossible
  .L1091:
  .L1088:
  jmp .L1086
  .L1085:
  mov rax, [rbp-48]
  .L1086:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteFuelBound
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteFuelBound:
  mov rax, 262144
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyClosureBinder
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyClosureBinder:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1093:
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
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_reverseOnto
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_argValsAt
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_argValsAt:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1094:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L1095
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
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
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
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, [rbp-168]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_argValsAt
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
  jmp .L1096
  .L1095:
  cmp qword ptr [rbp-48], 0
  jne .L1097
  .L1095x:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  jmp .L1098
  .L1097:
  call rt_trap_impossible
  .L1098:
  .L1096:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyTermSpineWith
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyTermSpineWith:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1099:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L1100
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
  jne .L1102
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  jmp .L1103
  .L1102:
  cmp qword ptr [rbp-88], 0
  jne .L1104
  .L1102x:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1105
  .L1104:
  call rt_trap_impossible
  .L1105:
  .L1103:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L1106
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+16]
  mov rax, [rbp-152]
  jmp .L1107
  .L1106:
  cmp qword ptr [rbp-144], 0
  jne .L1108
  .L1106x:
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L1109
  .L1108:
  call rt_trap_impossible
  .L1109:
  .L1107:
  mov qword ptr [rbp-176], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Source_x46_spanEmpty]
  mov qword ptr [rbp-184], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-24], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rax
  jmp .L1099
  .L1100:
  cmp qword ptr [rbp-48], 0
  jne .L1110
  .L1100x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1111
  .L1110:
  call rt_trap_impossible
  .L1111:
  .L1101:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyTermSpineWith
vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyTermSpineWith:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyTermSpineWith
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyTermSpine
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyTermSpine:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyTermSpineWith_3]
  mov qword ptr [rbp-16], rax
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1112
  mov rsi, [rbp-32]
  mov rdi, [rbp-16]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L1112:
  sub rsp, 8
  mov rax, [rbp-32]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-16]
  call rt_apply
  add rsp, 16
  .L1113:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteFuelWith_lam1127
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteFuelWith_lam1127:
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteFuelWith
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteFuelWith_lam1136
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteFuelWith_lam1136:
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteCaseAltFuelWith
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteFuelWith
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteFuelWith:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1504
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1504], 0
  mov qword ptr [rbp-1280], 0
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-1208], 0
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov r13, rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L1114:
  test r13, r13
  jg .L1115
  .L1114x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelZero]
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
  jmp .L1116
  .L1115:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  test r12, r12
  jne .L1117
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
  jmp .L1118
  .L1117:
  cmp r12, 1
  jne .L1119
  .L1117x:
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteFuelWith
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
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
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
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rsi, rax
  mov qword ptr [rbp-344], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, [rbp-216]
  mov rdx, [rbp-224]
  mov rcx, rax
  mov qword ptr [rbp-352], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteFuelWith
  mov qword ptr [rbp-360], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-368], 0
  jmp .L1120
  .L1119:
  cmp r12, 2
  jne .L1121
  .L1119x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-408], rax
  call rt_alloc16
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Source_x46_spanEmpty]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-440], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-448], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-488], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-496], rax
  call rt_alloc16
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-512], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rsi, rax
  mov qword ptr [rbp-576], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rsi, [rbp-448]
  mov rdx, [rbp-456]
  mov rcx, rax
  mov qword ptr [rbp-584], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteFuelWith
  mov qword ptr [rbp-592], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-600]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, [rbp-600]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-600]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, [rbp-600]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-600], 0
  jmp .L1122
  .L1121:
  cmp r12, 3
  jne .L1123
  .L1121x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-616], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-624], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rsi, [rbp-624]
  mov rdx, [rbp-632]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteNeutralFuelWith
  .L1123:
  cmp r12, 4
  jne .L1125
  .L1123x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-648], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-656], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyTermSpine]
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-648]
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
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-688], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-696], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteFuelWith_lam1127]
  mov rdx, [rbp-696]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-696]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-696]
  mov qword ptr [rdx+16], rax
  mov rax, r13
  mov rdx, [rbp-696]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-696]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-712], rax
  mov rdi, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rsi, rax
  mov qword ptr [rbp-712], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-720], rax
  mov rsi, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rdx, rax
  mov qword ptr [rbp-720], 0
  mov rdi, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp r11
  .L1125:
  cmp r12, 6
  jne .L1128
  .L1125x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-728], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rbp-760], 0
  mov rax, [rdx]
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-776]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1130
  mov rsi, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rdi, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov r11, [rdi]
  call r11
  jmp .L1131
  .L1130:
  sub rsp, 8
  mov rax, [rbp-784]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-776]
  call rt_apply
  add rsp, 16
  .L1131:
  mov qword ptr [rbp-792], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-800], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-816], rax
  mov rdi, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rsi, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rdx, [rbp-800]
  mov rcx, [rbp-808]
  mov r8, rax
  mov qword ptr [rbp-816], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteArgValuesWith
  mov qword ptr [rbp-824], rax
  call rt_alloc32
  mov qword ptr [rbp-832], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rdx, [rbp-832]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rdx, [rbp-832]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-832], 0
  jmp .L1129
  .L1128:
  cmp r12, 5
  jne .L1132
  .L1128x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-840], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-856], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-864], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-880], rax
  mov rdi, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rsi, [rbp-864]
  mov rdx, [rbp-872]
  mov rcx, rax
  mov qword ptr [rbp-880], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteFuelWith
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-896], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-904], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-920], rax
  mov rdi, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rsi, [rbp-904]
  mov rdx, [rbp-912]
  mov rcx, rax
  mov qword ptr [rbp-920], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteFuelWith
  mov qword ptr [rbp-928], rax
  call rt_alloc16
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov qword ptr [rbp-936], 0
  mov qword ptr [rbp-944], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Source_x46_spanEmpty]
  mov qword ptr [rbp-952], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov rdx, [rbp-960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rdx, [rbp-960]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rdx, [rbp-960]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rdx, [rbp-960]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-960], 0
  jmp .L1133
  .L1132:
  cmp r12, 7
  jne .L1134
  .L1132x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-968], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-976], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-984], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-992], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-1008], rax
  mov rdi, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rsi, [rbp-992]
  mov rdx, [rbp-1000]
  mov rcx, rax
  mov qword ptr [rbp-1008], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteFuelWith
  mov qword ptr [rbp-1016], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1024], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteFuelWith_lam1136]
  mov rdx, [rbp-1024]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+16], rax
  mov rax, r13
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-1040], rax
  mov rdi, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov rsi, rax
  mov qword ptr [rbp-1040], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1048], rax
  call rt_alloc32
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1056], 0
  jmp .L1135
  .L1134:
  cmp r12, 8
  jne .L1137
  .L1134x:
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
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1104], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-1112], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1120], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rbp-1128], rax
  mov rdi, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov rsi, [rbp-1112]
  mov rdx, [rbp-1120]
  mov rcx, rax
  mov qword ptr [rbp-1128], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteFuelWith
  mov qword ptr [rbp-1136], rax
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rbp-1144], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1168], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1160]
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1168]
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1176], 0
  jmp .L1138
  .L1137:
  cmp r12, 9
  jne .L1139
  .L1137x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-1192]
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1200], 0
  jmp .L1140
  .L1139:
  cmp r12, 14
  jne .L1141
  .L1139x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1216]
  mov rdx, [rbp-1224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1224], 0
  jmp .L1142
  .L1141:
  cmp r12, 10
  jne .L1143
  .L1141x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1248], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov rdx, [rbp-1248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1248], 0
  jmp .L1144
  .L1143:
  cmp r12, 13
  jne .L1145
  .L1143x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1256], rax
  mov rdi, rax
  mov qword ptr [rbp-1256], 0
  call vuna_Base_x46_Data_x46_Float_x46_floatRender
  mov qword ptr [rbp-1264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1272], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov rdx, [rbp-1272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1272], 0
  jmp .L1146
  .L1145:
  cmp r12, 11
  jne .L1147
  .L1145x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1288]
  mov rdx, [rbp-1296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1296], 0
  jmp .L1148
  .L1147:
  cmp r12, 12
  jne .L1149
  .L1147x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1304], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1312], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1320], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1328], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-1336], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1344], rax
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov qword ptr [rbp-1352], rax
  mov rdi, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov rsi, [rbp-1336]
  mov rdx, [rbp-1344]
  mov rcx, rax
  mov qword ptr [rbp-1352], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteFuelWith
  mov qword ptr [rbp-1360], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1368], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-1376], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1384], rax
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1400], rax
  mov rdx, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1408], rax
  mov rdi, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov rsi, rax
  mov qword ptr [rbp-1408], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-1416], rax
  mov rdi, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov rsi, [rbp-1376]
  mov rdx, [rbp-1384]
  mov rcx, rax
  mov qword ptr [rbp-1416], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteFuelWith
  mov qword ptr [rbp-1424], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1432], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-1440], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1448], rax
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov qword ptr [rbp-1456], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1464], rax
  mov rdx, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1472], rax
  mov rdi, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rsi, rax
  mov qword ptr [rbp-1472], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-1480], rax
  mov rdi, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov rsi, [rbp-1440]
  mov rdx, [rbp-1448]
  mov rcx, rax
  mov qword ptr [rbp-1480], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteFuelWith
  mov qword ptr [rbp-1488], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1496], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov rdx, [rbp-1496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov rdx, [rbp-1496]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  mov rdx, [rbp-1496]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1496], 0
  jmp .L1150
  .L1149:
  call rt_trap_impossible
  .L1150:
  .L1148:
  .L1146:
  .L1144:
  .L1142:
  .L1140:
  .L1138:
  .L1135:
  .L1133:
  .L1129:
  .L1126:
  .L1124:
  .L1122:
  .L1120:
  .L1118:
  .L1116:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteCaseAltFuelWith
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteCaseAltFuelWith:
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1151:
  mov rax, [rbp-24]
  test rax, rax
  jg .L1152
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelZero]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L1153
  .L1152:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  mov qword ptr [rbp-136], 0
  call rt_nat_from_int
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-32]
  mov rdx, 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_argValsAt
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  sub rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov r11, [rbp-144]
  mov qword ptr [rbp-144], 0
  add rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-208], rax
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, rax
  mov qword ptr [rbp-224], 0
  call vuna_Base_x46_Data_x46_List_x46_reverseOnto
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rsi, rax
  mov qword ptr [rbp-240], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rsi, rax
  mov qword ptr [rbp-256], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, [rbp-168]
  mov rdx, [rbp-176]
  mov rcx, rax
  mov qword ptr [rbp-264], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteFuelWith
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-280], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderOfPair_1]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rsi, rax
  mov qword ptr [rbp-296], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1153:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteArgValuesWith
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteArgValuesWith:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L1154:
  test rbx, rbx
  jg .L1155
  .L1154x:
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  jmp .L1156
  .L1155:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L1157
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L1158
  .L1157:
  cmp qword ptr [rbp-72], 1
  jne .L1159
  .L1157x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-112]
  mov rdx, [rbp-120]
  mov rcx, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteFuelWith
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L1161
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+16]
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  jmp .L1162
  .L1161:
  cmp qword ptr [rbp-152], 0
  jne .L1163
  .L1161x:
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L1164
  .L1163:
  call rt_trap_impossible
  .L1164:
  .L1162:
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 1
  jne .L1165
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rax, [rdx+16]
  jmp .L1166
  .L1165:
  cmp qword ptr [rbp-224], 0
  jne .L1167
  .L1165x:
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  jmp .L1168
  .L1167:
  call rt_trap_impossible
  .L1168:
  .L1166:
  mov qword ptr [rbp-256], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov rcx, [rbp-272]
  mov r8, rax
  mov qword ptr [rbp-280], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteArgValuesWith
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  jmp .L1160
  .L1159:
  call rt_trap_impossible
  .L1160:
  .L1158:
  .L1156:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteNeutralFuelWith_lam1180
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteNeutralFuelWith_lam1180:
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
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteFuelWith
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteNeutralFuelWith_lam1185
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteNeutralFuelWith_lam1185:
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteFuelWith
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteNeutralFuelWith
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteNeutralFuelWith:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 416
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov r12, rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L1169:
  test r12, r12
  jg .L1170
  .L1169x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelZero]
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
  jmp .L1171
  .L1170:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L1172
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
  jge .L1174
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
  jmp .L1175
  .L1174:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1175:
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1176
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  jmp .L1177
  .L1176:
  cmp qword ptr [rbp-136], 0
  jne .L1178
  .L1176x:
  mov rax, -1
  jmp .L1179
  .L1178:
  call rt_trap_impossible
  .L1179:
  .L1177:
  mov qword ptr [rbp-152], rax
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-192], rax
  mov rax, 0
  mov qword ptr [rbp-200], rax
  mov rax, 0
  mov qword ptr [rbp-208], rax
  mov rax, 0
  mov qword ptr [rbp-216], rax
  mov rax, 0
  mov qword ptr [rbp-224], rax
  mov rax, 0
  mov qword ptr [rbp-232], rax
  mov rax, 0
  mov qword ptr [rbp-240], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-256], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-272], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-280], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteNeutralFuelWith_lam1180]
  mov rdx, [rbp-280]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, r12
  mov rdx, [rbp-280]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-280]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rsi, rax
  mov qword ptr [rbp-296], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyTermSpineWith
  .L1172:
  cmp qword ptr [rbp-72], 1
  jne .L1181
  .L1172x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rbp-328], 0
  mov rax, [rdx]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-344]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1183
  mov rsi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov r11, [rdi]
  call r11
  jmp .L1184
  .L1183:
  sub rsp, 8
  mov rax, [rbp-352]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-344]
  call rt_apply
  add rsp, 16
  .L1184:
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-384], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-392], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteNeutralFuelWith_lam1185]
  mov rdx, [rbp-392]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov rax, r12
  mov rdx, [rbp-392]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-392]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rsi, rax
  mov qword ptr [rbp-408], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rsi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyTermSpineWith
  .L1181:
  call rt_trap_impossible
  .L1182:
  .L1173:
  .L1171:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteWith
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteWith:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L1186:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteFuelBound]
  mov rdx, [rbp-24]
  mov rcx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteFuelWith
.globl vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteWith
vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteWith:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteWith
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quote
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quote:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteWith_3]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_noArgRigs]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1187
  mov rsi, [rbp-24]
  mov rdi, [rbp-16]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L1187:
  sub rsp, 8
  mov rax, [rbp-24]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-16]
  call rt_apply
  add rsp, 16
  .L1188:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteSolvedWith
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteSolvedWith:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1189:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteFuelBound]
  mov rdx, [rbp-24]
  mov rcx, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteFuelWith
  mov qword ptr [rbp-40], rax
  mov rdi, 0
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped_x36_s19
  test rax, rax
  je .L1190
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1191
  .L1190:
  mov rax, [rbp-40]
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
  .L1191:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_showValueAt
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_showValueAt:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 896
  mov qword ptr [rbp-8], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  .L1192:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L1193
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  test rax, rax
  jne .L1195
  lea rax, [rip + .Llit_3]
  jmp .L1196
  .L1195:
  lea rax, [rip + .Llit_4]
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
  .L1196:
  jmp .L1194
  .L1193:
  cmp rbx, 3
  jne .L1197
  .L1193x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L1199
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L1201
  mov rax, 1
  jmp .L1202x
  .L1201:
  mov rax, 0
  .L1202:
  test rax, rax
  je .L1203
  .L1202x:
  mov rax, [rbp-96]
  jmp .L1204
  .L1203:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quote]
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  .L1204:
  jmp .L1200
  .L1199:
  cmp qword ptr [rbp-88], 0
  jne .L1205
  .L1199x:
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
  jne .L1207
  mov rax, 1
  jmp .L1208x
  .L1207:
  mov rax, 0
  .L1208:
  test rax, rax
  je .L1209
  .L1208x:
  mov rax, [rbp-160]
  jmp .L1210
  .L1209:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quote]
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  .L1210:
  jmp .L1206
  .L1205:
  call rt_trap_impossible
  .L1206:
  .L1200:
  jmp .L1198
  .L1197:
  cmp rbx, 4
  jne .L1211
  .L1197x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-32]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 0
  jne .L1213
  mov rax, 1
  jmp .L1214x
  .L1213:
  mov rax, 0
  .L1214:
  test rax, rax
  je .L1215
  .L1214x:
  lea rax, [rip + .Llit_5]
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
  .L1215:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quote]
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  .L1211:
  cmp rbx, 6
  jne .L1217
  .L1211x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-312]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natCtorInt
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  cmp qword ptr [rbp-336], 1
  jne .L1219
  mov rdx, [rbp-328]
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_str_from_int
  .L1219:
  cmp qword ptr [rbp-336], 0
  jne .L1221
  .L1219x:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quote]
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  .L1221:
  call rt_trap_impossible
  .L1222:
  .L1220:
  jmp .L1218
  .L1217:
  cmp rbx, 14
  jne .L1223
  .L1217x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_str_from_int
  .L1223:
  cmp rbx, 1
  jne .L1225
  .L1223x:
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
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quote]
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  .L1225:
  cmp rbx, 2
  jne .L1227
  .L1225x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quote]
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  .L1227:
  cmp rbx, 5
  jne .L1229
  .L1227x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quote]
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  .L1229:
  cmp rbx, 7
  jne .L1231
  .L1229x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quote]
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  .L1231:
  cmp rbx, 8
  jne .L1233
  .L1231x:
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
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quote]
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  .L1233:
  cmp rbx, 9
  jne .L1235
  .L1233x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quote]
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  .L1235:
  cmp rbx, 10
  jne .L1237
  .L1235x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quote]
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  .L1237:
  cmp rbx, 11
  jne .L1239
  .L1237x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quote]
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  .L1239:
  cmp rbx, 12
  jne .L1241
  .L1239x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quote]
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  .L1241:
  cmp rbx, 13
  jne .L1243
  .L1241x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quote]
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  .L1243:
  call rt_trap_impossible
  .L1244:
  .L1242:
  .L1240:
  .L1238:
  .L1236:
  .L1234:
  .L1232:
  .L1230:
  .L1228:
  .L1226:
  .L1224:
  .L1218:
  .L1212:
  .L1198:
  .L1194:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_showValue
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_showValue:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1245:
  mov rdi, 0
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_showValueAt
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_tblSolvedWith
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_tblSolvedWith:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1246:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov rdx, [rbp-40]
  mov rcx, [rbp-24]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L1247
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1248
  .L1247:
  cmp qword ptr [rbp-56], 1
  jne .L1249
  .L1247x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteSolvedWith
  .L1249:
  call rt_trap_impossible
  .L1250:
  .L1248:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_substSolvedMetasAtTblWith
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_substSolvedMetasAtTblWith:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1251:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuelFor
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_tblSolvedWith_4]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L1252
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rdi, [rbp-56]
  mov r11, [rdi]
  call r11
  jmp .L1253
  .L1252:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-64]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 16
  .L1253:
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
.globl vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_tblSolvedWith
vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_tblSolvedWith:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  mov rcx, r8
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_tblSolvedWith
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_substSolvedMetasAtTblFuelWith
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_substSolvedMetasAtTblFuelWith:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L1254:
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_tblSolvedWith_4]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L1255
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rdi, [rbp-64]
  mov r11, [rdi]
  call r11
  jmp .L1256
  .L1255:
  mov rax, [rbp-80]
  push rax
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L1256:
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
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2_x36_s20
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2_x36_s20:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1257:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1258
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
  jne .L1260
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1262
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1264
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1266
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
  jmp .L1267
  .L1266:
  cmp qword ptr [rbp-136], 0
  jne .L1268
  .L1266x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1269
  .L1268:
  call rt_trap_impossible
  .L1269:
  .L1267:
  jmp .L1265
  .L1264:
  cmp qword ptr [rbp-112], 0
  jne .L1270
  .L1264x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1271
  .L1270:
  call rt_trap_impossible
  .L1271:
  .L1265:
  jmp .L1263
  .L1262:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1263:
  jmp .L1261
  .L1260:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1261:
  jmp .L1259
  .L1258:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1259:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2_x36_s21
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2_x36_s21:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1272:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1273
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
  jne .L1275
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1277
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1279
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1281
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
  jmp .L1282
  .L1281:
  cmp qword ptr [rbp-136], 0
  jne .L1283
  .L1281x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1284
  .L1283:
  call rt_trap_impossible
  .L1284:
  .L1282:
  jmp .L1280
  .L1279:
  cmp qword ptr [rbp-112], 0
  jne .L1285
  .L1279x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1286
  .L1285:
  call rt_trap_impossible
  .L1286:
  .L1280:
  jmp .L1278
  .L1277:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1278:
  jmp .L1276
  .L1275:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1276:
  jmp .L1274
  .L1273:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1274:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2_x36_s22
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2_x36_s22:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1287:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1288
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
  jne .L1290
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1292
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1294
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1296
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
  jmp .L1297
  .L1296:
  cmp qword ptr [rbp-136], 0
  jne .L1298
  .L1296x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1299
  .L1298:
  call rt_trap_impossible
  .L1299:
  .L1297:
  jmp .L1295
  .L1294:
  cmp qword ptr [rbp-112], 0
  jne .L1300
  .L1294x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1301
  .L1300:
  call rt_trap_impossible
  .L1301:
  .L1295:
  jmp .L1293
  .L1292:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1293:
  jmp .L1291
  .L1290:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1291:
  jmp .L1289
  .L1288:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1289:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2_x36_s23
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2_x36_s23:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1302:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1303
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
  jne .L1305
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1307
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1309
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1311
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
  jmp .L1312
  .L1311:
  cmp qword ptr [rbp-136], 0
  jne .L1313
  .L1311x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1314
  .L1313:
  call rt_trap_impossible
  .L1314:
  .L1312:
  jmp .L1310
  .L1309:
  cmp qword ptr [rbp-112], 0
  jne .L1315
  .L1309x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1316
  .L1315:
  call rt_trap_impossible
  .L1316:
  .L1310:
  jmp .L1308
  .L1307:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1308:
  jmp .L1306
  .L1305:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1306:
  jmp .L1304
  .L1303:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1304:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2_x36_s24
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2_x36_s24:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1317:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1318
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
  jne .L1320
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1322
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1324
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1326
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
  call vuna_Base_x46_Data_x46_Bool_x46_not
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
  jmp .L1327
  .L1326:
  cmp qword ptr [rbp-136], 0
  jne .L1328
  .L1326x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1329
  .L1328:
  call rt_trap_impossible
  .L1329:
  .L1327:
  jmp .L1325
  .L1324:
  cmp qword ptr [rbp-112], 0
  jne .L1330
  .L1324x:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1331
  .L1330:
  call rt_trap_impossible
  .L1331:
  .L1325:
  jmp .L1323
  .L1322:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1323:
  jmp .L1321
  .L1320:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1321:
  jmp .L1319
  .L1318:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1319:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2_x36_s25
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2_x36_s25:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1332:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1333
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
  jne .L1335
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1337
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1339
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1341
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
  jmp .L1342
  .L1341:
  cmp qword ptr [rbp-136], 0
  jne .L1343
  .L1341x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1344
  .L1343:
  call rt_trap_impossible
  .L1344:
  .L1342:
  jmp .L1340
  .L1339:
  cmp qword ptr [rbp-112], 0
  jne .L1345
  .L1339x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1346
  .L1345:
  call rt_trap_impossible
  .L1346:
  .L1340:
  jmp .L1338
  .L1337:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1338:
  jmp .L1336
  .L1335:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1336:
  jmp .L1334
  .L1333:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1334:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2_x36_s26
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2_x36_s26:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1347:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1348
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
  jne .L1350
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1352
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1354
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1356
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
  jmp .L1357
  .L1356:
  cmp qword ptr [rbp-136], 0
  jne .L1358
  .L1356x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1359
  .L1358:
  call rt_trap_impossible
  .L1359:
  .L1357:
  jmp .L1355
  .L1354:
  cmp qword ptr [rbp-112], 0
  jne .L1360
  .L1354x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1361
  .L1360:
  call rt_trap_impossible
  .L1361:
  .L1355:
  jmp .L1353
  .L1352:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1353:
  jmp .L1351
  .L1350:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1351:
  jmp .L1349
  .L1348:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1349:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2_x36_s27
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim2_x36_s27:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1362:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1363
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
  jne .L1365
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1367
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1369
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1371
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
  jmp .L1372
  .L1371:
  cmp qword ptr [rbp-136], 0
  jne .L1373
  .L1371x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1374
  .L1373:
  call rt_trap_impossible
  .L1374:
  .L1372:
  jmp .L1370
  .L1369:
  cmp qword ptr [rbp-112], 0
  jne .L1375
  .L1369x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1376
  .L1375:
  call rt_trap_impossible
  .L1376:
  .L1370:
  jmp .L1368
  .L1367:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1368:
  jmp .L1366
  .L1365:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1366:
  jmp .L1364
  .L1363:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1364:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strPrim2_x36_s28
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strPrim2_x36_s28:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1377:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1378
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
  jne .L1380
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1382
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asStr
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1384
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asStr
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1386
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strEq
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
  jmp .L1387
  .L1386:
  cmp qword ptr [rbp-136], 0
  jne .L1388
  .L1386x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1389
  .L1388:
  call rt_trap_impossible
  .L1389:
  .L1387:
  jmp .L1385
  .L1384:
  cmp qword ptr [rbp-112], 0
  jne .L1390
  .L1384x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1391
  .L1390:
  call rt_trap_impossible
  .L1391:
  .L1385:
  jmp .L1383
  .L1382:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1383:
  jmp .L1381
  .L1380:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1381:
  jmp .L1379
  .L1378:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1379:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strPrim2_x36_s29
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strPrim2_x36_s29:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1392:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1393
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
  jne .L1395
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1397
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asStr
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1399
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asStr
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1401
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strEq
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Bool_x46_not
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
  jmp .L1402
  .L1401:
  cmp qword ptr [rbp-136], 0
  jne .L1403
  .L1401x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1404
  .L1403:
  call rt_trap_impossible
  .L1404:
  .L1402:
  jmp .L1400
  .L1399:
  cmp qword ptr [rbp-112], 0
  jne .L1405
  .L1399x:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1406
  .L1405:
  call rt_trap_impossible
  .L1406:
  .L1400:
  jmp .L1398
  .L1397:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1398:
  jmp .L1396
  .L1395:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1396:
  jmp .L1394
  .L1393:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1394:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_genericPrim2_x36_s30
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_genericPrim2_x36_s30:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1407:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1408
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
  jne .L1410
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1412
  mov rdi, [rbp-40]
  mov rsi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_genericCmp
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1414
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
  jmp .L1415
  .L1414:
  cmp qword ptr [rbp-112], 0
  jne .L1416
  .L1414x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1417
  .L1416:
  call rt_trap_impossible
  .L1417:
  .L1415:
  jmp .L1413
  .L1412:
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1413:
  jmp .L1411
  .L1410:
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1411:
  jmp .L1409
  .L1408:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1409:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_genericPrim2_x36_s31
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_genericPrim2_x36_s31:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1418:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1419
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
  jne .L1421
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1423
  mov rdi, [rbp-40]
  mov rsi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_genericCmp
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1425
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
  jmp .L1426
  .L1425:
  cmp qword ptr [rbp-112], 0
  jne .L1427
  .L1425x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1428
  .L1427:
  call rt_trap_impossible
  .L1428:
  .L1426:
  jmp .L1424
  .L1423:
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1424:
  jmp .L1422
  .L1421:
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1422:
  jmp .L1420
  .L1419:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1420:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_genericPrim2_x36_s32
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_genericPrim2_x36_s32:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1429:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1430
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
  jne .L1432
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1434
  mov rdi, [rbp-40]
  mov rsi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_genericCmp
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1436
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  xor rax, rax
  mov r11, [rbp-120]
  test r11, r11
  setg al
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
  jmp .L1437
  .L1436:
  cmp qword ptr [rbp-112], 0
  jne .L1438
  .L1436x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1439
  .L1438:
  call rt_trap_impossible
  .L1439:
  .L1437:
  jmp .L1435
  .L1434:
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1435:
  jmp .L1433
  .L1432:
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1433:
  jmp .L1431
  .L1430:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1431:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_genericPrim2_x36_s33
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_genericPrim2_x36_s33:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1440:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1441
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
  jne .L1443
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1445
  mov rdi, [rbp-40]
  mov rsi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_genericCmp
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1447
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  xor rax, rax
  mov r11, [rbp-120]
  test r11, r11
  setge al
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
  jmp .L1448
  .L1447:
  cmp qword ptr [rbp-112], 0
  jne .L1449
  .L1447x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1450
  .L1449:
  call rt_trap_impossible
  .L1450:
  .L1448:
  jmp .L1446
  .L1445:
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1446:
  jmp .L1444
  .L1443:
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1444:
  jmp .L1442
  .L1441:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1442:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strPrim2_x36_s34
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strPrim2_x36_s34:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1451:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1452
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
  jne .L1454
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1456
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asStr
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1458
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asStr
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1460
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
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
  jmp .L1461
  .L1460:
  cmp qword ptr [rbp-136], 0
  jne .L1462
  .L1460x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1463
  .L1462:
  call rt_trap_impossible
  .L1463:
  .L1461:
  jmp .L1459
  .L1458:
  cmp qword ptr [rbp-112], 0
  jne .L1464
  .L1458x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1465
  .L1464:
  call rt_trap_impossible
  .L1465:
  .L1459:
  jmp .L1457
  .L1456:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1457:
  jmp .L1455
  .L1454:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1455:
  jmp .L1453
  .L1452:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1453:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_boolPrim2_x36_s35
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_boolPrim2_x36_s35:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1466:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1467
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
  jne .L1469
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1471
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asBool
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1473
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asBool
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1475
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-120]
  test rax, rax
  je .L1477
  mov rax, [rbp-144]
  jmp .L1478
  .L1477:
  mov rax, 0
  .L1478:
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
  jmp .L1476
  .L1475:
  cmp qword ptr [rbp-136], 0
  jne .L1479
  .L1475x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1480
  .L1479:
  call rt_trap_impossible
  .L1480:
  .L1476:
  jmp .L1474
  .L1473:
  cmp qword ptr [rbp-112], 0
  jne .L1481
  .L1473x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1482
  .L1481:
  call rt_trap_impossible
  .L1482:
  .L1474:
  jmp .L1472
  .L1471:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1472:
  jmp .L1470
  .L1469:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1470:
  jmp .L1468
  .L1467:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1468:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_boolPrim2_x36_s36
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_boolPrim2_x36_s36:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1483:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1484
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
  jne .L1486
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1488
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asBool
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1490
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asBool
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1492
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-120]
  test rax, rax
  je .L1494
  mov rax, 1
  jmp .L1495
  .L1494:
  mov rax, [rbp-144]
  .L1495:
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
  jmp .L1493
  .L1492:
  cmp qword ptr [rbp-136], 0
  jne .L1496
  .L1492x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1497
  .L1496:
  call rt_trap_impossible
  .L1497:
  .L1493:
  jmp .L1491
  .L1490:
  cmp qword ptr [rbp-112], 0
  jne .L1498
  .L1490x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1499
  .L1498:
  call rt_trap_impossible
  .L1499:
  .L1491:
  jmp .L1489
  .L1488:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1489:
  jmp .L1487
  .L1486:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1487:
  jmp .L1485
  .L1484:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1485:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim1_x36_s37
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim1_x36_s37:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1500:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1501
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L1503
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L1505
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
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
  jmp .L1506
  .L1505:
  cmp qword ptr [rbp-80], 0
  jne .L1507
  .L1505x:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1508
  .L1507:
  call rt_trap_impossible
  .L1508:
  .L1506:
  jmp .L1504
  .L1503:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1504:
  jmp .L1502
  .L1501:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1502:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strPrim1_x36_s38
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strPrim1_x36_s38:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1509:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1510
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L1512
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asStr
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L1514
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rax, [rax]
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
  jmp .L1515
  .L1514:
  cmp qword ptr [rbp-80], 0
  jne .L1516
  .L1514x:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1517
  .L1516:
  call rt_trap_impossible
  .L1517:
  .L1515:
  jmp .L1513
  .L1512:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1513:
  jmp .L1511
  .L1510:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1511:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strPrim1_x36_s39
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strPrim1_x36_s39:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1518:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1519
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L1521
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asStr
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L1523
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strHashOf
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
  jmp .L1524
  .L1523:
  cmp qword ptr [rbp-80], 0
  jne .L1525
  .L1523x:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1526
  .L1525:
  call rt_trap_impossible
  .L1526:
  .L1524:
  jmp .L1522
  .L1521:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1522:
  jmp .L1520
  .L1519:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1520:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strPrim1_x36_s40
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strPrim1_x36_s40:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1527:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1528
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L1530
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asStr
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L1532
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_dispatchIdOf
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
  jmp .L1533
  .L1532:
  cmp qword ptr [rbp-80], 0
  jne .L1534
  .L1532x:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1535
  .L1534:
  call rt_trap_impossible
  .L1535:
  .L1533:
  jmp .L1531
  .L1530:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1531:
  jmp .L1529
  .L1528:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1529:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strPrim1_x36_s41
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_strPrim1_x36_s41:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1536:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1537
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L1539
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asStr
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L1541
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreString
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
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
  jmp .L1542
  .L1541:
  cmp qword ptr [rbp-80], 0
  jne .L1543
  .L1541x:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1544
  .L1543:
  call rt_trap_impossible
  .L1544:
  .L1542:
  jmp .L1540
  .L1539:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1540:
  jmp .L1538
  .L1537:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1538:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natPrim2_x36_s42
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natPrim2_x36_s42:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1545:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1546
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
  jne .L1548
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1550
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asNat
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1552
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asNat
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1554
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natSatAdd
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natValueMaybe
  .L1554:
  cmp qword ptr [rbp-136], 0
  jne .L1556
  .L1554x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1557
  .L1556:
  call rt_trap_impossible
  .L1557:
  .L1555:
  jmp .L1553
  .L1552:
  cmp qword ptr [rbp-112], 0
  jne .L1558
  .L1552x:
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1559
  .L1558:
  call rt_trap_impossible
  .L1559:
  .L1553:
  jmp .L1551
  .L1550:
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1551:
  jmp .L1549
  .L1548:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1549:
  jmp .L1547
  .L1546:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1547:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natPrim2_x36_s43
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natPrim2_x36_s43:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1560:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1561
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
  jne .L1563
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1565
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asNat
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1567
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asNat
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1569
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natTruncSub
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natValueMaybe
  .L1569:
  cmp qword ptr [rbp-136], 0
  jne .L1571
  .L1569x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1572
  .L1571:
  call rt_trap_impossible
  .L1572:
  .L1570:
  jmp .L1568
  .L1567:
  cmp qword ptr [rbp-112], 0
  jne .L1573
  .L1567x:
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1574
  .L1573:
  call rt_trap_impossible
  .L1574:
  .L1568:
  jmp .L1566
  .L1565:
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1566:
  jmp .L1564
  .L1563:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1564:
  jmp .L1562
  .L1561:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1562:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natPrim2_x36_s44
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natPrim2_x36_s44:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1575:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1576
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
  jne .L1578
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1580
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asNat
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1582
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asNat
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1584
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natSatMul
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natValueMaybe
  .L1584:
  cmp qword ptr [rbp-136], 0
  jne .L1586
  .L1584x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1587
  .L1586:
  call rt_trap_impossible
  .L1587:
  .L1585:
  jmp .L1583
  .L1582:
  cmp qword ptr [rbp-112], 0
  jne .L1588
  .L1582x:
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1589
  .L1588:
  call rt_trap_impossible
  .L1589:
  .L1583:
  jmp .L1581
  .L1580:
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1581:
  jmp .L1579
  .L1578:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1579:
  jmp .L1577
  .L1576:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1577:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natPrim1_x36_s45
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_natPrim1_x36_s45:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1590:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1591
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L1593
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asNat
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L1595
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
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
  jmp .L1596
  .L1595:
  cmp qword ptr [rbp-80], 0
  jne .L1597
  .L1595x:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1598
  .L1597:
  call rt_trap_impossible
  .L1598:
  .L1596:
  jmp .L1594
  .L1593:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1594:
  jmp .L1592
  .L1591:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1592:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatPrim2_x36_s46
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatPrim2_x36_s46:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1599:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1600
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
  jne .L1602
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1604
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asFloat
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1606
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asFloat
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1608
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, 8
  call rt_alloc_leaf
  mov r11, rax
  mov rax, [rbp-120]
  movsd xmm0, qword ptr [rax]
  mov rax, [rbp-144]
  movsd xmm1, qword ptr [rax]
  addsd xmm0, xmm1
  movsd qword ptr [r11], xmm0
  mov qword ptr [rbp-152], r11
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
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
  jmp .L1609
  .L1608:
  cmp qword ptr [rbp-136], 0
  jne .L1610
  .L1608x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1611
  .L1610:
  call rt_trap_impossible
  .L1611:
  .L1609:
  jmp .L1607
  .L1606:
  cmp qword ptr [rbp-112], 0
  jne .L1612
  .L1606x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1613
  .L1612:
  call rt_trap_impossible
  .L1613:
  .L1607:
  jmp .L1605
  .L1604:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1605:
  jmp .L1603
  .L1602:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1603:
  jmp .L1601
  .L1600:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1601:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatPrim2_x36_s47
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatPrim2_x36_s47:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1614:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1615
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
  jne .L1617
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1619
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asFloat
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1621
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asFloat
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1623
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, 8
  call rt_alloc_leaf
  mov r11, rax
  mov rax, [rbp-120]
  movsd xmm0, qword ptr [rax]
  mov rax, [rbp-144]
  movsd xmm1, qword ptr [rax]
  subsd xmm0, xmm1
  movsd qword ptr [r11], xmm0
  mov qword ptr [rbp-152], r11
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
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
  jmp .L1624
  .L1623:
  cmp qword ptr [rbp-136], 0
  jne .L1625
  .L1623x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1626
  .L1625:
  call rt_trap_impossible
  .L1626:
  .L1624:
  jmp .L1622
  .L1621:
  cmp qword ptr [rbp-112], 0
  jne .L1627
  .L1621x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1628
  .L1627:
  call rt_trap_impossible
  .L1628:
  .L1622:
  jmp .L1620
  .L1619:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1620:
  jmp .L1618
  .L1617:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1618:
  jmp .L1616
  .L1615:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1616:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatPrim2_x36_s48
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatPrim2_x36_s48:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1629:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1630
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
  jne .L1632
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1634
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asFloat
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1636
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asFloat
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1638
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, 8
  call rt_alloc_leaf
  mov r11, rax
  mov rax, [rbp-120]
  movsd xmm0, qword ptr [rax]
  mov rax, [rbp-144]
  movsd xmm1, qword ptr [rax]
  mulsd xmm0, xmm1
  movsd qword ptr [r11], xmm0
  mov qword ptr [rbp-152], r11
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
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
  jmp .L1639
  .L1638:
  cmp qword ptr [rbp-136], 0
  jne .L1640
  .L1638x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1641
  .L1640:
  call rt_trap_impossible
  .L1641:
  .L1639:
  jmp .L1637
  .L1636:
  cmp qword ptr [rbp-112], 0
  jne .L1642
  .L1636x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1643
  .L1642:
  call rt_trap_impossible
  .L1643:
  .L1637:
  jmp .L1635
  .L1634:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1635:
  jmp .L1633
  .L1632:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1633:
  jmp .L1631
  .L1630:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1631:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatPrim2_x36_s49
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatPrim2_x36_s49:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1644:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1645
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
  jne .L1647
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1649
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asFloat
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1651
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asFloat
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1653
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, 8
  call rt_alloc_leaf
  mov r11, rax
  mov rax, [rbp-120]
  movsd xmm0, qword ptr [rax]
  mov rax, [rbp-144]
  movsd xmm1, qword ptr [rax]
  divsd xmm0, xmm1
  movsd qword ptr [r11], xmm0
  mov qword ptr [rbp-152], r11
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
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
  jmp .L1654
  .L1653:
  cmp qword ptr [rbp-136], 0
  jne .L1655
  .L1653x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1656
  .L1655:
  call rt_trap_impossible
  .L1656:
  .L1654:
  jmp .L1652
  .L1651:
  cmp qword ptr [rbp-112], 0
  jne .L1657
  .L1651x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1658
  .L1657:
  call rt_trap_impossible
  .L1658:
  .L1652:
  jmp .L1650
  .L1649:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1650:
  jmp .L1648
  .L1647:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1648:
  jmp .L1646
  .L1645:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1646:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatBool2_x36_s50
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatBool2_x36_s50:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1659:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1660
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
  jne .L1662
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1664
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asFloat
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1666
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asFloat
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1668
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-120]
  movsd xmm0, qword ptr [rax]
  mov rax, [rbp-144]
  movsd xmm1, qword ptr [rax]
  ucomisd xmm0, xmm1
  setnp al
  movzx rax, al
  sete dl
  and rdx, 1
  and rax, rdx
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
  jmp .L1669
  .L1668:
  cmp qword ptr [rbp-136], 0
  jne .L1670
  .L1668x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1671
  .L1670:
  call rt_trap_impossible
  .L1671:
  .L1669:
  jmp .L1667
  .L1666:
  cmp qword ptr [rbp-112], 0
  jne .L1672
  .L1666x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1673
  .L1672:
  call rt_trap_impossible
  .L1673:
  .L1667:
  jmp .L1665
  .L1664:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1665:
  jmp .L1663
  .L1662:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1663:
  jmp .L1661
  .L1660:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1661:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatBool2_x36_s51
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatBool2_x36_s51:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1674:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1675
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
  jne .L1677
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1679
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asFloat
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1681
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asFloat
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1683
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-120]
  movsd xmm0, qword ptr [rax]
  mov rax, [rbp-144]
  movsd xmm1, qword ptr [rax]
  ucomisd xmm0, xmm1
  setne al
  movzx rax, al
  setp dl
  and rdx, 1
  or rax, rdx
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
  jmp .L1684
  .L1683:
  cmp qword ptr [rbp-136], 0
  jne .L1685
  .L1683x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1686
  .L1685:
  call rt_trap_impossible
  .L1686:
  .L1684:
  jmp .L1682
  .L1681:
  cmp qword ptr [rbp-112], 0
  jne .L1687
  .L1681x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1688
  .L1687:
  call rt_trap_impossible
  .L1688:
  .L1682:
  jmp .L1680
  .L1679:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1680:
  jmp .L1678
  .L1677:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1678:
  jmp .L1676
  .L1675:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1676:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatBool2_x36_s52
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatBool2_x36_s52:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1689:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1690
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
  jne .L1692
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1694
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asFloat
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1696
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asFloat
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1698
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-120]
  movsd xmm0, qword ptr [rax]
  mov rax, [rbp-144]
  movsd xmm1, qword ptr [rax]
  ucomisd xmm0, xmm1
  setnp al
  movzx rax, al
  setb dl
  and rdx, 1
  and rax, rdx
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
  jmp .L1699
  .L1698:
  cmp qword ptr [rbp-136], 0
  jne .L1700
  .L1698x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1701
  .L1700:
  call rt_trap_impossible
  .L1701:
  .L1699:
  jmp .L1697
  .L1696:
  cmp qword ptr [rbp-112], 0
  jne .L1702
  .L1696x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1703
  .L1702:
  call rt_trap_impossible
  .L1703:
  .L1697:
  jmp .L1695
  .L1694:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1695:
  jmp .L1693
  .L1692:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1693:
  jmp .L1691
  .L1690:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1691:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatBool2_x36_s53
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatBool2_x36_s53:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1704:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1705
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
  jne .L1707
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1709
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asFloat
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1711
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asFloat
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1713
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-120]
  movsd xmm0, qword ptr [rax]
  mov rax, [rbp-144]
  movsd xmm1, qword ptr [rax]
  ucomisd xmm0, xmm1
  setnp al
  movzx rax, al
  setbe dl
  and rdx, 1
  and rax, rdx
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
  jmp .L1714
  .L1713:
  cmp qword ptr [rbp-136], 0
  jne .L1715
  .L1713x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1716
  .L1715:
  call rt_trap_impossible
  .L1716:
  .L1714:
  jmp .L1712
  .L1711:
  cmp qword ptr [rbp-112], 0
  jne .L1717
  .L1711x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1718
  .L1717:
  call rt_trap_impossible
  .L1718:
  .L1712:
  jmp .L1710
  .L1709:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1710:
  jmp .L1708
  .L1707:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1708:
  jmp .L1706
  .L1705:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1706:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatBool2_x36_s54
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatBool2_x36_s54:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1719:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1720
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
  jne .L1722
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1724
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asFloat
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1726
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asFloat
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1728
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-120]
  movsd xmm0, qword ptr [rax]
  mov rax, [rbp-144]
  movsd xmm1, qword ptr [rax]
  ucomisd xmm0, xmm1
  setnp al
  movzx rax, al
  seta dl
  and rdx, 1
  and rax, rdx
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
  jmp .L1729
  .L1728:
  cmp qword ptr [rbp-136], 0
  jne .L1730
  .L1728x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1731
  .L1730:
  call rt_trap_impossible
  .L1731:
  .L1729:
  jmp .L1727
  .L1726:
  cmp qword ptr [rbp-112], 0
  jne .L1732
  .L1726x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1733
  .L1732:
  call rt_trap_impossible
  .L1733:
  .L1727:
  jmp .L1725
  .L1724:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1725:
  jmp .L1723
  .L1722:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1723:
  jmp .L1721
  .L1720:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1721:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatBool2_x36_s55
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_floatBool2_x36_s55:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1734:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1735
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
  jne .L1737
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1739
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asFloat
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L1741
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asFloat
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1743
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-120]
  movsd xmm0, qword ptr [rax]
  mov rax, [rbp-144]
  movsd xmm1, qword ptr [rax]
  ucomisd xmm0, xmm1
  setnp al
  movzx rax, al
  setae dl
  and rdx, 1
  and rax, rdx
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
  jmp .L1744
  .L1743:
  cmp qword ptr [rbp-136], 0
  jne .L1745
  .L1743x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1746
  .L1745:
  call rt_trap_impossible
  .L1746:
  .L1744:
  jmp .L1742
  .L1741:
  cmp qword ptr [rbp-112], 0
  jne .L1747
  .L1741x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1748
  .L1747:
  call rt_trap_impossible
  .L1748:
  .L1742:
  jmp .L1740
  .L1739:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1740:
  jmp .L1738
  .L1737:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1738:
  jmp .L1736
  .L1735:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1736:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim1_x36_s58
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim1_x36_s58:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1749:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1750
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L1752
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L1754
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, 8
  call rt_alloc_leaf
  mov r11, rax
  mov rax, [rbp-88]
  cvtsi2sd xmm0, rax
  movsd qword ptr [r11], xmm0
  mov qword ptr [rbp-96], r11
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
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
  jmp .L1755
  .L1754:
  cmp qword ptr [rbp-80], 0
  jne .L1756
  .L1754x:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1757
  .L1756:
  call rt_trap_impossible
  .L1757:
  .L1755:
  jmp .L1753
  .L1752:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1753:
  jmp .L1751
  .L1750:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1751:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim1_x36_s59
vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_intPrim1_x36_s59:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1758:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1759
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L1761
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_asInt
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L1763
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  xor rax, -1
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
  jmp .L1764
  .L1763:
  cmp qword ptr [rbp-80], 0
  jne .L1765
  .L1763x:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L1766
  .L1765:
  call rt_trap_impossible
  .L1766:
  .L1764:
  jmp .L1762
  .L1761:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1762:
  jmp .L1760
  .L1759:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L1760:
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
