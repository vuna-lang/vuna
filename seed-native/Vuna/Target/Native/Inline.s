.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 1
  .ascii "+"
.Llit_1:
  .quad 1
  .ascii "-"
.Llit_2:
  .quad 1
  .ascii "*"
.Llit_3:
  .quad 6
  .ascii "bitAnd"
.Llit_4:
  .quad 5
  .ascii "bitOr"
.Llit_5:
  .quad 6
  .ascii "bitXor"
.Llit_6:
  .quad 6
  .ascii "bitNot"
.Llit_7:
  .quad 6
  .ascii "bitShl"
.Llit_8:
  .quad 6
  .ascii "bitShr"
.Llit_9:
  .quad 9
  .ascii "bi_eq_int"
.Llit_10:
  .quad 10
  .ascii "bi_neq_int"
.Llit_11:
  .quad 9
  .ascii "bi_lt_int"
.Llit_12:
  .quad 9
  .ascii "bi_le_int"
.Llit_13:
  .quad 9
  .ascii "bi_gt_int"
.Llit_14:
  .quad 9
  .ascii "bi_ge_int"
.Llit_15:
  .quad 10
  .ascii "bi_eq_bool"
.Llit_16:
  .quad 11
  .ascii "bi_neq_bool"
.Llit_17:
  .quad 10
  .ascii "bi_lt_bool"
.Llit_18:
  .quad 10
  .ascii "bi_le_bool"
.Llit_19:
  .quad 10
  .ascii "bi_gt_bool"
.Llit_20:
  .quad 10
  .ascii "bi_ge_bool"
.Llit_21:
  .quad 6
  .ascii "natAdd"
.Llit_22:
  .quad 6
  .ascii "natSub"
.Llit_23:
  .quad 6
  .ascii "natMul"
.Llit_24:
  .quad 8
  .ascii "natToInt"
.Llit_25:
  .quad 10
  .ascii "natFromInt"
.Llit_26:
  .quad 1
  .ascii "/"
.Llit_27:
  .quad 1
  .ascii "%"
.Llit_28:
  .quad 3
  .ascii "mod"
.Llit_29:
  .quad 6
  .ascii "inline"
.Llit_30:
  .quad 18
  .ascii "native.inline.hits"
.Llit_31:
  .quad 19
  .ascii "native.inline.nodes"
.Llit_32:
  .quad 12
  .ascii "bi_add_float"
.Llit_33:
  .quad 12
  .ascii "bi_sub_float"
.Llit_34:
  .quad 12
  .ascii "bi_mul_float"
.Llit_35:
  .quad 12
  .ascii "bi_div_float"
.Llit_36:
  .quad 20
  .ascii "Base.Data.Float.sqrt"
.Llit_37:
  .quad 19
  .ascii "Base.Data.Float.abs"
.Llit_38:
  .quad 26
  .ascii "Base.Data.Float.intToFloat"
.Llit_39:
  .quad 9
  .ascii "floatSqrt"
.Llit_40:
  .quad 8
  .ascii "floatAbs"
.Llit_41:
  .quad 12
  .ascii "floatFromInt"
.Llit_42:
  .quad 3
  .ascii "sel"
.Llit_43:
  .quad 1
  .ascii "o"
.Llit_44:
  .quad 1
  .ascii "("
.Llit_45:
  .quad 1
  .ascii ","
.Llit_46:
  .quad 1
  .ascii ")"
.Llit_47:
  .quad 2
  .ascii "b1"
.Llit_48:
  .quad 2
  .ascii "b0"
.Llit_49:
  .quad 1
  .ascii "i"
.Llit_50:
  .quad 1
  .ascii "v"
.Llit_51:
  .quad 5
  .ascii "__cse"
.section .text
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineSize
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineSize:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_PassTable_x46_defaultOptConfig]
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBudget
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBudget:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_PassTable_x46_defaultOptConfig]
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwFuelOf
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwFuelOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  mov rax, 32
  mov qword ptr [rbp-24], rax
  mov rax, 16
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irSize
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_mul
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_splitIfArgs
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_splitIfArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-16], rdi
  .L1:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L2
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
  cmp qword ptr [rbp-64], 16
  jne .L4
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
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-128], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+32], rax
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
  jmp .L5
  .L4:
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_splitIfArgs
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 0
  jne .L6
  lea rax, [rip + rt_zero_ctor]
  jmp .L7
  .L6:
  cmp qword ptr [rbp-176], 1
  jne .L8
  .L6x:
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-192]
  mov rax, [rdx+16]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-192]
  mov rax, [rdx+24]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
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
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-296], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  jmp .L9
  .L8:
  call rt_trap_impossible
  .L9:
  .L7:
  .L5:
  jmp .L3
  .L2:
  cmp qword ptr [rbp-32], 0
  jne .L10
  .L2x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L11
  .L10:
  call rt_trap_impossible
  .L11:
  .L3:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_irSizeList
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_irSizeList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L12:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L13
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
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_irSizeList
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L13:
  cmp qword ptr [rbp-32], 0
  jne .L15
  .L13x:
  mov rax, 0
  jmp .L16
  .L15:
  call rt_trap_impossible
  .L16:
  .L14:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_smallOtherArgs
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_smallOtherArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L17:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_irSizeList
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_irSizeList
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-48], rax
  mov rax, 16
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_le_int
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_splitAt
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_splitAt:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L18:
  mov rax, [rbp-16]
  test rax, rax
  jg .L19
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
  jmp .L20
  .L19:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L21
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L22
  .L21:
  cmp qword ptr [rbp-64], 1
  jne .L23
  .L21x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_splitAt
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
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
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L24
  .L23:
  call rt_trap_impossible
  .L24:
  .L22:
  .L20:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_hasLam
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_hasLam:
  push rbp
  mov rbp, rsp
  sub rsp, 400
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L25:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 20
  jne .L26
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
  jmp .L25
  .L26:
  cmp qword ptr [rbp-32], 19
  jne .L28
  .L26x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_anyHasLam
  .L28:
  cmp qword ptr [rbp-32], 18
  jne .L30
  .L28x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_hasLam
  test rax, rax
  je .L32
  mov rax, 1
  jmp .L33x
  .L32:
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_anyHasLamAltM
  .L33:
  test rax, rax
  je .L34
  .L33x:
  mov rax, 1
  jmp .L35x
  .L34:
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_anyHasLamAltM
  .L35:
  test rax, rax
  je .L36
  .L35x:
  mov rax, 1
  jmp .L37
  .L36:
  mov rdi, [rbp-120]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_anyHasLamAltM
  .L37:
  jmp .L31
  .L30:
  cmp qword ptr [rbp-32], 17
  jne .L38
  .L30x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_hasLam
  test rax, rax
  je .L40
  mov rax, 1
  jmp .L41
  .L40:
  mov rdi, [rbp-152]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_anyHasLamAlts
  .L41:
  jmp .L39
  .L38:
  cmp qword ptr [rbp-32], 16
  jne .L42
  .L38x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_hasLam
  test rax, rax
  je .L44
  mov rax, 1
  jmp .L45x
  .L44:
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_hasLam
  .L45:
  test rax, rax
  je .L46
  .L45x:
  mov rax, 1
  jmp .L47
  .L46:
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-16], rax
  jmp .L25
  .L47:
  jmp .L43
  .L42:
  cmp qword ptr [rbp-32], 15
  jne .L48
  .L42x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-16], rax
  jmp .L25
  .L48:
  cmp qword ptr [rbp-32], 14
  jne .L50
  .L48x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_hasLam
  test rax, rax
  je .L52
  mov rax, 1
  jmp .L53
  .L52:
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-16], rax
  jmp .L25
  .L53:
  jmp .L51
  .L50:
  cmp qword ptr [rbp-32], 12
  jne .L54
  .L50x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_hasLam
  test rax, rax
  je .L56
  mov rax, 1
  jmp .L57
  .L56:
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-16], rax
  jmp .L25
  .L57:
  jmp .L55
  .L54:
  cmp qword ptr [rbp-32], 7
  jne .L58
  .L54x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-16], rax
  jmp .L25
  .L58:
  cmp qword ptr [rbp-32], 6
  jne .L60
  .L58x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-272], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_anyHasLam
  .L60:
  cmp qword ptr [rbp-32], 4
  jne .L62
  .L60x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-280]
  mov qword ptr [rbp-280], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_hasLam
  test rax, rax
  je .L64
  mov rax, 1
  jmp .L65
  .L64:
  mov rdi, [rbp-296]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_anyHasLamFields
  .L65:
  jmp .L63
  .L62:
  cmp qword ptr [rbp-32], 3
  jne .L66
  .L62x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov rax, [rbp-312]
  mov qword ptr [rbp-16], rax
  jmp .L25
  .L66:
  cmp qword ptr [rbp-32], 2
  jne .L68
  .L66x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-368], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_anyHasLam
  .L68:
  cmp qword ptr [rbp-32], 13
  jne .L70
  .L68x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, 1
  jmp .L71
  .L70:
  mov rax, 0
  .L71:
  .L69:
  .L67:
  .L63:
  .L61:
  .L59:
  .L55:
  .L51:
  .L49:
  .L43:
  .L39:
  .L31:
  .L29:
  .L27:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_anyHasLam
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_anyHasLam:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L72:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L73
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_hasLam
  test rax, rax
  je .L75
  mov rax, 1
  jmp .L76
  .L75:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L72
  .L76:
  jmp .L74
  .L73:
  cmp qword ptr [rbp-32], 0
  jne .L77
  .L73x:
  mov rax, 0
  jmp .L78
  .L77:
  call rt_trap_impossible
  .L78:
  .L74:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_anyHasLamFields
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_anyHasLamFields:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  .L79:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L80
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
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_hasLam
  test rax, rax
  je .L82
  mov rax, 1
  jmp .L83
  .L82:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L79
  .L83:
  jmp .L81
  .L80:
  cmp qword ptr [rbp-32], 0
  jne .L84
  .L80x:
  mov rax, 0
  jmp .L85
  .L84:
  call rt_trap_impossible
  .L85:
  .L81:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_anyHasLamAlts
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_anyHasLamAlts:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L86:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L87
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
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_hasLam
  test rax, rax
  je .L89
  mov rax, 1
  jmp .L90
  .L89:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L86
  .L90:
  jmp .L88
  .L87:
  cmp qword ptr [rbp-32], 0
  jne .L91
  .L87x:
  mov rax, 0
  jmp .L92
  .L91:
  call rt_trap_impossible
  .L92:
  .L88:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_anyHasLamAltM
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_anyHasLamAltM:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L93:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L94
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
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_hasLam
  .L94:
  cmp qword ptr [rbp-32], 0
  jne .L96
  .L94x:
  mov rax, 0
  jmp .L97
  .L96:
  call rt_trap_impossible
  .L97:
  .L95:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_appHeadGlobal
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_appHeadGlobal:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L98:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L99
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  jmp .L100
  .L99:
  cmp qword ptr [rbp-32], 14
  jne .L101
  .L99x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, [rbp-72]
  mov qword ptr [rbp-16], rax
  jmp .L98
  .L101:
  lea rax, [rip + rt_zero_ctor]
  .L102:
  .L100:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_appArgCount
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_appArgCount:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L103:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 14
  jne .L104
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, 1
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_appArgCount
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L104:
  mov rax, 0
  .L105:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_appArgs
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_appArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L106:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 14
  jne .L107
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_appArgs
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L108
  .L107:
  lea rax, [rip + rt_zero_ctor]
  .L108:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_defRuntimeArity
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_defRuntimeArity:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L109:
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rsi, [rbp-24]
  mov rdx, [rbp-16]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9182
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L110
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  test rax, rax
  jl .L112
  mov rax, [rbp-48]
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
  jmp .L113
  .L112:
  lea rax, [rip + rt_zero_ctor]
  .L113:
  jmp .L111
  .L110:
  cmp qword ptr [rbp-40], 0
  jne .L114
  .L110x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L115
  .L114:
  call rt_trap_impossible
  .L115:
  .L111:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_scalarArgSyms
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_scalarArgSyms:
  push rbp
  mov rbp, rsp
  sub rsp, 640
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-160], rax
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-176], rax
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-192], rax
  lea rax, [rip + .Llit_23]
  mov qword ptr [rbp-200], rax
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_25]
  mov qword ptr [rbp-216], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-240], rdx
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
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-272], rdx
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-288], rdx
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-304], rdx
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-320], rdx
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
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
  mov rax, [rbp-160]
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
  mov rax, [rbp-152]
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
  mov rax, [rbp-144]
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
  mov rax, [rbp-136]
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
  mov rax, [rbp-128]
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
  mov rax, [rbp-120]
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
  mov rax, [rbp-112]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-448], rdx
  call rt_alloc32
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-464], rdx
  call rt_alloc32
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-480], rdx
  call rt_alloc32
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-496], rdx
  call rt_alloc32
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-512], rdx
  call rt_alloc32
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-528], rdx
  call rt_alloc32
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-544], rdx
  call rt_alloc32
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-544]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-560], rdx
  call rt_alloc32
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-560]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-576], rdx
  call rt_alloc32
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-576]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-592], rdx
  call rt_alloc32
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-592]
  mov rdx, [rbp-600]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-608], rdx
  call rt_alloc32
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-608]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-624], rdx
  call rt_alloc32
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-624]
  mov rdx, [rbp-632]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isDivLike
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isDivLike:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L116:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_26]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L117
  mov rax, 1
  jmp .L118
  .L117:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L119
  mov rax, 1
  jmp .L120
  .L119:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  .L120:
  .L118:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_divisorSafe
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_divisorSafe:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L121:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L122
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L124
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 8
  jne .L126
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-80]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L128
  xor rax, rax
  mov r11, [rbp-104]
  test r11, r11
  setne al
  jmp .L129
  .L128:
  mov rax, 0
  .L129:
  jmp .L127
  .L126:
  mov rax, 0
  .L127:
  jmp .L125
  .L124:
  mov rax, 0
  .L125:
  jmp .L123
  .L122:
  mov rax, 0
  .L123:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_scalarInlineSize
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_scalarInlineSize:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_PassTable_x46_defaultOptConfig]
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_countBinderUses
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_countBinderUses:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 576
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L130:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 20
  jne .L131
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
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-24], rax
  jmp .L130
  .L131:
  cmp qword ptr [rbp-40], 19
  jne .L133
  .L131x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, rbx
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sumUses
  .L133:
  cmp qword ptr [rbp-40], 15
  jne .L135
  .L133x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-24], rax
  jmp .L130
  .L135:
  cmp qword ptr [rbp-40], 7
  jne .L137
  .L135x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-24], rax
  jmp .L130
  .L137:
  cmp qword ptr [rbp-40], 6
  jne .L139
  .L137x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdi, rbx
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sumUses
  .L139:
  cmp qword ptr [rbp-40], 4
  jne .L141
  .L139x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rdi, rbx
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_countBinderUses
  mov qword ptr [rbp-176], rax
  mov rdi, rbx
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sumFieldUses
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L141:
  cmp qword ptr [rbp-40], 3
  jne .L143
  .L141x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, [rbp-192]
  mov qword ptr [rbp-24], rax
  jmp .L130
  .L143:
  cmp qword ptr [rbp-40], 2
  jne .L145
  .L143x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-248], rax
  mov rdi, rbx
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sumUses
  .L145:
  cmp qword ptr [rbp-40], 18
  jne .L147
  .L145x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-288], rax
  mov rdi, rbx
  mov rsi, [rbp-256]
  mov qword ptr [rbp-256], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_countBinderUses
  mov qword ptr [rbp-296], rax
  mov rdi, rbx
  mov rsi, [rbp-272]
  mov qword ptr [rbp-272], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_altUse
  mov qword ptr [rbp-304], rax
  mov rdi, rbx
  mov rsi, [rbp-280]
  mov qword ptr [rbp-280], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_altUse
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rsi, rax
  mov qword ptr [rbp-312], 0
  call rt_add
  mov qword ptr [rbp-320], rax
  mov rdi, rbx
  mov rsi, [rbp-288]
  mov qword ptr [rbp-288], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_altUse
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-320]
  mov rsi, rax
  mov qword ptr [rbp-328], 0
  call rt_add
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L147:
  cmp qword ptr [rbp-40], 17
  jne .L149
  .L147x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-368], rax
  mov rdi, rbx
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_countBinderUses
  mov qword ptr [rbp-376], rax
  mov rdi, rbx
  mov rsi, [rbp-368]
  mov qword ptr [rbp-368], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sumAltUses
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L149:
  cmp qword ptr [rbp-40], 16
  jne .L151
  .L149x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-408], rax
  mov rdi, rbx
  mov rsi, [rbp-392]
  mov qword ptr [rbp-392], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_countBinderUses
  mov qword ptr [rbp-416], rax
  mov rdi, rbx
  mov rsi, [rbp-400]
  mov qword ptr [rbp-400], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_countBinderUses
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rsi, rax
  mov qword ptr [rbp-424], 0
  call rt_add
  mov qword ptr [rbp-432], rax
  mov rdi, rbx
  mov rsi, [rbp-408]
  mov qword ptr [rbp-408], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_countBinderUses
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-432]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L151:
  cmp qword ptr [rbp-40], 14
  jne .L153
  .L151x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-464], rax
  mov rdi, rbx
  mov rsi, [rbp-456]
  mov qword ptr [rbp-456], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_countBinderUses
  mov qword ptr [rbp-472], rax
  mov rdi, rbx
  mov rsi, [rbp-464]
  mov qword ptr [rbp-464], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_countBinderUses
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L153:
  cmp qword ptr [rbp-40], 12
  jne .L155
  .L153x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-504], rax
  mov rdi, rbx
  mov rsi, [rbp-496]
  mov qword ptr [rbp-496], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_countBinderUses
  mov qword ptr [rbp-512], rax
  mov rdi, rbx
  mov rsi, [rbp-504]
  mov qword ptr [rbp-504], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_countBinderUses
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L155:
  cmp qword ptr [rbp-40], 13
  jne .L157
  .L155x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-24], rax
  jmp .L130
  .L157:
  cmp qword ptr [rbp-40], 0
  jne .L159
  .L157x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rbp-560], 0
  mov rax, [rdx]
  mov qword ptr [rbp-568], rax
  mov r11, rbx
  mov rdi, rax
  mov qword ptr [rbp-568], 0
  mov rsi, r11
  call rt_eq_int
  jmp .L160
  .L159:
  mov rax, 0
  .L160:
  .L158:
  .L156:
  .L154:
  .L152:
  .L150:
  .L148:
  .L146:
  .L144:
  .L142:
  .L140:
  .L138:
  .L136:
  .L134:
  .L132:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sumUses
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sumUses:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L161:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L162
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_countBinderUses
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sumUses
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L162:
  cmp qword ptr [rbp-40], 0
  jne .L164
  .L162x:
  mov rax, 0
  jmp .L165
  .L164:
  call rt_trap_impossible
  .L165:
  .L163:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sumAltUses
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sumAltUses:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L166:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L167
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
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
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_countBinderUses
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sumAltUses
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L167:
  cmp qword ptr [rbp-40], 0
  jne .L169
  .L167x:
  mov rax, 0
  jmp .L170
  .L169:
  call rt_trap_impossible
  .L170:
  .L168:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_altUse
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_altUse:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L171:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L172
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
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
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_countBinderUses
  .L172:
  cmp qword ptr [rbp-40], 0
  jne .L174
  .L172x:
  mov rax, 0
  jmp .L175
  .L174:
  call rt_trap_impossible
  .L175:
  .L173:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sumFieldUses
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sumFieldUses:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L176:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L177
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
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_countBinderUses
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sumFieldUses
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L177:
  cmp qword ptr [rbp-40], 0
  jne .L179
  .L177x:
  mov rax, 0
  jmp .L180
  .L179:
  call rt_trap_impossible
  .L180:
  .L178:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_trivialArg
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_trivialArg:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L181:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 11
  jne .L182
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L183
  .L182:
  cmp rbx, 10
  jne .L184
  .L182x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L185
  .L184:
  cmp rbx, 9
  jne .L186
  .L184x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L187
  .L186:
  cmp rbx, 8
  jne .L188
  .L186x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L189
  .L188:
  cmp rbx, 5
  jne .L190
  .L188x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L191
  .L190:
  cmp rbx, 1
  jne .L192
  .L190x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L193
  .L192:
  test rbx, rbx
  jne .L194
  .L192x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L195
  .L194:
  mov rax, 0
  .L195:
  .L193:
  .L191:
  .L189:
  .L187:
  .L185:
  .L183:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_wrapInlineLets
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_wrapInlineLets:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L196:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L197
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
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_wrapInlineLets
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
  mov qword ptr [rbp-112], 0
  jmp .L198
  .L197:
  cmp qword ptr [rbp-40], 0
  jne .L199
  .L197x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L200
  .L199:
  call rt_trap_impossible
  .L200:
  .L198:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_pairBinders
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_pairBinders:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L201:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L202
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
  jne .L204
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
  mov rdx, rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_pairBinders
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
  jmp .L205
  .L204:
  cmp qword ptr [rbp-72], 0
  jne .L206
  .L204x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L207
  .L206:
  call rt_trap_impossible
  .L207:
  .L205:
  jmp .L203
  .L202:
  cmp qword ptr [rbp-40], 0
  jne .L208
  .L202x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L209
  .L208:
  call rt_trap_impossible
  .L209:
  .L203:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lookupId
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lookupId:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L210:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L211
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
  mov r11, rbx
  mov rdi, rax
  mov rsi, r11
  call rt_eq_int
  test rax, rax
  je .L213
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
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
  jmp .L214
  .L213:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L210
  .L214:
  jmp .L212
  .L211:
  cmp qword ptr [rbp-40], 0
  jne .L215
  .L211x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L216
  .L215:
  call rt_trap_impossible
  .L216:
  .L212:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody
vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody_lam234
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody_lam234:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, rsi
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineAlt
vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineAlt:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineAlt
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1104
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L217:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 20
  jne .L218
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
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody
  mov qword ptr [rbp-120], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L219
  .L218:
  cmp rbx, 19
  jne .L220
  .L218x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody_2]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-144]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L222
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov r11, [rdi]
  call r11
  jmp .L223
  .L222:
  sub rsp, 8
  mov rax, [rbp-152]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-144]
  call rt_apply
  add rsp, 16
  .L223:
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, rax
  mov qword ptr [rbp-168], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  jmp .L221
  .L220:
  cmp rbx, 15
  jne .L224
  .L220x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  jmp .L225
  .L224:
  cmp rbx, 7
  jne .L226
  .L224x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-232]
  mov qword ptr [rbp-232], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody
  mov qword ptr [rbp-256], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  jmp .L227
  .L226:
  cmp rbx, 6
  jne .L228
  .L226x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-288], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody_2]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-296]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L230
  mov rsi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov r11, [rdi]
  call r11
  jmp .L231
  .L230:
  sub rsp, 8
  mov rax, [rbp-304]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-296]
  call rt_apply
  add rsp, 16
  .L231:
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rsi, rax
  mov qword ptr [rbp-320], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-336], 0
  jmp .L229
  .L228:
  cmp rbx, 4
  jne .L232
  .L228x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-344]
  mov qword ptr [rbp-344], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody_lam234]
  mov rdx, [rbp-392]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rsi, rax
  mov qword ptr [rbp-408], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-424], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-432], 0
  jmp .L233
  .L232:
  cmp rbx, 3
  jne .L235
  .L232x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-440]
  mov qword ptr [rbp-440], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-496], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-504]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-504]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-504], 0
  jmp .L236
  .L235:
  cmp rbx, 2
  jne .L237
  .L235x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-512], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-560], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody_2]
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-568]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L239
  mov rsi, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdi, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov r11, [rdi]
  call r11
  jmp .L240
  .L239:
  sub rsp, 8
  mov rax, [rbp-576]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-568]
  call rt_apply
  add rsp, 16
  .L240:
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rsi, rax
  mov qword ptr [rbp-592], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-600], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-608], 0
  jmp .L238
  .L237:
  cmp rbx, 18
  jne .L241
  .L237x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-616], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-624], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-632], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-640], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-648], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-616]
  mov qword ptr [rbp-616], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-632]
  mov qword ptr [rbp-632], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineAltM
  mov qword ptr [rbp-672], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-640]
  mov qword ptr [rbp-640], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineAltM
  mov qword ptr [rbp-680], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-648]
  mov qword ptr [rbp-648], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineAltM
  mov qword ptr [rbp-688], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rdx, [rbp-696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-664]
  mov rdx, [rbp-696]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-696]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rdx, [rbp-696]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rdx, [rbp-696]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-696], 0
  jmp .L242
  .L241:
  cmp rbx, 17
  jne .L243
  .L241x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-704], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-712], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-720], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-744], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-720]
  mov qword ptr [rbp-720], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody
  mov qword ptr [rbp-752], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineAlt_2]
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-760]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L245
  mov rsi, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rdi, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov r11, [rdi]
  call r11
  jmp .L246
  .L245:
  sub rsp, 8
  mov rax, [rbp-768]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-760]
  call rt_apply
  add rsp, 16
  .L246:
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-784], rax
  mov rdi, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rsi, rax
  mov qword ptr [rbp-784], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-792], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov rdx, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rdx, [rbp-800]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rdx, [rbp-800]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rdx, [rbp-800]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-800], 0
  jmp .L244
  .L243:
  cmp rbx, 16
  jne .L247
  .L243x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-808], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-816], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-824], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-808]
  mov qword ptr [rbp-808], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-816]
  mov qword ptr [rbp-816], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-824]
  mov qword ptr [rbp-824], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody
  mov qword ptr [rbp-848], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rdx, [rbp-856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rdx, [rbp-856]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov rdx, [rbp-856]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-856], 0
  jmp .L248
  .L247:
  cmp rbx, 14
  jne .L249
  .L247x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-864], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-872], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov qword ptr [rbp-888], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-872]
  mov qword ptr [rbp-872], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody
  mov qword ptr [rbp-896], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-880]
  mov qword ptr [rbp-880], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody
  mov qword ptr [rbp-904], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov rdx, [rbp-912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rdx, [rbp-912]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov rdx, [rbp-912]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-912], 0
  jmp .L250
  .L249:
  cmp rbx, 12
  jne .L251
  .L249x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-920], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-928], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-944], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-928]
  mov qword ptr [rbp-928], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody
  mov qword ptr [rbp-952], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-936]
  mov qword ptr [rbp-936], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody
  mov qword ptr [rbp-960], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rdx, [rbp-968]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rdx, [rbp-968]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov rdx, [rbp-968]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-968], 0
  jmp .L252
  .L251:
  cmp rbx, 13
  jne .L253
  .L251x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-976], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-984], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-992], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov qword ptr [rbp-1008], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-992]
  mov qword ptr [rbp-992], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody
  mov qword ptr [rbp-1016], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1024], 0
  jmp .L254
  .L253:
  test rbx, rbx
  jne .L255
  .L253x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1032], rax
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov qword ptr [rbp-1040], 0
  mov rax, [rdx]
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1056], rax
  mov rdi, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rsi, rax
  mov qword ptr [rbp-1056], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lookupId
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1072], rax
  cmp qword ptr [rbp-1072], 1
  jne .L257
  mov rdx, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rax, [rdx+8]
  jmp .L258
  .L257:
  cmp qword ptr [rbp-1072], 0
  jne .L259
  .L257x:
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1088], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1096], 0
  jmp .L260
  .L259:
  call rt_trap_impossible
  .L260:
  .L258:
  jmp .L256
  .L255:
  mov rax, [rbp-24]
  .L256:
  .L254:
  .L252:
  .L250:
  .L248:
  .L244:
  .L242:
  .L238:
  .L236:
  .L233:
  .L229:
  .L227:
  .L225:
  .L221:
  .L219:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineAlt
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L261:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineAltM
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineAltM:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L262:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L263
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineAlt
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
  mov qword ptr [rbp-64], 0
  jmp .L264
  .L263:
  cmp qword ptr [rbp-40], 0
  jne .L265
  .L263x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L266
  .L265:
  call rt_trap_impossible
  .L266:
  .L264:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_runtimeBindersOf
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_runtimeBindersOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L267:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L268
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
  test rax, rax
  je .L270
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L267
  .L270:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_runtimeBindersOf
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L271:
  jmp .L269
  .L268:
  cmp qword ptr [rbp-32], 0
  jne .L272
  .L268x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L273
  .L272:
  call rt_trap_impossible
  .L273:
  .L269:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_runtimeArityOfDef
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_runtimeArityOfDef:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L274:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L275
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
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 13
  jne .L277
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov rdx, [rbp-104]
  mov rax, [rdx+24]
  mov rdi, [rbp-120]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_runtimeBindersOf
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_nat_to_int
  .L277:
  mov rax, -1
  .L278:
  jmp .L276
  .L275:
  call rt_trap_impossible
  .L276:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_arityTblOf_lam280
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_arityTblOf_lam280:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefName
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_runtimeArityOfDef
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_arityTblOf
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_arityTblOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L279:
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_arityTblOf_lam280_1]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9171
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_insertAll_x36_s9169
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findDef
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findDef:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L281:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L282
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
  je .L284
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
  jmp .L285
  .L284:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L281
  .L285:
  jmp .L283
  .L282:
  cmp qword ptr [rbp-40], 0
  jne .L286
  .L282x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L287
  .L286:
  call rt_trap_impossible
  .L287:
  .L283:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_memInt
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_memInt:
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
  .L288:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L289
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  cmp rbx, [rbp-48]
  jne .L291
  mov rax, 1
  jmp .L292
  .L291:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L288
  .L292:
  jmp .L290
  .L289:
  cmp qword ptr [rbp-40], 0
  jne .L293
  .L289x:
  mov rax, 0
  jmp .L294
  .L293:
  call rt_trap_impossible
  .L294:
  .L290:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_memStr
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_memStr:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L295:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L296
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call rt_str_eq
  test rax, rax
  je .L298
  mov rax, 1
  jmp .L299
  .L298:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L295
  .L299:
  jmp .L297
  .L296:
  cmp qword ptr [rbp-40], 0
  jne .L300
  .L296x:
  mov rax, 0
  jmp .L301
  .L300:
  call rt_trap_impossible
  .L301:
  .L297:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_scalarOnly
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_scalarOnly:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L302:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 15
  jne .L303
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-16], rax
  jmp .L302
  .L303:
  cmp qword ptr [rbp-32], 7
  jne .L305
  .L303x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-16], rax
  jmp .L302
  .L305:
  cmp qword ptr [rbp-32], 6
  jne .L307
  .L305x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-88], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Inline_x46_scalarArgSyms]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_memStr
  test rax, rax
  je .L309
  mov rdi, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_allScalar
  .L309:
  mov rax, 0
  .L310:
  jmp .L308
  .L307:
  cmp qword ptr [rbp-32], 11
  jne .L311
  .L307x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L312
  .L311:
  cmp qword ptr [rbp-32], 10
  jne .L313
  .L311x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L314
  .L313:
  cmp qword ptr [rbp-32], 8
  jne .L315
  .L313x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L316
  .L315:
  cmp qword ptr [rbp-32], 0
  jne .L317
  .L315x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L318
  .L317:
  mov rax, 0
  .L318:
  .L316:
  .L314:
  .L312:
  .L308:
  .L306:
  .L304:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_allScalar
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_allScalar:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L319:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L320
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_scalarOnly
  test rax, rax
  je .L322
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L319
  .L322:
  mov rax, 0
  .L323:
  jmp .L321
  .L320:
  cmp qword ptr [rbp-32], 0
  jne .L324
  .L320x:
  mov rax, 1
  jmp .L325
  .L324:
  call rt_trap_impossible
  .L325:
  .L321:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_allInlinableArg
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_allInlinableArg:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L326:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L327
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlinableArg
  test rax, rax
  je .L329
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L326
  .L329:
  mov rax, 0
  .L330:
  jmp .L328
  .L327:
  cmp qword ptr [rbp-40], 0
  jne .L331
  .L327x:
  mov rax, 1
  jmp .L332
  .L331:
  call rt_trap_impossible
  .L332:
  .L328:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlinableArg
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlinableArg:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L333:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 2
  jne .L334
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_allInlinableArg
  .L334:
  cmp rbx, 13
  jne .L336
  .L334x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_scalarOnly
  test rax, rax
  je .L338
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Ir_x46_Model_x46_irSize
  mov qword ptr [rbp-104], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Inline_x46_scalarInlineSize]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_le_int
  .L338:
  mov rax, 0
  .L339:
  jmp .L337
  .L336:
  cmp rbx, 14
  jne .L340
  .L336x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_appHeadGlobal
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L342
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_defRuntimeArity
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L344
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rax, 1
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-128]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_appArgCount
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  mov qword ptr [rbp-200], 0
  call rt_add
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  mov qword ptr [rbp-216], 0
  call rt_le_int
  test rax, rax
  je .L346
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_appArgs
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_allInlinableArg
  .L346:
  mov rax, 0
  .L347:
  jmp .L345
  .L344:
  cmp qword ptr [rbp-176], 0
  jne .L348
  .L344x:
  mov rax, 0
  jmp .L349
  .L348:
  call rt_trap_impossible
  .L349:
  .L345:
  jmp .L343
  .L342:
  cmp qword ptr [rbp-152], 0
  jne .L350
  .L342x:
  mov rax, 0
  jmp .L351
  .L350:
  call rt_trap_impossible
  .L351:
  .L343:
  jmp .L341
  .L340:
  cmp rbx, 6
  jne .L352
  .L340x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-280], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Inline_x46_scalarArgSyms]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rsi, rax
  mov qword ptr [rbp-288], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_memStr
  test rax, rax
  je .L354
  mov rax, 1
  jmp .L355x
  .L354:
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-296], rax
  mov rdi, rax
  mov qword ptr [rbp-296], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isDivLike
  test rax, rax
  je .L356
  mov rdi, [rbp-272]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_divisorSafe
  jmp .L357
  .L356:
  mov rax, 0
  .L357:
  .L355:
  test rax, rax
  je .L358
  .L355x:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-272]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_allInlinableArg
  .L358:
  mov rax, 0
  .L359:
  jmp .L353
  .L352:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_trivialArg
  .L353:
  .L341:
  .L337:
  .L335:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_bodySmallEnough
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_bodySmallEnough:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L360:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irSize
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineSize]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_le_int
  test rax, rax
  je .L361
  mov rax, 1
  jmp .L362
  .L361:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irSize
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Inline_x46_scalarInlineSize]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_le_int
  test rax, rax
  je .L363
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_scalarOnly
  .L363:
  mov rax, 0
  .L364:
  .L362:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlinableBodyOfDef
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlinableBodyOfDef:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L365:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L366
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
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rax, [rbp-88]
  test rax, rax
  je .L368
  mov rax, 0
  jmp .L369
  .L368:
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 13
  jne .L370
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov rdx, [rbp-104]
  mov rax, [rdx+24]
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_bodySmallEnough
  test rax, rax
  je .L372
  mov rdi, [rbp-136]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_hasLam
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46_not
  .L372:
  mov rax, 0
  .L373:
  jmp .L371
  .L370:
  mov rax, 0
  .L371:
  .L369:
  jmp .L367
  .L366:
  call rt_trap_impossible
  .L367:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_duplicateLambda
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_duplicateLambda:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L374:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 13
  jne .L375
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_scalarOnly
  test rax, rax
  je .L377
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irSize
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_mul
  mov qword ptr [rbp-88], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Inline_x46_scalarInlineSize]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_le_int
  .L377:
  mov rax, 0
  .L378:
  jmp .L376
  .L375:
  mov rax, 0
  .L376:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailInlineSize
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailInlineSize:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_PassTable_x46_defaultOptConfig]
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailInlineBudget
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailInlineBudget:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_PassTable_x46_defaultOptConfig]
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tryTailInline
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tryTailInline:
  push rbp
  mov rbp, rsp
  sub rsp, 432
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rax, rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L379:
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailInlineBudget]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L380
  lea rax, [rip + rt_zero_ctor]
  jmp .L381
  .L380:
  mov rdi, [rbp-40]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findDef
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L382
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L384
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov rdx, [rbp-120]
  mov rax, [rdx+16]
  mov rdx, [rbp-120]
  mov rax, [rdx+24]
  mov rdx, [rbp-120]
  mov rax, [rdx+32]
  mov rdx, [rbp-120]
  mov rax, [rdx+40]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-120]
  mov rax, [rdx+48]
  mov rdx, [rbp-120]
  mov rax, [rdx+56]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-120]
  mov rax, [rdx+64]
  mov rax, [rbp-184]
  test rax, rax
  je .L386
  lea rax, [rip + rt_zero_ctor]
  jmp .L387
  .L386:
  mov rax, [rbp-168]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 13
  jne .L388
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-200]
  mov rax, [rdx+16]
  mov rdx, [rbp-200]
  mov rax, [rdx+24]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-216]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_runtimeBindersOf
  mov qword ptr [rbp-240], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-248], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-264], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-256]
  mov rsi, rax
  call rt_neq_int
  test rax, rax
  je .L390
  lea rax, [rip + rt_zero_ctor]
  jmp .L391
  .L390:
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_allInlinableArg
  mov qword ptr [rbp-280], rax
  mov rdi, rax
  call vuna_Core_x46_not
  test rax, rax
  je .L392
  lea rax, [rip + rt_zero_ctor]
  jmp .L393
  .L392:
  mov rdi, [rbp-232]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irSize
  mov qword ptr [rbp-288], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailInlineSize]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L394
  lea rax, [rip + rt_zero_ctor]
  jmp .L395
  .L394:
  mov rdi, [rbp-232]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_hasLam
  test rax, rax
  je .L396
  lea rax, [rip + rt_zero_ctor]
  jmp .L397
  .L396:
  mov rdi, [rbp-240]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_pairBinders
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  mov rax, 1
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-352]
  mov rsi, rax
  call rt_add
  mov rdx, [rbp-336]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, 1
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-328]
  mov rax, [rdx+16]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-336]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-392]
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
  .L397:
  .L395:
  .L393:
  .L391:
  jmp .L389
  .L388:
  lea rax, [rip + rt_zero_ctor]
  .L389:
  .L387:
  jmp .L385
  .L384:
  call rt_trap_impossible
  .L385:
  jmp .L383
  .L382:
  cmp qword ptr [rbp-104], 0
  jne .L398
  .L382x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L399
  .L398:
  call rt_trap_impossible
  .L399:
  .L383:
  .L381:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_nameOrder
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_nameOrder:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L400:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L401
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-16], rax
  mov rax, rbx
  add rax, 1
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefName
  mov qword ptr [rbp-80], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-72]
  mov rbx, rax
  jmp .L400
  .L401:
  cmp qword ptr [rbp-48], 0
  jne .L403
  .L401x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L404
  .L403:
  call rt_trap_impossible
  .L404:
  .L402:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_indexOfName
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_indexOfName:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L405:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L406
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
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L408
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  .L408:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L405
  .L406:
  cmp qword ptr [rbp-40], 0
  jne .L410
  .L406x:
  mov rax, -1
  jmp .L411
  .L410:
  call rt_trap_impossible
  .L411:
  .L407:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailRw
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailRw:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 2320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-2296], 0
  mov qword ptr [rbp-2288], 0
  mov qword ptr [rbp-2280], 0
  mov qword ptr [rbp-2272], 0
  mov qword ptr [rbp-2264], 0
  mov qword ptr [rbp-2232], 0
  mov qword ptr [rbp-2200], 0
  mov qword ptr [rbp-2168], 0
  mov qword ptr [rbp-2136], 0
  mov qword ptr [rbp-2104], 0
  mov qword ptr [rbp-2072], 0
  mov qword ptr [rbp-2064], 0
  mov qword ptr [rbp-2032], 0
  mov qword ptr [rbp-2000], 0
  mov qword ptr [rbp-1992], 0
  mov qword ptr [rbp-1984], 0
  mov qword ptr [rbp-1976], 0
  mov qword ptr [rbp-1944], 0
  mov qword ptr [rbp-1936], 0
  mov qword ptr [rbp-1928], 0
  mov qword ptr [rbp-1920], 0
  mov qword ptr [rbp-1888], 0
  mov qword ptr [rbp-1880], 0
  mov qword ptr [rbp-1872], 0
  mov qword ptr [rbp-1864], 0
  mov qword ptr [rbp-1832], 0
  mov qword ptr [rbp-1800], 0
  mov qword ptr [rbp-1624], 0
  mov qword ptr [rbp-1520], 0
  mov qword ptr [rbp-1512], 0
  mov qword ptr [rbp-1504], 0
  mov qword ptr [rbp-1240], 0
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov r12, [rbp+48]
  mov rax, [rbp+56]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp+64]
  mov qword ptr [rbp-80], rax
  .L412:
  test r13, r13
  jg .L413
  .L412x:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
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
  jmp .L414
  .L413:
  mov rax, [rbp-72]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 13
  jne .L415
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-144], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-192], rax
  mov r11, r12
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-216], rax
  sub rsp, 8
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  push rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  push rax
  push r11
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rcx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov r8, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov r9, [rbp-192]
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailRw
  add rsp, 32
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-224]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-248], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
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
  jmp .L416
  .L415:
  cmp rbx, 15
  jne .L417
  .L415x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-336], rax
  mov r11, r12
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-360], rax
  sub rsp, 8
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  push rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  push rax
  push r11
  mov rdi, [rbp-296]
  mov rsi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rcx, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov r8, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov r9, [rbp-336]
  mov qword ptr [rbp-336], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailRw
  add rsp, 32
  mov qword ptr [rbp-368], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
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
  jmp .L418
  .L417:
  cmp rbx, 16
  jne .L419
  .L417x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-432], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-480], rax
  mov r11, r12
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-504], rax
  sub rsp, 8
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  push rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  push rax
  push r11
  mov rdi, [rbp-440]
  mov rsi, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rcx, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov r8, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov r9, [rbp-480]
  mov qword ptr [rbp-480], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailRw
  add rsp, 32
  mov qword ptr [rbp-512], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-560], rax
  mov qword ptr [rbp-568], r12
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-512]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-584], rax
  sub rsp, 8
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  push rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  push rax
  push r12
  mov rdi, [rbp-520]
  mov rsi, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rcx, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov r8, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov r9, [rbp-560]
  mov qword ptr [rbp-560], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailRw
  add rsp, 32
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-600], rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-592]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-616], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-592]
  mov qword ptr [rbp-592], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-640], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rdx, [rbp-648]
  mov qword ptr [rdx], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rdx, [rbp-648]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-648], 0
  jmp .L420
  .L419:
  cmp rbx, 12
  jne .L421
  .L419x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-656], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov qword ptr [rbp-664], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-672], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-720], rax
  mov r11, r12
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-744], rax
  sub rsp, 8
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  push rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  push rax
  push r11
  mov rdi, [rbp-680]
  mov rsi, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rdx, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rcx, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov r8, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov r9, [rbp-720]
  mov qword ptr [rbp-720], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailRw
  add rsp, 32
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-768], rax
  mov rdi, [rbp-752]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-776], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rdx, [rbp-784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rdx, [rbp-784]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rdx, [rbp-784]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-792], rax
  mov rdi, [rbp-752]
  mov qword ptr [rbp-752], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-800], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rdx, [rbp-808]
  mov qword ptr [rdx], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rdx, [rbp-808]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-808], 0
  jmp .L422
  .L421:
  cmp rbx, 7
  jne .L423
  .L421x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-816], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov qword ptr [rbp-824], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-832], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-840], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-880], rax
  mov r11, r12
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-904], rax
  sub rsp, 8
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  push rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  push rax
  push r11
  mov rdi, [rbp-840]
  mov rsi, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov rdx, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rcx, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov r8, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov r9, [rbp-880]
  mov qword ptr [rbp-880], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailRw
  add rsp, 32
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-928], rax
  mov rdi, [rbp-912]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-936], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rdx, [rbp-944]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rdx, [rbp-944]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rdx, [rbp-944]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-952], rax
  mov rdi, [rbp-912]
  mov qword ptr [rbp-912], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-960], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rdx, [rbp-968]
  mov qword ptr [rdx], rax
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov rdx, [rbp-968]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-968], 0
  jmp .L424
  .L423:
  cmp rbx, 17
  jne .L425
  .L423x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-976], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov qword ptr [rbp-984], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+24]
  mov qword ptr [rbp-992], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1000], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-1008], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1016], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1048], rax
  mov r11, r12
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rbp-1064], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-1072], rax
  sub rsp, 8
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  push rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  push rax
  push r11
  mov rdi, [rbp-1008]
  mov rsi, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rdx, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov rcx, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov r8, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov r9, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailRwAlts
  add rsp, 32
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-1104], rax
  mov rdi, [rbp-1080]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1112], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1120], 0
  mov qword ptr [rbp-1128], rax
  mov rdi, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1144], rax
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov rdx, [rbp-1144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1144], 0
  jmp .L426
  .L425:
  cmp rbx, 18
  jne .L427
  .L425x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1152], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1160], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1168], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1176], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1184], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-1192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1200], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-1216], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-1224], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-1232], rax
  mov r11, r12
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rbp-1248], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-1256], rax
  sub rsp, 8
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  push rax
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  push rax
  push r11
  mov rdi, [rbp-1192]
  mov rsi, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov rdx, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov rcx, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov r8, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov r9, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailRwAltM
  add rsp, 32
  mov qword ptr [rbp-1264], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-1272], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1280], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1288], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-1296], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-1312], rax
  mov qword ptr [rbp-1320], r12
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rbp-1328], rax
  mov rdi, [rbp-1264]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1336], rax
  sub rsp, 8
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  push rax
  mov rax, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  push rax
  push r12
  mov rdi, [rbp-1272]
  mov rsi, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov rdx, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov rcx, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov r8, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov r9, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailRwAltM
  add rsp, 32
  mov qword ptr [rbp-1344], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-1352], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1360], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1368], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1376], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1384], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1392], rax
  mov qword ptr [rbp-1400], r12
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1408], rax
  mov rdi, [rbp-1344]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1416], rax
  sub rsp, 8
  mov rax, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  push rax
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  push rax
  push r12
  mov rdi, [rbp-1352]
  mov rsi, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov rdx, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov rcx, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov r8, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov r9, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailRwAltM
  add rsp, 32
  mov qword ptr [rbp-1424], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rbp-1432], rax
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1440], rax
  mov rdi, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1448], rax
  mov rdi, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1456], rax
  mov rdi, [rbp-1424]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1464], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1472], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1440]
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1472], 0
  mov qword ptr [rbp-1480], rax
  mov rdi, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1488], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1496], rax
  mov rax, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov rdx, [rbp-1496]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  mov rdx, [rbp-1496]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1496], 0
  jmp .L428
  .L427:
  cmp rbx, 14
  jne .L429
  .L427x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_flattenApp
  mov qword ptr [rbp-1528], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1536], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1544], rax
  cmp qword ptr [rbp-1544], 1
  jne .L431
  mov rdx, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1552], rax
  mov rdi, rax
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_memStr
  mov qword ptr [rbp-1560], rax
  mov rdi, rax
  mov qword ptr [rbp-1560], 0
  call vuna_Core_x46_not
  test rax, rax
  je .L433
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-1568], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-1576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1584], rax
  mov rax, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  mov rdx, [rbp-1584]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1584], 0
  jmp .L434
  .L433:
  mov rdi, [rbp-1552]
  mov rsi, [rbp-56]
  call rt_str_eq
  test rax, rax
  je .L435
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-1592], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-1600], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1608], rax
  mov rax, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  mov rdx, [rbp-1608]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1600]
  mov qword ptr [rbp-1600], 0
  mov rdx, [rbp-1608]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1608], 0
  jmp .L436
  .L435:
  mov rdi, [rbp-1552]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_indexOfName
  mov qword ptr [rbp-1616], rax
  mov r11, r12
  mov rdi, rax
  mov qword ptr [rbp-1616], 0
  mov rsi, r11
  call rt_le_int
  test rax, rax
  je .L437
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-1632], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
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
  jmp .L438
  .L437:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1656], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1664], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1672], rax
  mov rax, [rbp-1552]
  mov qword ptr [rbp-1552], 0
  mov qword ptr [rbp-1680], rax
  mov rdi, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1688], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-1696], rax
  mov rdi, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov rsi, [rbp-1664]
  mov qword ptr [rbp-1664], 0
  mov rdx, [rbp-1672]
  mov qword ptr [rbp-1672], 0
  mov rcx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov r8, [rbp-1688]
  mov qword ptr [rbp-1688], 0
  mov r9, rax
  mov qword ptr [rbp-1696], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tryTailInline
  mov qword ptr [rbp-1704], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1712], rax
  cmp qword ptr [rbp-1712], 1
  jne .L439
  mov rdx, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1720], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1728], rax
  mov rdi, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1736], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1744], rax
  mov rax, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  mov rdx, [rbp-1744]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1736]
  mov qword ptr [rbp-1736], 0
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1744], 0
  jmp .L440
  .L439:
  cmp qword ptr [rbp-1712], 0
  jne .L441
  .L439x:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-1752], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-1760], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1768], rax
  mov rax, [rbp-1752]
  mov qword ptr [rbp-1752], 0
  mov rdx, [rbp-1768]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  mov rdx, [rbp-1768]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1768], 0
  jmp .L442
  .L441:
  call rt_trap_impossible
  .L442:
  .L440:
  .L438:
  .L436:
  .L434:
  jmp .L432
  .L431:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-1776], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-1784], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1792], rax
  mov rax, [rbp-1776]
  mov qword ptr [rbp-1776], 0
  mov rdx, [rbp-1792]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1784]
  mov qword ptr [rbp-1784], 0
  mov rdx, [rbp-1792]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L432:
  jmp .L430
  .L429:
  test rbx, rbx
  jne .L443
  .L429x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-1808], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-1816], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1824], rax
  mov rax, [rbp-1808]
  mov qword ptr [rbp-1808], 0
  mov rdx, [rbp-1824]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1816]
  mov qword ptr [rbp-1816], 0
  mov rdx, [rbp-1824]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1824], 0
  jmp .L444
  .L443:
  cmp rbx, 1
  jne .L445
  .L443x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-1840], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-1848], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1856], rax
  mov rax, [rbp-1840]
  mov qword ptr [rbp-1840], 0
  mov rdx, [rbp-1856]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1848]
  mov qword ptr [rbp-1848], 0
  mov rdx, [rbp-1856]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1856], 0
  jmp .L446
  .L445:
  cmp rbx, 2
  jne .L447
  .L445x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov rax, [rdx+24]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+32]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-1896], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-1904], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1912], rax
  mov rax, [rbp-1896]
  mov qword ptr [rbp-1896], 0
  mov rdx, [rbp-1912]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1904]
  mov qword ptr [rbp-1904], 0
  mov rdx, [rbp-1912]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1912], 0
  jmp .L448
  .L447:
  cmp rbx, 3
  jne .L449
  .L447x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov rax, [rdx+24]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+32]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-1952], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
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
  jmp .L450
  .L449:
  cmp rbx, 4
  jne .L451
  .L449x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov rax, [rdx+24]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+32]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-2008], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-2016], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2024], rax
  mov rax, [rbp-2008]
  mov qword ptr [rbp-2008], 0
  mov rdx, [rbp-2024]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2016]
  mov qword ptr [rbp-2016], 0
  mov rdx, [rbp-2024]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2024], 0
  jmp .L452
  .L451:
  cmp rbx, 5
  jne .L453
  .L451x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-2040], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-2048], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2056], rax
  mov rax, [rbp-2040]
  mov qword ptr [rbp-2040], 0
  mov rdx, [rbp-2056]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2048]
  mov qword ptr [rbp-2048], 0
  mov rdx, [rbp-2056]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2056], 0
  jmp .L454
  .L453:
  cmp rbx, 6
  jne .L455
  .L453x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-2080], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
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
  jmp .L456
  .L455:
  cmp rbx, 8
  jne .L457
  .L455x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-2112], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-2120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2128], rax
  mov rax, [rbp-2112]
  mov qword ptr [rbp-2112], 0
  mov rdx, [rbp-2128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2120]
  mov qword ptr [rbp-2120], 0
  mov rdx, [rbp-2128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2128], 0
  jmp .L458
  .L457:
  cmp rbx, 9
  jne .L459
  .L457x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-2144], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-2152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2160], rax
  mov rax, [rbp-2144]
  mov qword ptr [rbp-2144], 0
  mov rdx, [rbp-2160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2152]
  mov qword ptr [rbp-2152], 0
  mov rdx, [rbp-2160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2160], 0
  jmp .L460
  .L459:
  cmp rbx, 10
  jne .L461
  .L459x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-2176], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-2184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2192], rax
  mov rax, [rbp-2176]
  mov qword ptr [rbp-2176], 0
  mov rdx, [rbp-2192]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2184]
  mov qword ptr [rbp-2184], 0
  mov rdx, [rbp-2192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2192], 0
  jmp .L462
  .L461:
  cmp rbx, 11
  jne .L463
  .L461x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-2208], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-2216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2224], rax
  mov rax, [rbp-2208]
  mov qword ptr [rbp-2208], 0
  mov rdx, [rbp-2224]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2216]
  mov qword ptr [rbp-2216], 0
  mov rdx, [rbp-2224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2224], 0
  jmp .L464
  .L463:
  cmp rbx, 19
  jne .L465
  .L463x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-2240], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-2248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2256], rax
  mov rax, [rbp-2240]
  mov qword ptr [rbp-2240], 0
  mov rdx, [rbp-2256]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2248]
  mov qword ptr [rbp-2248], 0
  mov rdx, [rbp-2256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2256], 0
  jmp .L466
  .L465:
  cmp rbx, 20
  jne .L467
  .L465x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov rax, [rdx+24]
  mov rdx, [rbp-112]
  mov rax, [rdx+32]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+40]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-2304], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-2312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2320], rax
  mov rax, [rbp-2304]
  mov qword ptr [rbp-2304], 0
  mov rdx, [rbp-2320]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2312]
  mov qword ptr [rbp-2312], 0
  mov rdx, [rbp-2320]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2320], 0
  jmp .L468
  .L467:
  call rt_trap_impossible
  .L468:
  .L466:
  .L464:
  .L462:
  .L460:
  .L458:
  .L456:
  .L454:
  .L452:
  .L450:
  .L448:
  .L446:
  .L444:
  .L430:
  .L428:
  .L426:
  .L424:
  .L422:
  .L420:
  .L418:
  .L416:
  .L414:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailRwAltM
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailRwAltM:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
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
  .L469:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L470
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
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
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-184], rax
  sub rsp, 8
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  push rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  push rax
  mov rax, [rbp-160]
  push rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rcx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r8, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov r9, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailRw
  add rsp, 32
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rbp-200], 0
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rbp-216], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-192]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx], rax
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
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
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
  jmp .L471
  .L470:
  cmp qword ptr [rbp-96], 0
  jne .L472
  .L470x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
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
  jmp .L473
  .L472:
  call rt_trap_impossible
  .L473:
  .L471:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailRwAlts
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailRwAlts:
  push rbp
  mov rbp, rsp
  sub rsp, 400
  mov qword ptr [rbp-8], 0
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
  .L474:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L475
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-192], rax
  sub rsp, 8
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  push rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  push rax
  mov rax, [rbp-168]
  push rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rcx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov r8, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov r9, [rbp-160]
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailRw
  add rsp, 32
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-200]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-272], rax
  sub rsp, 8
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  push rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  push rax
  mov rax, [rbp-256]
  push rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rcx, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov r8, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov r9, [rbp-248]
  mov qword ptr [rbp-248], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailRwAlts
  add rsp, 32
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rbp-288], 0
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rbp-304], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx], rax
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
  mov rdi, [rbp-280]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-280]
  mov qword ptr [rbp-280], 0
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
  jmp .L476
  .L475:
  cmp qword ptr [rbp-96], 0
  jne .L477
  .L475x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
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
  mov rax, rdx
  mov qword ptr [rbp-400], 0
  jmp .L478
  .L477:
  call rt_trap_impossible
  .L478:
  .L476:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailInlineOne
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailInlineOne:
  push rbp
  mov rbp, rsp
  sub rsp, 528
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L479:
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L480
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+40]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+48]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+56]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+64]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_memStr
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  call vuna_Core_x46_not
  test rax, rax
  je .L482
  mov rax, [rbp-48]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-152]
  mov rax, [rdx]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-80]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-240], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+64], rax
  mov qword ptr [rbp-256], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-160]
  jmp .L483
  .L482:
  mov rax, 4
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-336], rax
  mov rdi, rax
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_indexOfName
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-360], rax
  sub rsp, 8
  mov rax, [rbp-360]
  push rax
  mov rax, [rbp-352]
  push rax
  mov rax, [rbp-344]
  push rax
  mov rdi, [rbp-296]
  mov rsi, [rbp-304]
  mov rdx, [rbp-312]
  mov rcx, [rbp-320]
  mov r8, [rbp-328]
  mov r9, [rbp-336]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailRw
  add rsp, 32
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-368]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-432], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-376]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-392]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-408]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-432]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+64], rax
  mov qword ptr [rbp-448], rdx
  mov rdi, [rbp-368]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-456]
  mov rax, [rdx]
  mov rdx, [rbp-464]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-456]
  mov rax, [rdx+8]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-448]
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-368]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-488]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-504]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rdx, [rbp-464]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-464]
  .L483:
  jmp .L481
  .L480:
  call rt_trap_impossible
  .L481:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineTailDefs_lam485
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineTailDefs_lam485:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rsi
  mov qword ptr [rbp-56], rdx
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  mov rdx, rax
  mov rcx, [rbp-24]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tailInlineOne
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineTailDefs
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineTailDefs:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L484:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rax, 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_nameOrder
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_arityTblOf
  mov qword ptr [rbp-64], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineTailDefs_lam485]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov qword ptr [rbp-80], rdx
  mov rax, 0
  mov qword ptr [rbp-88], rax
  mov rax, 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + rt_zero_ctor]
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
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-120]
  mov rdx, rax
  call vuna_Base_x46_Data_x46_List_x46_foldl
  mov qword ptr [rbp-136], rax
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSelfArgs
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSelfArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L486:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 14
  jne .L487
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
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L489
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call rt_str_eq
  test rax, rax
  je .L491
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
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
  jmp .L492
  .L491:
  lea rax, [rip + rt_zero_ctor]
  .L492:
  jmp .L490
  .L489:
  lea rax, [rip + rt_zero_ctor]
  .L490:
  jmp .L488
  .L487:
  cmp qword ptr [rbp-40], 15
  jne .L493
  .L487x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-24], rax
  jmp .L486
  .L493:
  lea rax, [rip + rt_zero_ctor]
  .L494:
  .L488:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCounterIdx
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCounterIdx:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  .L495:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L496
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L498
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 6
  jne .L500
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 0
  jne .L502
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 1
  jne .L504
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 1
  jne .L506
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 0
  jne .L508
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 1
  jne .L510
  mov rdx, [rbp-232]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 8
  jne .L512
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rax, [rdx+8]
  cmp rax, 1
  jne .L514
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  cmp qword ptr [rbp-296], 0
  jne .L516
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-312]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L518
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-344], 0
  jmp .L519
  .L518:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-24], rax
  add rbx, 1
  jmp .L495
  .L519:
  jmp .L517
  .L516:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-24], rax
  add rbx, 1
  jmp .L495
  .L517:
  jmp .L515
  .L514:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-24], rax
  add rbx, 1
  jmp .L495
  .L515:
  jmp .L513
  .L512:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-24], rax
  add rbx, 1
  jmp .L495
  .L513:
  jmp .L511
  .L510:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-24], rax
  add rbx, 1
  jmp .L495
  .L511:
  jmp .L509
  .L508:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-24], rax
  add rbx, 1
  jmp .L495
  .L509:
  jmp .L507
  .L506:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-24], rax
  add rbx, 1
  jmp .L495
  .L507:
  jmp .L505
  .L504:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-24], rax
  add rbx, 1
  jmp .L495
  .L505:
  jmp .L503
  .L502:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-24], rax
  add rbx, 1
  jmp .L495
  .L503:
  jmp .L501
  .L500:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-24], rax
  add rbx, 1
  jmp .L495
  .L501:
  jmp .L499
  .L498:
  cmp qword ptr [rbp-80], 0
  jne .L520
  .L498x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L521
  .L520:
  call rt_trap_impossible
  .L521:
  .L499:
  jmp .L497
  .L496:
  cmp qword ptr [rbp-48], 0
  jne .L522
  .L496x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  cmp qword ptr [rbp-360], 0
  jne .L524
  lea rax, [rip + rt_zero_ctor]
  jmp .L525
  .L524:
  lea rax, [rip + rt_zero_ctor]
  .L525:
  jmp .L523
  .L522:
  call rt_trap_impossible
  .L523:
  .L497:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrNthBinder
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrNthBinder:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L526:
  test rbx, rbx
  jg .L527
  .L526x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L529
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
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
  jmp .L530
  .L529:
  cmp qword ptr [rbp-40], 0
  jne .L531
  .L529x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L532
  .L531:
  call rt_trap_impossible
  .L532:
  .L530:
  jmp .L528
  .L527:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L533
  lea rax, [rip + rt_zero_ctor]
  jmp .L534
  .L533:
  cmp qword ptr [rbp-88], 1
  jne .L535
  .L533x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  sub rbx, 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-24], rax
  jmp .L526
  .L535:
  call rt_trap_impossible
  .L536:
  .L534:
  .L528:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKs
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 864
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-864], 0
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L537:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 20
  jne .L538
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
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-24], rax
  jmp .L537
  .L538:
  cmp qword ptr [rbp-40], 19
  jne .L540
  .L538x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, rbx
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKsList
  .L540:
  cmp qword ptr [rbp-40], 18
  jne .L542
  .L540x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-128], rax
  mov rdi, rbx
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKs
  mov qword ptr [rbp-136], rax
  mov rdi, rbx
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKsAltM
  mov qword ptr [rbp-144], rax
  mov rdi, rbx
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKsAltM
  mov qword ptr [rbp-152], rax
  mov rdi, rbx
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKsAltM
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, rax
  mov qword ptr [rbp-160], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, rax
  mov qword ptr [rbp-168], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L542:
  cmp qword ptr [rbp-40], 17
  jne .L544
  .L542x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-208], rax
  mov rdi, rbx
  mov rsi, [rbp-200]
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKs
  mov qword ptr [rbp-216], rax
  mov rdi, rbx
  mov rsi, [rbp-208]
  mov qword ptr [rbp-208], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKsAlts
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L544:
  cmp qword ptr [rbp-40], 16
  jne .L546
  .L544x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-248], rax
  mov rdi, rbx
  mov rsi, [rbp-232]
  mov qword ptr [rbp-232], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKs
  mov qword ptr [rbp-256], rax
  mov rdi, rbx
  mov rsi, [rbp-240]
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKs
  mov qword ptr [rbp-264], rax
  mov rdi, rbx
  mov rsi, [rbp-248]
  mov qword ptr [rbp-248], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKs
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rsi, rax
  mov qword ptr [rbp-272], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L546:
  cmp qword ptr [rbp-40], 14
  jne .L548
  .L546x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-304], rax
  mov rdi, rbx
  mov rsi, [rbp-296]
  mov qword ptr [rbp-296], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKs
  mov qword ptr [rbp-312], rax
  mov rdi, rbx
  mov rsi, [rbp-304]
  mov qword ptr [rbp-304], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKs
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L548:
  cmp qword ptr [rbp-40], 13
  jne .L550
  .L548x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-24], rax
  jmp .L537
  .L550:
  cmp qword ptr [rbp-40], 12
  jne .L552
  .L550x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-368], rax
  mov rdi, rbx
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKs
  mov qword ptr [rbp-376], rax
  mov rdi, rbx
  mov rsi, [rbp-368]
  mov qword ptr [rbp-368], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKs
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L552:
  cmp qword ptr [rbp-40], 7
  jne .L554
  .L552x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-24], rax
  jmp .L537
  .L554:
  cmp qword ptr [rbp-40], 6
  jne .L556
  .L554x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-440], rax
  cmp qword ptr [rbp-440], 0
  jne .L558
  mov rdx, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-464], rax
  cmp qword ptr [rbp-464], 1
  jne .L560
  mov rax, [rbp-424]
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-480], rax
  cmp qword ptr [rbp-480], 1
  jne .L562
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
  cmp qword ptr [rbp-512], 0
  jne .L564
  mov rdx, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-536], rax
  cmp qword ptr [rbp-536], 1
  jne .L566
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
  cmp qword ptr [rbp-568], 8
  jne .L568
  mov rdx, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-592], rax
  cmp qword ptr [rbp-592], 0
  jne .L570
  mov rax, [rbp-520]
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rbp-600], 0
  mov rax, [rdx]
  mov qword ptr [rbp-608], rax
  mov r11, rbx
  mov rdi, rax
  mov qword ptr [rbp-608], 0
  mov rsi, r11
  call rt_eq_int
  test rax, rax
  je .L572
  xor rax, rax
  mov r11, [rbp-576]
  cmp r11, 1
  setg al
  jmp .L573
  .L572:
  mov rax, 0
  .L573:
  test rax, rax
  je .L574
  .L573x:
  mov rax, [rbp-576]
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
  mov qword ptr [rbp-632], 0
  mov rdx, [rbp-640]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-640], 0
  jmp .L575
  .L574:
  mov qword ptr [rbp-648], rbx
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-656], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rdx, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-680], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-680]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-696], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-704], rax
  call rt_alloc32
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rdx, [rbp-712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rdx, [rbp-712]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-720], rax
  call rt_alloc32
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdx, [rbp-728]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-736], rax
  mov rdi, rbx
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKsList
  .L575:
  jmp .L571
  .L570:
  mov rdi, rbx
  mov rsi, [rbp-424]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKsList
  .L571:
  jmp .L569
  .L568:
  mov rdi, rbx
  mov rsi, [rbp-424]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKsList
  .L569:
  jmp .L567
  .L566:
  mov rdi, rbx
  mov rsi, [rbp-424]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKsList
  .L567:
  jmp .L565
  .L564:
  mov rdi, rbx
  mov rsi, [rbp-424]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKsList
  .L565:
  jmp .L563
  .L562:
  mov rdi, rbx
  mov rsi, [rbp-424]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKsList
  .L563:
  jmp .L561
  .L560:
  mov rdi, rbx
  mov rsi, [rbp-424]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKsList
  .L561:
  jmp .L559
  .L558:
  mov rdi, rbx
  mov rsi, [rbp-424]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKsList
  .L559:
  jmp .L557
  .L556:
  cmp qword ptr [rbp-40], 4
  jne .L576
  .L556x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-744], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-760], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rdi, rbx
  mov rsi, [rbp-744]
  mov qword ptr [rbp-744], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKs
  mov qword ptr [rbp-776], rax
  mov rdi, rbx
  mov rsi, [rbp-760]
  mov qword ptr [rbp-760], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKsFields
  mov qword ptr [rbp-784], rax
  mov rdi, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L576:
  cmp qword ptr [rbp-40], 3
  jne .L578
  .L576x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-792], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, [rbp-792]
  mov qword ptr [rbp-24], rax
  jmp .L537
  .L578:
  cmp qword ptr [rbp-40], 2
  jne .L580
  .L578x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-848], rax
  mov rdi, rbx
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKsList
  .L580:
  cmp qword ptr [rbp-40], 15
  jne .L582
  .L580x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-856]
  mov qword ptr [rbp-24], rax
  jmp .L537
  .L582:
  lea rax, [rip + rt_zero_ctor]
  .L583:
  .L581:
  .L579:
  .L577:
  .L557:
  .L555:
  .L553:
  .L551:
  .L549:
  .L547:
  .L545:
  .L543:
  .L541:
  .L539:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKsList
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKsList:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L584:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L585
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKs
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKsList
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L585:
  cmp qword ptr [rbp-40], 0
  jne .L587
  .L585x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L588
  .L587:
  call rt_trap_impossible
  .L588:
  .L586:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKsFields
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKsFields:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L589:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L590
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
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKs
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKsFields
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L590:
  cmp qword ptr [rbp-40], 0
  jne .L592
  .L590x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L593
  .L592:
  call rt_trap_impossible
  .L593:
  .L591:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKsAlts
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKsAlts:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L594:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L595
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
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
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKs
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKsAlts
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L595:
  cmp qword ptr [rbp-40], 0
  jne .L597
  .L595x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L598
  .L597:
  call rt_trap_impossible
  .L598:
  .L596:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKsAltM
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKsAltM:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L599:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L600
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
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
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKs
  .L600:
  cmp qword ptr [rbp-40], 0
  jne .L602
  .L600x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L603
  .L602:
  call rt_trap_impossible
  .L603:
  .L601:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountVar
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountVar:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 576
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L604:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 20
  jne .L605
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
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-24], rax
  jmp .L604
  .L605:
  cmp qword ptr [rbp-40], 19
  jne .L607
  .L605x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, rbx
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountList
  .L607:
  cmp qword ptr [rbp-40], 18
  jne .L609
  .L607x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-128], rax
  mov rdi, rbx
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountVar
  mov qword ptr [rbp-136], rax
  mov rdi, rbx
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountAltM
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov qword ptr [rbp-144], 0
  call rt_add
  mov qword ptr [rbp-152], rax
  mov rdi, rbx
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountAltM
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  mov qword ptr [rbp-160], 0
  call rt_add
  mov qword ptr [rbp-168], rax
  mov rdi, rbx
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountAltM
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L609:
  cmp qword ptr [rbp-40], 17
  jne .L611
  .L609x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-208], rax
  mov rdi, rbx
  mov rsi, [rbp-200]
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountVar
  mov qword ptr [rbp-216], rax
  mov rdi, rbx
  mov rsi, [rbp-208]
  mov qword ptr [rbp-208], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountAlts
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L611:
  cmp qword ptr [rbp-40], 16
  jne .L613
  .L611x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-248], rax
  mov rdi, rbx
  mov rsi, [rbp-232]
  mov qword ptr [rbp-232], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountVar
  mov qword ptr [rbp-256], rax
  mov rdi, rbx
  mov rsi, [rbp-240]
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountVar
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rsi, rax
  mov qword ptr [rbp-264], 0
  call rt_add
  mov qword ptr [rbp-272], rax
  mov rdi, rbx
  mov rsi, [rbp-248]
  mov qword ptr [rbp-248], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountVar
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L613:
  cmp qword ptr [rbp-40], 14
  jne .L615
  .L613x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-304], rax
  mov rdi, rbx
  mov rsi, [rbp-296]
  mov qword ptr [rbp-296], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountVar
  mov qword ptr [rbp-312], rax
  mov rdi, rbx
  mov rsi, [rbp-304]
  mov qword ptr [rbp-304], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountVar
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L615:
  cmp qword ptr [rbp-40], 13
  jne .L617
  .L615x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-24], rax
  jmp .L604
  .L617:
  cmp qword ptr [rbp-40], 12
  jne .L619
  .L617x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-368], rax
  mov rdi, rbx
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountVar
  mov qword ptr [rbp-376], rax
  mov rdi, rbx
  mov rsi, [rbp-368]
  mov qword ptr [rbp-368], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountVar
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L619:
  cmp qword ptr [rbp-40], 7
  jne .L621
  .L619x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-24], rax
  jmp .L604
  .L621:
  cmp qword ptr [rbp-40], 6
  jne .L623
  .L621x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-424], rax
  mov rdi, rbx
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountList
  .L623:
  cmp qword ptr [rbp-40], 4
  jne .L625
  .L623x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rdi, rbx
  mov rsi, [rbp-432]
  mov qword ptr [rbp-432], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountVar
  mov qword ptr [rbp-464], rax
  mov rdi, rbx
  mov rsi, [rbp-448]
  mov qword ptr [rbp-448], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountFields
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L625:
  cmp qword ptr [rbp-40], 3
  jne .L627
  .L625x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, [rbp-480]
  mov qword ptr [rbp-24], rax
  jmp .L604
  .L627:
  cmp qword ptr [rbp-40], 2
  jne .L629
  .L627x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-536], rax
  mov rdi, rbx
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountList
  .L629:
  cmp qword ptr [rbp-40], 15
  jne .L631
  .L629x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-24], rax
  jmp .L604
  .L631:
  cmp qword ptr [rbp-40], 0
  jne .L633
  .L631x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rbp-560], 0
  mov rax, [rdx]
  mov qword ptr [rbp-568], rax
  mov r11, rbx
  mov rdi, rax
  mov qword ptr [rbp-568], 0
  mov rsi, r11
  call rt_eq_int
  jmp .L634
  .L633:
  mov rax, 0
  .L634:
  .L632:
  .L630:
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
  .L608:
  .L606:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountList
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountList:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L635:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L636
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountVar
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountList
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L636:
  cmp qword ptr [rbp-40], 0
  jne .L638
  .L636x:
  mov rax, 0
  jmp .L639
  .L638:
  call rt_trap_impossible
  .L639:
  .L637:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountFields
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountFields:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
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
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountVar
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountFields
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L641:
  cmp qword ptr [rbp-40], 0
  jne .L643
  .L641x:
  mov rax, 0
  jmp .L644
  .L643:
  call rt_trap_impossible
  .L644:
  .L642:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountAlts
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountAlts:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L645:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L646
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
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
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountVar
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountAlts
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L646:
  cmp qword ptr [rbp-40], 0
  jne .L648
  .L646x:
  mov rax, 0
  jmp .L649
  .L648:
  call rt_trap_impossible
  .L649:
  .L647:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountAltM
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountAltM:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L650:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L651
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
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
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountVar
  .L651:
  cmp qword ptr [rbp-40], 0
  jne .L653
  .L651x:
  mov rax, 0
  jmp .L654
  .L653:
  call rt_trap_impossible
  .L654:
  .L652:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobal
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobal:
  push rbp
  mov rbp, rsp
  sub rsp, 560
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L655:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 20
  jne .L656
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
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-24], rax
  jmp .L655
  .L656:
  cmp qword ptr [rbp-40], 19
  jne .L658
  .L656x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobalList
  .L658:
  cmp qword ptr [rbp-40], 18
  jne .L660
  .L658x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobal
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobalAltM
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov qword ptr [rbp-144], 0
  call rt_add
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobalAltM
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  mov qword ptr [rbp-160], 0
  call rt_add
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobalAltM
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L660:
  cmp qword ptr [rbp-40], 17
  jne .L662
  .L660x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-200]
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobal
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-208]
  mov qword ptr [rbp-208], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobalAlts
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L662:
  cmp qword ptr [rbp-40], 16
  jne .L664
  .L662x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-232]
  mov qword ptr [rbp-232], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobal
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-240]
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobal
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rsi, rax
  mov qword ptr [rbp-264], 0
  call rt_add
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-248]
  mov qword ptr [rbp-248], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobal
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L664:
  cmp qword ptr [rbp-40], 14
  jne .L666
  .L664x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-296]
  mov qword ptr [rbp-296], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobal
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-304]
  mov qword ptr [rbp-304], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobal
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L666:
  cmp qword ptr [rbp-40], 13
  jne .L668
  .L666x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-24], rax
  jmp .L655
  .L668:
  cmp qword ptr [rbp-40], 12
  jne .L670
  .L668x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobal
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-368]
  mov qword ptr [rbp-368], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobal
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L670:
  cmp qword ptr [rbp-40], 7
  jne .L672
  .L670x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-24], rax
  jmp .L655
  .L672:
  cmp qword ptr [rbp-40], 6
  jne .L674
  .L672x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobalList
  .L674:
  cmp qword ptr [rbp-40], 4
  jne .L676
  .L674x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-16]
  mov rsi, [rbp-432]
  mov qword ptr [rbp-432], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobal
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-448]
  mov qword ptr [rbp-448], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobalFields
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L676:
  cmp qword ptr [rbp-40], 3
  jne .L678
  .L676x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-24], rax
  jmp .L655
  .L678:
  cmp qword ptr [rbp-40], 2
  jne .L680
  .L678x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobalList
  .L680:
  cmp qword ptr [rbp-40], 15
  jne .L682
  .L680x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-24], rax
  jmp .L655
  .L682:
  cmp qword ptr [rbp-40], 1
  jne .L684
  .L682x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-552], rax
  mov rdi, rax
  mov qword ptr [rbp-552], 0
  mov rsi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call rt_str_eq
  jmp .L685
  .L684:
  mov rax, 0
  .L685:
  .L683:
  .L681:
  .L679:
  .L677:
  .L675:
  .L673:
  .L671:
  .L669:
  .L667:
  .L665:
  .L663:
  .L661:
  .L659:
  .L657:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobalList
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobalList:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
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
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobal
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobalList
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L687:
  cmp qword ptr [rbp-40], 0
  jne .L689
  .L687x:
  mov rax, 0
  jmp .L690
  .L689:
  call rt_trap_impossible
  .L690:
  .L688:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobalFields
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobalFields:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L691:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L692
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
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobal
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobalFields
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L692:
  cmp qword ptr [rbp-40], 0
  jne .L694
  .L692x:
  mov rax, 0
  jmp .L695
  .L694:
  call rt_trap_impossible
  .L695:
  .L693:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobalAlts
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobalAlts:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L696:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L697
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobal
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobalAlts
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L697:
  cmp qword ptr [rbp-40], 0
  jne .L699
  .L697x:
  mov rax, 0
  jmp .L700
  .L699:
  call rt_trap_impossible
  .L700:
  .L698:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobalAltM
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobalAltM:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L701:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L702
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobal
  .L702:
  cmp qword ptr [rbp-40], 0
  jne .L704
  .L702x:
  mov rax, 0
  jmp .L705
  .L704:
  call rt_trap_impossible
  .L705:
  .L703:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrPlanOf
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrPlanOf:
  push rbp
  mov rbp, rsp
  sub rsp, 720
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L706:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L707
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 13
  jne .L709
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov rdx, [rbp-104]
  mov rax, [rdx+24]
  mov qword ptr [rbp-136], rax
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 16
  jne .L711
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-144]
  mov rax, [rdx+16]
  mov rdx, [rbp-144]
  mov rax, [rdx+24]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 6
  jne .L713
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-184]
  mov rax, [rdx+16]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 0
  jne .L715
  mov rdx, [rbp-216]
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  cmp qword ptr [rbp-248], 52
  jne .L717
  mov rax, [rbp-208]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 1
  jne .L719
  mov rdx, [rbp-256]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-256]
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  cmp qword ptr [rbp-296], 0
  jne .L721
  mov rdx, [rbp-288]
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  cmp qword ptr [rbp-320], 1
  jne .L723
  mov rdx, [rbp-312]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-312]
  mov rax, [rdx+16]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  cmp qword ptr [rbp-352], 8
  jne .L725
  mov rdx, [rbp-344]
  mov rax, [rdx+8]
  test rax, rax
  jne .L727
  mov rdx, [rbp-336]
  mov rax, [rdx]
  mov qword ptr [rbp-376], rax
  cmp qword ptr [rbp-376], 0
  jne .L729
  mov rdi, [rbp-40]
  mov rsi, [rbp-176]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSelfArgs
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-392], rax
  cmp qword ptr [rbp-392], 1
  jne .L731
  mov rdx, [rbp-384]
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-120]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_runtimeBindersOf
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-400]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-416], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-424]
  mov rsi, rax
  call rt_neq_int
  test rax, rax
  je .L733
  lea rax, [rip + rt_zero_ctor]
  jmp .L734
  .L733:
  mov rdi, [rbp-408]
  mov rsi, [rbp-400]
  mov rdx, 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCounterIdx
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-448], rax
  cmp qword ptr [rbp-448], 1
  jne .L735
  mov rdx, [rbp-440]
  mov rax, [rdx+8]
  mov qword ptr [rbp-456], rax
  mov rdi, rax
  mov rsi, [rbp-408]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrNthBinder
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-472], rax
  cmp qword ptr [rbp-472], 1
  jne .L737
  mov rdx, [rbp-464]
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-496]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L739
  mov rax, [rbp-480]
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-528]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountVar
  mov qword ptr [rbp-544], rax
  mov rax, 3
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-544]
  mov rsi, rax
  call rt_eq_int
  jmp .L740
  .L739:
  mov rax, 0
  .L740:
  test rax, rax
  je .L741
  .L740x:
  mov rdi, [rbp-40]
  mov rsi, [rbp-136]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobal
  mov qword ptr [rbp-560], rax
  mov rax, 1
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-560]
  mov rsi, rax
  call rt_eq_int
  jmp .L742
  .L741:
  mov rax, 0
  .L742:
  test rax, rax
  je .L743
  .L742x:
  mov rax, [rbp-480]
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-584]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrSubKs
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-616], rax
  cmp qword ptr [rbp-616], 1
  jne .L745
  mov rdx, [rbp-608]
  mov rax, [rdx+8]
  mov qword ptr [rbp-624], rax
  mov rdx, [rbp-608]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-648], rax
  cmp qword ptr [rbp-648], 0
  jne .L747
  mov rax, [rbp-624]
  cmp rax, 1
  jle .L749
  mov rax, [rbp-40]
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-696], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-656]
  mov rdx, [rbp-704]
  mov qword ptr [rdx], rax
  mov rax, [rbp-664]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-688]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-696]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-712], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-712]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L750
  .L749:
  lea rax, [rip + rt_zero_ctor]
  .L750:
  jmp .L748
  .L747:
  lea rax, [rip + rt_zero_ctor]
  .L748:
  jmp .L746
  .L745:
  lea rax, [rip + rt_zero_ctor]
  .L746:
  jmp .L744
  .L743:
  lea rax, [rip + rt_zero_ctor]
  .L744:
  jmp .L738
  .L737:
  cmp qword ptr [rbp-472], 0
  jne .L751
  .L737x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L752
  .L751:
  call rt_trap_impossible
  .L752:
  .L738:
  jmp .L736
  .L735:
  cmp qword ptr [rbp-448], 0
  jne .L753
  .L735x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L754
  .L753:
  call rt_trap_impossible
  .L754:
  .L736:
  .L734:
  jmp .L732
  .L731:
  cmp qword ptr [rbp-392], 0
  jne .L755
  .L731x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L756
  .L755:
  call rt_trap_impossible
  .L756:
  .L732:
  jmp .L730
  .L729:
  lea rax, [rip + rt_zero_ctor]
  .L730:
  jmp .L728
  .L727:
  lea rax, [rip + rt_zero_ctor]
  .L728:
  jmp .L726
  .L725:
  lea rax, [rip + rt_zero_ctor]
  .L726:
  jmp .L724
  .L723:
  lea rax, [rip + rt_zero_ctor]
  .L724:
  jmp .L722
  .L721:
  lea rax, [rip + rt_zero_ctor]
  .L722:
  jmp .L720
  .L719:
  lea rax, [rip + rt_zero_ctor]
  .L720:
  jmp .L718
  .L717:
  lea rax, [rip + rt_zero_ctor]
  .L718:
  jmp .L716
  .L715:
  lea rax, [rip + rt_zero_ctor]
  .L716:
  jmp .L714
  .L713:
  lea rax, [rip + rt_zero_ctor]
  .L714:
  jmp .L712
  .L711:
  lea rax, [rip + rt_zero_ctor]
  .L712:
  jmp .L710
  .L709:
  lea rax, [rip + rt_zero_ctor]
  .L710:
  jmp .L708
  .L707:
  call rt_trap_impossible
  .L708:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_firstLsrPlan
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_firstLsrPlan:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L757:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L758
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrPlanOf
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L760
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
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
  jmp .L761
  .L760:
  cmp qword ptr [rbp-64], 0
  jne .L762
  .L760x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L757
  .L762:
  call rt_trap_impossible
  .L763:
  .L761:
  jmp .L759
  .L758:
  cmp qword ptr [rbp-32], 0
  jne .L764
  .L758x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L765
  .L764:
  call rt_trap_impossible
  .L765:
  .L759:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindEither
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindEither:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L766:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L767
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L769
  lea rax, [rip + rt_zero_ctor]
  jmp .L770
  .L769:
  cmp qword ptr [rbp-64], 1
  jne .L771
  .L769x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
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
  jmp .L772
  .L771:
  call rt_trap_impossible
  .L772:
  .L770:
  jmp .L768
  .L767:
  cmp qword ptr [rbp-48], 1
  jne .L773
  .L767x:
  mov rdx, [rbp-40]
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
  jmp .L774
  .L773:
  call rt_trap_impossible
  .L774:
  .L768:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindCallArgs
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindCallArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L775:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 14
  jne .L776
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_flattenApp
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L778
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-16]
  call rt_str_eq
  test rax, rax
  je .L780
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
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
  jmp .L781
  .L780:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindChildCall
  .L781:
  jmp .L779
  .L778:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindChildCall
  .L779:
  jmp .L777
  .L776:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindChildCall
  .L777:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindChildCall
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindChildCall:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 592
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L782:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 20
  jne .L783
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
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindCallArgs
  .L783:
  cmp rbx, 19
  jne .L785
  .L783x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindInList
  .L785:
  cmp rbx, 18
  jne .L787
  .L785x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rcx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindFirstAlt
  .L787:
  cmp rbx, 17
  jne .L789
  .L787x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindCallArgs
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindInAlts
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindEither
  .L789:
  cmp rbx, 16
  jne .L791
  .L789x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-240], rax
  lea rax, [rip + rt_zero_ctor]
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
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindFirst
  .L791:
  cmp rbx, 14
  jne .L793
  .L791x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-328], rax
  mov rdi, rax
  mov rsi, [rbp-312]
  mov qword ptr [rbp-312], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindCallArgs
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-320]
  mov qword ptr [rbp-320], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindCallArgs
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rsi, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindEither
  .L793:
  cmp rbx, 13
  jne .L795
  .L793x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindCallArgs
  .L795:
  cmp rbx, 12
  jne .L797
  .L795x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-400], rax
  mov rdi, rax
  mov rsi, [rbp-384]
  mov qword ptr [rbp-384], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindCallArgs
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-392]
  mov qword ptr [rbp-392], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindCallArgs
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rsi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindEither
  .L797:
  cmp rbx, 7
  jne .L799
  .L797x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindCallArgs
  .L799:
  cmp rbx, 6
  jne .L801
  .L799x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindInList
  .L801:
  cmp rbx, 4
  jne .L803
  .L801x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, [rbp-16]
  mov qword ptr [rbp-496], rax
  mov rdi, rax
  mov rsi, [rbp-464]
  mov qword ptr [rbp-464], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindCallArgs
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-480]
  mov qword ptr [rbp-480], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindInFields
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rsi, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindEither
  .L803:
  cmp rbx, 3
  jne .L805
  .L803x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-520]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindCallArgs
  .L805:
  cmp rbx, 2
  jne .L807
  .L805x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindInList
  .L807:
  cmp rbx, 15
  jne .L809
  .L807x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindCallArgs
  .L809:
  lea rax, [rip + rt_zero_ctor]
  .L810:
  .L808:
  .L806:
  .L804:
  .L802:
  .L800:
  .L798:
  .L796:
  .L794:
  .L792:
  .L790:
  .L788:
  .L786:
  .L784:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindFirst
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindFirst:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L811:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L812
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindCallArgs
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L814
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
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
  jmp .L815
  .L814:
  cmp qword ptr [rbp-72], 0
  jne .L816
  .L814x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L811
  .L816:
  call rt_trap_impossible
  .L817:
  .L815:
  jmp .L813
  .L812:
  cmp qword ptr [rbp-40], 0
  jne .L818
  .L812x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L819
  .L818:
  call rt_trap_impossible
  .L819:
  .L813:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindFirstAlt
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindFirstAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L820:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindCallArgs
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L821
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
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
  jmp .L822
  .L821:
  cmp qword ptr [rbp-64], 0
  jne .L823
  .L821x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindAlt
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L825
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
  jmp .L826
  .L825:
  cmp qword ptr [rbp-104], 0
  jne .L827
  .L825x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindAlt
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L829
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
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
  jmp .L830
  .L829:
  cmp qword ptr [rbp-144], 0
  jne .L831
  .L829x:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindAlt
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
  call rt_trap_impossible
  .L824:
  .L822:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindAlt
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L833:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L834
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindCallArgs
  .L834:
  cmp qword ptr [rbp-40], 0
  jne .L836
  .L834x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L837
  .L836:
  call rt_trap_impossible
  .L837:
  .L835:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindInList
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindInList:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L838:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L839
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindCallArgs
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L841
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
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
  jmp .L842
  .L841:
  cmp qword ptr [rbp-72], 0
  jne .L843
  .L841x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L838
  .L843:
  call rt_trap_impossible
  .L844:
  .L842:
  jmp .L840
  .L839:
  cmp qword ptr [rbp-40], 0
  jne .L845
  .L839x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L846
  .L845:
  call rt_trap_impossible
  .L846:
  .L840:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindInFields
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindInFields:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L847:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L848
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
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindCallArgs
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L850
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
  jmp .L851
  .L850:
  cmp qword ptr [rbp-88], 0
  jne .L852
  .L850x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L847
  .L852:
  call rt_trap_impossible
  .L853:
  .L851:
  jmp .L849
  .L848:
  cmp qword ptr [rbp-40], 0
  jne .L854
  .L848x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L855
  .L854:
  call rt_trap_impossible
  .L855:
  .L849:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindInAlts
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindInAlts:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L856:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L857
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindCallArgs
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L859
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L860
  .L859:
  cmp qword ptr [rbp-96], 0
  jne .L861
  .L859x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L856
  .L861:
  call rt_trap_impossible
  .L862:
  .L860:
  jmp .L858
  .L857:
  cmp qword ptr [rbp-40], 0
  jne .L863
  .L857x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L864
  .L863:
  call rt_trap_impossible
  .L864:
  .L858:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCallerArgs
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCallerArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L865:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobal
  mov qword ptr [rbp-56], rax
  mov rax, 1
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_neq_int
  test rax, rax
  je .L866
  lea rax, [rip + rt_zero_ctor]
  jmp .L867
  .L866:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFindCallArgs
  .L867:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFuelOf
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFuelOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L868:
  mov rax, 64
  mov qword ptr [rbp-24], rax
  mov rax, 8
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irSize
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_mul
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam890
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam890:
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
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRwAlt
vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRwAlt:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  mov rcx, r8
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRwAlt
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam927
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam927:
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
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam928
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam928:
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
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam929
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam929:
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
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam930
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam930:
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
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam931
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam931:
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
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam932
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam932:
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
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam933
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam933:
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
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam950
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam950:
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
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam951
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam951:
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
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam952
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam952:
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
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam953
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam953:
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
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam954
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam954:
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
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam955
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam955:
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
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam956
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam956:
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
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam957
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam957:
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
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam960
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam960:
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
  mov rax, rsi
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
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
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam965
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam965:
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
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw:
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 3040
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-3040], 0
  mov qword ptr [rbp-3008], 0
  mov qword ptr [rbp-3000], 0
  mov qword ptr [rbp-2832], 0
  mov qword ptr [rbp-2824], 0
  mov qword ptr [rbp-2704], 0
  mov qword ptr [rbp-2696], 0
  mov qword ptr [rbp-2144], 0
  mov qword ptr [rbp-2112], 0
  mov qword ptr [rbp-1424], 0
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rbp-1384], 0
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rbp-1256], 0
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rbp-984], 0
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-856], 0
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov r12, rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L869:
  test r13, r13
  jg .L870
  .L869x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L871
  .L870:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r14, rax
  cmp r14, 11
  jne .L872
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L873
  .L872:
  cmp r14, 10
  jne .L874
  .L872x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L875
  .L874:
  cmp r14, 9
  jne .L876
  .L874x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L877
  .L876:
  cmp r14, 8
  jne .L878
  .L876x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L879
  .L878:
  cmp r14, 5
  jne .L880
  .L878x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L881
  .L880:
  cmp r14, 1
  jne .L882
  .L880x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L883
  .L882:
  test r14, r14
  jne .L884
  .L882x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L885
  .L884:
  cmp r14, 20
  jne .L886
  .L884x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-184], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-192], rax
  mov r11, r12
  mov r10, rbx
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-192]
  mov rsi, r11
  mov rdx, r10
  mov rcx, rax
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov qword ptr [rbp-224], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  jmp .L887
  .L886:
  cmp r14, 19
  jne .L888
  .L886x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-248], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam890]
  mov rdx, [rbp-248]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], 1
  mov rax, r13
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, r12
  mov rdx, [rbp-248]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-248]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rsi, rax
  mov qword ptr [rbp-264], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  jmp .L889
  .L888:
  cmp r14, 18
  jne .L891
  .L888x:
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
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-328], rax
  mov r11, r12
  mov r10, rbx
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-328]
  mov rsi, r11
  mov rdx, r10
  mov rcx, rax
  mov qword ptr [rbp-352], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-368], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-376], rax
  mov r11, r12
  mov r10, rbx
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-376]
  mov rsi, r11
  mov rdx, r10
  mov rcx, rax
  mov qword ptr [rbp-400], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRwAltM
  mov qword ptr [rbp-408], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-416], rax
  mov r11, r12
  mov r10, rbx
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-416]
  mov rsi, r11
  mov rdx, r10
  mov rcx, rax
  mov qword ptr [rbp-440], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRwAltM
  mov qword ptr [rbp-448], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-456], rax
  mov r11, r12
  mov r10, rbx
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-456]
  mov rsi, r11
  mov rdx, r10
  mov rcx, rax
  mov qword ptr [rbp-480], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRwAltM
  mov qword ptr [rbp-488], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-496], 0
  jmp .L892
  .L891:
  cmp r14, 17
  jne .L893
  .L891x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-512], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-544], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-552], rax
  mov r11, r12
  mov r10, rbx
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-552]
  mov rsi, r11
  mov rdx, r10
  mov rcx, rax
  mov qword ptr [rbp-576], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov qword ptr [rbp-584], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRwAlt_4]
  mov qword ptr [rbp-592], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-600], rax
  mov qword ptr [rbp-608], r12
  mov qword ptr [rbp-616], rbx
  mov rax, [rbp-592]
  mov rax, [rax+8]
  cmp rax, 3
  jne .L895
  mov rsi, [rbp-600]
  mov rdx, r12
  mov rcx, rbx
  mov rdi, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov r11, [rdi]
  call r11
  jmp .L896
  .L895:
  sub rsp, 8
  mov rax, [rbp-616]
  push rax
  mov rax, [rbp-608]
  push rax
  mov rax, [rbp-600]
  push rax
  mov rdx, rsp
  mov rsi, 3
  mov rdi, [rbp-592]
  call rt_apply
  add rsp, 32
  .L896:
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rsi, rax
  mov qword ptr [rbp-632], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-640], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, [rbp-648]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, [rbp-648]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rdx, [rbp-648]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-648], 0
  jmp .L894
  .L893:
  cmp r14, 16
  jne .L897
  .L893x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-656], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-664], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-672], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-680], rax
  mov r11, r12
  mov r10, rbx
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-680]
  mov rsi, r11
  mov rdx, r10
  mov rcx, rax
  mov qword ptr [rbp-704], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov qword ptr [rbp-712], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-720], rax
  mov r11, r12
  mov r10, rbx
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-744], rax
  mov rdi, [rbp-720]
  mov rsi, r11
  mov rdx, r10
  mov rcx, rax
  mov qword ptr [rbp-744], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov qword ptr [rbp-752], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-760], rax
  mov r11, r12
  mov r10, rbx
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-784], rax
  mov rdi, [rbp-760]
  mov rsi, r11
  mov rdx, r10
  mov rcx, rax
  mov qword ptr [rbp-784], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov qword ptr [rbp-792], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rdx, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rdx, [rbp-800]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rdx, [rbp-800]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-800], 0
  jmp .L898
  .L897:
  cmp r14, 14
  jne .L899
  .L897x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-808], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-816], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-832], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-840], rax
  mov r11, r12
  mov r10, rbx
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-864], rax
  mov rdi, [rbp-840]
  mov rsi, r11
  mov rdx, r10
  mov rcx, rax
  mov qword ptr [rbp-864], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov qword ptr [rbp-872], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-880], rax
  mov r11, r12
  mov r10, rbx
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-904], rax
  mov rdi, [rbp-880]
  mov rsi, r11
  mov rdx, r10
  mov rcx, rax
  mov qword ptr [rbp-904], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov qword ptr [rbp-912], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rdx, [rbp-920]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rdx, [rbp-920]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov rdx, [rbp-920]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-920], 0
  jmp .L900
  .L899:
  cmp r14, 13
  jne .L901
  .L899x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-928], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-936], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov qword ptr [rbp-960], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-968], rax
  mov r11, r12
  mov r10, rbx
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-992], rax
  mov rdi, [rbp-968]
  mov rsi, r11
  mov rdx, r10
  mov rcx, rax
  mov qword ptr [rbp-992], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov qword ptr [rbp-1000], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1008], 0
  jmp .L902
  .L901:
  cmp r14, 12
  jne .L903
  .L901x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1016], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1024], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1040], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-1048], rax
  mov r11, r12
  mov r10, rbx
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rbp-1072], rax
  mov rdi, [rbp-1048]
  mov rsi, r11
  mov rdx, r10
  mov rcx, rax
  mov qword ptr [rbp-1072], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov qword ptr [rbp-1080], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-1088], rax
  mov r11, r12
  mov r10, rbx
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1112], rax
  mov rdi, [rbp-1088]
  mov rsi, r11
  mov rdx, r10
  mov rcx, rax
  mov qword ptr [rbp-1112], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov qword ptr [rbp-1120], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1128], 0
  jmp .L904
  .L903:
  cmp r14, 7
  jne .L905
  .L903x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1136], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1144], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rbp-1168], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-1176], rax
  mov r11, r12
  mov r10, rbx
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rbp-1200], rax
  mov rdi, [rbp-1176]
  mov rsi, r11
  mov rdx, r10
  mov rcx, rax
  mov qword ptr [rbp-1200], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov qword ptr [rbp-1208], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1216], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1216], 0
  jmp .L906
  .L905:
  cmp r14, 6
  jne .L907
  .L905x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1224], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1232], rax
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1248], rax
  cmp qword ptr [rbp-1248], 0
  jne .L909
  mov rdx, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-1272], rax
  cmp qword ptr [rbp-1272], 52
  jne .L911
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1288], rax
  cmp qword ptr [rbp-1288], 1
  jne .L913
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
  cmp qword ptr [rbp-1320], 0
  jne .L915
  mov rdx, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1328], rax
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1344], rax
  cmp qword ptr [rbp-1344], 1
  jne .L917
  mov rdx, [rbp-1336]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1352], rax
  mov rdx, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1360], rax
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rbp-1368], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1376], rax
  cmp qword ptr [rbp-1376], 8
  jne .L919
  mov rdx, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov rax, [rdx+8]
  test rax, rax
  jne .L921
  mov rax, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1400], rax
  cmp qword ptr [rbp-1400], 0
  jne .L923
  mov rax, [rbp-1328]
  mov qword ptr [rbp-1408], rax
  mov rdx, rax
  mov qword ptr [rbp-1408], 0
  mov rax, [rdx]
  mov qword ptr [rbp-1416], rax
  mov r11, r12
  mov rdi, rax
  mov qword ptr [rbp-1416], 0
  mov rsi, r11
  call rt_eq_int
  test rax, rax
  je .L925
  call rt_alloc16
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rdx], 52
  mov rax, rdx
  mov qword ptr [rbp-1432], 0
  mov qword ptr [rbp-1440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov rdx, [rbp-1448]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1448], 0
  mov qword ptr [rbp-1456], rax
  mov rax, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rbp-1464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1472], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1472], 0
  mov qword ptr [rbp-1480], rax
  mov rax, 0
  sub rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1488], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1496], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-1488]
  mov rdx, [rbp-1496]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1496], 0
  mov qword ptr [rbp-1504], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1512], rax
  call rt_alloc32
  mov qword ptr [rbp-1520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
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
  mov qword ptr [rbp-1528], rax
  call rt_alloc32
  mov qword ptr [rbp-1536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov rdx, [rbp-1536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  mov rdx, [rbp-1536]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1536], 0
  mov qword ptr [rbp-1544], rax
  call rt_alloc32
  mov qword ptr [rbp-1552], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov rdx, [rbp-1552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1544]
  mov qword ptr [rbp-1544], 0
  mov rdx, [rbp-1552]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1552], 0
  jmp .L926
  .L925:
  call rt_alloc16
  mov qword ptr [rbp-1560], rax
  mov rdx, rax
  mov qword ptr [rdx], 52
  mov rax, rdx
  mov qword ptr [rbp-1560], 0
  mov qword ptr [rbp-1568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1576], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  mov rdx, [rbp-1576]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1576], 0
  mov qword ptr [rbp-1584], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1592], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam927]
  mov rdx, [rbp-1592]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1592]
  mov qword ptr [rdx+8], 1
  mov rax, r13
  mov rdx, [rbp-1592]
  mov qword ptr [rdx+16], rax
  mov rax, r12
  mov rdx, [rbp-1592]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-1592]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1592], 0
  mov qword ptr [rbp-1600], rax
  mov rax, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rbp-1608], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1616], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  mov rdx, [rbp-1616]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1616], 0
  mov qword ptr [rbp-1624], rax
  mov rax, 0
  mov qword ptr [rbp-1632], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1640], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-1632]
  mov rdx, [rbp-1640]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1640], 0
  mov qword ptr [rbp-1648], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1656], rax
  call rt_alloc32
  mov qword ptr [rbp-1664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1648]
  mov qword ptr [rbp-1648], 0
  mov rdx, [rbp-1664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov rdx, [rbp-1664]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1664], 0
  mov qword ptr [rbp-1672], rax
  call rt_alloc32
  mov qword ptr [rbp-1680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1624]
  mov qword ptr [rbp-1624], 0
  mov rdx, [rbp-1680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1672]
  mov qword ptr [rbp-1672], 0
  mov rdx, [rbp-1680]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1680], 0
  mov qword ptr [rbp-1688], rax
  mov rdi, [rbp-1600]
  mov qword ptr [rbp-1600], 0
  mov rsi, rax
  mov qword ptr [rbp-1688], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1696], rax
  call rt_alloc32
  mov qword ptr [rbp-1704], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1584]
  mov qword ptr [rbp-1584], 0
  mov rdx, [rbp-1704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1696]
  mov qword ptr [rbp-1696], 0
  mov rdx, [rbp-1704]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L926:
  jmp .L924
  .L923:
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1712], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1720], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam928]
  mov rdx, [rbp-1720]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1720]
  mov qword ptr [rdx+8], 1
  mov rax, r13
  mov rdx, [rbp-1720]
  mov qword ptr [rdx+16], rax
  mov rax, r12
  mov rdx, [rbp-1720]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-1720]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1720], 0
  mov qword ptr [rbp-1728], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-1736], rax
  mov rdi, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  mov rsi, rax
  mov qword ptr [rbp-1736], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1744], rax
  call rt_alloc32
  mov qword ptr [rbp-1752], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  mov rdx, [rbp-1752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1744]
  mov qword ptr [rbp-1744], 0
  mov rdx, [rbp-1752]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L924:
  jmp .L922
  .L921:
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1760], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1768], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam929]
  mov rdx, [rbp-1768]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1768]
  mov qword ptr [rdx+8], 1
  mov rax, r13
  mov rdx, [rbp-1768]
  mov qword ptr [rdx+16], rax
  mov rax, r12
  mov rdx, [rbp-1768]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-1768]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1768], 0
  mov qword ptr [rbp-1776], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-1784], rax
  mov rdi, [rbp-1776]
  mov qword ptr [rbp-1776], 0
  mov rsi, rax
  mov qword ptr [rbp-1784], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1792], rax
  call rt_alloc32
  mov qword ptr [rbp-1800], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  mov rdx, [rbp-1800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1792]
  mov qword ptr [rbp-1792], 0
  mov rdx, [rbp-1800]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L922:
  jmp .L920
  .L919:
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1808], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1816], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam930]
  mov rdx, [rbp-1816]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1816]
  mov qword ptr [rdx+8], 1
  mov rax, r13
  mov rdx, [rbp-1816]
  mov qword ptr [rdx+16], rax
  mov rax, r12
  mov rdx, [rbp-1816]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-1816]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1816], 0
  mov qword ptr [rbp-1824], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-1832], rax
  mov rdi, [rbp-1824]
  mov qword ptr [rbp-1824], 0
  mov rsi, rax
  mov qword ptr [rbp-1832], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1840], rax
  call rt_alloc32
  mov qword ptr [rbp-1848], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1808]
  mov qword ptr [rbp-1808], 0
  mov rdx, [rbp-1848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1840]
  mov qword ptr [rbp-1840], 0
  mov rdx, [rbp-1848]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L920:
  jmp .L918
  .L917:
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1856], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1864], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam931]
  mov rdx, [rbp-1864]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1864]
  mov qword ptr [rdx+8], 1
  mov rax, r13
  mov rdx, [rbp-1864]
  mov qword ptr [rdx+16], rax
  mov rax, r12
  mov rdx, [rbp-1864]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-1864]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1864], 0
  mov qword ptr [rbp-1872], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-1880], rax
  mov rdi, [rbp-1872]
  mov qword ptr [rbp-1872], 0
  mov rsi, rax
  mov qword ptr [rbp-1880], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1888], rax
  call rt_alloc32
  mov qword ptr [rbp-1896], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1856]
  mov qword ptr [rbp-1856], 0
  mov rdx, [rbp-1896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1888]
  mov qword ptr [rbp-1888], 0
  mov rdx, [rbp-1896]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L918:
  jmp .L916
  .L915:
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1904], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1912], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam932]
  mov rdx, [rbp-1912]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1912]
  mov qword ptr [rdx+8], 1
  mov rax, r13
  mov rdx, [rbp-1912]
  mov qword ptr [rdx+16], rax
  mov rax, r12
  mov rdx, [rbp-1912]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-1912]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1912], 0
  mov qword ptr [rbp-1920], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-1928], rax
  mov rdi, [rbp-1920]
  mov qword ptr [rbp-1920], 0
  mov rsi, rax
  mov qword ptr [rbp-1928], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1936], rax
  call rt_alloc32
  mov qword ptr [rbp-1944], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1904]
  mov qword ptr [rbp-1904], 0
  mov rdx, [rbp-1944]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  mov rdx, [rbp-1944]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L916:
  jmp .L914
  .L913:
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1952], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1960], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam933]
  mov rdx, [rbp-1960]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+8], 1
  mov rax, r13
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+16], rax
  mov rax, r12
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1960], 0
  mov qword ptr [rbp-1968], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-1976], rax
  mov rdi, [rbp-1968]
  mov qword ptr [rbp-1968], 0
  mov rsi, rax
  mov qword ptr [rbp-1976], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1984], rax
  call rt_alloc32
  mov qword ptr [rbp-1992], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1952]
  mov qword ptr [rbp-1952], 0
  mov rdx, [rbp-1992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1984]
  mov qword ptr [rbp-1984], 0
  mov rdx, [rbp-1992]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L914:
  jmp .L912
  .L911:
  cmp qword ptr [rbp-1272], 1
  jne .L934
  .L911x:
  mov rax, [rbp-1232]
  mov qword ptr [rbp-2000], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2008], rax
  cmp qword ptr [rbp-2008], 1
  jne .L936
  mov rdx, [rbp-2000]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2016], rax
  mov rdx, [rbp-2000]
  mov qword ptr [rbp-2000], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2024], rax
  mov rax, [rbp-2016]
  mov qword ptr [rbp-2016], 0
  mov qword ptr [rbp-2032], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2040], rax
  cmp qword ptr [rbp-2040], 0
  jne .L938
  mov rdx, [rbp-2032]
  mov qword ptr [rbp-2032], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2048], rax
  mov rax, [rbp-2024]
  mov qword ptr [rbp-2024], 0
  mov qword ptr [rbp-2056], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2064], rax
  cmp qword ptr [rbp-2064], 1
  jne .L940
  mov rdx, [rbp-2056]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2072], rax
  mov rdx, [rbp-2056]
  mov qword ptr [rbp-2056], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2080], rax
  mov rax, [rbp-2072]
  mov qword ptr [rbp-2072], 0
  mov qword ptr [rbp-2088], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2096], rax
  cmp qword ptr [rbp-2096], 8
  jne .L942
  mov rdx, [rbp-2088]
  mov qword ptr [rbp-2088], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2104], rax
  mov rax, [rbp-2080]
  mov qword ptr [rbp-2080], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2120], rax
  cmp qword ptr [rbp-2120], 0
  jne .L944
  mov rax, [rbp-2048]
  mov qword ptr [rbp-2128], rax
  mov rdx, rax
  mov qword ptr [rbp-2128], 0
  mov rax, [rdx]
  mov qword ptr [rbp-2136], rax
  mov r11, r12
  mov rdi, rax
  mov qword ptr [rbp-2136], 0
  mov rsi, r11
  call rt_eq_int
  test rax, rax
  je .L946
  xor rax, rax
  mov r11, [rbp-2104]
  cmp r11, rbx
  sete al
  jmp .L947
  .L946:
  mov rax, 0
  .L947:
  test rax, rax
  je .L948
  .L947x:
  mov rax, [rbp-2048]
  mov qword ptr [rbp-2048], 0
  mov qword ptr [rbp-2152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2152]
  mov qword ptr [rbp-2152], 0
  mov rdx, [rbp-2160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2160], 0
  jmp .L949
  .L948:
  call rt_alloc16
  mov qword ptr [rbp-2168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-2168], 0
  mov qword ptr [rbp-2176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2176]
  mov qword ptr [rbp-2176], 0
  mov rdx, [rbp-2184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2184], 0
  mov qword ptr [rbp-2192], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2200], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam950]
  mov rdx, [rbp-2200]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-2200]
  mov qword ptr [rdx+8], 1
  mov rax, r13
  mov rdx, [rbp-2200]
  mov qword ptr [rdx+16], rax
  mov rax, r12
  mov rdx, [rbp-2200]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-2200]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2200], 0
  mov qword ptr [rbp-2208], rax
  mov rax, [rbp-2048]
  mov qword ptr [rbp-2048], 0
  mov qword ptr [rbp-2216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2216]
  mov qword ptr [rbp-2216], 0
  mov rdx, [rbp-2224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2224], 0
  mov qword ptr [rbp-2232], rax
  mov rax, [rbp-2104]
  mov qword ptr [rbp-2240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2248], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-2240]
  mov rdx, [rbp-2248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2248], 0
  mov qword ptr [rbp-2256], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2264], rax
  call rt_alloc32
  mov qword ptr [rbp-2272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2256]
  mov qword ptr [rbp-2256], 0
  mov rdx, [rbp-2272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2264]
  mov qword ptr [rbp-2264], 0
  mov rdx, [rbp-2272]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2272], 0
  mov qword ptr [rbp-2280], rax
  call rt_alloc32
  mov qword ptr [rbp-2288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2232]
  mov qword ptr [rbp-2232], 0
  mov rdx, [rbp-2288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2280]
  mov qword ptr [rbp-2280], 0
  mov rdx, [rbp-2288]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2288], 0
  mov qword ptr [rbp-2296], rax
  mov rdi, [rbp-2208]
  mov qword ptr [rbp-2208], 0
  mov rsi, rax
  mov qword ptr [rbp-2296], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-2304], rax
  call rt_alloc32
  mov qword ptr [rbp-2312], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-2192]
  mov qword ptr [rbp-2192], 0
  mov rdx, [rbp-2312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2304]
  mov qword ptr [rbp-2304], 0
  mov rdx, [rbp-2312]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L949:
  jmp .L945
  .L944:
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-2320], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2328], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam951]
  mov rdx, [rbp-2328]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-2328]
  mov qword ptr [rdx+8], 1
  mov rax, r13
  mov rdx, [rbp-2328]
  mov qword ptr [rdx+16], rax
  mov rax, r12
  mov rdx, [rbp-2328]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-2328]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2328], 0
  mov qword ptr [rbp-2336], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-2344], rax
  mov rdi, [rbp-2336]
  mov qword ptr [rbp-2336], 0
  mov rsi, rax
  mov qword ptr [rbp-2344], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-2352], rax
  call rt_alloc32
  mov qword ptr [rbp-2360], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-2320]
  mov qword ptr [rbp-2320], 0
  mov rdx, [rbp-2360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2352]
  mov qword ptr [rbp-2352], 0
  mov rdx, [rbp-2360]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L945:
  jmp .L943
  .L942:
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-2368], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2376], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam952]
  mov rdx, [rbp-2376]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-2376]
  mov qword ptr [rdx+8], 1
  mov rax, r13
  mov rdx, [rbp-2376]
  mov qword ptr [rdx+16], rax
  mov rax, r12
  mov rdx, [rbp-2376]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-2376]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2376], 0
  mov qword ptr [rbp-2384], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-2392], rax
  mov rdi, [rbp-2384]
  mov qword ptr [rbp-2384], 0
  mov rsi, rax
  mov qword ptr [rbp-2392], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-2400], rax
  call rt_alloc32
  mov qword ptr [rbp-2408], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-2368]
  mov qword ptr [rbp-2368], 0
  mov rdx, [rbp-2408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2400]
  mov qword ptr [rbp-2400], 0
  mov rdx, [rbp-2408]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L943:
  jmp .L941
  .L940:
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-2416], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2424], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam953]
  mov rdx, [rbp-2424]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-2424]
  mov qword ptr [rdx+8], 1
  mov rax, r13
  mov rdx, [rbp-2424]
  mov qword ptr [rdx+16], rax
  mov rax, r12
  mov rdx, [rbp-2424]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-2424]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2424], 0
  mov qword ptr [rbp-2432], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-2440], rax
  mov rdi, [rbp-2432]
  mov qword ptr [rbp-2432], 0
  mov rsi, rax
  mov qword ptr [rbp-2440], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-2448], rax
  call rt_alloc32
  mov qword ptr [rbp-2456], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-2416]
  mov qword ptr [rbp-2416], 0
  mov rdx, [rbp-2456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2448]
  mov qword ptr [rbp-2448], 0
  mov rdx, [rbp-2456]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L941:
  jmp .L939
  .L938:
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-2464], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2472], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam954]
  mov rdx, [rbp-2472]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-2472]
  mov qword ptr [rdx+8], 1
  mov rax, r13
  mov rdx, [rbp-2472]
  mov qword ptr [rdx+16], rax
  mov rax, r12
  mov rdx, [rbp-2472]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-2472]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2472], 0
  mov qword ptr [rbp-2480], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-2488], rax
  mov rdi, [rbp-2480]
  mov qword ptr [rbp-2480], 0
  mov rsi, rax
  mov qword ptr [rbp-2488], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-2496], rax
  call rt_alloc32
  mov qword ptr [rbp-2504], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-2464]
  mov qword ptr [rbp-2464], 0
  mov rdx, [rbp-2504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2496]
  mov qword ptr [rbp-2496], 0
  mov rdx, [rbp-2504]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L939:
  jmp .L937
  .L936:
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-2512], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2520], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam955]
  mov rdx, [rbp-2520]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-2520]
  mov qword ptr [rdx+8], 1
  mov rax, r13
  mov rdx, [rbp-2520]
  mov qword ptr [rdx+16], rax
  mov rax, r12
  mov rdx, [rbp-2520]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-2520]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2520], 0
  mov qword ptr [rbp-2528], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-2536], rax
  mov rdi, [rbp-2528]
  mov qword ptr [rbp-2528], 0
  mov rsi, rax
  mov qword ptr [rbp-2536], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-2544], rax
  call rt_alloc32
  mov qword ptr [rbp-2552], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-2512]
  mov qword ptr [rbp-2512], 0
  mov rdx, [rbp-2552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2544]
  mov qword ptr [rbp-2544], 0
  mov rdx, [rbp-2552]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L937:
  jmp .L935
  .L934:
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-2560], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2568], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam956]
  mov rdx, [rbp-2568]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-2568]
  mov qword ptr [rdx+8], 1
  mov rax, r13
  mov rdx, [rbp-2568]
  mov qword ptr [rdx+16], rax
  mov rax, r12
  mov rdx, [rbp-2568]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-2568]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2568], 0
  mov qword ptr [rbp-2576], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-2584], rax
  mov rdi, [rbp-2576]
  mov qword ptr [rbp-2576], 0
  mov rsi, rax
  mov qword ptr [rbp-2584], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-2592], rax
  call rt_alloc32
  mov qword ptr [rbp-2600], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-2560]
  mov qword ptr [rbp-2560], 0
  mov rdx, [rbp-2600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2592]
  mov qword ptr [rbp-2592], 0
  mov rdx, [rbp-2600]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L935:
  .L912:
  jmp .L910
  .L909:
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-2608], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2616], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam957]
  mov rdx, [rbp-2616]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-2616]
  mov qword ptr [rdx+8], 1
  mov rax, r13
  mov rdx, [rbp-2616]
  mov qword ptr [rdx+16], rax
  mov rax, r12
  mov rdx, [rbp-2616]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-2616]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2616], 0
  mov qword ptr [rbp-2624], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-2632], rax
  mov rdi, [rbp-2624]
  mov qword ptr [rbp-2624], 0
  mov rsi, rax
  mov qword ptr [rbp-2632], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-2640], rax
  call rt_alloc32
  mov qword ptr [rbp-2648], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-2608]
  mov qword ptr [rbp-2608], 0
  mov rdx, [rbp-2648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2640]
  mov qword ptr [rbp-2640], 0
  mov rdx, [rbp-2648]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L910:
  jmp .L908
  .L907:
  cmp r14, 4
  jne .L958
  .L907x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2656], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2664], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2672], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-2680], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-2688], rax
  mov r11, r12
  mov r10, rbx
  mov rax, [rbp-2656]
  mov qword ptr [rbp-2656], 0
  mov qword ptr [rbp-2712], rax
  mov rdi, [rbp-2688]
  mov rsi, r11
  mov rdx, r10
  mov rcx, rax
  mov qword ptr [rbp-2712], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov qword ptr [rbp-2720], rax
  mov rax, [rbp-2664]
  mov qword ptr [rbp-2664], 0
  mov qword ptr [rbp-2728], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2736], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam960]
  mov rdx, [rbp-2736]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-2736]
  mov qword ptr [rdx+8], 1
  mov rax, r13
  mov rdx, [rbp-2736]
  mov qword ptr [rdx+16], rax
  mov rax, r12
  mov rdx, [rbp-2736]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-2736]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2736], 0
  mov qword ptr [rbp-2744], rax
  mov rax, [rbp-2672]
  mov qword ptr [rbp-2672], 0
  mov qword ptr [rbp-2752], rax
  mov rdi, [rbp-2744]
  mov qword ptr [rbp-2744], 0
  mov rsi, rax
  mov qword ptr [rbp-2752], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-2760], rax
  mov rax, [rbp-2680]
  mov qword ptr [rbp-2680], 0
  mov qword ptr [rbp-2768], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2776], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-2720]
  mov qword ptr [rbp-2720], 0
  mov rdx, [rbp-2776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2728]
  mov qword ptr [rbp-2728], 0
  mov rdx, [rbp-2776]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2760]
  mov qword ptr [rbp-2760], 0
  mov rdx, [rbp-2776]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2768]
  mov qword ptr [rbp-2768], 0
  mov rdx, [rbp-2776]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2776], 0
  jmp .L959
  .L958:
  cmp r14, 3
  jne .L961
  .L958x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2784], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2792], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2800], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-2808], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-2816], rax
  mov r11, r12
  mov r10, rbx
  mov rax, [rbp-2784]
  mov qword ptr [rbp-2784], 0
  mov qword ptr [rbp-2840], rax
  mov rdi, [rbp-2816]
  mov rsi, r11
  mov rdx, r10
  mov rcx, rax
  mov qword ptr [rbp-2840], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov qword ptr [rbp-2848], rax
  mov rax, [rbp-2792]
  mov qword ptr [rbp-2792], 0
  mov qword ptr [rbp-2856], rax
  mov rax, [rbp-2800]
  mov qword ptr [rbp-2800], 0
  mov qword ptr [rbp-2864], rax
  mov rax, [rbp-2808]
  mov qword ptr [rbp-2808], 0
  mov qword ptr [rbp-2872], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2880], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-2848]
  mov qword ptr [rbp-2848], 0
  mov rdx, [rbp-2880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2856]
  mov qword ptr [rbp-2856], 0
  mov rdx, [rbp-2880]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2864]
  mov qword ptr [rbp-2864], 0
  mov rdx, [rbp-2880]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2872]
  mov qword ptr [rbp-2872], 0
  mov rdx, [rbp-2880]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2880], 0
  jmp .L962
  .L961:
  cmp r14, 2
  jne .L963
  .L961x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2888], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2896], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2904], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-2912], rax
  mov rax, [rbp-2888]
  mov qword ptr [rbp-2888], 0
  mov qword ptr [rbp-2920], rax
  mov rax, [rbp-2896]
  mov qword ptr [rbp-2896], 0
  mov qword ptr [rbp-2928], rax
  mov rax, [rbp-2904]
  mov qword ptr [rbp-2904], 0
  mov qword ptr [rbp-2936], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2944], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw_lam965]
  mov rdx, [rbp-2944]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-2944]
  mov qword ptr [rdx+8], 1
  mov rax, r13
  mov rdx, [rbp-2944]
  mov qword ptr [rdx+16], rax
  mov rax, r12
  mov rdx, [rbp-2944]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-2944]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2944], 0
  mov qword ptr [rbp-2952], rax
  mov rax, [rbp-2912]
  mov qword ptr [rbp-2912], 0
  mov qword ptr [rbp-2960], rax
  mov rdi, [rbp-2952]
  mov qword ptr [rbp-2952], 0
  mov rsi, rax
  mov qword ptr [rbp-2960], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-2968], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2976], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-2920]
  mov qword ptr [rbp-2920], 0
  mov rdx, [rbp-2976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2928]
  mov qword ptr [rbp-2928], 0
  mov rdx, [rbp-2976]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2936]
  mov qword ptr [rbp-2936], 0
  mov rdx, [rbp-2976]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2968]
  mov qword ptr [rbp-2968], 0
  mov rdx, [rbp-2976]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2976], 0
  jmp .L964
  .L963:
  cmp r14, 15
  jne .L966
  .L963x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2984], rax
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-2992], rax
  mov r11, r12
  mov r10, rbx
  mov rax, [rbp-2984]
  mov qword ptr [rbp-2984], 0
  mov qword ptr [rbp-3016], rax
  mov rdi, [rbp-2992]
  mov rsi, r11
  mov rdx, r10
  mov rcx, rax
  mov qword ptr [rbp-3016], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov qword ptr [rbp-3024], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3032], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-3024]
  mov qword ptr [rbp-3024], 0
  mov rdx, [rbp-3032]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3032], 0
  jmp .L967
  .L966:
  call rt_trap_impossible
  .L967:
  .L964:
  .L962:
  .L959:
  .L908:
  .L906:
  .L904:
  .L902:
  .L900:
  .L898:
  .L894:
  .L892:
  .L889:
  .L887:
  .L885:
  .L883:
  .L881:
  .L879:
  .L877:
  .L875:
  .L873:
  .L871:
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRwAlt
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRwAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L968:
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
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov rdx, [rbp-112]
  mov rcx, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRwAltM
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRwAltM:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L969:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L970
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRwAlt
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
  jmp .L971
  .L970:
  cmp qword ptr [rbp-56], 0
  jne .L972
  .L970x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L973
  .L972:
  call rt_trap_impossible
  .L973:
  .L971:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteBody
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteBody:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L974:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFuelOf
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-48]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRw
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrArgAt
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrArgAt:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L975:
  test rbx, rbx
  jg .L976
  .L975x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L978
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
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
  jmp .L979
  .L978:
  cmp qword ptr [rbp-40], 0
  jne .L980
  .L978x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L981
  .L980:
  call rt_trap_impossible
  .L981:
  .L979:
  jmp .L977
  .L976:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L982
  lea rax, [rip + rt_zero_ctor]
  jmp .L983
  .L982:
  cmp qword ptr [rbp-88], 1
  jne .L984
  .L982x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  sub rbx, 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-24], rax
  jmp .L975
  .L984:
  call rt_trap_impossible
  .L985:
  .L983:
  .L977:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCallersGo
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCallersGo:
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L986:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L987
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
  jne .L989
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov rdx, [rbp-64]
  mov rax, [rdx+40]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+48]
  mov rdx, [rbp-64]
  mov rax, [rdx+56]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+64]
  mov rax, [rbp-80]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L991
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L986
  .L991:
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCountGlobal
  mov qword ptr [rbp-192], rax
  mov rax, 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L993
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L986
  .L993:
  mov rdi, [rbp-16]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCallerArgs
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 1
  jne .L995
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-232], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-240]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L997
  mov rax, [rbp-16]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrArgAt
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  cmp qword ptr [rbp-304], 1
  jne .L999
  mov rdx, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-328], rax
  cmp qword ptr [rbp-328], 8
  jne .L1001
  mov rdx, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rax, [rdx+8]
  test rax, rax
  jl .L1003
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L986
  .L1003:
  lea rax, [rip + rt_zero_ctor]
  .L1004:
  jmp .L1002
  .L1001:
  lea rax, [rip + rt_zero_ctor]
  .L1002:
  jmp .L1000
  .L999:
  lea rax, [rip + rt_zero_ctor]
  .L1000:
  jmp .L998
  .L997:
  lea rax, [rip + rt_zero_ctor]
  .L998:
  jmp .L996
  .L995:
  cmp qword ptr [rbp-216], 0
  jne .L1005
  .L995x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1006
  .L1005:
  call rt_trap_impossible
  .L1006:
  .L996:
  .L994:
  .L992:
  jmp .L990
  .L989:
  call rt_trap_impossible
  .L990:
  jmp .L988
  .L987:
  cmp qword ptr [rbp-40], 0
  jne .L1007
  .L987x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  jmp .L1008
  .L1007:
  call rt_trap_impossible
  .L1008:
  .L988:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCallersOf
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCallersOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L1009:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCallersGo
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrReplaceAt
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrReplaceAt:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1010:
  mov rax, [rbp-16]
  test rax, rax
  jg .L1011
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L1013
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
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
  jmp .L1014
  .L1013:
  cmp qword ptr [rbp-48], 0
  jne .L1015
  .L1013x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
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
  jmp .L1016
  .L1015:
  call rt_trap_impossible
  .L1016:
  .L1014:
  jmp .L1012
  .L1011:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L1017
  lea rax, [rip + rt_zero_ctor]
  jmp .L1018
  .L1017:
  cmp qword ptr [rbp-128], 1
  jne .L1019
  .L1017x:
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, rax
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrReplaceAt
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
  jmp .L1020
  .L1019:
  call rt_trap_impossible
  .L1020:
  .L1018:
  .L1012:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller_lam1038
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller_lam1038:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller_lam1043
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller_lam1043:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov qword ptr [rbp-40], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller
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
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller_lam1046
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller_lam1046:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCallerAlt
vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCallerAlt:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCallerAlt
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller_lam1063
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller_lam1063:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 1936
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1936], 0
  mov qword ptr [rbp-1928], 0
  mov qword ptr [rbp-1920], 0
  mov qword ptr [rbp-1912], 0
  mov qword ptr [rbp-1904], 0
  mov qword ptr [rbp-1896], 0
  mov qword ptr [rbp-1888], 0
  mov qword ptr [rbp-1880], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1021:
  test rbx, rbx
  jg .L1022
  .L1021x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1023
  .L1022:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 14
  jne .L1024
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
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_flattenApp
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L1026
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, rax
  mov qword ptr [rbp-128], 0
  call rt_str_eq
  test rax, rax
  je .L1028
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-80]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrArgAt
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L1030
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 8
  jne .L1032
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rbp-216], 0
  mov rax, [rdx]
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
  mov rax, [rbp-24]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-256], rax
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rbp-320], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-336], 0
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
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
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
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rsi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, rax
  mov qword ptr [rbp-408], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrReplaceAt
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  .L1032:
  mov rax, [rbp-32]
  .L1033:
  jmp .L1031
  .L1030:
  mov rax, [rbp-32]
  .L1031:
  jmp .L1029
  .L1028:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-424], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-432]
  mov rsi, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, rax
  mov qword ptr [rbp-448], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller
  mov qword ptr [rbp-456], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-464]
  mov rsi, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, rax
  mov qword ptr [rbp-480], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller
  mov qword ptr [rbp-488], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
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
  .L1029:
  jmp .L1027
  .L1026:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-504], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-512]
  mov rsi, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, rax
  mov qword ptr [rbp-528], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller
  mov qword ptr [rbp-536], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-544]
  mov rsi, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, rax
  mov qword ptr [rbp-560], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller
  mov qword ptr [rbp-568], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-576]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rdx, [rbp-576]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L1027:
  jmp .L1025
  .L1024:
  cmp r12, 15
  jne .L1034
  .L1024x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-584], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-592]
  mov rsi, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, rax
  mov qword ptr [rbp-608], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller
  mov qword ptr [rbp-616], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-624], 0
  jmp .L1035
  .L1034:
  cmp r12, 2
  jne .L1036
  .L1034x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-632], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-640], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-648], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-680], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-688], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller_lam1038]
  mov rdx, [rbp-688]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-688]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-688]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rsi, rax
  mov qword ptr [rbp-704], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-712], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-720]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rdx, [rbp-720]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rdx, [rbp-720]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-720], 0
  jmp .L1037
  .L1036:
  cmp r12, 3
  jne .L1039
  .L1036x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-728], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-736], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-744], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-752], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-776], rax
  mov rdi, [rbp-760]
  mov rsi, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rdx, rax
  mov qword ptr [rbp-776], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-808], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rdx, [rbp-816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rdx, [rbp-816]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rdx, [rbp-816]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov rdx, [rbp-816]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-816], 0
  jmp .L1040
  .L1039:
  cmp r12, 4
  jne .L1041
  .L1039x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-824], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-832], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-840], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-848], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-872], rax
  mov rdi, [rbp-856]
  mov rsi, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rdx, rax
  mov qword ptr [rbp-872], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-888], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-896], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller_lam1043]
  mov rdx, [rbp-896]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-896]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-896]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-896]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov rsi, rax
  mov qword ptr [rbp-912], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-928], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, [rbp-936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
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
  jmp .L1042
  .L1041:
  cmp r12, 6
  jne .L1044
  .L1041x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-944], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-960], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-968], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller_lam1046]
  mov rdx, [rbp-968]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-968]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-968]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-968]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-976], rax
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov qword ptr [rbp-984], rax
  mov rdi, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rsi, rax
  mov qword ptr [rbp-984], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-992], rax
  call rt_alloc32
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1000], 0
  jmp .L1045
  .L1044:
  cmp r12, 7
  jne .L1047
  .L1044x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1008], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1016], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1040], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rbp-1064], rax
  mov rdi, [rbp-1048]
  mov rsi, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov rdx, rax
  mov qword ptr [rbp-1064], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller
  mov qword ptr [rbp-1072], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1080], 0
  jmp .L1048
  .L1047:
  cmp r12, 12
  jne .L1049
  .L1047x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1088], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1096], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1112], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1128], rax
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-1136], rax
  mov rdi, [rbp-1120]
  mov rsi, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov rdx, rax
  mov qword ptr [rbp-1136], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller
  mov qword ptr [rbp-1144], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1168], rax
  mov rdi, [rbp-1152]
  mov rsi, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov rdx, rax
  mov qword ptr [rbp-1168], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller
  mov qword ptr [rbp-1176], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rdx, [rbp-1184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov rdx, [rbp-1184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov rdx, [rbp-1184]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1184], 0
  jmp .L1050
  .L1049:
  cmp r12, 13
  jne .L1051
  .L1049x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1192], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1200], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1216], rax
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1224], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1240], rax
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov qword ptr [rbp-1248], rax
  mov rdi, [rbp-1232]
  mov rsi, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov rdx, rax
  mov qword ptr [rbp-1248], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller
  mov qword ptr [rbp-1256], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1264], 0
  jmp .L1052
  .L1051:
  cmp r12, 16
  jne .L1053
  .L1051x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1272], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1280], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1288], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rbp-1312], rax
  mov rdi, [rbp-1296]
  mov rsi, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov rdx, rax
  mov qword ptr [rbp-1312], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller
  mov qword ptr [rbp-1320], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1336], rax
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov qword ptr [rbp-1344], rax
  mov rdi, [rbp-1328]
  mov rsi, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov rdx, rax
  mov qword ptr [rbp-1344], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller
  mov qword ptr [rbp-1352], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1360], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1368], rax
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov qword ptr [rbp-1376], rax
  mov rdi, [rbp-1360]
  mov rsi, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov rdx, rax
  mov qword ptr [rbp-1376], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller
  mov qword ptr [rbp-1384], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1392], 0
  jmp .L1054
  .L1053:
  cmp r12, 17
  jne .L1055
  .L1053x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1400], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1408], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1416], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1424], rax
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov qword ptr [rbp-1432], rax
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rbp-1440], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1448], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1456], rax
  mov rax, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov qword ptr [rbp-1464], rax
  mov rdi, [rbp-1448]
  mov rsi, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov rdx, rax
  mov qword ptr [rbp-1464], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller
  mov qword ptr [rbp-1472], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCallerAlt_3]
  mov qword ptr [rbp-1480], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1488], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1496], rax
  mov rax, [rbp-1480]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L1057
  mov rsi, [rbp-1488]
  mov rdx, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov rdi, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov r11, [rdi]
  call r11
  jmp .L1058
  .L1057:
  mov rax, [rbp-1496]
  push rax
  mov rax, [rbp-1488]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-1480]
  call rt_apply
  add rsp, 16
  .L1058:
  mov qword ptr [rbp-1504], rax
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov qword ptr [rbp-1512], rax
  mov rdi, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov rsi, rax
  mov qword ptr [rbp-1512], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1520], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1528], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov rdx, [rbp-1528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov rdx, [rbp-1528]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov rdx, [rbp-1528]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  mov rdx, [rbp-1528]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1528], 0
  jmp .L1056
  .L1055:
  cmp r12, 18
  jne .L1059
  .L1055x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1536], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1544], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1552], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1560], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1568], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1576], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1584], rax
  mov rax, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov qword ptr [rbp-1592], rax
  mov rdi, [rbp-1576]
  mov rsi, [rbp-1584]
  mov qword ptr [rbp-1584], 0
  mov rdx, rax
  mov qword ptr [rbp-1592], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller
  mov qword ptr [rbp-1600], rax
  mov rax, [rbp-1544]
  mov qword ptr [rbp-1608], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1616], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1624], rax
  mov rax, [rbp-1552]
  mov qword ptr [rbp-1552], 0
  mov qword ptr [rbp-1632], rax
  mov rdi, [rbp-1616]
  mov rsi, [rbp-1624]
  mov qword ptr [rbp-1624], 0
  mov rdx, rax
  mov qword ptr [rbp-1632], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCallerAltM
  mov qword ptr [rbp-1640], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1648], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1656], rax
  mov rax, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov qword ptr [rbp-1664], rax
  mov rdi, [rbp-1648]
  mov rsi, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov rdx, rax
  mov qword ptr [rbp-1664], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCallerAltM
  mov qword ptr [rbp-1672], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1680], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1688], rax
  mov rax, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  mov qword ptr [rbp-1696], rax
  mov rdi, [rbp-1680]
  mov rsi, [rbp-1688]
  mov qword ptr [rbp-1688], 0
  mov rdx, rax
  mov qword ptr [rbp-1696], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCallerAltM
  mov qword ptr [rbp-1704], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1712], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1600]
  mov qword ptr [rbp-1600], 0
  mov rdx, [rbp-1712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1608]
  mov rdx, [rbp-1712]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1640]
  mov qword ptr [rbp-1640], 0
  mov rdx, [rbp-1712]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1672]
  mov qword ptr [rbp-1672], 0
  mov rdx, [rbp-1712]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov rdx, [rbp-1712]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1712], 0
  jmp .L1060
  .L1059:
  cmp r12, 19
  jne .L1061
  .L1059x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1720], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1728], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller_lam1063]
  mov rdx, [rbp-1728]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1728]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-1728]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-1728]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1728], 0
  mov qword ptr [rbp-1736], rax
  mov rax, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  mov qword ptr [rbp-1744], rax
  mov rdi, [rbp-1736]
  mov qword ptr [rbp-1736], 0
  mov rsi, rax
  mov qword ptr [rbp-1744], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1752], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1760], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, [rbp-1752]
  mov qword ptr [rbp-1752], 0
  mov rdx, [rbp-1760]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1760], 0
  jmp .L1062
  .L1061:
  cmp r12, 20
  jne .L1064
  .L1061x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1768], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1776], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1784], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1792], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1800], rax
  mov rax, [rbp-1768]
  mov qword ptr [rbp-1768], 0
  mov qword ptr [rbp-1808], rax
  mov rax, [rbp-1776]
  mov qword ptr [rbp-1776], 0
  mov qword ptr [rbp-1816], rax
  mov rax, [rbp-1784]
  mov qword ptr [rbp-1784], 0
  mov qword ptr [rbp-1824], rax
  mov rax, [rbp-1792]
  mov qword ptr [rbp-1832], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1840], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1848], rax
  mov rax, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov qword ptr [rbp-1856], rax
  mov rdi, [rbp-1840]
  mov rsi, [rbp-1848]
  mov qword ptr [rbp-1848], 0
  mov rdx, rax
  mov qword ptr [rbp-1856], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller
  mov qword ptr [rbp-1864], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1872], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, [rbp-1808]
  mov qword ptr [rbp-1808], 0
  mov rdx, [rbp-1872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1816]
  mov qword ptr [rbp-1816], 0
  mov rdx, [rbp-1872]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1824]
  mov qword ptr [rbp-1824], 0
  mov rdx, [rbp-1872]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1832]
  mov rdx, [rbp-1872]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1864]
  mov qword ptr [rbp-1864], 0
  mov rdx, [rbp-1872]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1872], 0
  jmp .L1065
  .L1064:
  test r12, r12
  jne .L1066
  .L1064x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1067
  .L1066:
  cmp r12, 1
  jne .L1068
  .L1066x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1069
  .L1068:
  cmp r12, 5
  jne .L1070
  .L1068x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1071
  .L1070:
  cmp r12, 8
  jne .L1072
  .L1070x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1073
  .L1072:
  cmp r12, 9
  jne .L1074
  .L1072x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1075
  .L1074:
  cmp r12, 10
  jne .L1076
  .L1074x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1077
  .L1076:
  cmp r12, 11
  jne .L1078
  .L1076x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1079
  .L1078:
  call rt_trap_impossible
  .L1079:
  .L1077:
  .L1075:
  .L1073:
  .L1071:
  .L1069:
  .L1067:
  .L1065:
  .L1062:
  .L1060:
  .L1056:
  .L1054:
  .L1052:
  .L1050:
  .L1048:
  .L1045:
  .L1042:
  .L1040:
  .L1037:
  .L1035:
  .L1025:
  .L1023:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCallerAlt
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCallerAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1080:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCallerAltM
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCallerAltM:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1081:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L1082
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCallerAlt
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
  jmp .L1083
  .L1082:
  cmp qword ptr [rbp-48], 0
  jne .L1084
  .L1082x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1085
  .L1084:
  call rt_trap_impossible
  .L1085:
  .L1083:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrApply
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrApply:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1086:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L1087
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
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1089
  mov rax, [rbp-48]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-80]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteBody
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-192], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  jmp .L1090
  .L1089:
  mov rax, [rbp-48]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrFuelOf
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-248]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrRewriteCaller
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-288], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  .L1090:
  jmp .L1088
  .L1087:
  call rt_trap_impossible
  .L1088:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrApply
vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrApply:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrApply
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrDefs
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrDefs:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1091:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_firstLsrPlan
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L1092
  mov rax, [rbp-16]
  jmp .L1093
  .L1092:
  cmp qword ptr [rbp-32], 1
  jne .L1094
  .L1092x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrCallersOf
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L1096
  mov rax, [rbp-16]
  jmp .L1097
  .L1096:
  cmp qword ptr [rbp-56], 1
  jne .L1098
  .L1096x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_lsrApply_2]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1100
  mov rsi, [rbp-80]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L1101
  .L1100:
  sub rsp, 8
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L1101:
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
  .L1098:
  call rt_trap_impossible
  .L1099:
  .L1097:
  jmp .L1095
  .L1094:
  call rt_trap_impossible
  .L1095:
  .L1093:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_foldAdd
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_foldAdd:
  push rbp
  mov rbp, rsp
  sub rsp, 1168
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1102:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 8
  jne .L1103
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 8
  jne .L1105
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov r11, [rbp-72]
  add rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1106
  .L1105:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-112], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-152], rdx
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-112]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1106:
  jmp .L1104
  .L1103:
  cmp qword ptr [rbp-40], 6
  jne .L1107
  .L1103x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 0
  jne .L1109
  mov rdx, [rbp-200]
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 0
  jne .L1111
  mov rax, [rbp-192]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  cmp qword ptr [rbp-248], 1
  jne .L1113
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-240]
  mov rax, [rdx+16]
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  cmp qword ptr [rbp-280], 1
  jne .L1115
  mov rdx, [rbp-272]
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-272]
  mov rax, [rdx+16]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  cmp qword ptr [rbp-312], 8
  jne .L1117
  mov rdx, [rbp-304]
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-296]
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  cmp qword ptr [rbp-336], 0
  jne .L1119
  mov rax, [rbp-24]
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  cmp qword ptr [rbp-352], 8
  jne .L1121
  mov rdx, [rbp-344]
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-384], rdx
  mov rax, [rbp-256]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-320]
  mov r11, [rbp-360]
  add rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-416], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-440], rdx
  call rt_alloc32
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-440]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-456], rdx
  call rt_alloc32
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-384]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L1122
  .L1121:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-472]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-488], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-24]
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
  call rt_alloc32
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-496]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-544], rdx
  call rt_alloc32
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-488]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-544]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1122:
  jmp .L1120
  .L1119:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-560], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-560]
  mov rdx, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-576], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-24]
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
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-584]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-616]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-632], rdx
  call rt_alloc32
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-576]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-632]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1120:
  jmp .L1118
  .L1117:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-648], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-648]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-664], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-680], rax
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
  call rt_alloc32
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-672]
  mov rdx, [rbp-712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-704]
  mov rdx, [rbp-712]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-720], rdx
  call rt_alloc32
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-664]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-720]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1118:
  jmp .L1116
  .L1115:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-736], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-736]
  mov rdx, [rbp-744]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-752], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-768], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-776], rax
  call rt_alloc32
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-768]
  mov rdx, [rbp-784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-776]
  mov rdx, [rbp-784]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-792], rdx
  call rt_alloc32
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-760]
  mov rdx, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-792]
  mov rdx, [rbp-800]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-808], rdx
  call rt_alloc32
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-752]
  mov rdx, [rbp-816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-808]
  mov rdx, [rbp-816]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1116:
  jmp .L1114
  .L1113:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-824], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-832], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-824]
  mov rdx, [rbp-832]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-840], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-856], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-864], rax
  call rt_alloc32
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-856]
  mov rdx, [rbp-872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-864]
  mov rdx, [rbp-872]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-880], rdx
  call rt_alloc32
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-848]
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-880]
  mov rdx, [rbp-888]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-896], rdx
  call rt_alloc32
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-840]
  mov rdx, [rbp-904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-896]
  mov rdx, [rbp-904]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1114:
  jmp .L1112
  .L1111:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-912], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-912]
  mov rdx, [rbp-920]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-928], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-944], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-952], rax
  call rt_alloc32
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-944]
  mov rdx, [rbp-960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-952]
  mov rdx, [rbp-960]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-968], rdx
  call rt_alloc32
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-936]
  mov rdx, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-968]
  mov rdx, [rbp-976]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-984], rdx
  call rt_alloc32
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-928]
  mov rdx, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-984]
  mov rdx, [rbp-992]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1112:
  jmp .L1110
  .L1109:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1000], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1000]
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1016], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1032], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1040], rax
  call rt_alloc32
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1032]
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1040]
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1056], rdx
  call rt_alloc32
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1024]
  mov rdx, [rbp-1064]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1056]
  mov rdx, [rbp-1064]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1072], rdx
  call rt_alloc32
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1016]
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1072]
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1110:
  jmp .L1108
  .L1107:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1088], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1088]
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1104], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1120], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1128], rax
  call rt_alloc32
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1120]
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1128]
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1144], rdx
  call rt_alloc32
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1112]
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1144]
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1160], rdx
  call rt_alloc32
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1104]
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1160]
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1108:
  .L1104:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_foldSub
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_foldSub:
  push rbp
  mov rbp, rsp
  sub rsp, 2096
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1123:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 8
  jne .L1124
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 8
  jne .L1126
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov r11, [rbp-72]
  sub rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1127
  .L1126:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-120], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + rt_zero_ctor]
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
  mov qword ptr [rbp-160], rdx
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-176], rdx
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-120]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1127:
  jmp .L1125
  .L1124:
  cmp qword ptr [rbp-40], 6
  jne .L1128
  .L1124x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 0
  jne .L1130
  mov rdx, [rbp-208]
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 1
  jne .L1132
  mov rax, [rbp-200]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 1
  jne .L1134
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-248]
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 1
  jne .L1136
  mov rdx, [rbp-280]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-280]
  mov rax, [rdx+16]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  cmp qword ptr [rbp-320], 8
  jne .L1138
  mov rdx, [rbp-312]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-304]
  mov rax, [rdx]
  mov qword ptr [rbp-344], rax
  cmp qword ptr [rbp-344], 0
  jne .L1140
  mov rax, [rbp-24]
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  cmp qword ptr [rbp-360], 8
  jne .L1142
  mov rdx, [rbp-352]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  call rt_alloc16
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-384], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-400], rdx
  mov rax, [rbp-264]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-328]
  mov r11, [rbp-368]
  add rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-416]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-432], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-432]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-440]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-456], rdx
  call rt_alloc32
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-472], rdx
  call rt_alloc32
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-400]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L1143
  .L1142:
  call rt_alloc16
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-496], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-512], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-528], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-536], rax
  call rt_alloc32
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-528]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-536]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-552], rdx
  call rt_alloc32
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-520]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-552]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-568], rdx
  call rt_alloc32
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-512]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-568]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1143:
  jmp .L1141
  .L1140:
  mov rax, [rbp-24]
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-592], rax
  cmp qword ptr [rbp-592], 8
  jne .L1144
  mov rdx, [rbp-584]
  mov rax, [rdx+8]
  test rax, rax
  jne .L1146
  mov rax, [rbp-16]
  jmp .L1147
  .L1146:
  call rt_alloc16
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-616], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-616]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-632], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-648], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-656], rax
  call rt_alloc32
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-648]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-656]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-672], rdx
  call rt_alloc32
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-640]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-688], rdx
  call rt_alloc32
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-632]
  mov rdx, [rbp-696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  mov rdx, [rbp-696]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1147:
  jmp .L1145
  .L1144:
  call rt_alloc16
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-712], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-712]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-728], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-744], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-752], rax
  call rt_alloc32
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-744]
  mov rdx, [rbp-760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-752]
  mov rdx, [rbp-760]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-768], rdx
  call rt_alloc32
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-736]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-768]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-784], rdx
  call rt_alloc32
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-728]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-784]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1145:
  .L1141:
  jmp .L1139
  .L1138:
  mov rax, [rbp-24]
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-808], rax
  cmp qword ptr [rbp-808], 8
  jne .L1148
  mov rdx, [rbp-800]
  mov rax, [rdx+8]
  test rax, rax
  jne .L1150
  mov rax, [rbp-16]
  jmp .L1151
  .L1150:
  call rt_alloc16
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-832], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-832]
  mov rdx, [rbp-840]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-848], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-864], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-872], rax
  call rt_alloc32
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-864]
  mov rdx, [rbp-880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-872]
  mov rdx, [rbp-880]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-888], rdx
  call rt_alloc32
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-856]
  mov rdx, [rbp-896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-888]
  mov rdx, [rbp-896]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-904], rdx
  call rt_alloc32
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-848]
  mov rdx, [rbp-912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-904]
  mov rdx, [rbp-912]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1151:
  jmp .L1149
  .L1148:
  call rt_alloc16
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-928], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-928]
  mov rdx, [rbp-936]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-944], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-960], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-968], rax
  call rt_alloc32
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-960]
  mov rdx, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-968]
  mov rdx, [rbp-976]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-984], rdx
  call rt_alloc32
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-952]
  mov rdx, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-984]
  mov rdx, [rbp-992]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1000], rdx
  call rt_alloc32
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-944]
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1000]
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1149:
  .L1139:
  jmp .L1137
  .L1136:
  mov rax, [rbp-24]
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1024], rax
  cmp qword ptr [rbp-1024], 8
  jne .L1152
  mov rdx, [rbp-1016]
  mov rax, [rdx+8]
  test rax, rax
  jne .L1154
  mov rax, [rbp-16]
  jmp .L1155
  .L1154:
  call rt_alloc16
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1048], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1048]
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1064], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-1072], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1080], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1088], rax
  call rt_alloc32
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1080]
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1088]
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1104], rdx
  call rt_alloc32
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1072]
  mov rdx, [rbp-1112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1104]
  mov rdx, [rbp-1112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1120], rdx
  call rt_alloc32
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1064]
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1120]
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1155:
  jmp .L1153
  .L1152:
  call rt_alloc16
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1144], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1144]
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1160], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-1168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1176], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1184], rax
  call rt_alloc32
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1176]
  mov rdx, [rbp-1192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1184]
  mov rdx, [rbp-1192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1200], rdx
  call rt_alloc32
  mov qword ptr [rbp-1208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1168]
  mov rdx, [rbp-1208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1200]
  mov rdx, [rbp-1208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1216], rdx
  call rt_alloc32
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1160]
  mov rdx, [rbp-1224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1216]
  mov rdx, [rbp-1224]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1153:
  .L1137:
  jmp .L1135
  .L1134:
  mov rax, [rbp-24]
  mov qword ptr [rbp-1232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1240], rax
  cmp qword ptr [rbp-1240], 8
  jne .L1156
  mov rdx, [rbp-1232]
  mov rax, [rdx+8]
  test rax, rax
  jne .L1158
  mov rax, [rbp-16]
  jmp .L1159
  .L1158:
  call rt_alloc16
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1264], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1264]
  mov rdx, [rbp-1272]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1280], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-1288], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1296], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1304], rax
  call rt_alloc32
  mov qword ptr [rbp-1312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1296]
  mov rdx, [rbp-1312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1304]
  mov rdx, [rbp-1312]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1320], rdx
  call rt_alloc32
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1288]
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1320]
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1336], rdx
  call rt_alloc32
  mov qword ptr [rbp-1344], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1280]
  mov rdx, [rbp-1344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1336]
  mov rdx, [rbp-1344]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1159:
  jmp .L1157
  .L1156:
  call rt_alloc16
  mov qword ptr [rbp-1352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1360], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1368], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1360]
  mov rdx, [rbp-1368]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1376], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-1384], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1392], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1400], rax
  call rt_alloc32
  mov qword ptr [rbp-1408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1392]
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1400]
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1416], rdx
  call rt_alloc32
  mov qword ptr [rbp-1424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1384]
  mov rdx, [rbp-1424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1416]
  mov rdx, [rbp-1424]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1432], rdx
  call rt_alloc32
  mov qword ptr [rbp-1440], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1376]
  mov rdx, [rbp-1440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1432]
  mov rdx, [rbp-1440]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1157:
  .L1135:
  jmp .L1133
  .L1132:
  mov rax, [rbp-24]
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1456], rax
  cmp qword ptr [rbp-1456], 8
  jne .L1160
  mov rdx, [rbp-1448]
  mov rax, [rdx+8]
  test rax, rax
  jne .L1162
  mov rax, [rbp-16]
  jmp .L1163
  .L1162:
  call rt_alloc16
  mov qword ptr [rbp-1472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1480], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1488], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1480]
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1496], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-1504], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1512], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1520], rax
  call rt_alloc32
  mov qword ptr [rbp-1528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1512]
  mov rdx, [rbp-1528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1520]
  mov rdx, [rbp-1528]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1536], rdx
  call rt_alloc32
  mov qword ptr [rbp-1544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1504]
  mov rdx, [rbp-1544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1536]
  mov rdx, [rbp-1544]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1552], rdx
  call rt_alloc32
  mov qword ptr [rbp-1560], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1496]
  mov rdx, [rbp-1560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1552]
  mov rdx, [rbp-1560]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1163:
  jmp .L1161
  .L1160:
  call rt_alloc16
  mov qword ptr [rbp-1568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1576], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1584], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1576]
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1592], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-1600], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1608], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1616], rax
  call rt_alloc32
  mov qword ptr [rbp-1624], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1608]
  mov rdx, [rbp-1624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1616]
  mov rdx, [rbp-1624]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1632], rdx
  call rt_alloc32
  mov qword ptr [rbp-1640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1600]
  mov rdx, [rbp-1640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1632]
  mov rdx, [rbp-1640]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1648], rdx
  call rt_alloc32
  mov qword ptr [rbp-1656], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1592]
  mov rdx, [rbp-1656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1648]
  mov rdx, [rbp-1656]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1161:
  .L1133:
  jmp .L1131
  .L1130:
  mov rax, [rbp-24]
  mov qword ptr [rbp-1664], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1672], rax
  cmp qword ptr [rbp-1672], 8
  jne .L1164
  mov rdx, [rbp-1664]
  mov rax, [rdx+8]
  test rax, rax
  jne .L1166
  mov rax, [rbp-16]
  jmp .L1167
  .L1166:
  call rt_alloc16
  mov qword ptr [rbp-1688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1696], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1704], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1696]
  mov rdx, [rbp-1704]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1712], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-1720], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1728], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1736], rax
  call rt_alloc32
  mov qword ptr [rbp-1744], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1728]
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1736]
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1752], rdx
  call rt_alloc32
  mov qword ptr [rbp-1760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1720]
  mov rdx, [rbp-1760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1752]
  mov rdx, [rbp-1760]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1768], rdx
  call rt_alloc32
  mov qword ptr [rbp-1776], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1712]
  mov rdx, [rbp-1776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1768]
  mov rdx, [rbp-1776]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1167:
  jmp .L1165
  .L1164:
  call rt_alloc16
  mov qword ptr [rbp-1784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1792], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1800], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1792]
  mov rdx, [rbp-1800]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1808], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-1816], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1824], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1832], rax
  call rt_alloc32
  mov qword ptr [rbp-1840], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1824]
  mov rdx, [rbp-1840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1832]
  mov rdx, [rbp-1840]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1848], rdx
  call rt_alloc32
  mov qword ptr [rbp-1856], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1816]
  mov rdx, [rbp-1856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1848]
  mov rdx, [rbp-1856]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1864], rdx
  call rt_alloc32
  mov qword ptr [rbp-1872], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1808]
  mov rdx, [rbp-1872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1864]
  mov rdx, [rbp-1872]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1165:
  .L1131:
  jmp .L1129
  .L1128:
  mov rax, [rbp-24]
  mov qword ptr [rbp-1880], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1888], rax
  cmp qword ptr [rbp-1888], 8
  jne .L1168
  mov rdx, [rbp-1880]
  mov rax, [rdx+8]
  test rax, rax
  jne .L1170
  mov rax, [rbp-16]
  jmp .L1171
  .L1170:
  call rt_alloc16
  mov qword ptr [rbp-1904], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-1912], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1920], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1912]
  mov rdx, [rbp-1920]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1928], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-1936], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1944], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1952], rax
  call rt_alloc32
  mov qword ptr [rbp-1960], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1944]
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1952]
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1968], rdx
  call rt_alloc32
  mov qword ptr [rbp-1976], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1936]
  mov rdx, [rbp-1976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1968]
  mov rdx, [rbp-1976]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1984], rdx
  call rt_alloc32
  mov qword ptr [rbp-1992], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1928]
  mov rdx, [rbp-1992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1984]
  mov rdx, [rbp-1992]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1171:
  jmp .L1169
  .L1168:
  call rt_alloc16
  mov qword ptr [rbp-2000], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-2008], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2016], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2008]
  mov rdx, [rbp-2016]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2024], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-2032], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2040], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2048], rax
  call rt_alloc32
  mov qword ptr [rbp-2056], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2040]
  mov rdx, [rbp-2056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2048]
  mov rdx, [rbp-2056]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2064], rdx
  call rt_alloc32
  mov qword ptr [rbp-2072], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2032]
  mov rdx, [rbp-2072]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2064]
  mov rdx, [rbp-2072]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2080], rdx
  call rt_alloc32
  mov qword ptr [rbp-2088], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-2024]
  mov rdx, [rbp-2088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2080]
  mov rdx, [rbp-2088]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1169:
  .L1129:
  .L1125:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_foldMul
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_foldMul:
  push rbp
  mov rbp, rsp
  sub rsp, 2096
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1172:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 8
  jne .L1173
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 8
  jne .L1175
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov r11, [rbp-72]
  imul rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1176
  .L1175:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-120], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + rt_zero_ctor]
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
  mov qword ptr [rbp-160], rdx
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-176], rdx
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-120]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1176:
  jmp .L1174
  .L1173:
  cmp qword ptr [rbp-40], 6
  jne .L1177
  .L1173x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 0
  jne .L1179
  mov rdx, [rbp-208]
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 2
  jne .L1181
  mov rax, [rbp-200]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 1
  jne .L1183
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-248]
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 1
  jne .L1185
  mov rdx, [rbp-280]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-280]
  mov rax, [rdx+16]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  cmp qword ptr [rbp-320], 8
  jne .L1187
  mov rdx, [rbp-312]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-304]
  mov rax, [rdx]
  mov qword ptr [rbp-344], rax
  cmp qword ptr [rbp-344], 0
  jne .L1189
  mov rax, [rbp-24]
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  cmp qword ptr [rbp-360], 8
  jne .L1191
  mov rdx, [rbp-352]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  call rt_alloc16
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-384], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-400], rdx
  mov rax, [rbp-264]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-328]
  mov r11, [rbp-368]
  imul rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-416]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-432], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-432]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-440]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-456], rdx
  call rt_alloc32
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-472], rdx
  call rt_alloc32
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-400]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L1192
  .L1191:
  call rt_alloc16
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-496], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-512], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-528], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-536], rax
  call rt_alloc32
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-528]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-536]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-552], rdx
  call rt_alloc32
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-520]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-552]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-568], rdx
  call rt_alloc32
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-512]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-568]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1192:
  jmp .L1190
  .L1189:
  mov rax, [rbp-24]
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-592], rax
  cmp qword ptr [rbp-592], 8
  jne .L1193
  mov rdx, [rbp-584]
  mov rax, [rdx+8]
  cmp rax, 1
  jne .L1195
  mov rax, [rbp-16]
  jmp .L1196
  .L1195:
  call rt_alloc16
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-616], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-616]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-632], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-648], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-656], rax
  call rt_alloc32
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-648]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-656]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-672], rdx
  call rt_alloc32
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-640]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-688], rdx
  call rt_alloc32
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-632]
  mov rdx, [rbp-696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  mov rdx, [rbp-696]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1196:
  jmp .L1194
  .L1193:
  call rt_alloc16
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-712], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-712]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-728], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-744], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-752], rax
  call rt_alloc32
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-744]
  mov rdx, [rbp-760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-752]
  mov rdx, [rbp-760]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-768], rdx
  call rt_alloc32
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-736]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-768]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-784], rdx
  call rt_alloc32
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-728]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-784]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1194:
  .L1190:
  jmp .L1188
  .L1187:
  mov rax, [rbp-24]
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-808], rax
  cmp qword ptr [rbp-808], 8
  jne .L1197
  mov rdx, [rbp-800]
  mov rax, [rdx+8]
  cmp rax, 1
  jne .L1199
  mov rax, [rbp-16]
  jmp .L1200
  .L1199:
  call rt_alloc16
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-832], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-832]
  mov rdx, [rbp-840]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-848], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-864], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-872], rax
  call rt_alloc32
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-864]
  mov rdx, [rbp-880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-872]
  mov rdx, [rbp-880]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-888], rdx
  call rt_alloc32
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-856]
  mov rdx, [rbp-896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-888]
  mov rdx, [rbp-896]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-904], rdx
  call rt_alloc32
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-848]
  mov rdx, [rbp-912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-904]
  mov rdx, [rbp-912]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1200:
  jmp .L1198
  .L1197:
  call rt_alloc16
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-928], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-928]
  mov rdx, [rbp-936]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-944], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-960], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-968], rax
  call rt_alloc32
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-960]
  mov rdx, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-968]
  mov rdx, [rbp-976]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-984], rdx
  call rt_alloc32
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-952]
  mov rdx, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-984]
  mov rdx, [rbp-992]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1000], rdx
  call rt_alloc32
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-944]
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1000]
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1198:
  .L1188:
  jmp .L1186
  .L1185:
  mov rax, [rbp-24]
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1024], rax
  cmp qword ptr [rbp-1024], 8
  jne .L1201
  mov rdx, [rbp-1016]
  mov rax, [rdx+8]
  cmp rax, 1
  jne .L1203
  mov rax, [rbp-16]
  jmp .L1204
  .L1203:
  call rt_alloc16
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-1048], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1048]
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1064], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-1072], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1080], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1088], rax
  call rt_alloc32
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1080]
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1088]
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1104], rdx
  call rt_alloc32
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1072]
  mov rdx, [rbp-1112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1104]
  mov rdx, [rbp-1112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1120], rdx
  call rt_alloc32
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1064]
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1120]
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1204:
  jmp .L1202
  .L1201:
  call rt_alloc16
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-1144], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1144]
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1160], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-1168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1176], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1184], rax
  call rt_alloc32
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1176]
  mov rdx, [rbp-1192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1184]
  mov rdx, [rbp-1192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1200], rdx
  call rt_alloc32
  mov qword ptr [rbp-1208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1168]
  mov rdx, [rbp-1208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1200]
  mov rdx, [rbp-1208]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1216], rdx
  call rt_alloc32
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1160]
  mov rdx, [rbp-1224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1216]
  mov rdx, [rbp-1224]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1202:
  .L1186:
  jmp .L1184
  .L1183:
  mov rax, [rbp-24]
  mov qword ptr [rbp-1232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1240], rax
  cmp qword ptr [rbp-1240], 8
  jne .L1205
  mov rdx, [rbp-1232]
  mov rax, [rdx+8]
  cmp rax, 1
  jne .L1207
  mov rax, [rbp-16]
  jmp .L1208
  .L1207:
  call rt_alloc16
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-1264], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1264]
  mov rdx, [rbp-1272]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1280], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-1288], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1296], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1304], rax
  call rt_alloc32
  mov qword ptr [rbp-1312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1296]
  mov rdx, [rbp-1312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1304]
  mov rdx, [rbp-1312]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1320], rdx
  call rt_alloc32
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1288]
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1320]
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1336], rdx
  call rt_alloc32
  mov qword ptr [rbp-1344], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1280]
  mov rdx, [rbp-1344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1336]
  mov rdx, [rbp-1344]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1208:
  jmp .L1206
  .L1205:
  call rt_alloc16
  mov qword ptr [rbp-1352], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-1360], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1368], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1360]
  mov rdx, [rbp-1368]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1376], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-1384], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1392], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1400], rax
  call rt_alloc32
  mov qword ptr [rbp-1408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1392]
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1400]
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1416], rdx
  call rt_alloc32
  mov qword ptr [rbp-1424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1384]
  mov rdx, [rbp-1424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1416]
  mov rdx, [rbp-1424]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1432], rdx
  call rt_alloc32
  mov qword ptr [rbp-1440], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1376]
  mov rdx, [rbp-1440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1432]
  mov rdx, [rbp-1440]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1206:
  .L1184:
  jmp .L1182
  .L1181:
  mov rax, [rbp-24]
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1456], rax
  cmp qword ptr [rbp-1456], 8
  jne .L1209
  mov rdx, [rbp-1448]
  mov rax, [rdx+8]
  cmp rax, 1
  jne .L1211
  mov rax, [rbp-16]
  jmp .L1212
  .L1211:
  call rt_alloc16
  mov qword ptr [rbp-1472], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-1480], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1488], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1480]
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1496], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-1504], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1512], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1520], rax
  call rt_alloc32
  mov qword ptr [rbp-1528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1512]
  mov rdx, [rbp-1528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1520]
  mov rdx, [rbp-1528]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1536], rdx
  call rt_alloc32
  mov qword ptr [rbp-1544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1504]
  mov rdx, [rbp-1544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1536]
  mov rdx, [rbp-1544]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1552], rdx
  call rt_alloc32
  mov qword ptr [rbp-1560], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1496]
  mov rdx, [rbp-1560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1552]
  mov rdx, [rbp-1560]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1212:
  jmp .L1210
  .L1209:
  call rt_alloc16
  mov qword ptr [rbp-1568], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-1576], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1584], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1576]
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1592], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-1600], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1608], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1616], rax
  call rt_alloc32
  mov qword ptr [rbp-1624], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1608]
  mov rdx, [rbp-1624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1616]
  mov rdx, [rbp-1624]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1632], rdx
  call rt_alloc32
  mov qword ptr [rbp-1640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1600]
  mov rdx, [rbp-1640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1632]
  mov rdx, [rbp-1640]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1648], rdx
  call rt_alloc32
  mov qword ptr [rbp-1656], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1592]
  mov rdx, [rbp-1656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1648]
  mov rdx, [rbp-1656]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1210:
  .L1182:
  jmp .L1180
  .L1179:
  mov rax, [rbp-24]
  mov qword ptr [rbp-1664], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1672], rax
  cmp qword ptr [rbp-1672], 8
  jne .L1213
  mov rdx, [rbp-1664]
  mov rax, [rdx+8]
  cmp rax, 1
  jne .L1215
  mov rax, [rbp-16]
  jmp .L1216
  .L1215:
  call rt_alloc16
  mov qword ptr [rbp-1688], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-1696], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1704], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1696]
  mov rdx, [rbp-1704]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1712], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-1720], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1728], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1736], rax
  call rt_alloc32
  mov qword ptr [rbp-1744], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1728]
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1736]
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1752], rdx
  call rt_alloc32
  mov qword ptr [rbp-1760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1720]
  mov rdx, [rbp-1760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1752]
  mov rdx, [rbp-1760]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1768], rdx
  call rt_alloc32
  mov qword ptr [rbp-1776], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1712]
  mov rdx, [rbp-1776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1768]
  mov rdx, [rbp-1776]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1216:
  jmp .L1214
  .L1213:
  call rt_alloc16
  mov qword ptr [rbp-1784], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-1792], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1800], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1792]
  mov rdx, [rbp-1800]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1808], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-1816], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1824], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1832], rax
  call rt_alloc32
  mov qword ptr [rbp-1840], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1824]
  mov rdx, [rbp-1840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1832]
  mov rdx, [rbp-1840]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1848], rdx
  call rt_alloc32
  mov qword ptr [rbp-1856], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1816]
  mov rdx, [rbp-1856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1848]
  mov rdx, [rbp-1856]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1864], rdx
  call rt_alloc32
  mov qword ptr [rbp-1872], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1808]
  mov rdx, [rbp-1872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1864]
  mov rdx, [rbp-1872]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1214:
  .L1180:
  jmp .L1178
  .L1177:
  mov rax, [rbp-24]
  mov qword ptr [rbp-1880], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1888], rax
  cmp qword ptr [rbp-1888], 8
  jne .L1217
  mov rdx, [rbp-1880]
  mov rax, [rdx+8]
  cmp rax, 1
  jne .L1219
  mov rax, [rbp-16]
  jmp .L1220
  .L1219:
  call rt_alloc16
  mov qword ptr [rbp-1904], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-1912], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1920], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1912]
  mov rdx, [rbp-1920]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1928], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-1936], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1944], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1952], rax
  call rt_alloc32
  mov qword ptr [rbp-1960], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1944]
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1952]
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1968], rdx
  call rt_alloc32
  mov qword ptr [rbp-1976], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1936]
  mov rdx, [rbp-1976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1968]
  mov rdx, [rbp-1976]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1984], rdx
  call rt_alloc32
  mov qword ptr [rbp-1992], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1928]
  mov rdx, [rbp-1992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1984]
  mov rdx, [rbp-1992]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1220:
  jmp .L1218
  .L1217:
  call rt_alloc16
  mov qword ptr [rbp-2000], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-2008], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2016], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2008]
  mov rdx, [rbp-2016]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2024], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-2032], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2040], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2048], rax
  call rt_alloc32
  mov qword ptr [rbp-2056], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2040]
  mov rdx, [rbp-2056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2048]
  mov rdx, [rbp-2056]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2064], rdx
  call rt_alloc32
  mov qword ptr [rbp-2072], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2032]
  mov rdx, [rbp-2072]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2064]
  mov rdx, [rbp-2072]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2080], rdx
  call rt_alloc32
  mov qword ptr [rbp-2088], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-2024]
  mov rdx, [rbp-2088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2080]
  mov rdx, [rbp-2088]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1218:
  .L1178:
  .L1174:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_pureCond
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_pureCond:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L1221:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 6
  jne .L1222
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Inline_x46_scalarArgSyms]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_memStr
  test rax, rax
  je .L1224
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isDivLike
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Core_x46_not
  jmp .L1225
  .L1224:
  mov rax, 0
  .L1225:
  test rax, rax
  je .L1226
  .L1225x:
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_allPure
  .L1226:
  mov rax, 0
  .L1227:
  jmp .L1223
  .L1222:
  cmp rbx, 10
  jne .L1228
  .L1222x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L1229
  .L1228:
  cmp rbx, 8
  jne .L1230
  .L1228x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L1231
  .L1230:
  test rbx, rbx
  jne .L1232
  .L1230x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L1233
  .L1232:
  mov rax, 0
  .L1233:
  .L1231:
  .L1229:
  .L1223:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_allPure
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_allPure:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1234:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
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
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_pureCond
  test rax, rax
  je .L1237
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1234
  .L1237:
  mov rax, 0
  .L1238:
  jmp .L1236
  .L1235:
  cmp qword ptr [rbp-32], 0
  jne .L1239
  .L1235x:
  mov rax, 1
  jmp .L1240
  .L1239:
  call rt_trap_impossible
  .L1240:
  .L1236:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineReps
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineReps:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 608
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1241:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L1242
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L1244
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdi, rbx
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, rax
  mov qword ptr [rbp-104], 0
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineReps
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rbp-144], 0
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, rax
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_countBinderUses
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-136]
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_backendBinderId
  mov qword ptr [rbp-176], rax
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-136]
  call rt_str_from_int
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, rax
  mov qword ptr [rbp-192], 0
  call rt_str_concat
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, rax
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Ir_x46_Model_x46_mkIrBinder
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rbp-216], 0
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-96]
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
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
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
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-136]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-168]
  test rax, rax
  jne .L1246
  mov rdi, [rbp-96]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_pureCond
  test rax, rax
  je .L1248
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rbp-376], 0
  mov rax, [rdx]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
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
  mov rax, rdx
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-456], 0
  jmp .L1249
  .L1248:
  mov rax, [rbp-368]
  .L1249:
  jmp .L1247
  .L1246:
  mov rdi, [rbp-96]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_trivialArg
  test rax, rax
  je .L1250
  mov rax, 1
  jmp .L1251x
  .L1250:
  xor rax, rax
  mov r11, [rbp-168]
  cmp r11, 1
  setle al
  .L1251:
  test rax, rax
  je .L1252
  .L1251x:
  mov rax, 1
  jmp .L1253x
  .L1252:
  mov rdi, [rbp-96]
  mov rsi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_duplicateLambda
  .L1253:
  test rax, rax
  je .L1254
  .L1253x:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rbp-464], 0
  mov rax, [rdx]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-536], rax
  call rt_alloc32
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-544]
  mov qword ptr [rdx], rax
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
  jmp .L1255
  .L1254:
  mov rax, [rbp-368]
  .L1255:
  .L1247:
  jmp .L1245
  .L1244:
  cmp qword ptr [rbp-88], 0
  jne .L1256
  .L1244x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-552], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-560], rax
  mov qword ptr [rbp-568], rbx
  call rt_alloc32
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-576]
  mov qword ptr [rdx], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, rbx
  mov rdx, [rbp-576]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-576], 0
  jmp .L1257
  .L1256:
  call rt_trap_impossible
  .L1257:
  .L1245:
  jmp .L1243
  .L1242:
  cmp qword ptr [rbp-56], 0
  jne .L1258
  .L1242x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-584], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-592], rax
  mov qword ptr [rbp-600], rbx
  call rt_alloc32
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, rbx
  mov rdx, [rbp-608]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-608], 0
  jmp .L1259
  .L1258:
  call rt_trap_impossible
  .L1259:
  .L1243:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tryInline
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tryInline:
  push rbp
  mov rbp, rsp
  sub rsp, 736
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1260:
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_memStr
  test rax, rax
  je .L1261
  lea rax, [rip + rt_zero_ctor]
  jmp .L1262
  .L1261:
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBudget]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L1263
  lea rax, [rip + rt_zero_ctor]
  jmp .L1264
  .L1263:
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9182
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L1265
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  test rax, rax
  je .L1267
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup_x36_s9182
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 1
  jne .L1269
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 0
  jne .L1271
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov rdx, [rbp-224]
  mov rax, [rdx+16]
  mov rdx, [rbp-224]
  mov rax, [rdx+24]
  mov rdx, [rbp-224]
  mov rax, [rdx+32]
  mov rdx, [rbp-224]
  mov rax, [rdx+40]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-224]
  mov rax, [rdx+48]
  mov rdx, [rbp-224]
  mov rax, [rdx+56]
  mov rdx, [rbp-224]
  mov rax, [rdx+64]
  mov rax, [rbp-272]
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  cmp qword ptr [rbp-312], 13
  jne .L1273
  mov rdx, [rbp-304]
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-304]
  mov rax, [rdx+16]
  mov rdx, [rbp-304]
  mov rax, [rdx+24]
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-320]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_runtimeBindersOf
  mov qword ptr [rbp-344], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-352], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-368], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-360]
  mov rsi, rax
  call rt_neq_int
  test rax, rax
  je .L1275
  lea rax, [rip + rt_zero_ctor]
  jmp .L1276
  .L1275:
  mov rax, [rbp-40]
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-392]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_allInlinableArg
  mov qword ptr [rbp-408], rax
  mov rdi, rax
  call vuna_Core_x46_not
  test rax, rax
  je .L1277
  lea rax, [rip + rt_zero_ctor]
  jmp .L1278
  .L1277:
  mov rax, [rbp-40]
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-424]
  mov rsi, [rbp-432]
  mov rdx, [rbp-440]
  mov rcx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineReps
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-456]
  mov rax, [rdx+8]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-456]
  mov rax, [rdx+16]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-464]
  mov rsi, [rbp-336]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-488]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_wrapInlineLets
  mov qword ptr [rbp-504], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_stripTail
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-520], rax
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-544], rax
  mov rax, 1
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-544]
  mov rsi, rax
  call rt_add
  mov rdx, [rbp-528]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-576], rax
  mov rax, 1
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-576]
  mov rsi, rax
  call rt_add
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-520]
  mov rax, [rdx+16]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-480]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-520]
  mov rax, [rdx+32]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-520]
  mov rax, [rdx+40]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-520]
  mov rax, [rdx+48]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-520]
  mov rax, [rdx+56]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-520]
  mov rax, [rdx+64]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov rax, [rdx+72]
  mov qword ptr [rbp-664], rax
  mov rax, 1
  mov qword ptr [rbp-672], rax
  mov rdi, [rbp-664]
  mov rsi, rax
  call rt_add
  mov rdx, [rbp-528]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-520]
  mov rax, [rdx+80]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-528]
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-712], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-704]
  mov rdx, [rbp-720]
  mov qword ptr [rdx], rax
  mov rax, [rbp-712]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-728], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-728]
  mov rdx, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L1278:
  .L1276:
  jmp .L1274
  .L1273:
  lea rax, [rip + rt_zero_ctor]
  .L1274:
  jmp .L1272
  .L1271:
  call rt_trap_impossible
  .L1272:
  jmp .L1270
  .L1269:
  lea rax, [rip + rt_zero_ctor]
  .L1270:
  jmp .L1268
  .L1267:
  lea rax, [rip + rt_zero_ctor]
  .L1268:
  jmp .L1266
  .L1265:
  lea rax, [rip + rt_zero_ctor]
  .L1266:
  .L1264:
  .L1262:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rw
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rw:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1279:
  mov rax, [rbp-16]
  test rax, rax
  jg .L1280
  mov rax, 1
  jmp .L1281x
  .L1280:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+80]
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  call rt_le_int
  .L1281:
  test rax, rax
  je .L1282
  .L1281x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L1283
  .L1282:
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-120]
  mov rax, [rdx]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov rax, [rdx+16]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov rax, [rdx+24]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov rax, [rdx+32]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov rax, [rdx+40]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov rax, [rdx+48]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov rax, [rdx+56]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+64]
  mov qword ptr [rbp-208], rax
  mov rax, 1
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, rax
  call rt_add
  mov rdx, [rbp-128]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+72]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rbp-240], 0
  mov rax, [rdx+80]
  mov qword ptr [rbp-248], rax
  mov rax, 1
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rsi, rax
  call rt_sub
  mov rdx, [rbp-128]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwGo
  .L1283:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwGo_lam1351
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwGo_lam1351:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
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
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-64], rax
  mov rax, rsi
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwGo_lam1382
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwGo_lam1382:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwGo
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwGo:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 4576
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-4552], 0
  mov qword ptr [rbp-4520], 0
  mov qword ptr [rbp-4488], 0
  mov qword ptr [rbp-4456], 0
  mov qword ptr [rbp-4424], 0
  mov qword ptr [rbp-4392], 0
  mov qword ptr [rbp-4360], 0
  mov qword ptr [rbp-2664], 0
  mov qword ptr [rbp-2592], 0
  mov qword ptr [rbp-2088], 0
  mov qword ptr [rbp-2080], 0
  mov qword ptr [rbp-2072], 0
  mov qword ptr [rbp-2064], 0
  mov qword ptr [rbp-2056], 0
  mov qword ptr [rbp-2008], 0
  mov qword ptr [rbp-1960], 0
  mov qword ptr [rbp-1952], 0
  mov qword ptr [rbp-1944], 0
  mov qword ptr [rbp-1936], 0
  mov qword ptr [rbp-1928], 0
  mov qword ptr [rbp-1880], 0
  mov qword ptr [rbp-1872], 0
  mov qword ptr [rbp-1864], 0
  mov qword ptr [rbp-1856], 0
  mov qword ptr [rbp-1808], 0
  mov qword ptr [rbp-1760], 0
  mov qword ptr [rbp-1752], 0
  mov qword ptr [rbp-1744], 0
  mov qword ptr [rbp-1696], 0
  mov qword ptr [rbp-1688], 0
  mov qword ptr [rbp-1680], 0
  mov qword ptr [rbp-1632], 0
  mov qword ptr [rbp-1584], 0
  mov qword ptr [rbp-1536], 0
  mov qword ptr [rbp-1488], 0
  mov qword ptr [rbp-1440], 0
  mov qword ptr [rbp-1432], 0
  mov qword ptr [rbp-1424], 0
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rbp-1368], 0
  mov qword ptr [rbp-1320], 0
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rbp-1256], 0
  mov qword ptr [rbp-1248], 0
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rbp-1128], 0
  mov qword ptr [rbp-1120], 0
  mov qword ptr [rbp-1112], 0
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1056], 0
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
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1284:
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r13, rax
  cmp r13, 14
  jne .L1285
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_flattenApp
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 16
  jne .L1287
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-144], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, [rbp-104]
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  mov qword ptr [rbp-184], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rw
  .L1287:
  cmp r12, 13
  jne .L1289
  .L1287x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-232], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rcx, rax
  mov qword ptr [rbp-264], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rw
  mov qword ptr [rbp-272], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-216]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_runtimeBindersOf
  mov qword ptr [rbp-288], rax
  mov rdi, rax
  mov qword ptr [rbp-288], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-296], rax
  mov rdi, rax
  mov qword ptr [rbp-296], 0
  call rt_nat_to_int
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-104]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-312], rax
  mov rdi, rax
  mov qword ptr [rbp-312], 0
  call rt_nat_to_int
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-304]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L1291
  mov rdi, [rbp-280]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_scalarOnly
  jmp .L1292
  .L1291:
  mov rax, 0
  .L1292:
  test rax, rax
  je .L1293
  .L1292x:
  mov rdi, [rbp-280]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irSize
  mov qword ptr [rbp-328], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Inline_x46_scalarInlineSize]
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rsi, rax
  call rt_le_int
  jmp .L1294
  .L1293:
  mov rax, 0
  .L1294:
  test rax, rax
  je .L1295
  .L1294x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rbp-344], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_runtimeBindersOf
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rcx, rax
  mov qword ptr [rbp-376], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineReps
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-384]
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-416], rax
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-416]
  mov rax, [rdx]
  mov rdx, [rbp-424]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-416]
  mov rax, [rdx+8]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-416]
  mov rax, [rdx+16]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-416]
  mov rax, [rdx+32]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-416]
  mov rax, [rdx+40]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-416]
  mov rax, [rdx+48]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-416]
  mov rax, [rdx+56]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-416]
  mov rax, [rdx+64]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-416]
  mov rax, [rdx+72]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rax, [rdx+80]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-520], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rsi, [rbp-280]
  mov qword ptr [rbp-280], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rsi, rax
  mov qword ptr [rbp-552], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_wrapInlineLets
  mov qword ptr [rbp-560], rax
  mov rdi, rax
  mov qword ptr [rbp-560], 0
  call vuna_Vuna_x46_Ir_x46_TailMark_x46_stripTail
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-528]
  mov rsi, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rw
  .L1295:
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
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
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-648], rax
  mov rdi, [rbp-584]
  mov rsi, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rcx, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwApp
  .L1289:
  cmp r12, 1
  jne .L1297
  .L1289x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rbp-664], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-680], rax
  mov rdi, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rsi, rax
  mov qword ptr [rbp-680], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_defRuntimeArity
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-696], rax
  cmp qword ptr [rbp-696], 1
  jne .L1299
  mov rdx, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-104]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-712], rax
  mov rdi, rax
  mov qword ptr [rbp-712], 0
  call rt_nat_to_int
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-728], rax
  mov rdi, [rbp-720]
  mov rsi, rax
  mov qword ptr [rbp-728], 0
  call rt_gt_int
  test rax, rax
  je .L1301
  mov rdi, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_splitAt
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-744], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rdx, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-760], rax
  mov rdi, [rbp-736]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-768], rax
  mov rdi, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rsi, rax
  mov qword ptr [rbp-768], 0
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  mov qword ptr [rbp-776], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-808], rax
  mov rdi, [rbp-784]
  mov rsi, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rdx, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rcx, rax
  mov qword ptr [rbp-808], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rw
  mov qword ptr [rbp-816], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-816]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-736]
  mov qword ptr [rbp-736], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-848], rax
  mov rdi, [rbp-816]
  mov qword ptr [rbp-816], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-856], rax
  mov rdi, [rbp-824]
  mov rsi, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rdx, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rcx, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwApplied
  .L1301:
  mov rdi, [rbp-24]
  mov rsi, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rdx, [rbp-104]
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tryInline
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-872], rax
  cmp qword ptr [rbp-872], 1
  jne .L1303
  mov rdx, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-880], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-896], rax
  mov rdi, [rbp-880]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-904], rax
  mov rdi, [rbp-880]
  mov qword ptr [rbp-880], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-888]
  mov rsi, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rdx, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rw
  .L1303:
  cmp qword ptr [rbp-872], 0
  jne .L1305
  .L1303x:
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-952], rax
  mov rdi, [rbp-920]
  mov rsi, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rdx, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rcx, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwApp
  .L1305:
  call rt_trap_impossible
  .L1306:
  .L1304:
  .L1302:
  jmp .L1300
  .L1299:
  cmp qword ptr [rbp-696], 0
  jne .L1307
  .L1299x:
  mov rdi, [rbp-24]
  mov rsi, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rdx, [rbp-104]
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tryInline
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-968], rax
  cmp qword ptr [rbp-968], 1
  jne .L1309
  mov rdx, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-976], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-984], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-992], rax
  mov rdi, [rbp-976]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1000], rax
  mov rdi, [rbp-976]
  mov qword ptr [rbp-976], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1008], rax
  mov rdi, [rbp-984]
  mov rsi, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rdx, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rw
  .L1309:
  cmp qword ptr [rbp-968], 0
  jne .L1311
  .L1309x:
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1016], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1048], rax
  mov rdi, [rbp-1016]
  mov rsi, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov rdx, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov rcx, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwApp
  .L1311:
  call rt_trap_impossible
  .L1312:
  .L1310:
  jmp .L1308
  .L1307:
  call rt_trap_impossible
  .L1308:
  .L1300:
  jmp .L1298
  .L1297:
  test r12, r12
  jne .L1313
  .L1297x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1064], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1072], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1096], rax
  mov rdi, [rbp-1064]
  mov rsi, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rdx, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov rcx, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwApp
  .L1313:
  cmp r12, 2
  jne .L1315
  .L1313x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov rax, [rdx+24]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1144], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1168], rax
  mov rdi, [rbp-1136]
  mov rsi, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov rdx, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rcx, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwApp
  .L1315:
  cmp r12, 3
  jne .L1317
  .L1315x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov rax, [rdx+24]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1216], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-1224], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-1232], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1240], rax
  mov rdi, [rbp-1208]
  mov rsi, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov rdx, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov rcx, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwApp
  .L1317:
  cmp r12, 4
  jne .L1319
  .L1317x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov rax, [rdx+24]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1288], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-1296], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1312], rax
  mov rdi, [rbp-1280]
  mov rsi, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov rdx, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov rcx, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwApp
  .L1319:
  cmp r12, 5
  jne .L1321
  .L1319x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1336], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-1344], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-1352], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1360], rax
  mov rdi, [rbp-1328]
  mov rsi, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov rdx, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov rcx, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwApp
  .L1321:
  cmp r12, 6
  jne .L1323
  .L1321x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1384], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1392], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-1400], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-1408], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1416], rax
  mov rdi, [rbp-1384]
  mov rsi, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov rdx, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov rcx, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwApp
  .L1323:
  cmp r12, 7
  jne .L1325
  .L1323x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1448], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1456], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-1464], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-1472], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1480], rax
  mov rdi, [rbp-1448]
  mov rsi, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov rdx, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rcx, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwApp
  .L1325:
  cmp r12, 8
  jne .L1327
  .L1325x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1496], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1504], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-1512], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-1520], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1528], rax
  mov rdi, [rbp-1496]
  mov rsi, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov rdx, [rbp-1512]
  mov qword ptr [rbp-1512], 0
  mov rcx, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwApp
  .L1327:
  cmp r12, 9
  jne .L1329
  .L1327x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1544], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1552], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-1560], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-1568], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1576], rax
  mov rdi, [rbp-1544]
  mov rsi, [rbp-1552]
  mov qword ptr [rbp-1552], 0
  mov rdx, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov rcx, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwApp
  .L1329:
  cmp r12, 10
  jne .L1331
  .L1329x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1592], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1600], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-1608], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-1616], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1624], rax
  mov rdi, [rbp-1592]
  mov rsi, [rbp-1600]
  mov qword ptr [rbp-1600], 0
  mov rdx, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  mov rcx, [rbp-1616]
  mov qword ptr [rbp-1616], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwApp
  .L1331:
  cmp r12, 11
  jne .L1333
  .L1331x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1640], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1648], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-1656], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-1664], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1672], rax
  mov rdi, [rbp-1640]
  mov rsi, [rbp-1648]
  mov qword ptr [rbp-1648], 0
  mov rdx, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov rcx, [rbp-1664]
  mov qword ptr [rbp-1664], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwApp
  .L1333:
  cmp r12, 12
  jne .L1335
  .L1333x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1704], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1712], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-1720], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-1728], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1736], rax
  mov rdi, [rbp-1704]
  mov rsi, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  mov rdx, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  mov rcx, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwApp
  .L1335:
  cmp r12, 14
  jne .L1337
  .L1335x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1768], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1776], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-1784], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-1792], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1800], rax
  mov rdi, [rbp-1768]
  mov rsi, [rbp-1776]
  mov qword ptr [rbp-1776], 0
  mov rdx, [rbp-1784]
  mov qword ptr [rbp-1784], 0
  mov rcx, [rbp-1792]
  mov qword ptr [rbp-1792], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwApp
  .L1337:
  cmp r12, 15
  jne .L1339
  .L1337x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1816], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1824], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-1832], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-1840], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1848], rax
  mov rdi, [rbp-1816]
  mov rsi, [rbp-1824]
  mov qword ptr [rbp-1824], 0
  mov rdx, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  mov rcx, [rbp-1840]
  mov qword ptr [rbp-1840], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwApp
  .L1339:
  cmp r12, 17
  jne .L1341
  .L1339x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov rax, [rdx+24]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1888], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1896], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-1904], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-1912], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1920], rax
  mov rdi, [rbp-1888]
  mov rsi, [rbp-1896]
  mov qword ptr [rbp-1896], 0
  mov rdx, [rbp-1904]
  mov qword ptr [rbp-1904], 0
  mov rcx, [rbp-1912]
  mov qword ptr [rbp-1912], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwApp
  .L1341:
  cmp r12, 18
  jne .L1343
  .L1341x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov rax, [rdx+24]
  mov rdx, [rbp-112]
  mov rax, [rdx+32]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+40]
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1968], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1976], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-1984], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-1992], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2000], rax
  mov rdi, [rbp-1968]
  mov rsi, [rbp-1976]
  mov qword ptr [rbp-1976], 0
  mov rdx, [rbp-1984]
  mov qword ptr [rbp-1984], 0
  mov rcx, [rbp-1992]
  mov qword ptr [rbp-1992], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwApp
  .L1343:
  cmp r12, 19
  jne .L1345
  .L1343x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2016], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2024], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-2032], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-2040], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2048], rax
  mov rdi, [rbp-2016]
  mov rsi, [rbp-2024]
  mov qword ptr [rbp-2024], 0
  mov rdx, [rbp-2032]
  mov qword ptr [rbp-2032], 0
  mov rcx, [rbp-2040]
  mov qword ptr [rbp-2040], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwApp
  .L1345:
  cmp r12, 20
  jne .L1347
  .L1345x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov rax, [rdx+24]
  mov rdx, [rbp-112]
  mov rax, [rdx+32]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+40]
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2096], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-2112], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-2120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2128], rax
  mov rdi, [rbp-2096]
  mov rsi, [rbp-2104]
  mov qword ptr [rbp-2104], 0
  mov rdx, [rbp-2112]
  mov qword ptr [rbp-2112], 0
  mov rcx, [rbp-2120]
  mov qword ptr [rbp-2120], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwApp
  .L1347:
  call rt_trap_impossible
  .L1348:
  .L1346:
  .L1344:
  .L1342:
  .L1340:
  .L1338:
  .L1336:
  .L1334:
  .L1332:
  .L1330:
  .L1328:
  .L1326:
  .L1324:
  .L1322:
  .L1320:
  .L1318:
  .L1316:
  .L1314:
  .L1298:
  .L1290:
  .L1288:
  jmp .L1286
  .L1285:
  cmp r13, 2
  jne .L1349
  .L1285x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2136], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2144], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2152], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-2160], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2168], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2176], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwGo_lam1351]
  mov rdx, [rbp-2176]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-2176]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-2136]
  mov qword ptr [rbp-2136], 0
  mov rdx, [rbp-2176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2144]
  mov qword ptr [rbp-2144], 0
  mov rdx, [rbp-2176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2152]
  mov qword ptr [rbp-2152], 0
  mov rdx, [rbp-2176]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2176], 0
  mov qword ptr [rbp-2184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2192], rax
  mov rax, [rbp-2160]
  mov qword ptr [rbp-2160], 0
  mov qword ptr [rbp-2200], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2208], rax
  mov rdi, [rbp-2168]
  mov rsi, [rbp-2184]
  mov qword ptr [rbp-2184], 0
  mov rdx, [rbp-2192]
  mov qword ptr [rbp-2192], 0
  mov rcx, [rbp-2200]
  mov qword ptr [rbp-2200], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mapList
  .L1349:
  cmp r13, 3
  jne .L1352
  .L1349x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2216], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2224], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2232], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-2240], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2256], rax
  mov rax, [rbp-2216]
  mov qword ptr [rbp-2216], 0
  mov qword ptr [rbp-2264], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2272], rax
  mov rdi, [rbp-2248]
  mov rsi, [rbp-2256]
  mov qword ptr [rbp-2256], 0
  mov rdx, [rbp-2264]
  mov qword ptr [rbp-2264], 0
  mov rcx, rax
  mov qword ptr [rbp-2272], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rw
  mov qword ptr [rbp-2280], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-2288], rax
  mov rax, [rbp-2224]
  mov qword ptr [rbp-2224], 0
  mov qword ptr [rbp-2296], rax
  mov rax, [rbp-2232]
  mov qword ptr [rbp-2232], 0
  mov qword ptr [rbp-2304], rax
  mov rax, [rbp-2240]
  mov qword ptr [rbp-2240], 0
  mov qword ptr [rbp-2312], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2320], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-2288]
  mov qword ptr [rbp-2288], 0
  mov rdx, [rbp-2320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2296]
  mov qword ptr [rbp-2296], 0
  mov rdx, [rbp-2320]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2304]
  mov qword ptr [rbp-2304], 0
  mov rdx, [rbp-2320]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2312]
  mov qword ptr [rbp-2312], 0
  mov rdx, [rbp-2320]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2320], 0
  mov qword ptr [rbp-2328], rax
  mov rdi, [rbp-2280]
  mov qword ptr [rbp-2280], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-2336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2344], rax
  mov rax, [rbp-2328]
  mov qword ptr [rbp-2328], 0
  mov rdx, [rbp-2344]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2336]
  mov qword ptr [rbp-2336], 0
  mov rdx, [rbp-2344]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2344], 0
  jmp .L1353
  .L1352:
  cmp r13, 4
  jne .L1354
  .L1352x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2352], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2360], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2368], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-2376], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2384], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2392], rax
  mov rax, [rbp-2352]
  mov qword ptr [rbp-2352], 0
  mov qword ptr [rbp-2400], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2408], rax
  mov rdi, [rbp-2384]
  mov rsi, [rbp-2392]
  mov qword ptr [rbp-2392], 0
  mov rdx, [rbp-2400]
  mov qword ptr [rbp-2400], 0
  mov rcx, rax
  mov qword ptr [rbp-2408], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rw
  mov qword ptr [rbp-2416], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2424], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2432], rax
  mov rax, [rbp-2368]
  mov qword ptr [rbp-2368], 0
  mov qword ptr [rbp-2440], rax
  mov rdi, [rbp-2416]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-2448], rax
  mov rdi, [rbp-2424]
  mov rsi, [rbp-2432]
  mov qword ptr [rbp-2432], 0
  mov rdx, [rbp-2440]
  mov qword ptr [rbp-2440], 0
  mov rcx, rax
  mov qword ptr [rbp-2448], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mapFieldsKeep
  mov qword ptr [rbp-2456], rax
  mov rdi, [rbp-2416]
  mov qword ptr [rbp-2416], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-2464], rax
  mov rax, [rbp-2360]
  mov qword ptr [rbp-2360], 0
  mov qword ptr [rbp-2472], rax
  mov rdi, [rbp-2456]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-2480], rax
  mov rax, [rbp-2376]
  mov qword ptr [rbp-2376], 0
  mov qword ptr [rbp-2488], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2496], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-2464]
  mov qword ptr [rbp-2464], 0
  mov rdx, [rbp-2496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2472]
  mov qword ptr [rbp-2472], 0
  mov rdx, [rbp-2496]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2480]
  mov qword ptr [rbp-2480], 0
  mov rdx, [rbp-2496]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2488]
  mov qword ptr [rbp-2488], 0
  mov rdx, [rbp-2496]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2496], 0
  mov qword ptr [rbp-2504], rax
  mov rdi, [rbp-2456]
  mov qword ptr [rbp-2456], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-2512], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2520], rax
  mov rax, [rbp-2504]
  mov qword ptr [rbp-2504], 0
  mov rdx, [rbp-2520]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2512]
  mov qword ptr [rbp-2512], 0
  mov rdx, [rbp-2520]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2520], 0
  jmp .L1355
  .L1354:
  cmp r13, 6
  jne .L1356
  .L1354x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2528], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2536], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2544], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2552], rax
  mov rax, [rbp-2536]
  mov qword ptr [rbp-2536], 0
  mov qword ptr [rbp-2560], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2568], rax
  mov rdi, [rbp-2544]
  mov rsi, [rbp-2552]
  mov qword ptr [rbp-2552], 0
  mov rdx, [rbp-2560]
  mov qword ptr [rbp-2560], 0
  mov rcx, rax
  mov qword ptr [rbp-2568], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mapIrs
  mov qword ptr [rbp-2576], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-2584], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_splitIfArgs
  mov qword ptr [rbp-2600], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2608], rax
  cmp qword ptr [rbp-2608], 0
  jne .L1358
  mov rax, [rbp-2528]
  mov qword ptr [rbp-2528], 0
  mov qword ptr [rbp-2616], rax
  mov rax, [rbp-2584]
  mov qword ptr [rbp-2584], 0
  mov qword ptr [rbp-2624], rax
  call rt_alloc32
  mov qword ptr [rbp-2632], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-2616]
  mov qword ptr [rbp-2616], 0
  mov rdx, [rbp-2632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2624]
  mov qword ptr [rbp-2624], 0
  mov rdx, [rbp-2632]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2632], 0
  mov qword ptr [rbp-2640], rax
  mov rdi, [rbp-2576]
  mov qword ptr [rbp-2576], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-2648], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2656], rax
  mov rax, [rbp-2640]
  mov qword ptr [rbp-2640], 0
  mov rdx, [rbp-2656]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2648]
  mov qword ptr [rbp-2648], 0
  mov rdx, [rbp-2656]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2656], 0
  jmp .L1359
  .L1358:
  cmp qword ptr [rbp-2608], 1
  jne .L1360
  .L1358x:
  mov rdx, [rbp-2600]
  mov qword ptr [rbp-2600], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2672], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2680], rax
  mov rdx, [rbp-2672]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2688], rax
  mov rdx, [rbp-2672]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2696], rax
  mov rdx, [rbp-2672]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2704], rax
  mov rdx, [rbp-2672]
  mov qword ptr [rbp-2672], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-2712], rax
  mov rdi, [rbp-2528]
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-2720], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Inline_x46_scalarArgSyms]
  mov qword ptr [rbp-2728], rax
  mov rdi, [rbp-2720]
  mov qword ptr [rbp-2720], 0
  mov rsi, rax
  mov qword ptr [rbp-2728], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_memStr
  test rax, rax
  je .L1362
  mov rdi, [rbp-2680]
  mov rsi, [rbp-2712]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_smallOtherArgs
  jmp .L1363
  .L1362:
  mov rax, 0
  .L1363:
  test rax, rax
  je .L1364
  .L1363x:
  mov rax, [rbp-2528]
  mov qword ptr [rbp-2736], rax
  mov rax, [rbp-2680]
  mov qword ptr [rbp-2744], rax
  mov rax, [rbp-2696]
  mov qword ptr [rbp-2696], 0
  mov qword ptr [rbp-2752], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2760], rax
  call rt_alloc32
  mov qword ptr [rbp-2768], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2752]
  mov qword ptr [rbp-2752], 0
  mov rdx, [rbp-2768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2760]
  mov qword ptr [rbp-2760], 0
  mov rdx, [rbp-2768]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2768], 0
  mov qword ptr [rbp-2776], rax
  mov rax, [rbp-2712]
  mov qword ptr [rbp-2784], rax
  mov rdi, [rbp-2776]
  mov qword ptr [rbp-2776], 0
  mov rsi, rax
  mov qword ptr [rbp-2784], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-2792], rax
  mov rdi, [rbp-2744]
  mov qword ptr [rbp-2744], 0
  mov rsi, rax
  mov qword ptr [rbp-2792], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-2800], rax
  call rt_alloc32
  mov qword ptr [rbp-2808], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-2736]
  mov qword ptr [rbp-2736], 0
  mov rdx, [rbp-2808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2800]
  mov qword ptr [rbp-2800], 0
  mov rdx, [rbp-2808]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2808], 0
  mov qword ptr [rbp-2816], rax
  mov rax, [rbp-2528]
  mov qword ptr [rbp-2528], 0
  mov qword ptr [rbp-2824], rax
  mov rax, [rbp-2680]
  mov qword ptr [rbp-2680], 0
  mov qword ptr [rbp-2832], rax
  mov rax, [rbp-2704]
  mov qword ptr [rbp-2704], 0
  mov qword ptr [rbp-2840], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2848], rax
  call rt_alloc32
  mov qword ptr [rbp-2856], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2840]
  mov qword ptr [rbp-2840], 0
  mov rdx, [rbp-2856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2848]
  mov qword ptr [rbp-2848], 0
  mov rdx, [rbp-2856]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2856], 0
  mov qword ptr [rbp-2864], rax
  mov rax, [rbp-2712]
  mov qword ptr [rbp-2712], 0
  mov qword ptr [rbp-2872], rax
  mov rdi, [rbp-2864]
  mov qword ptr [rbp-2864], 0
  mov rsi, rax
  mov qword ptr [rbp-2872], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-2880], rax
  mov rdi, [rbp-2832]
  mov qword ptr [rbp-2832], 0
  mov rsi, rax
  mov qword ptr [rbp-2880], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-2888], rax
  call rt_alloc32
  mov qword ptr [rbp-2896], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-2824]
  mov qword ptr [rbp-2824], 0
  mov rdx, [rbp-2896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2888]
  mov qword ptr [rbp-2888], 0
  mov rdx, [rbp-2896]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2896], 0
  mov qword ptr [rbp-2904], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2912], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2920], rax
  mov rax, [rbp-2688]
  mov qword ptr [rbp-2688], 0
  mov qword ptr [rbp-2928], rax
  mov rax, [rbp-2816]
  mov qword ptr [rbp-2816], 0
  mov qword ptr [rbp-2936], rax
  mov rax, [rbp-2904]
  mov qword ptr [rbp-2904], 0
  mov qword ptr [rbp-2944], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2952], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-2928]
  mov qword ptr [rbp-2928], 0
  mov rdx, [rbp-2952]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2936]
  mov qword ptr [rbp-2936], 0
  mov rdx, [rbp-2952]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2944]
  mov qword ptr [rbp-2944], 0
  mov rdx, [rbp-2952]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2952], 0
  mov qword ptr [rbp-2960], rax
  mov rdi, [rbp-2576]
  mov qword ptr [rbp-2576], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-2968], rax
  mov rdi, [rbp-2912]
  mov rsi, [rbp-2920]
  mov qword ptr [rbp-2920], 0
  mov rdx, [rbp-2960]
  mov qword ptr [rbp-2960], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rw
  .L1364:
  mov rax, [rbp-2528]
  mov qword ptr [rbp-2528], 0
  mov qword ptr [rbp-2976], rax
  mov rax, [rbp-2584]
  mov qword ptr [rbp-2584], 0
  mov qword ptr [rbp-2984], rax
  call rt_alloc32
  mov qword ptr [rbp-2992], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-2976]
  mov qword ptr [rbp-2976], 0
  mov rdx, [rbp-2992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2984]
  mov qword ptr [rbp-2984], 0
  mov rdx, [rbp-2992]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2992], 0
  mov qword ptr [rbp-3000], rax
  mov rdi, [rbp-2576]
  mov qword ptr [rbp-2576], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-3008], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3016], rax
  mov rax, [rbp-3000]
  mov qword ptr [rbp-3000], 0
  mov rdx, [rbp-3016]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3008]
  mov qword ptr [rbp-3008], 0
  mov rdx, [rbp-3016]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L1365:
  jmp .L1361
  .L1360:
  call rt_trap_impossible
  .L1361:
  .L1359:
  jmp .L1357
  .L1356:
  cmp r13, 7
  jne .L1366
  .L1356x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3024], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-3032], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-3040], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-3048], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3056], rax
  mov rax, [rbp-3040]
  mov qword ptr [rbp-3040], 0
  mov qword ptr [rbp-3064], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3072], rax
  mov rdi, [rbp-3048]
  mov rsi, [rbp-3056]
  mov qword ptr [rbp-3056], 0
  mov rdx, [rbp-3064]
  mov qword ptr [rbp-3064], 0
  mov rcx, rax
  mov qword ptr [rbp-3072], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rw
  mov qword ptr [rbp-3080], rax
  mov rax, [rbp-3024]
  mov qword ptr [rbp-3024], 0
  mov qword ptr [rbp-3088], rax
  mov rax, [rbp-3032]
  mov qword ptr [rbp-3032], 0
  mov qword ptr [rbp-3096], rax
  mov rdi, [rbp-3080]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-3104], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3112], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-3088]
  mov qword ptr [rbp-3088], 0
  mov rdx, [rbp-3112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3096]
  mov qword ptr [rbp-3096], 0
  mov rdx, [rbp-3112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3104]
  mov qword ptr [rbp-3104], 0
  mov rdx, [rbp-3112]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-3112], 0
  mov qword ptr [rbp-3120], rax
  mov rdi, [rbp-3080]
  mov qword ptr [rbp-3080], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-3128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3136], rax
  mov rax, [rbp-3120]
  mov qword ptr [rbp-3120], 0
  mov rdx, [rbp-3136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3128]
  mov qword ptr [rbp-3128], 0
  mov rdx, [rbp-3136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3136], 0
  jmp .L1367
  .L1366:
  cmp r13, 15
  jne .L1368
  .L1366x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3144], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-3152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3160], rax
  mov rax, [rbp-3144]
  mov qword ptr [rbp-3144], 0
  mov qword ptr [rbp-3168], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3176], rax
  mov rdi, [rbp-3152]
  mov rsi, [rbp-3160]
  mov qword ptr [rbp-3160], 0
  mov rdx, [rbp-3168]
  mov qword ptr [rbp-3168], 0
  mov rcx, rax
  mov qword ptr [rbp-3176], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rw
  mov qword ptr [rbp-3184], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-3192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3200], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-3192]
  mov qword ptr [rbp-3192], 0
  mov rdx, [rbp-3200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3200], 0
  mov qword ptr [rbp-3208], rax
  mov rdi, [rbp-3184]
  mov qword ptr [rbp-3184], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-3216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3224], rax
  mov rax, [rbp-3208]
  mov qword ptr [rbp-3208], 0
  mov rdx, [rbp-3224]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3216]
  mov qword ptr [rbp-3216], 0
  mov rdx, [rbp-3224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3224], 0
  jmp .L1369
  .L1368:
  cmp r13, 12
  jne .L1370
  .L1368x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3232], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-3240], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-3248], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-3256], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3264], rax
  mov rax, [rbp-3240]
  mov qword ptr [rbp-3240], 0
  mov qword ptr [rbp-3272], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3280], rax
  mov rdi, [rbp-3256]
  mov rsi, [rbp-3264]
  mov qword ptr [rbp-3264], 0
  mov rdx, [rbp-3272]
  mov qword ptr [rbp-3272], 0
  mov rcx, rax
  mov qword ptr [rbp-3280], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rw
  mov qword ptr [rbp-3288], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-3296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3304], rax
  mov rax, [rbp-3248]
  mov qword ptr [rbp-3248], 0
  mov qword ptr [rbp-3312], rax
  mov rdi, [rbp-3288]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-3320], rax
  mov rdi, [rbp-3296]
  mov rsi, [rbp-3304]
  mov qword ptr [rbp-3304], 0
  mov rdx, [rbp-3312]
  mov qword ptr [rbp-3312], 0
  mov rcx, rax
  mov qword ptr [rbp-3320], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rw
  mov qword ptr [rbp-3328], rax
  mov rax, [rbp-3232]
  mov qword ptr [rbp-3232], 0
  mov qword ptr [rbp-3336], rax
  mov rdi, [rbp-3288]
  mov qword ptr [rbp-3288], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-3344], rax
  mov rdi, [rbp-3328]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-3352], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3360], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-3336]
  mov qword ptr [rbp-3336], 0
  mov rdx, [rbp-3360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3344]
  mov qword ptr [rbp-3344], 0
  mov rdx, [rbp-3360]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3352]
  mov qword ptr [rbp-3352], 0
  mov rdx, [rbp-3360]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-3360], 0
  mov qword ptr [rbp-3368], rax
  mov rdi, [rbp-3328]
  mov qword ptr [rbp-3328], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-3376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3384], rax
  mov rax, [rbp-3368]
  mov qword ptr [rbp-3368], 0
  mov rdx, [rbp-3384]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3376]
  mov qword ptr [rbp-3376], 0
  mov rdx, [rbp-3384]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3384], 0
  jmp .L1371
  .L1370:
  cmp r13, 13
  jne .L1372
  .L1370x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3392], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-3400], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-3408], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-3416], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3424], rax
  mov rax, [rbp-3408]
  mov qword ptr [rbp-3408], 0
  mov qword ptr [rbp-3432], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3440], rax
  mov rdi, [rbp-3416]
  mov rsi, [rbp-3424]
  mov qword ptr [rbp-3424], 0
  mov rdx, [rbp-3432]
  mov qword ptr [rbp-3432], 0
  mov rcx, rax
  mov qword ptr [rbp-3440], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rw
  mov qword ptr [rbp-3448], rax
  mov rax, [rbp-3392]
  mov qword ptr [rbp-3392], 0
  mov qword ptr [rbp-3456], rax
  mov rax, [rbp-3400]
  mov qword ptr [rbp-3400], 0
  mov qword ptr [rbp-3464], rax
  mov rdi, [rbp-3448]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-3472], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3480], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-3456]
  mov qword ptr [rbp-3456], 0
  mov rdx, [rbp-3480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3464]
  mov qword ptr [rbp-3464], 0
  mov rdx, [rbp-3480]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3472]
  mov qword ptr [rbp-3472], 0
  mov rdx, [rbp-3480]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-3480], 0
  mov qword ptr [rbp-3488], rax
  mov rdi, [rbp-3448]
  mov qword ptr [rbp-3448], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-3496], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3504], rax
  mov rax, [rbp-3488]
  mov qword ptr [rbp-3488], 0
  mov rdx, [rbp-3504]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3496]
  mov qword ptr [rbp-3496], 0
  mov rdx, [rbp-3504]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3504], 0
  jmp .L1373
  .L1372:
  cmp r13, 16
  jne .L1374
  .L1372x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3512], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-3520], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-3528], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-3536], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3544], rax
  mov rax, [rbp-3512]
  mov qword ptr [rbp-3512], 0
  mov qword ptr [rbp-3552], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3560], rax
  mov rdi, [rbp-3536]
  mov rsi, [rbp-3544]
  mov qword ptr [rbp-3544], 0
  mov rdx, [rbp-3552]
  mov qword ptr [rbp-3552], 0
  mov rcx, rax
  mov qword ptr [rbp-3560], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rw
  mov qword ptr [rbp-3568], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-3576], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3584], rax
  mov rax, [rbp-3520]
  mov qword ptr [rbp-3520], 0
  mov qword ptr [rbp-3592], rax
  mov rdi, [rbp-3568]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-3600], rax
  mov rdi, [rbp-3576]
  mov rsi, [rbp-3584]
  mov qword ptr [rbp-3584], 0
  mov rdx, [rbp-3592]
  mov qword ptr [rbp-3592], 0
  mov rcx, rax
  mov qword ptr [rbp-3600], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rw
  mov qword ptr [rbp-3608], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-3616], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3624], rax
  mov rax, [rbp-3528]
  mov qword ptr [rbp-3528], 0
  mov qword ptr [rbp-3632], rax
  mov rdi, [rbp-3608]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-3640], rax
  mov rdi, [rbp-3616]
  mov rsi, [rbp-3624]
  mov qword ptr [rbp-3624], 0
  mov rdx, [rbp-3632]
  mov qword ptr [rbp-3632], 0
  mov rcx, rax
  mov qword ptr [rbp-3640], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rw
  mov qword ptr [rbp-3648], rax
  mov rdi, [rbp-3568]
  mov qword ptr [rbp-3568], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-3656], rax
  mov rdi, [rbp-3608]
  mov qword ptr [rbp-3608], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-3664], rax
  mov rdi, [rbp-3648]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-3672], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3680], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-3656]
  mov qword ptr [rbp-3656], 0
  mov rdx, [rbp-3680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3664]
  mov qword ptr [rbp-3664], 0
  mov rdx, [rbp-3680]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3672]
  mov qword ptr [rbp-3672], 0
  mov rdx, [rbp-3680]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-3680], 0
  mov qword ptr [rbp-3688], rax
  mov rdi, [rbp-3648]
  mov qword ptr [rbp-3648], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-3696], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3704], rax
  mov rax, [rbp-3688]
  mov qword ptr [rbp-3688], 0
  mov rdx, [rbp-3704]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3696]
  mov qword ptr [rbp-3696], 0
  mov rdx, [rbp-3704]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3704], 0
  jmp .L1375
  .L1374:
  cmp r13, 17
  jne .L1376
  .L1374x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3712], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-3720], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-3728], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-3736], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-3744], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3752], rax
  mov rax, [rbp-3728]
  mov qword ptr [rbp-3728], 0
  mov qword ptr [rbp-3760], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3768], rax
  mov rdi, [rbp-3744]
  mov rsi, [rbp-3752]
  mov qword ptr [rbp-3752], 0
  mov rdx, [rbp-3760]
  mov qword ptr [rbp-3760], 0
  mov rcx, rax
  mov qword ptr [rbp-3768], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rw
  mov qword ptr [rbp-3776], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-3784], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-3792], rax
  mov rax, [rbp-3736]
  mov qword ptr [rbp-3736], 0
  mov qword ptr [rbp-3800], rax
  mov rdi, [rbp-3776]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-3808], rax
  mov rdi, [rbp-3784]
  mov rsi, [rbp-3792]
  mov qword ptr [rbp-3792], 0
  mov rdx, [rbp-3800]
  mov qword ptr [rbp-3800], 0
  mov rcx, rax
  mov qword ptr [rbp-3808], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mapAlts
  mov qword ptr [rbp-3816], rax
  mov rax, [rbp-3712]
  mov qword ptr [rbp-3712], 0
  mov qword ptr [rbp-3824], rax
  mov rax, [rbp-3720]
  mov qword ptr [rbp-3720], 0
  mov qword ptr [rbp-3832], rax
  mov rdi, [rbp-3776]
  mov qword ptr [rbp-3776], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-3840], rax
  mov rdi, [rbp-3816]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-3848], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3856], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-3824]
  mov qword ptr [rbp-3824], 0
  mov rdx, [rbp-3856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3832]
  mov qword ptr [rbp-3832], 0
  mov rdx, [rbp-3856]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3840]
  mov qword ptr [rbp-3840], 0
  mov rdx, [rbp-3856]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-3848]
  mov qword ptr [rbp-3848], 0
  mov rdx, [rbp-3856]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-3856], 0
  mov qword ptr [rbp-3864], rax
  mov rdi, [rbp-3816]
  mov qword ptr [rbp-3816], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-3872], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3880], rax
  mov rax, [rbp-3864]
  mov qword ptr [rbp-3864], 0
  mov rdx, [rbp-3880]
  mov qword ptr [rdx], rax
  mov rax, [rbp-3872]
  mov qword ptr [rbp-3872], 0
  mov rdx, [rbp-3880]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3880], 0
  jmp .L1377
  .L1376:
  cmp r13, 18
  jne .L1378
  .L1376x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3888], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-3896], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-3904], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov qword ptr [rbp-3912], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-3920], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-3928], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3936], rax
  mov rax, [rbp-3888]
  mov qword ptr [rbp-3888], 0
  mov qword ptr [rbp-3944], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3952], rax
  mov rdi, [rbp-3928]
  mov rsi, [rbp-3936]
  mov qword ptr [rbp-3936], 0
  mov rdx, [rbp-3944]
  mov qword ptr [rbp-3944], 0
  mov rcx, rax
  mov qword ptr [rbp-3952], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rw
  mov qword ptr [rbp-3960], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-3968], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-3976], rax
  mov rax, [rbp-3904]
  mov qword ptr [rbp-3904], 0
  mov qword ptr [rbp-3984], rax
  mov rdi, [rbp-3960]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-3992], rax
  mov rdi, [rbp-3968]
  mov rsi, [rbp-3976]
  mov qword ptr [rbp-3976], 0
  mov rdx, [rbp-3984]
  mov qword ptr [rbp-3984], 0
  mov rcx, rax
  mov qword ptr [rbp-3992], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mapAltMaybe
  mov qword ptr [rbp-4000], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-4008], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-4016], rax
  mov rax, [rbp-3912]
  mov qword ptr [rbp-3912], 0
  mov qword ptr [rbp-4024], rax
  mov rdi, [rbp-4000]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-4032], rax
  mov rdi, [rbp-4008]
  mov rsi, [rbp-4016]
  mov qword ptr [rbp-4016], 0
  mov rdx, [rbp-4024]
  mov qword ptr [rbp-4024], 0
  mov rcx, rax
  mov qword ptr [rbp-4032], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mapAltMaybe
  mov qword ptr [rbp-4040], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-4048], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-4056], rax
  mov rax, [rbp-3920]
  mov qword ptr [rbp-3920], 0
  mov qword ptr [rbp-4064], rax
  mov rdi, [rbp-4040]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-4072], rax
  mov rdi, [rbp-4048]
  mov rsi, [rbp-4056]
  mov qword ptr [rbp-4056], 0
  mov rdx, [rbp-4064]
  mov qword ptr [rbp-4064], 0
  mov rcx, rax
  mov qword ptr [rbp-4072], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mapAltMaybe
  mov qword ptr [rbp-4080], rax
  mov rdi, [rbp-3960]
  mov qword ptr [rbp-3960], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-4088], rax
  mov rax, [rbp-3896]
  mov qword ptr [rbp-4096], rax
  mov rdi, [rbp-4000]
  mov qword ptr [rbp-4000], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-4104], rax
  mov rdi, [rbp-4040]
  mov qword ptr [rbp-4040], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-4112], rax
  mov rdi, [rbp-4080]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-4120], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-4128], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-4088]
  mov qword ptr [rbp-4088], 0
  mov rdx, [rbp-4128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4096]
  mov rdx, [rbp-4128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-4104]
  mov qword ptr [rbp-4104], 0
  mov rdx, [rbp-4128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-4112]
  mov qword ptr [rbp-4112], 0
  mov rdx, [rbp-4128]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-4120]
  mov qword ptr [rbp-4120], 0
  mov rdx, [rbp-4128]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-4128], 0
  mov qword ptr [rbp-4136], rax
  mov rdi, [rbp-4080]
  mov qword ptr [rbp-4080], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-4144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4152], rax
  mov rax, [rbp-4136]
  mov qword ptr [rbp-4136], 0
  mov rdx, [rbp-4152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-4144]
  mov qword ptr [rbp-4144], 0
  mov rdx, [rbp-4152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4152], 0
  jmp .L1379
  .L1378:
  cmp r13, 19
  jne .L1380
  .L1378x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4160], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-4168], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwGo_lam1382_1]
  mov qword ptr [rbp-4176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-4184], rax
  mov rax, [rbp-4160]
  mov qword ptr [rbp-4160], 0
  mov qword ptr [rbp-4192], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-4200], rax
  mov rdi, [rbp-4168]
  mov rsi, [rbp-4176]
  mov qword ptr [rbp-4176], 0
  mov rdx, [rbp-4184]
  mov qword ptr [rbp-4184], 0
  mov rcx, [rbp-4192]
  mov qword ptr [rbp-4192], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mapList
  .L1380:
  cmp r13, 20
  jne .L1383
  .L1380x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-4208], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-4216], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-4224], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov qword ptr [rbp-4232], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-4240], rax
  mov rax, rbx
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-4248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-4256], rax
  mov rax, [rbp-4240]
  mov qword ptr [rbp-4240], 0
  mov qword ptr [rbp-4264], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-4272], rax
  mov rdi, [rbp-4248]
  mov rsi, [rbp-4256]
  mov qword ptr [rbp-4256], 0
  mov rdx, [rbp-4264]
  mov qword ptr [rbp-4264], 0
  mov rcx, rax
  mov qword ptr [rbp-4272], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rw
  mov qword ptr [rbp-4280], rax
  mov rax, [rbp-4208]
  mov qword ptr [rbp-4208], 0
  mov qword ptr [rbp-4288], rax
  mov rax, [rbp-4216]
  mov qword ptr [rbp-4216], 0
  mov qword ptr [rbp-4296], rax
  mov rax, [rbp-4224]
  mov qword ptr [rbp-4224], 0
  mov qword ptr [rbp-4304], rax
  mov rax, [rbp-4232]
  mov qword ptr [rbp-4312], rax
  mov rdi, [rbp-4280]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-4320], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-4328], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, [rbp-4288]
  mov qword ptr [rbp-4288], 0
  mov rdx, [rbp-4328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4296]
  mov qword ptr [rbp-4296], 0
  mov rdx, [rbp-4328]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-4304]
  mov qword ptr [rbp-4304], 0
  mov rdx, [rbp-4328]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-4312]
  mov rdx, [rbp-4328]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-4320]
  mov qword ptr [rbp-4320], 0
  mov rdx, [rbp-4328]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-4328], 0
  mov qword ptr [rbp-4336], rax
  mov rdi, [rbp-4280]
  mov qword ptr [rbp-4280], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-4344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4352], rax
  mov rax, [rbp-4336]
  mov qword ptr [rbp-4336], 0
  mov rdx, [rbp-4352]
  mov qword ptr [rdx], rax
  mov rax, [rbp-4344]
  mov qword ptr [rbp-4344], 0
  mov rdx, [rbp-4352]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4352], 0
  jmp .L1384
  .L1383:
  test r13, r13
  jne .L1385
  .L1383x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-4368], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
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
  mov qword ptr [rbp-4384], 0
  jmp .L1386
  .L1385:
  cmp r13, 1
  jne .L1387
  .L1385x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-4400], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-4408], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4416], rax
  mov rax, [rbp-4400]
  mov qword ptr [rbp-4400], 0
  mov rdx, [rbp-4416]
  mov qword ptr [rdx], rax
  mov rax, [rbp-4408]
  mov qword ptr [rbp-4408], 0
  mov rdx, [rbp-4416]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4416], 0
  jmp .L1388
  .L1387:
  cmp r13, 5
  jne .L1389
  .L1387x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-4432], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-4440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4448], rax
  mov rax, [rbp-4432]
  mov qword ptr [rbp-4432], 0
  mov rdx, [rbp-4448]
  mov qword ptr [rdx], rax
  mov rax, [rbp-4440]
  mov qword ptr [rbp-4440], 0
  mov rdx, [rbp-4448]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4448], 0
  jmp .L1390
  .L1389:
  cmp r13, 8
  jne .L1391
  .L1389x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-4464], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-4472], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4480], rax
  mov rax, [rbp-4464]
  mov qword ptr [rbp-4464], 0
  mov rdx, [rbp-4480]
  mov qword ptr [rdx], rax
  mov rax, [rbp-4472]
  mov qword ptr [rbp-4472], 0
  mov rdx, [rbp-4480]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4480], 0
  jmp .L1392
  .L1391:
  cmp r13, 9
  jne .L1393
  .L1391x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-4496], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-4504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4512], rax
  mov rax, [rbp-4496]
  mov qword ptr [rbp-4496], 0
  mov rdx, [rbp-4512]
  mov qword ptr [rdx], rax
  mov rax, [rbp-4504]
  mov qword ptr [rbp-4504], 0
  mov rdx, [rbp-4512]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4512], 0
  jmp .L1394
  .L1393:
  cmp r13, 10
  jne .L1395
  .L1393x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-4528], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-4536], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4544], rax
  mov rax, [rbp-4528]
  mov qword ptr [rbp-4528], 0
  mov rdx, [rbp-4544]
  mov qword ptr [rdx], rax
  mov rax, [rbp-4536]
  mov qword ptr [rbp-4536], 0
  mov rdx, [rbp-4544]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4544], 0
  jmp .L1396
  .L1395:
  cmp r13, 11
  jne .L1397
  .L1395x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-4560], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-4568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-4576], rax
  mov rax, [rbp-4560]
  mov qword ptr [rbp-4560], 0
  mov rdx, [rbp-4576]
  mov qword ptr [rdx], rax
  mov rax, [rbp-4568]
  mov qword ptr [rbp-4568], 0
  mov rdx, [rbp-4576]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-4576], 0
  jmp .L1398
  .L1397:
  call rt_trap_impossible
  .L1398:
  .L1396:
  .L1394:
  .L1392:
  .L1390:
  .L1388:
  .L1386:
  .L1384:
  .L1381:
  .L1379:
  .L1377:
  .L1375:
  .L1373:
  .L1371:
  .L1369:
  .L1367:
  .L1357:
  .L1355:
  .L1353:
  .L1350:
  .L1286:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwApplied
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwApplied:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L1399:
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 16
  jne .L1400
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
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  mov qword ptr [rbp-112], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L1401
  .L1400:
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  .L1401:
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rw
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwApp
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwApp:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L1402:
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rcx, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rw
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rcx, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mapIrs
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mapList
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mapList:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L1403:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rcx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mapIrs
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1404
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov r11, [rdi]
  call r11
  jmp .L1405
  .L1404:
  sub rsp, 8
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L1405:
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mapIrs
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mapIrs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1406:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L1407
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  test rbx, rbx
  jg .L1409
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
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
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L1410
  .L1409:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rcx, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rw
  mov qword ptr [rbp-160], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-160]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rcx, rax
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mapIrs
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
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
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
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
  .L1410:
  jmp .L1408
  .L1407:
  cmp qword ptr [rbp-56], 0
  jne .L1411
  .L1407x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  jmp .L1412
  .L1411:
  call rt_trap_impossible
  .L1412:
  .L1408:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mapFieldsKeep
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mapFieldsKeep:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1413:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L1414
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  test rbx, rbx
  jg .L1416
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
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
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L1417
  .L1416:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-64]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rcx, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rw
  mov qword ptr [rbp-160], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-160]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rcx, rax
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mapFieldsKeep
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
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
  mov rdi, [rbp-200]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L1417:
  jmp .L1415
  .L1414:
  cmp qword ptr [rbp-56], 0
  jne .L1418
  .L1414x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  jmp .L1419
  .L1418:
  call rt_trap_impossible
  .L1419:
  .L1415:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mapAlt
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mapAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1420:
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rcx, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rw
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-88]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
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
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mapAltMaybe
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mapAltMaybe:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1421:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L1422
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rcx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mapAlt
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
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
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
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
  jmp .L1423
  .L1422:
  cmp qword ptr [rbp-56], 0
  jne .L1424
  .L1422x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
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
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L1425
  .L1424:
  call rt_trap_impossible
  .L1425:
  .L1423:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mapAlts
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mapAlts:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1426:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L1427
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  test rbx, rbx
  jg .L1429
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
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
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L1430
  .L1429:
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rcx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mapAlt
  mov qword ptr [rbp-128], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rcx, rax
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mapAlts
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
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
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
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
  .L1430:
  jmp .L1428
  .L1427:
  cmp qword ptr [rbp-56], 0
  jne .L1431
  .L1427x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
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
  jmp .L1432
  .L1431:
  call rt_trap_impossible
  .L1432:
  .L1428:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineOne
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineOne:
  push rbp
  mov rbp, rsp
  sub rsp, 496
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1433:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L1434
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
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-120]
  mov rax, [rdx]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov rax, [rdx+16]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov rax, [rdx+24]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov rax, [rdx+32]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov rax, [rdx+40]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov rax, [rdx+48]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov rax, [rdx+56]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov rax, [rdx+64]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov rax, [rdx+72]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwFuelOf
  mov rdx, [rbp-128]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-128]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rwFuelOf
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-232]
  mov rsi, [rbp-240]
  mov rdx, [rbp-248]
  mov rcx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_rw
  mov qword ptr [rbp-264], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-264]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-336], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-280]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+64], rax
  mov qword ptr [rbp-352], rdx
  mov rax, [rbp-272]
  mov qword ptr [rbp-360], rax
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-360]
  mov rax, [rdx]
  mov rdx, [rbp-368]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-360]
  mov rax, [rdx+8]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-360]
  mov rax, [rdx+16]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-360]
  mov rax, [rdx+24]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-352]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rdx, [rbp-368]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-360]
  mov rax, [rdx+40]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-360]
  mov rax, [rdx+48]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-360]
  mov rax, [rdx+56]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-360]
  mov rax, [rdx+64]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-360]
  mov rax, [rdx+72]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-360]
  mov rax, [rdx+80]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-368]
  jmp .L1435
  .L1434:
  call rt_trap_impossible
  .L1435:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineDefs_lam1437
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineDefs_lam1437:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefName
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineDefs_lam1438
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineDefs_lam1438:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefName
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_runtimeArityOfDef
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineDefs_lam1439
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineDefs_lam1439:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefName
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlinableBodyOfDef
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineDefs_lam1440
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineDefs_lam1440:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rdi, rax
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineOne
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineDefs
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineDefs:
  push rbp
  mov rbp, rsp
  sub rsp, 496
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1436:
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineDefs_lam1437_1]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9171
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-56]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insertAll_x36_s9169
  mov qword ptr [rbp-88], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineDefs_lam1438_1]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-120], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9171
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-120]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insertAll_x36_s9169
  mov qword ptr [rbp-152], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineDefs_lam1439_1]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-184], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-192], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList_x36_s9171
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-184]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insertAll_x36_s9169
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineDefs_lam1440]
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-232], rdx
  mov rax, 0
  mov qword ptr [rbp-240], rax
  mov rax, 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-256], rax
  mov rax, 10000
  mov qword ptr [rbp-264], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-296], rax
  mov rax, 0
  mov qword ptr [rbp-304], rax
  mov rax, 0
  mov qword ptr [rbp-312], rax
  mov rax, 0
  mov qword ptr [rbp-320], rax
  mov rdi, 88
  call rt_alloc_fast
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-328]
  mov qword ptr [rdx], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+80], rax
  mov qword ptr [rbp-336], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-232]
  mov rsi, [rbp-336]
  mov rdx, rax
  call vuna_Base_x46_Data_x46_List_x46_foldl
  mov qword ptr [rbp-352], rax
  mov rax, 3
  mov qword ptr [rbp-360], rax
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov rax, [rdx+64]
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-360]
  mov rsi, [rbp-368]
  mov rdx, rax
  call vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCountAt
  mov rax, 3
  mov qword ptr [rbp-400], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov rax, [rdx+72]
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-400]
  mov rsi, [rbp-408]
  mov rdx, rax
  call vuna_Vunac_x46_Base_x46_CompilerObs_x46_obsCountAt
  mov rax, [rbp-352]
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-448], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-472], rax
  mov rax, 0
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-472]
  mov rsi, rax
  call rt_gt_int
  mov qword ptr [rbp-488], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-496]
  mov qword ptr [rdx], rax
  mov rax, [rbp-488]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sameCond
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sameCond:
  push rbp
  mov rbp, rsp
  sub rsp, 528
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1441:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 6
  jne .L1442
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L1444
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 6
  jne .L1446
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L1448
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L1448:
  mov rax, 0
  .L1449:
  jmp .L1447
  .L1446:
  mov rax, 0
  .L1447:
  jmp .L1445
  .L1444:
  cmp qword ptr [rbp-72], 1
  jne .L1450
  .L1444x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 0
  jne .L1452
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 6
  jne .L1454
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
  jne .L1456
  mov rdx, [rbp-208]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  cmp qword ptr [rbp-248], 0
  jne .L1458
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1460
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-24], rax
  jmp .L1441
  .L1460:
  mov rax, 0
  .L1461:
  jmp .L1459
  .L1458:
  mov rax, 0
  .L1459:
  jmp .L1457
  .L1456:
  mov rax, 0
  .L1457:
  jmp .L1455
  .L1454:
  mov rax, 0
  .L1455:
  jmp .L1453
  .L1452:
  cmp qword ptr [rbp-168], 1
  jne .L1462
  .L1452x:
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  cmp qword ptr [rbp-296], 0
  jne .L1464
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  cmp qword ptr [rbp-312], 6
  jne .L1466
  mov rdx, [rbp-304]
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-344], rax
  cmp qword ptr [rbp-344], 1
  jne .L1468
  mov rdx, [rbp-336]
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-376], rax
  cmp qword ptr [rbp-376], 1
  jne .L1470
  mov rdx, [rbp-368]
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-408], rax
  cmp qword ptr [rbp-408], 0
  jne .L1472
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-416]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1474
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, [rbp-352]
  mov qword ptr [rbp-352], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sameCond
  jmp .L1475
  .L1474:
  mov rax, 0
  .L1475:
  test rax, rax
  je .L1476
  .L1475x:
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-24], rax
  jmp .L1441
  .L1476:
  mov rax, 0
  .L1477:
  jmp .L1473
  .L1472:
  mov rax, 0
  .L1473:
  jmp .L1471
  .L1470:
  mov rax, 0
  .L1471:
  jmp .L1469
  .L1468:
  mov rax, 0
  .L1469:
  jmp .L1467
  .L1466:
  mov rax, 0
  .L1467:
  jmp .L1465
  .L1464:
  mov rax, 0
  .L1465:
  jmp .L1463
  .L1462:
  call rt_trap_impossible
  .L1463:
  .L1453:
  jmp .L1451
  .L1450:
  call rt_trap_impossible
  .L1451:
  .L1445:
  jmp .L1443
  .L1442:
  cmp qword ptr [rbp-40], 10
  jne .L1478
  .L1442x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-448], rax
  cmp qword ptr [rbp-448], 10
  jne .L1480
  mov rdx, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-456], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Bool]
  mov rsi, [rbp-432]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46__x61__x61_
  .L1480:
  mov rax, 0
  .L1481:
  jmp .L1479
  .L1478:
  cmp qword ptr [rbp-40], 8
  jne .L1482
  .L1478x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-480], rax
  cmp qword ptr [rbp-480], 8
  jne .L1484
  mov rdx, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-488], rax
  xor rax, rax
  mov r11, [rbp-464]
  mov r10, [rbp-488]
  cmp r11, r10
  sete al
  jmp .L1485
  .L1484:
  mov rax, 0
  .L1485:
  jmp .L1483
  .L1482:
  cmp qword ptr [rbp-40], 0
  jne .L1486
  .L1482x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-512], rax
  cmp qword ptr [rbp-512], 0
  jne .L1488
  mov rdx, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Model_x46_sameBinderId
  .L1488:
  mov rax, 0
  .L1489:
  jmp .L1487
  .L1486:
  mov rax, 0
  .L1487:
  .L1483:
  .L1479:
  .L1443:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeThen
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeThen:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1490:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 15
  jne .L1491
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 16
  jne .L1493
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov rsi, [rbp-80]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sameCond
  test rax, rax
  je .L1495
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-128], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-104]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L1496
  .L1495:
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-168], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-152]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L1496:
  jmp .L1494
  .L1493:
  mov rax, [rbp-16]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-200], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-184]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L1494:
  jmp .L1492
  .L1491:
  cmp qword ptr [rbp-48], 16
  jne .L1497
  .L1491x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov rsi, [rbp-216]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sameCond
  test rax, rax
  je .L1499
  mov rax, [rbp-16]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-256], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-240]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L1500
  .L1499:
  mov rax, [rbp-16]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-288], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-272]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L1500:
  jmp .L1498
  .L1497:
  mov rax, [rbp-16]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-320], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-304]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L1498:
  .L1492:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeIf
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeIf:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1501:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 15
  jne .L1502
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 16
  jne .L1504
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-80]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sameCond
  test rax, rax
  je .L1506
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-136], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-104]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L1507
  .L1506:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeThen
  .L1507:
  jmp .L1505
  .L1504:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeThen
  .L1505:
  jmp .L1503
  .L1502:
  cmp qword ptr [rbp-48], 16
  jne .L1508
  .L1502x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-152]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sameCond
  test rax, rax
  je .L1510
  mov rax, [rbp-16]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-192], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-176]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L1511
  .L1510:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeThen
  .L1511:
  jmp .L1509
  .L1508:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeThen
  .L1509:
  .L1503:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr
vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyAlt
vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyAlt:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyAlt
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 1776
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L1512:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 19
  jne .L1513
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr_1]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L1514
  .L1513:
  cmp rbx, 6
  jne .L1515
  .L1513x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L1517
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rdx+8]
  mov r12, [rdx]
  cmp r12, 2
  jne .L1519
  mov rax, [rbp-88]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L1521
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L1523
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 0
  jne .L1525
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_foldMul
  .L1525:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-232], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr_1]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rsi, rax
  mov qword ptr [rbp-248], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1526:
  jmp .L1524
  .L1523:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-272], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr_1]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rsi, rax
  mov qword ptr [rbp-288], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1524:
  jmp .L1522
  .L1521:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-312], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr_1]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, rax
  mov qword ptr [rbp-328], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1522:
  jmp .L1520
  .L1519:
  cmp r12, 1
  jne .L1527
  .L1519x:
  mov rax, [rbp-88]
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  cmp qword ptr [rbp-360], 1
  jne .L1529
  mov rdx, [rbp-352]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-392], rax
  cmp qword ptr [rbp-392], 1
  jne .L1531
  mov rdx, [rbp-384]
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-424], rax
  cmp qword ptr [rbp-424], 0
  jne .L1533
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_foldSub
  .L1533:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-448], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr_1]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rsi, rax
  mov qword ptr [rbp-464], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1534:
  jmp .L1532
  .L1531:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-488], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr_1]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rsi, rax
  mov qword ptr [rbp-504], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1532:
  jmp .L1530
  .L1529:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-528], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr_1]
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rsi, rax
  mov qword ptr [rbp-544], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1530:
  jmp .L1528
  .L1527:
  test r12, r12
  jne .L1535
  .L1527x:
  mov rax, [rbp-88]
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-576], rax
  cmp qword ptr [rbp-576], 1
  jne .L1537
  mov rdx, [rbp-568]
  mov rax, [rdx+8]
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-608], rax
  cmp qword ptr [rbp-608], 1
  jne .L1539
  mov rdx, [rbp-600]
  mov rax, [rdx+8]
  mov qword ptr [rbp-616], rax
  mov rdx, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-640], rax
  cmp qword ptr [rbp-640], 0
  jne .L1541
  mov rdi, [rbp-584]
  mov qword ptr [rbp-584], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr
  mov qword ptr [rbp-648], rax
  mov rdi, [rbp-616]
  mov qword ptr [rbp-616], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr
  mov qword ptr [rbp-656], rax
  mov rdi, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_foldAdd
  .L1541:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-664], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr_1]
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-680], rax
  mov rdi, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rsi, rax
  mov qword ptr [rbp-680], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-688], rax
  call rt_alloc32
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rdx, [rbp-696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rdx, [rbp-696]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1542:
  jmp .L1540
  .L1539:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-704], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr_1]
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-720], rax
  mov rdi, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rsi, rax
  mov qword ptr [rbp-720], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-728], rax
  call rt_alloc32
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rdx, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rdx, [rbp-736]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1540:
  jmp .L1538
  .L1537:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-744], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr_1]
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-760], rax
  mov rdi, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rsi, rax
  mov qword ptr [rbp-760], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-768], rax
  call rt_alloc32
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rdx, [rbp-776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rdx, [rbp-776]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1538:
  jmp .L1536
  .L1535:
  cmp r12, 27
  jne .L1543
  .L1535x:
  mov rax, [rbp-88]
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-792], rax
  cmp qword ptr [rbp-792], 1
  jne .L1545
  mov rdx, [rbp-784]
  mov rax, [rdx+8]
  mov qword ptr [rbp-800], rax
  mov rdx, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-824], rax
  cmp qword ptr [rbp-824], 8
  jne .L1547
  mov rdx, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-832], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-848], rax
  cmp qword ptr [rbp-848], 0
  jne .L1549
  mov rax, [rbp-832]
  mov qword ptr [rbp-856], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-856]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-864], 0
  jmp .L1550
  .L1549:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-872], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr_1]
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-888], rax
  mov rdi, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rsi, rax
  mov qword ptr [rbp-888], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-896], rax
  call rt_alloc32
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rdx, [rbp-904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rdx, [rbp-904]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1550:
  jmp .L1548
  .L1547:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-912], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr_1]
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-928], rax
  mov rdi, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rsi, rax
  mov qword ptr [rbp-928], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-936], rax
  call rt_alloc32
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov rdx, [rbp-944]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rdx, [rbp-944]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1548:
  jmp .L1546
  .L1545:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-952], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr_1]
  mov qword ptr [rbp-960], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-968], rax
  mov rdi, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov rsi, rax
  mov qword ptr [rbp-968], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-976], rax
  call rt_alloc32
  mov qword ptr [rbp-984], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rdx, [rbp-984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rdx, [rbp-984]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1546:
  jmp .L1544
  .L1543:
  cmp r12, 28
  jne .L1551
  .L1543x:
  mov rax, [rbp-88]
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1000], rax
  cmp qword ptr [rbp-1000], 1
  jne .L1553
  mov rdx, [rbp-992]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1008], rax
  mov rdx, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1016], rax
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1032], rax
  cmp qword ptr [rbp-1032], 8
  jne .L1555
  mov rdx, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1056], rax
  cmp qword ptr [rbp-1056], 0
  jne .L1557
  mov rax, [rbp-1040]
  test rax, rax
  jge .L1559
  mov rax, 0
  jmp .L1560
  .L1559:
  mov rax, [rbp-1040]
  .L1560:
  mov qword ptr [rbp-1064], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1072], 0
  jmp .L1558
  .L1557:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-1080], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr_1]
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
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
  mov qword ptr [rdx], 6
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov rdx, [rbp-1112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov rdx, [rbp-1112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1558:
  jmp .L1556
  .L1555:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-1120], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr_1]
  mov qword ptr [rbp-1128], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-1136], rax
  mov rdi, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov rsi, rax
  mov qword ptr [rbp-1136], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1144], rax
  call rt_alloc32
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1556:
  jmp .L1554
  .L1553:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-1160], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr_1]
  mov qword ptr [rbp-1168], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-1176], rax
  mov rdi, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov rsi, rax
  mov qword ptr [rbp-1176], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1184], rax
  call rt_alloc32
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov rdx, [rbp-1192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov rdx, [rbp-1192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1554:
  jmp .L1552
  .L1551:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-1200], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr_1]
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-1216], rax
  mov rdi, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov rsi, rax
  mov qword ptr [rbp-1216], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1224], rax
  call rt_alloc32
  mov qword ptr [rbp-1232], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov rdx, [rbp-1232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov rdx, [rbp-1232]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1552:
  .L1544:
  .L1536:
  .L1528:
  .L1520:
  jmp .L1518
  .L1517:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-1240], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr_1]
  mov qword ptr [rbp-1248], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-1256], rax
  mov rdi, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov rsi, rax
  mov qword ptr [rbp-1256], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1264], rax
  call rt_alloc32
  mov qword ptr [rbp-1272], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov rdx, [rbp-1272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov rdx, [rbp-1272]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1518:
  jmp .L1516
  .L1515:
  cmp rbx, 14
  jne .L1561
  .L1515x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1280], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1288], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1296], rax
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov qword ptr [rbp-1304], rax
  mov rdi, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr
  mov qword ptr [rbp-1312], rax
  mov rdi, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr
  mov qword ptr [rbp-1320], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1328], 0
  jmp .L1562
  .L1561:
  cmp rbx, 18
  jne .L1563
  .L1561x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1336], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1344], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1352], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1360], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1368], rax
  mov rdi, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr
  mov qword ptr [rbp-1376], rax
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1384], rax
  mov rdi, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyAltM
  mov qword ptr [rbp-1392], rax
  mov rdi, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyAltM
  mov qword ptr [rbp-1400], rax
  mov rdi, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyAltM
  mov qword ptr [rbp-1408], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1416], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov rdx, [rbp-1416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1384]
  mov rdx, [rbp-1416]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov rdx, [rbp-1416]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov rdx, [rbp-1416]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov rdx, [rbp-1416]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1416], 0
  jmp .L1564
  .L1563:
  cmp rbx, 17
  jne .L1565
  .L1563x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1424], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1432], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1440], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1448], rax
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov qword ptr [rbp-1456], rax
  mov rax, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov qword ptr [rbp-1464], rax
  mov rdi, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr
  mov qword ptr [rbp-1472], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyAlt_1]
  mov qword ptr [rbp-1480], rax
  mov rax, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov qword ptr [rbp-1488], rax
  mov rdi, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov rsi, rax
  mov qword ptr [rbp-1488], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1496], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1504], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov rdx, [rbp-1504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rdx, [rbp-1504]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov rdx, [rbp-1504]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov rdx, [rbp-1504]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1504], 0
  jmp .L1566
  .L1565:
  cmp rbx, 16
  jne .L1567
  .L1565x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1512], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1520], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1528], rax
  mov rdi, [rbp-1512]
  mov qword ptr [rbp-1512], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr
  mov qword ptr [rbp-1536], rax
  mov rdi, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr
  mov qword ptr [rbp-1544], rax
  mov rdi, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr
  mov qword ptr [rbp-1552], rax
  mov rdi, [rbp-1536]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_pureCond
  test rax, rax
  je .L1569
  mov rdi, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov rsi, [rbp-1544]
  mov qword ptr [rbp-1544], 0
  mov rdx, [rbp-1552]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeIf
  .L1569:
  mov rax, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov qword ptr [rbp-1560], rax
  mov rax, [rbp-1544]
  mov qword ptr [rbp-1544], 0
  mov qword ptr [rbp-1568], rax
  mov rax, [rbp-1552]
  mov qword ptr [rbp-1552], 0
  mov qword ptr [rbp-1576], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1584], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L1570:
  jmp .L1568
  .L1567:
  cmp rbx, 7
  jne .L1571
  .L1567x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1592], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1600], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1608], rax
  mov rax, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  mov qword ptr [rbp-1616], rax
  mov rax, [rbp-1600]
  mov qword ptr [rbp-1600], 0
  mov qword ptr [rbp-1624], rax
  mov rdi, [rbp-1608]
  mov qword ptr [rbp-1608], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr
  mov qword ptr [rbp-1632], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1640], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-1616]
  mov qword ptr [rbp-1616], 0
  mov rdx, [rbp-1640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1624]
  mov qword ptr [rbp-1624], 0
  mov rdx, [rbp-1640]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1632]
  mov qword ptr [rbp-1632], 0
  mov rdx, [rbp-1640]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1640], 0
  jmp .L1572
  .L1571:
  cmp rbx, 12
  jne .L1573
  .L1571x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1648], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1656], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1664], rax
  mov rax, [rbp-1648]
  mov qword ptr [rbp-1648], 0
  mov qword ptr [rbp-1672], rax
  mov rdi, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr
  mov qword ptr [rbp-1680], rax
  mov rdi, [rbp-1664]
  mov qword ptr [rbp-1664], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr
  mov qword ptr [rbp-1688], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1696], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-1672]
  mov qword ptr [rbp-1672], 0
  mov rdx, [rbp-1696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rdx, [rbp-1696]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1688]
  mov qword ptr [rbp-1688], 0
  mov rdx, [rbp-1696]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1696], 0
  jmp .L1574
  .L1573:
  cmp rbx, 13
  jne .L1575
  .L1573x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1704], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1712], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1720], rax
  mov rax, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov qword ptr [rbp-1728], rax
  mov rax, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  mov qword ptr [rbp-1736], rax
  mov rdi, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr
  mov qword ptr [rbp-1744], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1752], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  mov rdx, [rbp-1752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1736]
  mov qword ptr [rbp-1736], 0
  mov rdx, [rbp-1752]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1744]
  mov qword ptr [rbp-1744], 0
  mov rdx, [rbp-1752]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1752], 0
  jmp .L1576
  .L1575:
  cmp rbx, 15
  jne .L1577
  .L1575x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1760], rax
  mov rdi, rax
  mov qword ptr [rbp-1760], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyTail
  mov qword ptr [rbp-1768], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1776], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-1768]
  mov qword ptr [rbp-1768], 0
  mov rdx, [rbp-1776]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1776], 0
  jmp .L1578
  .L1577:
  mov rax, [rbp-16]
  .L1578:
  .L1576:
  .L1574:
  .L1572:
  .L1568:
  .L1566:
  .L1564:
  .L1562:
  .L1516:
  .L1514:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyTail
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyTail:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  .L1579:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 16
  jne .L1580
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
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeIf
  .L1580:
  mov rax, [rbp-24]
  .L1581:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyAlt
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1582:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyAltM
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyAltM:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  .L1583:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1584
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyAlt
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  jmp .L1585
  .L1584:
  cmp qword ptr [rbp-32], 0
  jne .L1586
  .L1584x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1587
  .L1586:
  call rt_trap_impossible
  .L1587:
  .L1585:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyDef
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyDef:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1588:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L1589
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyIr
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-160], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  jmp .L1590
  .L1589:
  call rt_trap_impossible
  .L1590:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyDef
vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyDef:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyDef
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyDefs
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyDefs:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_List_x46_map_2]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_simplifyDef_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1591
  mov rsi, [rbp-24]
  mov rdi, [rbp-16]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L1591:
  sub rsp, 8
  mov rax, [rbp-24]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-16]
  call rt_apply
  add rsp, 16
  .L1592:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isFloatBinder
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isFloatBinder:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1593:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Kinds_x46_irKindOfTy
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L1594
  mov rax, 1
  jmp .L1595
  .L1594:
  mov rax, 0
  .L1595:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isIntBinder
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isIntBinder:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1596:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Kinds_x46_irKindOfTy
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L1597
  mov rax, 1
  jmp .L1598
  .L1597:
  mov rax, 0
  .L1598:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isFloatBinSym
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isFloatBinSym:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1599:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1600
  mov rax, 1
  jmp .L1601x
  .L1600:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  .L1601:
  test rax, rax
  je .L1602
  .L1601x:
  mov rax, 1
  jmp .L1603x
  .L1602:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_34]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  .L1603:
  test rax, rax
  je .L1604
  .L1603x:
  mov rax, 1
  jmp .L1605
  .L1604:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_35]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L1605:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isIntAtom
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isIntAtom:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L1606:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 7
  jne .L1607
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-16], rax
  jmp .L1606
  .L1607:
  cmp qword ptr [rbp-32], 8
  jne .L1609
  .L1607x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L1610
  .L1609:
  cmp qword ptr [rbp-32], 0
  jne .L1611
  .L1609x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isIntBinder
  .L1611:
  mov rax, 0
  .L1612:
  .L1610:
  .L1608:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isTotalFloat
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isTotalFloat:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L1613:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 14
  jne .L1614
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
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L1616
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isTotalFloatGlobal
  .L1616:
  mov rax, 0
  .L1617:
  jmp .L1615
  .L1614:
  cmp qword ptr [rbp-32], 6
  jne .L1618
  .L1614x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isTotalFloatApp
  .L1618:
  cmp qword ptr [rbp-32], 7
  jne .L1620
  .L1618x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-16], rax
  jmp .L1613
  .L1620:
  cmp qword ptr [rbp-32], 11
  jne .L1622
  .L1620x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L1623
  .L1622:
  cmp qword ptr [rbp-32], 0
  jne .L1624
  .L1622x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isFloatBinder
  .L1624:
  mov rax, 0
  .L1625:
  .L1623:
  .L1621:
  .L1619:
  .L1615:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isTotalFloatApp
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isTotalFloatApp:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1626:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isFloatBinSym
  test rax, rax
  je .L1627
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_allTotalFloat
  .L1627:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1629
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L1631
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isTotalFloatLeaf
  .L1631:
  mov rax, 0
  .L1632:
  jmp .L1630
  .L1629:
  mov rax, 0
  .L1630:
  .L1628:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isTotalFloatGlobal
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isTotalFloatGlobal:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1633:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_36]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, rax
  mov qword ptr [rbp-40], 0
  call rt_str_eq
  test rax, rax
  je .L1634
  mov rax, 1
  jmp .L1635x
  .L1634:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  mov qword ptr [rbp-56], 0
  call rt_str_eq
  .L1635:
  test rax, rax
  je .L1636
  .L1635x:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isTotalFloat
  .L1636:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_38]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call rt_str_eq
  test rax, rax
  je .L1638
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isIntAtom
  .L1638:
  mov rax, 0
  .L1639:
  .L1637:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isTotalFloatLeaf
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isTotalFloatLeaf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1640:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_39]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, rax
  mov qword ptr [rbp-40], 0
  call rt_str_eq
  test rax, rax
  je .L1641
  mov rax, 1
  jmp .L1642x
  .L1641:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  mov qword ptr [rbp-56], 0
  call rt_str_eq
  .L1642:
  test rax, rax
  je .L1643
  .L1642x:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isTotalFloat
  .L1643:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_41]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call rt_str_eq
  test rax, rax
  je .L1645
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isIntAtom
  .L1645:
  mov rax, 0
  .L1646:
  .L1644:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_allTotalFloat
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_allTotalFloat:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1647:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1648
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isTotalFloat
  test rax, rax
  je .L1650
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1647
  .L1650:
  mov rax, 0
  .L1651:
  jmp .L1649
  .L1648:
  cmp qword ptr [rbp-32], 0
  jne .L1652
  .L1648x:
  mov rax, 1
  jmp .L1653
  .L1652:
  call rt_trap_impossible
  .L1653:
  .L1649:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAny
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAny:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 608
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L1654:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 20
  jne .L1655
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
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-24], rax
  jmp .L1654
  .L1655:
  cmp qword ptr [rbp-40], 19
  jne .L1657
  .L1655x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, rbx
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAnyList
  .L1657:
  cmp qword ptr [rbp-40], 18
  jne .L1659
  .L1657x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-128], rax
  mov rdi, rbx
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAny
  mov qword ptr [rbp-136], rax
  mov rdi, rbx
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAnyAltM
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov qword ptr [rbp-144], 0
  call rt_add
  mov qword ptr [rbp-152], rax
  mov rdi, rbx
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAnyAltM
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  mov qword ptr [rbp-160], 0
  call rt_add
  mov qword ptr [rbp-168], rax
  mov rdi, rbx
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAnyAltM
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L1659:
  cmp qword ptr [rbp-40], 17
  jne .L1661
  .L1659x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-208], rax
  mov rdi, rbx
  mov rsi, [rbp-200]
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAny
  mov qword ptr [rbp-216], rax
  mov rdi, rbx
  mov rsi, [rbp-208]
  mov qword ptr [rbp-208], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAnyAlts
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L1661:
  cmp qword ptr [rbp-40], 16
  jne .L1663
  .L1661x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-248], rax
  mov rdi, rbx
  mov rsi, [rbp-232]
  mov qword ptr [rbp-232], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAny
  mov qword ptr [rbp-256], rax
  mov rdi, rbx
  mov rsi, [rbp-240]
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAny
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rsi, rax
  mov qword ptr [rbp-264], 0
  call rt_add
  mov qword ptr [rbp-272], rax
  mov rdi, rbx
  mov rsi, [rbp-248]
  mov qword ptr [rbp-248], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAny
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L1663:
  cmp qword ptr [rbp-40], 15
  jne .L1665
  .L1663x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-24], rax
  jmp .L1654
  .L1665:
  cmp qword ptr [rbp-40], 14
  jne .L1667
  .L1665x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-312], rax
  mov rdi, rbx
  mov rsi, [rbp-304]
  mov qword ptr [rbp-304], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAny
  mov qword ptr [rbp-320], rax
  mov rdi, rbx
  mov rsi, [rbp-312]
  mov qword ptr [rbp-312], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAny
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L1667:
  cmp qword ptr [rbp-40], 13
  jne .L1669
  .L1667x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-24], rax
  jmp .L1654
  .L1669:
  cmp qword ptr [rbp-40], 12
  jne .L1671
  .L1669x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-376], rax
  mov rdi, rbx
  mov rsi, [rbp-368]
  mov qword ptr [rbp-368], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAny
  mov qword ptr [rbp-384], rax
  mov rdi, rbx
  mov rsi, [rbp-376]
  mov qword ptr [rbp-376], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAny
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L1671:
  cmp qword ptr [rbp-40], 7
  jne .L1673
  .L1671x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-24], rax
  jmp .L1654
  .L1673:
  cmp qword ptr [rbp-40], 6
  jne .L1675
  .L1673x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-432], rax
  mov rdi, rbx
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAnyList
  .L1675:
  cmp qword ptr [rbp-40], 4
  jne .L1677
  .L1675x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rdi, rbx
  mov rsi, [rbp-440]
  mov qword ptr [rbp-440], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAny
  mov qword ptr [rbp-472], rax
  mov qword ptr [rbp-480], rbx
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf_1]
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rsi, rax
  mov qword ptr [rbp-496], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-504], rax
  mov rdi, rbx
  mov rsi, rax
  mov qword ptr [rbp-504], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAnyList
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L1677:
  cmp qword ptr [rbp-40], 3
  jne .L1679
  .L1677x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, [rbp-520]
  mov qword ptr [rbp-24], rax
  jmp .L1654
  .L1679:
  cmp qword ptr [rbp-40], 2
  jne .L1681
  .L1679x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-576], rax
  mov rdi, rbx
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAnyList
  .L1681:
  cmp qword ptr [rbp-40], 0
  jne .L1683
  .L1681x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rbp-592], 0
  mov rax, [rdx]
  mov qword ptr [rbp-600], rax
  mov r11, rbx
  mov rdi, rax
  mov qword ptr [rbp-600], 0
  mov rsi, r11
  call rt_eq_int
  jmp .L1684
  .L1683:
  mov rax, 0
  .L1684:
  .L1682:
  .L1680:
  .L1678:
  .L1676:
  .L1674:
  .L1672:
  .L1670:
  .L1668:
  .L1666:
  .L1664:
  .L1662:
  .L1660:
  .L1658:
  .L1656:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAnyList_lam1686
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAnyList_lam1686:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, rsi
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  mov rsi, rdx
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAny
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAnyList
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAnyList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1685:
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAnyList_lam1686]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_foldl
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAnyAlts_lam1688
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAnyAlts_lam1688:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, rsi
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  mov rsi, rdx
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAnyAlt
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAnyAlts
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAnyAlts:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1687:
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAnyAlts_lam1688]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_foldl
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAnyAlt
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAnyAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L1689:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAny
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAnyAltM
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAnyAltM:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1690:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1691
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAny
  .L1691:
  cmp qword ptr [rbp-40], 0
  jne .L1693
  .L1691x:
  mov rax, 0
  jmp .L1694
  .L1693:
  call rt_trap_impossible
  .L1694:
  .L1692:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideLams
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideLams:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 608
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L1695:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 20
  jne .L1696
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
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-24], rax
  jmp .L1695
  .L1696:
  cmp qword ptr [rbp-40], 19
  jne .L1698
  .L1696x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, rbx
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideList
  .L1698:
  cmp qword ptr [rbp-40], 18
  jne .L1700
  .L1698x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-128], rax
  mov rdi, rbx
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideLams
  mov qword ptr [rbp-136], rax
  mov rdi, rbx
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideAltM
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov qword ptr [rbp-144], 0
  call rt_add
  mov qword ptr [rbp-152], rax
  mov rdi, rbx
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideAltM
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  mov qword ptr [rbp-160], 0
  call rt_add
  mov qword ptr [rbp-168], rax
  mov rdi, rbx
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideAltM
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L1700:
  cmp qword ptr [rbp-40], 17
  jne .L1702
  .L1700x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-208], rax
  mov rdi, rbx
  mov rsi, [rbp-200]
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideLams
  mov qword ptr [rbp-216], rax
  mov rdi, rbx
  mov rsi, [rbp-208]
  mov qword ptr [rbp-208], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideAlts
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L1702:
  cmp qword ptr [rbp-40], 16
  jne .L1704
  .L1702x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-248], rax
  mov rdi, rbx
  mov rsi, [rbp-232]
  mov qword ptr [rbp-232], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideLams
  mov qword ptr [rbp-256], rax
  mov rdi, rbx
  mov rsi, [rbp-240]
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideLams
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rsi, rax
  mov qword ptr [rbp-264], 0
  call rt_add
  mov qword ptr [rbp-272], rax
  mov rdi, rbx
  mov rsi, [rbp-248]
  mov qword ptr [rbp-248], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideLams
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L1704:
  cmp qword ptr [rbp-40], 15
  jne .L1706
  .L1704x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-24], rax
  jmp .L1695
  .L1706:
  cmp qword ptr [rbp-40], 14
  jne .L1708
  .L1706x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-312], rax
  mov rdi, rbx
  mov rsi, [rbp-304]
  mov qword ptr [rbp-304], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideLams
  mov qword ptr [rbp-320], rax
  mov rdi, rbx
  mov rsi, [rbp-312]
  mov qword ptr [rbp-312], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideLams
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L1708:
  cmp qword ptr [rbp-40], 12
  jne .L1710
  .L1708x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-352], rax
  mov rdi, rbx
  mov rsi, [rbp-344]
  mov qword ptr [rbp-344], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideLams
  mov qword ptr [rbp-360], rax
  mov rdi, rbx
  mov rsi, [rbp-352]
  mov qword ptr [rbp-352], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideLams
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L1710:
  cmp qword ptr [rbp-40], 7
  jne .L1712
  .L1710x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-24], rax
  jmp .L1695
  .L1712:
  cmp qword ptr [rbp-40], 6
  jne .L1714
  .L1712x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-408], rax
  mov rdi, rbx
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideList
  .L1714:
  cmp qword ptr [rbp-40], 4
  jne .L1716
  .L1714x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rdi, rbx
  mov rsi, [rbp-416]
  mov qword ptr [rbp-416], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideLams
  mov qword ptr [rbp-448], rax
  mov qword ptr [rbp-456], rbx
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf_1]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rsi, rax
  mov qword ptr [rbp-472], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-480], rax
  mov rdi, rbx
  mov rsi, rax
  mov qword ptr [rbp-480], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideList
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_add
  .L1716:
  cmp qword ptr [rbp-40], 3
  jne .L1718
  .L1716x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, [rbp-496]
  mov qword ptr [rbp-24], rax
  jmp .L1695
  .L1718:
  cmp qword ptr [rbp-40], 2
  jne .L1720
  .L1718x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-552], rax
  mov rdi, rbx
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideList
  .L1720:
  cmp qword ptr [rbp-40], 13
  jne .L1722
  .L1720x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L1723
  .L1722:
  cmp qword ptr [rbp-40], 0
  jne .L1724
  .L1722x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rbp-592], 0
  mov rax, [rdx]
  mov qword ptr [rbp-600], rax
  mov r11, rbx
  mov rdi, rax
  mov qword ptr [rbp-600], 0
  mov rsi, r11
  call rt_eq_int
  jmp .L1725
  .L1724:
  mov rax, 0
  .L1725:
  .L1723:
  .L1721:
  .L1719:
  .L1717:
  .L1715:
  .L1713:
  .L1711:
  .L1709:
  .L1707:
  .L1705:
  .L1703:
  .L1701:
  .L1699:
  .L1697:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideList_lam1727
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideList_lam1727:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, rsi
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  mov rsi, rdx
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideLams
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideList
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1726:
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideList_lam1727]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_foldl
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideAlts_lam1729
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideAlts_lam1729:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rax, rsi
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  mov rsi, rdx
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideAlt
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideAlts
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideAlts:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1728:
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideAlts_lam1729]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_foldl
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideAlt
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L1730:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideLams
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideAltM
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideAltM:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1731:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1732
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideLams
  .L1732:
  cmp qword ptr [rbp-40], 0
  jne .L1734
  .L1732x:
  mov rax, 0
  jmp .L1735
  .L1734:
  call rt_trap_impossible
  .L1735:
  .L1733:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsAlt
vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsAlt:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsAlt
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr_lam1771
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr_lam1771:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov qword ptr [rbp-24], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov qword ptr [rbp-40], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1584
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rbp-1320], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L1736:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 20
  jne .L1737
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
  mov qword ptr [rbp-112], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L1738
  .L1737:
  cmp rbx, 19
  jne .L1739
  .L1737x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr_1]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov qword ptr [rbp-144], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L1740
  .L1739:
  cmp rbx, 18
  jne .L1741
  .L1739x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsAltM
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsAltM
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsAltM
  mov qword ptr [rbp-240], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  jmp .L1742
  .L1741:
  cmp rbx, 17
  jne .L1743
  .L1741x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
  mov qword ptr [rbp-304], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsAlt_1]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rsi, rax
  mov qword ptr [rbp-320], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-328], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-336], 0
  jmp .L1744
  .L1743:
  cmp rbx, 16
  jne .L1745
  .L1743x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
  mov qword ptr [rbp-384], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-392], 0
  jmp .L1746
  .L1745:
  cmp rbx, 15
  jne .L1747
  .L1745x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rdi, rax
  mov qword ptr [rbp-400], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
  mov qword ptr [rbp-408], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-416], 0
  jmp .L1748
  .L1747:
  cmp rbx, 14
  jne .L1749
  .L1747x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-456], rax
  cmp qword ptr [rbp-456], 13
  jne .L1751
  mov rdx, [rbp-448]
  mov rax, [rdx+8]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-448]
  mov rax, [rdx+16]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-496], rax
  cmp qword ptr [rbp-496], 1
  jne .L1753
  mov rdx, [rbp-488]
  mov rax, [rdx+8]
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-528], rax
  cmp qword ptr [rbp-528], 0
  jne .L1755
  mov rdi, [rbp-440]
  mov qword ptr [rbp-440], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-480]
  mov qword ptr [rbp-480], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rbp-552], 0
  mov rax, [rdx]
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-536]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isTotalFloat
  test rax, rax
  je .L1757
  mov rdi, [rbp-560]
  mov rsi, [rbp-544]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAny
  mov qword ptr [rbp-568], rax
  mov rax, 1
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rsi, rax
  call rt_eq_int
  jmp .L1758
  .L1757:
  mov rax, 0
  .L1758:
  test rax, rax
  je .L1759
  .L1758x:
  mov rdi, [rbp-560]
  mov rsi, [rbp-544]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideLams
  mov qword ptr [rbp-584], rax
  mov rax, 1
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rsi, rax
  call rt_eq_int
  jmp .L1760
  .L1759:
  mov rax, 0
  .L1760:
  test rax, rax
  je .L1761
  .L1760x:
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-608], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-616]
  mov qword ptr [rdx], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rdx, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-624], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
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
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-656], rax
  mov rdi, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rsi, rax
  mov qword ptr [rbp-656], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody
  mov qword ptr [rbp-664], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_TailMark_x46_stripTail
  .L1761:
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-680], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-688], rax
  call rt_alloc32
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rdx, [rbp-696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rdx, [rbp-696]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-720], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rdx, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rdx, [rbp-728]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdx, [rbp-728]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-744], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov rdx, [rbp-752]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rdx, [rbp-752]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L1762:
  jmp .L1756
  .L1755:
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-760], rax
  mov rdi, [rbp-432]
  mov qword ptr [rbp-432], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
  mov qword ptr [rbp-768], rax
  mov rdi, [rbp-440]
  mov qword ptr [rbp-440], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
  mov qword ptr [rbp-776], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rdx, [rbp-784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rdx, [rbp-784]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rdx, [rbp-784]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L1756:
  jmp .L1754
  .L1753:
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-792], rax
  mov rdi, [rbp-432]
  mov qword ptr [rbp-432], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
  mov qword ptr [rbp-800], rax
  mov rdi, [rbp-440]
  mov qword ptr [rbp-440], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
  mov qword ptr [rbp-808], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rdx, [rbp-816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rdx, [rbp-816]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov rdx, [rbp-816]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L1754:
  jmp .L1752
  .L1751:
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-824], rax
  mov rdi, [rbp-432]
  mov qword ptr [rbp-432], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-440]
  mov qword ptr [rbp-440], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
  mov qword ptr [rbp-840], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L1752:
  jmp .L1750
  .L1749:
  cmp rbx, 13
  jne .L1763
  .L1749x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-856], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-864], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov qword ptr [rbp-888], rax
  mov rdi, [rbp-872]
  mov qword ptr [rbp-872], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
  mov qword ptr [rbp-896], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, [rbp-904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov rdx, [rbp-904]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rdx, [rbp-904]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-904], 0
  jmp .L1764
  .L1763:
  cmp rbx, 7
  jne .L1765
  .L1763x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-912], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-920], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-944], rax
  mov rdi, [rbp-928]
  mov qword ptr [rbp-928], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
  mov qword ptr [rbp-952], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rdx, [rbp-960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rdx, [rbp-960]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rdx, [rbp-960]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-960], 0
  jmp .L1766
  .L1765:
  cmp rbx, 6
  jne .L1767
  .L1765x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-968], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-976], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-984], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr_1]
  mov qword ptr [rbp-992], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-1000], rax
  mov rdi, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rsi, rax
  mov qword ptr [rbp-1000], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1008], rax
  call rt_alloc32
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1016], 0
  jmp .L1768
  .L1767:
  cmp rbx, 4
  jne .L1769
  .L1767x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1024], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1032], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1040], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1048], rax
  mov rdi, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1064], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr_lam1771_1]
  mov qword ptr [rbp-1072], rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1080], rax
  mov rdi, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rsi, rax
  mov qword ptr [rbp-1080], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rbp-1096], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1104], 0
  jmp .L1770
  .L1769:
  cmp rbx, 3
  jne .L1772
  .L1769x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1112], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1120], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1128], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1136], rax
  mov rdi, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
  mov qword ptr [rbp-1144], rax
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rbp-1168], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1176], 0
  jmp .L1773
  .L1772:
  cmp rbx, 2
  jne .L1774
  .L1772x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1184], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1192], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1200], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1208], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1216], rax
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1224], rax
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1232], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr_1]
  mov qword ptr [rbp-1240], rax
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov qword ptr [rbp-1248], rax
  mov rdi, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov rsi, rax
  mov qword ptr [rbp-1248], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1256], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1264], 0
  jmp .L1775
  .L1774:
  cmp rbx, 12
  jne .L1776
  .L1774x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1272], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1280], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1288], rax
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1304], rax
  cmp qword ptr [rbp-1304], 1
  jne .L1778
  mov rdx, [rbp-1296]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1312], rax
  mov rdx, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-1336], rax
  cmp qword ptr [rbp-1336], 0
  jne .L1780
  mov rdi, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
  mov qword ptr [rbp-1344], rax
  mov rdi, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
  mov qword ptr [rbp-1352], rax
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1360], rax
  mov rdx, rax
  mov qword ptr [rbp-1360], 0
  mov rax, [rdx]
  mov qword ptr [rbp-1368], rax
  mov rdi, [rbp-1344]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isTotalFloat
  test rax, rax
  je .L1782
  mov rdi, [rbp-1368]
  mov rsi, [rbp-1352]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesAny
  mov qword ptr [rbp-1376], rax
  mov rax, 1
  mov qword ptr [rbp-1384], rax
  mov rdi, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov rsi, rax
  call rt_eq_int
  jmp .L1783
  .L1782:
  mov rax, 0
  .L1783:
  test rax, rax
  je .L1784
  .L1783x:
  mov rdi, [rbp-1368]
  mov rsi, [rbp-1352]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_usesOutsideLams
  mov qword ptr [rbp-1392], rax
  mov rax, 1
  mov qword ptr [rbp-1400], rax
  mov rdi, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov rsi, rax
  call rt_eq_int
  jmp .L1785
  .L1784:
  mov rax, 0
  .L1785:
  test rax, rax
  je .L1786
  .L1785x:
  mov rax, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov qword ptr [rbp-1408], rax
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov qword ptr [rbp-1416], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1424], rax
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov rdx, [rbp-1424]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov rdx, [rbp-1424]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1424], 0
  mov qword ptr [rbp-1432], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1440], rax
  call rt_alloc32
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov rdx, [rbp-1448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov rdx, [rbp-1448]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1448], 0
  mov qword ptr [rbp-1456], rax
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rbp-1464], rax
  mov rdi, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineBody
  .L1786:
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov qword ptr [rbp-1472], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1480], rax
  call rt_alloc32
  mov qword ptr [rbp-1488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1488], 0
  mov qword ptr [rbp-1496], rax
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov qword ptr [rbp-1504], rax
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rbp-1512], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1520], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov rdx, [rbp-1520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov rdx, [rbp-1520]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1512]
  mov qword ptr [rbp-1512], 0
  mov rdx, [rbp-1520]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L1787:
  jmp .L1781
  .L1780:
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rbp-1528], rax
  mov rdi, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
  mov qword ptr [rbp-1536], rax
  mov rdi, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
  mov qword ptr [rbp-1544], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1552], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  mov rdx, [rbp-1552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1536]
  mov qword ptr [rbp-1536], 0
  mov rdx, [rbp-1552]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1544]
  mov qword ptr [rbp-1544], 0
  mov rdx, [rbp-1552]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L1781:
  jmp .L1779
  .L1778:
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rbp-1560], rax
  mov rdi, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
  mov qword ptr [rbp-1568], rax
  mov rdi, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
  mov qword ptr [rbp-1576], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1584], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L1779:
  jmp .L1777
  .L1776:
  mov rax, [rbp-16]
  .L1777:
  .L1775:
  .L1773:
  .L1770:
  .L1768:
  .L1766:
  .L1764:
  .L1750:
  .L1748:
  .L1746:
  .L1744:
  .L1742:
  .L1740:
  .L1738:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsAlt
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1788:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsAltM
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsAltM:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  .L1789:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1790
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsAlt
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  jmp .L1791
  .L1790:
  cmp qword ptr [rbp-32], 0
  jne .L1792
  .L1790x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1793
  .L1792:
  call rt_trap_impossible
  .L1793:
  .L1791:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineFloatLetsDef
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineFloatLetsDef:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1794:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L1795
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatLetsIr
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-160], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  jmp .L1796
  .L1795:
  call rt_trap_impossible
  .L1796:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineFloatLetsDef
vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineFloatLetsDef:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineFloatLetsDef
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineFloatLetsDefs
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineFloatLetsDefs:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_List_x46_map_2]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_inlineFloatLetsDef_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L1797
  mov rsi, [rbp-24]
  mov rdi, [rbp-16]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L1797:
  sub rsp, 8
  mov rax, [rbp-24]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-16]
  call rt_apply
  add rsp, 16
  .L1798:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sameArg
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sameArg:
  push rbp
  mov rbp, rsp
  sub rsp, 512
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1799:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 16
  jne .L1800
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 16
  jne .L1802
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sameArg
  test rax, rax
  je .L1804
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sameArg
  jmp .L1805
  .L1804:
  mov rax, 0
  .L1805:
  test rax, rax
  je .L1806
  .L1805x:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-24], rax
  jmp .L1799
  .L1806:
  mov rax, 0
  .L1807:
  jmp .L1803
  .L1802:
  mov rax, 0
  .L1803:
  jmp .L1801
  .L1800:
  cmp qword ptr [rbp-40], 7
  jne .L1808
  .L1800x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 7
  jne .L1810
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov rdx, [rbp-136]
  mov rax, [rdx+16]
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-24], rax
  jmp .L1799
  .L1810:
  mov rax, 0
  .L1811:
  jmp .L1809
  .L1808:
  cmp qword ptr [rbp-40], 6
  jne .L1812
  .L1808x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 6
  jne .L1814
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, rax
  mov qword ptr [rbp-232], 0
  call rt_str_eq
  test rax, rax
  je .L1816
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, [rbp-216]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sameArgs
  .L1816:
  mov rax, 0
  .L1817:
  jmp .L1815
  .L1814:
  mov rax, 0
  .L1815:
  jmp .L1813
  .L1812:
  cmp qword ptr [rbp-40], 1
  jne .L1818
  .L1812x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 1
  jne .L1820
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L1820:
  mov rax, 0
  .L1821:
  jmp .L1819
  .L1818:
  cmp qword ptr [rbp-40], 5
  jne .L1822
  .L1818x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 5
  jne .L1824
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L1824:
  mov rax, 0
  .L1825:
  jmp .L1823
  .L1822:
  cmp qword ptr [rbp-40], 11
  jne .L1826
  .L1822x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  cmp qword ptr [rbp-336], 11
  jne .L1828
  mov rdx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L1828:
  mov rax, 0
  .L1829:
  jmp .L1827
  .L1826:
  cmp qword ptr [rbp-40], 9
  jne .L1830
  .L1826x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-368], rax
  cmp qword ptr [rbp-368], 9
  jne .L1832
  mov rdx, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L1832:
  mov rax, 0
  .L1833:
  jmp .L1831
  .L1830:
  cmp qword ptr [rbp-40], 10
  jne .L1834
  .L1830x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-400], rax
  cmp qword ptr [rbp-400], 10
  jne .L1836
  mov rdx, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-408], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_Bool]
  mov rsi, [rbp-384]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46__x61__x61_
  .L1836:
  mov rax, 0
  .L1837:
  jmp .L1835
  .L1834:
  cmp qword ptr [rbp-40], 8
  jne .L1838
  .L1834x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-432], rax
  cmp qword ptr [rbp-432], 8
  jne .L1840
  mov rdx, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
  xor rax, rax
  mov r11, [rbp-416]
  mov r10, [rbp-440]
  cmp r11, r10
  sete al
  jmp .L1841
  .L1840:
  mov rax, 0
  .L1841:
  jmp .L1839
  .L1838:
  cmp qword ptr [rbp-40], 0
  jne .L1842
  .L1838x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-464], rax
  cmp qword ptr [rbp-464], 0
  jne .L1844
  mov rdx, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rbp-480], 0
  mov rax, [rdx]
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rbp-496], 0
  mov rax, [rdx]
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_eq_int
  .L1844:
  mov rax, 0
  .L1845:
  jmp .L1843
  .L1842:
  mov rax, 0
  .L1843:
  .L1839:
  .L1835:
  .L1831:
  .L1827:
  .L1823:
  .L1819:
  .L1813:
  .L1809:
  .L1801:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sameArgs
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sameArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1846:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1847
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
  jne .L1849
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-80]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sameArg
  test rax, rax
  je .L1851
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], rax
  jmp .L1846
  .L1851:
  mov rax, 0
  .L1852:
  jmp .L1850
  .L1849:
  mov rax, 0
  .L1850:
  jmp .L1848
  .L1847:
  cmp qword ptr [rbp-40], 0
  jne .L1853
  .L1847x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L1855
  mov rax, 1
  jmp .L1856
  .L1855:
  mov rax, 0
  .L1856:
  jmp .L1854
  .L1853:
  call rt_trap_impossible
  .L1854:
  .L1848:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_factorArg
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_factorArg:
  push rbp
  mov rbp, rsp
  sub rsp, 688
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1857:
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 6
  jne .L1858
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L1860
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L1862
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 8
  jne .L1864
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-136]
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 0
  jne .L1866
  mov rax, [rbp-32]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 6
  jne .L1868
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-184]
  mov rax, [rdx+16]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 1
  jne .L1870
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-216]
  mov rax, [rdx+16]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 1
  jne .L1872
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-248]
  mov rax, [rdx+16]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 8
  jne .L1874
  mov rdx, [rbp-280]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-272]
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  cmp qword ptr [rbp-312], 0
  jne .L1876
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-200]
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-320]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1878
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-336], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-336]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1880
  mov rax, 1
  jmp .L1881
  .L1880:
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-352], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-352]
  mov rsi, rax
  call rt_str_eq
  .L1881:
  jmp .L1879
  .L1878:
  mov rax, 0
  .L1879:
  test rax, rax
  je .L1882
  .L1879x:
  mov rdi, [rbp-96]
  mov rsi, [rbp-232]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sameArg
  jmp .L1883
  .L1882:
  mov rax, 0
  .L1883:
  test rax, rax
  je .L1884
  .L1883x:
  mov rax, 700
  mov r11, [rbp-40]
  add rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-368], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_backendBinderId
  mov qword ptr [rbp-376], rax
  lea rax, [rip + .Llit_42]
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-400], rdx
  mov rax, 0
  mov qword ptr [rbp-408], rax
  call rt_alloc16
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-424], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-424]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-440], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-376]
  mov rdx, [rbp-448]
  mov qword ptr [rdx], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-408]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-440]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-456], rax
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-480]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-496], rdx
  mov rax, [rbp-296]
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-504]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-520], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-472]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-520]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-536], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-544]
  mov qword ptr [rdx], rax
  mov rax, [rbp-536]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-552], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-576]
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-592], rdx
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
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-568]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-616]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-632], rdx
  call rt_alloc32
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-560]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-632]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-648], rdx
  mov rax, [rbp-40]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-656], rax
  call rt_alloc32
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-552]
  mov rdx, [rbp-664]
  mov qword ptr [rdx], rax
  mov rax, [rbp-648]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-656]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+16], rax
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
  jmp .L1885
  .L1884:
  lea rax, [rip + rt_zero_ctor]
  .L1885:
  jmp .L1877
  .L1876:
  lea rax, [rip + rt_zero_ctor]
  .L1877:
  jmp .L1875
  .L1874:
  lea rax, [rip + rt_zero_ctor]
  .L1875:
  jmp .L1873
  .L1872:
  lea rax, [rip + rt_zero_ctor]
  .L1873:
  jmp .L1871
  .L1870:
  lea rax, [rip + rt_zero_ctor]
  .L1871:
  jmp .L1869
  .L1868:
  lea rax, [rip + rt_zero_ctor]
  .L1869:
  jmp .L1867
  .L1866:
  lea rax, [rip + rt_zero_ctor]
  .L1867:
  jmp .L1865
  .L1864:
  lea rax, [rip + rt_zero_ctor]
  .L1865:
  jmp .L1863
  .L1862:
  lea rax, [rip + rt_zero_ctor]
  .L1863:
  jmp .L1861
  .L1860:
  lea rax, [rip + rt_zero_ctor]
  .L1861:
  jmp .L1859
  .L1858:
  lea rax, [rip + rt_zero_ctor]
  .L1859:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeArgsGo
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeArgsGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov rbx, r9
  .L1886:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L1887
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L1889
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-112]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sameArg
  test rax, rax
  je .L1891
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-48], rdx
  jmp .L1886
  .L1891:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L1893
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L1894
  .L1893:
  cmp qword ptr [rbp-160], 0
  jne .L1895
  .L1893x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-112]
  mov rcx, rbx
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_factorArg
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 0
  jne .L1897
  lea rax, [rip + rt_zero_ctor]
  jmp .L1898
  .L1897:
  cmp qword ptr [rbp-192], 1
  jne .L1899
  .L1897x:
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-208]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-208]
  mov rax, [rdx+16]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-224]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-232]
  mov rbx, rax
  jmp .L1886
  .L1899:
  call rt_trap_impossible
  .L1900:
  .L1898:
  jmp .L1896
  .L1895:
  call rt_trap_impossible
  .L1896:
  .L1894:
  .L1892:
  jmp .L1890
  .L1889:
  lea rax, [rip + rt_zero_ctor]
  .L1890:
  jmp .L1888
  .L1887:
  cmp qword ptr [rbp-72], 0
  jne .L1901
  .L1887x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 0
  jne .L1903
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-304], rax
  mov qword ptr [rbp-312], rbx
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, rbx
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
  jmp .L1904
  .L1903:
  lea rax, [rip + rt_zero_ctor]
  .L1904:
  jmp .L1902
  .L1901:
  call rt_trap_impossible
  .L1902:
  .L1888:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeArgs
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L1905:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rcx, [rbp-80]
  mov r8, [rbp-88]
  mov r9, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeArgsGo
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tryMergeTail
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tryMergeTail:
  push rbp
  mov rbp, rsp
  sub rsp, 592
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1906:
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 15
  jne .L1907
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 15
  jne .L1909
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_flattenApp
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L1911
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_flattenApp
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 1
  jne .L1913
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1915
  mov rdi, [rbp-120]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-208], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-176]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-224], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  call rt_eq_int
  jmp .L1916
  .L1915:
  mov rax, 0
  .L1916:
  test rax, rax
  je .L1917
  .L1916x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-256], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-248]
  mov rdx, [rbp-256]
  mov rcx, [rbp-264]
  mov r8, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeArgs
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  cmp qword ptr [rbp-296], 0
  jne .L1919
  lea rax, [rip + rt_zero_ctor]
  jmp .L1920
  .L1919:
  cmp qword ptr [rbp-296], 1
  jne .L1921
  .L1919x:
  mov rdx, [rbp-288]
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-312]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-312]
  mov rax, [rdx+16]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-360], rdx
  mov rax, [rbp-320]
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-360]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-392], rax
  cmp qword ptr [rbp-392], 1
  jne .L1923
  mov rdx, [rbp-384]
  mov rax, [rdx+8]
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-408]
  mov rax, [rdx+8]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-432], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-432]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-440]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-456], rdx
  mov rax, [rbp-424]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-472]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-488], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-456]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-488]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-504], rdx
  mov rax, [rbp-336]
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-504]
  mov rdx, [rbp-520]
  mov qword ptr [rdx], rax
  mov rax, [rbp-512]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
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
  jmp .L1924
  .L1923:
  cmp qword ptr [rbp-392], 0
  jne .L1925
  .L1923x:
  mov rax, [rbp-376]
  mov qword ptr [rbp-544], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-544]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-560], rdx
  mov rax, [rbp-336]
  mov qword ptr [rbp-568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-560]
  mov rdx, [rbp-576]
  mov qword ptr [rdx], rax
  mov rax, [rbp-568]
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-584], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-584]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1926
  .L1925:
  call rt_trap_impossible
  .L1926:
  .L1924:
  jmp .L1922
  .L1921:
  call rt_trap_impossible
  .L1922:
  .L1920:
  jmp .L1918
  .L1917:
  lea rax, [rip + rt_zero_ctor]
  .L1918:
  jmp .L1914
  .L1913:
  lea rax, [rip + rt_zero_ctor]
  .L1914:
  jmp .L1912
  .L1911:
  lea rax, [rip + rt_zero_ctor]
  .L1912:
  jmp .L1910
  .L1909:
  lea rax, [rip + rt_zero_ctor]
  .L1910:
  jmp .L1908
  .L1907:
  lea rax, [rip + rt_zero_ctor]
  .L1908:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeTailIr
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeTailIr:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  .L1927:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 16
  jne .L1928
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  mov rcx, rbx
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_tryMergeTail
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L1930
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  jmp .L1931
  .L1930:
  cmp qword ptr [rbp-80], 0
  jne .L1932
  .L1930x:
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rbx
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeTailIr
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeTailIr
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-144], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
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
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L1933
  .L1932:
  call rt_trap_impossible
  .L1933:
  .L1931:
  jmp .L1929
  .L1928:
  cmp r12, 15
  jne .L1934
  .L1928x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  mov qword ptr [rbp-184], 0
  mov rsi, rbx
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeTailIr
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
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
  jmp .L1935
  .L1934:
  cmp r12, 13
  jne .L1936
  .L1934x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-256], rax
  mov rdi, rax
  mov qword ptr [rbp-256], 0
  mov rsi, rbx
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeTailIr
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-264]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-288], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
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
  jmp .L1937
  .L1936:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-328], rax
  mov qword ptr [rbp-336], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx], rax
  mov rax, rbx
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L1937:
  .L1935:
  .L1929:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeTailDef
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeTailDef:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1938:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L1939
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
  mov rdi, [rbp-80]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeTailIr
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-112]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-176], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+64], rax
  mov qword ptr [rbp-192], rdx
  mov rdi, [rbp-112]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L1940
  .L1939:
  call rt_trap_impossible
  .L1940:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeDefsGo
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeDefsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1941:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1942
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeTailDef
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeDefsGo
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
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
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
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
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L1943
  .L1942:
  cmp qword ptr [rbp-40], 0
  jne .L1944
  .L1942x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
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
  jmp .L1945
  .L1944:
  call rt_trap_impossible
  .L1945:
  .L1943:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeTailIfs
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeTailIfs:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1946:
  mov rdi, [rbp-16]
  mov rsi, 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_mergeDefsGo
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_firstLetArg
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_firstLetArg:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-16], rdi
  .L1947:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1948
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
  cmp qword ptr [rbp-64], 12
  jne .L1950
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
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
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
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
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
  jmp .L1951
  .L1950:
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_firstLetArg
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 0
  jne .L1952
  lea rax, [rip + rt_zero_ctor]
  jmp .L1953
  .L1952:
  cmp qword ptr [rbp-184], 1
  jne .L1954
  .L1952x:
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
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
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  jmp .L1955
  .L1954:
  call rt_trap_impossible
  .L1955:
  .L1953:
  .L1951:
  jmp .L1949
  .L1948:
  cmp qword ptr [rbp-32], 0
  jne .L1956
  .L1948x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1957
  .L1956:
  call rt_trap_impossible
  .L1957:
  .L1949:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatRtGo
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatRtGo:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L1958:
  mov rax, [rbp-16]
  test rax, rax
  jg .L1959
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  jmp .L1960
  .L1959:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_firstLetArg
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L1961
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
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
  jmp .L1962
  .L1961:
  cmp qword ptr [rbp-80], 1
  jne .L1963
  .L1961x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, rax
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatRtGo
  mov qword ptr [rbp-192], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  jmp .L1964
  .L1963:
  call rt_trap_impossible
  .L1964:
  .L1962:
  .L1960:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatRtApp
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatRtApp:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1965:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_irSizeList
  mov qword ptr [rbp-32], rax
  mov rax, 1
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatRtGo
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatArgsGo
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatArgsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1966:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1967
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
  cmp qword ptr [rbp-72], 12
  jne .L1969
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
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatArgsGo
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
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
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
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
  jmp .L1970
  .L1969:
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatArgsGo
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L1970:
  jmp .L1968
  .L1967:
  cmp qword ptr [rbp-40], 0
  jne .L1971
  .L1967x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  jmp .L1972
  .L1971:
  call rt_trap_impossible
  .L1972:
  .L1968:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatArgsLift
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatArgsLift:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1973:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatArgsGo
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_wrapLetsIr
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_wrapLetsIr:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1974:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1975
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
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_wrapLetsIr
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L1976
  .L1975:
  cmp qword ptr [rbp-40], 0
  jne .L1977
  .L1975x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1978
  .L1977:
  call rt_trap_impossible
  .L1978:
  .L1976:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatCtor
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatCtor:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L1979:
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-80], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-56]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_wrapLetsIr
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatArgsConcat
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatArgsConcat:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1980:
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_wrapLetsIr
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatFieldsGo
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatFieldsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1981:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1982
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 12
  jne .L1984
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
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatFieldsGo
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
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
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-168]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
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
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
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
  jmp .L1985
  .L1984:
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatFieldsGo
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-248]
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
  mov rdi, [rbp-248]
  mov qword ptr [rbp-248], 0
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
  .L1985:
  jmp .L1983
  .L1982:
  cmp qword ptr [rbp-40], 0
  jne .L1986
  .L1982x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-344], 0
  jmp .L1987
  .L1986:
  call rt_trap_impossible
  .L1987:
  .L1983:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatFieldsLift
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatFieldsLift:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1988:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatFieldsGo
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatAlt
vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatAlt:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatAlt
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatIr
vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatIr:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatIr
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatIr
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatIr:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 784
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L1989:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 13
  jne .L1990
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
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatIr
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L1991
  .L1990:
  cmp rbx, 19
  jne .L1992
  .L1990x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatArgsLift
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatArgsConcat
  .L1992:
  cmp rbx, 15
  jne .L1994
  .L1992x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatIr
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L1995
  .L1994:
  cmp rbx, 7
  jne .L1996
  .L1994x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatIr
  mov qword ptr [rbp-176], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  jmp .L1997
  .L1996:
  cmp rbx, 4
  jne .L1998
  .L1996x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatIr
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatFieldsLift
  mov qword ptr [rbp-240], rax
  mov rdi, rax
  mov qword ptr [rbp-240], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-256], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  jmp .L1999
  .L1998:
  cmp rbx, 3
  jne .L2000
  .L1998x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatIr
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-328], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-336], 0
  jmp .L2001
  .L2000:
  cmp rbx, 2
  jne .L2002
  .L2000x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatArgsLift
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rsi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatCtor
  .L2002:
  cmp rbx, 18
  jne .L2004
  .L2002x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-408]
  mov qword ptr [rbp-408], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatIr
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatAltM
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-432]
  mov qword ptr [rbp-432], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatAltM
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-440]
  mov qword ptr [rbp-440], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatAltM
  mov qword ptr [rbp-480], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-488], 0
  jmp .L2005
  .L2004:
  cmp rbx, 17
  jne .L2006
  .L2004x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-512], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatIr
  mov qword ptr [rbp-544], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatAlt_1]
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rsi, rax
  mov qword ptr [rbp-560], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-568], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-576]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, [rbp-576]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rdx, [rbp-576]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-576], 0
  jmp .L2007
  .L2006:
  cmp rbx, 16
  jne .L2008
  .L2006x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-592], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-600], rax
  mov rdi, [rbp-584]
  mov qword ptr [rbp-584], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatIr
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-592]
  mov qword ptr [rbp-592], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatIr
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-600]
  mov qword ptr [rbp-600], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatIr
  mov qword ptr [rbp-624], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rdx, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-632]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rdx, [rbp-632]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-632], 0
  jmp .L2009
  .L2008:
  cmp rbx, 12
  jne .L2010
  .L2008x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-640], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-648], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-648]
  mov qword ptr [rbp-648], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatIr
  mov qword ptr [rbp-672], rax
  mov rdi, [rbp-656]
  mov qword ptr [rbp-656], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatIr
  mov qword ptr [rbp-680], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-688]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rdx, [rbp-688]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-688], 0
  jmp .L2011
  .L2010:
  cmp rbx, 6
  jne .L2012
  .L2010x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-696], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-712], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatIr_1]
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-728], rax
  mov rdi, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rsi, rax
  mov qword ptr [rbp-728], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatRtApp
  .L2012:
  cmp rbx, 14
  jne .L2014
  .L2012x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-744], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-752], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-768], rax
  mov rdi, [rbp-752]
  mov qword ptr [rbp-752], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatIr
  mov qword ptr [rbp-776], rax
  mov rdi, [rbp-760]
  mov qword ptr [rbp-760], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatIr
  mov qword ptr [rbp-784], rax
  mov rdi, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rsi, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatApp
  .L2014:
  mov rax, [rbp-16]
  .L2015:
  .L2013:
  .L2011:
  .L2009:
  .L2007:
  .L2005:
  .L2003:
  .L2001:
  .L1999:
  .L1997:
  .L1995:
  .L1993:
  .L1991:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatApp
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatApp:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L2016:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 12
  jne .L2017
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
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-112], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatIr
  mov qword ptr [rbp-136], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L2018
  .L2017:
  mov rax, [rbp-32]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 12
  jne .L2019
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-224], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  mov rdi, rax
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatIr
  mov qword ptr [rbp-248], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  jmp .L2020
  .L2019:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-280], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L2020:
  .L2018:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatAlt
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L2021:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatIr
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatAltM
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatAltM:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  .L2022:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L2023
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatAlt
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  jmp .L2024
  .L2023:
  cmp qword ptr [rbp-32], 0
  jne .L2025
  .L2023x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L2026
  .L2025:
  call rt_trap_impossible
  .L2026:
  .L2024:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatDef
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatDef:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L2027:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L2028
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatIr
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-160], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  jmp .L2029
  .L2028:
  call rt_trap_impossible
  .L2029:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatDef
vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatDef:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatDef
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatDefs
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatDefs:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L2030:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_floatDef_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_binderIds
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_binderIds:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L2031:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L2032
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
  mov qword ptr [rbp-56], 0
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_binderIds
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L2033
  .L2032:
  cmp qword ptr [rbp-32], 0
  jne .L2034
  .L2032x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L2035
  .L2034:
  call rt_trap_impossible
  .L2035:
  .L2033:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_allVarsIn
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_allVarsIn:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L2036:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 7
  jne .L2037
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-24], rax
  jmp .L2036
  .L2037:
  cmp qword ptr [rbp-40], 6
  jne .L2039
  .L2037x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_allVarsInList
  .L2039:
  cmp qword ptr [rbp-40], 9
  jne .L2041
  .L2039x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L2042
  .L2041:
  cmp qword ptr [rbp-40], 11
  jne .L2043
  .L2041x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L2044
  .L2043:
  cmp qword ptr [rbp-40], 10
  jne .L2045
  .L2043x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L2046
  .L2045:
  cmp qword ptr [rbp-40], 8
  jne .L2047
  .L2045x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L2048
  .L2047:
  cmp qword ptr [rbp-40], 0
  jne .L2049
  .L2047x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rbp-128], 0
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_memInt
  .L2049:
  mov rax, 0
  .L2050:
  .L2048:
  .L2046:
  .L2044:
  .L2042:
  .L2040:
  .L2038:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_allVarsInList
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_allVarsInList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L2051:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L2052
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_allVarsIn
  test rax, rax
  je .L2054
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L2051
  .L2054:
  mov rax, 0
  .L2055:
  jmp .L2053
  .L2052:
  cmp qword ptr [rbp-40], 0
  jne .L2056
  .L2052x:
  mov rax, 1
  jmp .L2057
  .L2056:
  call rt_trap_impossible
  .L2057:
  .L2053:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isLit
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isLit:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L2058:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L2059
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L2060
  .L2059:
  cmp rbx, 10
  jne .L2061
  .L2059x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L2062
  .L2061:
  cmp rbx, 8
  jne .L2063
  .L2061x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L2064
  .L2063:
  mov rax, 0
  .L2064:
  .L2062:
  .L2060:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_totalScalar
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_totalScalar:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L2065:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 7
  jne .L2066
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-16], rax
  jmp .L2065
  .L2066:
  cmp qword ptr [rbp-32], 6
  jne .L2068
  .L2066x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isDivLike
  test rax, rax
  je .L2070
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_divisorSafe
  test rax, rax
  je .L2072
  mov rdi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_allTotal
  .L2072:
  mov rax, 0
  .L2073:
  jmp .L2071
  .L2070:
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-88], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Inline_x46_scalarArgSyms]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_memStr
  test rax, rax
  je .L2074
  mov rdi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_allTotal
  .L2074:
  mov rax, 0
  .L2075:
  .L2071:
  jmp .L2069
  .L2068:
  mov rax, 0
  .L2069:
  .L2067:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_allTotal
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_allTotal:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L2076:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L2077
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_totalScalar
  test rax, rax
  je .L2079
  mov rax, 1
  jmp .L2080x
  .L2079:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_isLit
  .L2080:
  test rax, rax
  je .L2081
  .L2080x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L2076
  .L2081:
  mov rax, 0
  .L2082:
  jmp .L2078
  .L2077:
  cmp qword ptr [rbp-32], 0
  jne .L2083
  .L2077x:
  mov rax, 1
  jmp .L2084
  .L2083:
  call rt_trap_impossible
  .L2084:
  .L2078:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_altBodiesOf
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_altBodiesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L2085:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L2086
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
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_altBodiesOf
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L2087
  .L2086:
  cmp qword ptr [rbp-32], 0
  jne .L2088
  .L2086x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L2089
  .L2088:
  call rt_trap_impossible
  .L2089:
  .L2087:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_fieldExprs
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_fieldExprs:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  .L2090:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L2091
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
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_fieldExprs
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
  jmp .L2092
  .L2091:
  cmp qword ptr [rbp-32], 0
  jne .L2093
  .L2091x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L2094
  .L2093:
  call rt_trap_impossible
  .L2094:
  .L2092:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_exprKey
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_exprKey:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L2095:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 6
  jne .L2096
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_allKeys
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L2098
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_43]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_44]
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_45]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Base_x46_Data_x46_String_x46_join
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_46]
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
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
  jmp .L2099
  .L2098:
  cmp qword ptr [rbp-64], 0
  jne .L2100
  .L2098x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L2101
  .L2100:
  call rt_trap_impossible
  .L2101:
  .L2099:
  jmp .L2097
  .L2096:
  cmp rbx, 10
  jne .L2102
  .L2096x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  test rax, rax
  je .L2104
  lea rax, [rip + .Llit_47]
  jmp .L2105
  .L2104:
  lea rax, [rip + .Llit_48]
  .L2105:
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
  jmp .L2103
  .L2102:
  cmp rbx, 8
  jne .L2106
  .L2102x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_49]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  call rt_str_from_int
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, rax
  mov qword ptr [rbp-160], 0
  call rt_str_concat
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
  jmp .L2107
  .L2106:
  test rbx, rbx
  jne .L2108
  .L2106x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_50]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rbp-200], 0
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  mov rdi, rax
  mov qword ptr [rbp-208], 0
  call rt_str_from_int
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rsi, rax
  mov qword ptr [rbp-216], 0
  call rt_str_concat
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
  jmp .L2109
  .L2108:
  lea rax, [rip + rt_zero_ctor]
  .L2109:
  .L2107:
  .L2103:
  .L2097:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_allKeys
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_allKeys:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-16], rdi
  .L2110:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L2111
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_exprKey
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L2113
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_allKeys
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L2115
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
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
  jmp .L2116
  .L2115:
  cmp qword ptr [rbp-88], 0
  jne .L2117
  .L2115x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L2118
  .L2117:
  call rt_trap_impossible
  .L2118:
  .L2116:
  jmp .L2114
  .L2113:
  cmp qword ptr [rbp-64], 0
  jne .L2119
  .L2113x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L2120
  .L2119:
  call rt_trap_impossible
  .L2120:
  .L2114:
  jmp .L2112
  .L2111:
  cmp qword ptr [rbp-32], 0
  jne .L2121
  .L2111x:
  lea rax, [rip + rt_zero_ctor]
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
  jmp .L2122
  .L2121:
  call rt_trap_impossible
  .L2122:
  .L2112:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_cseKey
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_cseKey:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L2123:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irSize
  mov qword ptr [rbp-32], rax
  mov rax, 5
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L2124
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_allVarsIn
  jmp .L2125
  .L2124:
  mov rax, 0
  .L2125:
  test rax, rax
  je .L2126
  .L2125x:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_totalScalar
  jmp .L2127
  .L2126:
  mov rax, 0
  .L2127:
  test rax, rax
  je .L2128
  .L2127x:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_exprKey
  .L2128:
  lea rax, [rip + rt_zero_ctor]
  .L2129:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceFieldsCse
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceFieldsCse:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L2130:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L2131
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceCse
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceFieldsCse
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
  jmp .L2132
  .L2131:
  cmp qword ptr [rbp-48], 0
  jne .L2133
  .L2131x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L2134
  .L2133:
  call rt_trap_impossible
  .L2134:
  .L2132:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceCse
vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceCse:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceCse
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceAltCse
vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceAltCse:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceAltCse
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceCse
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceCse:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1104
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L2135:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 20
  jne .L2136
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
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceCse
  mov qword ptr [rbp-128], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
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
  mov rdx, [rbp-136]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L2137
  .L2136:
  cmp rbx, 19
  jne .L2138
  .L2136x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceCse_3]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L2140
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov r11, [rdi]
  call r11
  jmp .L2141
  .L2140:
  mov rax, [rbp-168]
  push rax
  mov rax, [rbp-160]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-152]
  call rt_apply
  add rsp, 16
  .L2141:
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, rax
  mov qword ptr [rbp-184], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  jmp .L2139
  .L2138:
  cmp rbx, 15
  jne .L2142
  .L2138x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov qword ptr [rbp-208], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceCse
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  jmp .L2143
  .L2142:
  cmp rbx, 7
  jne .L2144
  .L2142x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceCse
  mov qword ptr [rbp-272], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  jmp .L2145
  .L2144:
  cmp rbx, 4
  jne .L2146
  .L2144x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-288]
  mov qword ptr [rbp-288], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceCse
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-304]
  mov qword ptr [rbp-304], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceFieldsCse
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-344], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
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
  jmp .L2147
  .L2146:
  cmp rbx, 3
  jne .L2148
  .L2146x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceCse
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-416], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-424], 0
  jmp .L2149
  .L2148:
  cmp rbx, 2
  jne .L2150
  .L2148x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-480], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceCse_3]
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-488]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L2152
  mov rsi, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdi, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov r11, [rdi]
  call r11
  jmp .L2153
  .L2152:
  mov rax, [rbp-504]
  push rax
  mov rax, [rbp-496]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-488]
  call rt_apply
  add rsp, 16
  .L2153:
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rsi, rax
  mov qword ptr [rbp-520], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-528], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-536], 0
  jmp .L2151
  .L2150:
  cmp rbx, 18
  jne .L2154
  .L2150x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-544], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-552], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-568], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-544]
  mov qword ptr [rbp-544], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceCse
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-560]
  mov qword ptr [rbp-560], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceAltMCse
  mov qword ptr [rbp-600], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-568]
  mov qword ptr [rbp-568], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceAltMCse
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-576]
  mov qword ptr [rbp-576], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceAltMCse
  mov qword ptr [rbp-616], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-592]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-624], 0
  jmp .L2155
  .L2154:
  cmp rbx, 17
  jne .L2156
  .L2154x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-632], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-640], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-648], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-672], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-648]
  mov qword ptr [rbp-648], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceCse
  mov qword ptr [rbp-680], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceAltCse_3]
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-688]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L2158
  mov rsi, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rdx, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rdi, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov r11, [rdi]
  call r11
  jmp .L2159
  .L2158:
  mov rax, [rbp-704]
  push rax
  mov rax, [rbp-696]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-688]
  call rt_apply
  add rsp, 16
  .L2159:
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-720], rax
  mov rdi, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rsi, rax
  mov qword ptr [rbp-720], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-728], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rdx, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-736]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rdx, [rbp-736]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rdx, [rbp-736]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-736], 0
  jmp .L2157
  .L2156:
  cmp rbx, 16
  jne .L2160
  .L2156x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-744], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-752], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-760], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-744]
  mov qword ptr [rbp-744], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceCse
  mov qword ptr [rbp-768], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-752]
  mov qword ptr [rbp-752], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceCse
  mov qword ptr [rbp-776], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-760]
  mov qword ptr [rbp-760], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceCse
  mov qword ptr [rbp-784], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rdx, [rbp-792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rdx, [rbp-792]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rdx, [rbp-792]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-792], 0
  jmp .L2161
  .L2160:
  cmp rbx, 14
  jne .L2162
  .L2160x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-800], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-808], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-824], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-808]
  mov qword ptr [rbp-808], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceCse
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-816]
  mov qword ptr [rbp-816], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceCse
  mov qword ptr [rbp-840], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-848], 0
  jmp .L2163
  .L2162:
  cmp rbx, 12
  jne .L2164
  .L2162x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-856], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-864], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov qword ptr [rbp-880], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-864]
  mov qword ptr [rbp-864], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceCse
  mov qword ptr [rbp-888], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-872]
  mov qword ptr [rbp-872], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceCse
  mov qword ptr [rbp-896], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, [rbp-904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov rdx, [rbp-904]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rdx, [rbp-904]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-904], 0
  jmp .L2165
  .L2164:
  cmp rbx, 13
  jne .L2166
  .L2164x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-912], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-920], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-944], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-928]
  mov qword ptr [rbp-928], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceCse
  mov qword ptr [rbp-952], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rdx, [rbp-960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rdx, [rbp-960]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rdx, [rbp-960]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-960], 0
  jmp .L2167
  .L2166:
  cmp rbx, 6
  jne .L2168
  .L2166x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-968], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-976], rax
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  call vuna_Eq_e3b81211eb806eeb_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_a
  mov qword ptr [rbp-984], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_exprKey
  mov qword ptr [rbp-992], rax
  mov rax, [rbp-16]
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
  mov qword ptr [rbp-1016], rax
  mov rdi, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rsi, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rdx, rax
  mov qword ptr [rbp-1016], 0
  call vuna_Core_x46__x61__x61_
  test rax, rax
  je .L2170
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  jmp .L2171
  .L2170:
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-1040], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceCse_3]
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1064], rax
  mov rax, [rbp-1048]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L2172
  mov rsi, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov rdx, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rdi, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov r11, [rdi]
  call r11
  jmp .L2173
  .L2172:
  mov rax, [rbp-1064]
  push rax
  mov rax, [rbp-1056]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-1048]
  call rt_apply
  add rsp, 16
  .L2173:
  mov qword ptr [rbp-1072], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-1080], rax
  mov rdi, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rsi, rax
  mov qword ptr [rbp-1080], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1088], rax
  call rt_alloc32
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L2171:
  jmp .L2169
  .L2168:
  mov rax, [rbp-32]
  .L2169:
  .L2167:
  .L2165:
  .L2163:
  .L2161:
  .L2157:
  .L2155:
  .L2151:
  .L2149:
  .L2147:
  .L2145:
  .L2143:
  .L2139:
  .L2137:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceAltCse
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceAltCse:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L2174:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceCse
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceAltMCse
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceAltMCse:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L2175:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L2176
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceAltCse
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
  jmp .L2177
  .L2176:
  cmp qword ptr [rbp-48], 0
  jne .L2178
  .L2176x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L2179
  .L2178:
  call rt_trap_impossible
  .L2179:
  .L2177:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_altBodies
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_altBodies:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L2180:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L2181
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
  cmp qword ptr [rbp-64], 1
  jne .L2183
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_altBodies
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
  jmp .L2184
  .L2183:
  cmp qword ptr [rbp-64], 0
  jne .L2185
  .L2183x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L2180
  .L2185:
  call rt_trap_impossible
  .L2186:
  .L2184:
  jmp .L2182
  .L2181:
  cmp qword ptr [rbp-32], 0
  jne .L2187
  .L2181x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L2188
  .L2187:
  call rt_trap_impossible
  .L2188:
  .L2182:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_childrenOf
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_childrenOf:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 832
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L2189:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 20
  jne .L2190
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
  jmp .L2191
  .L2190:
  cmp rbx, 19
  jne .L2192
  .L2190x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  jmp .L2193
  .L2192:
  cmp rbx, 15
  jne .L2194
  .L2192x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L2195
  .L2194:
  cmp rbx, 7
  jne .L2196
  .L2194x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L2197
  .L2196:
  cmp rbx, 6
  jne .L2198
  .L2196x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  jmp .L2199
  .L2198:
  cmp rbx, 4
  jne .L2200
  .L2198x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rax, [rbp-208]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-224]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_fieldExprs
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L2201
  .L2200:
  cmp rbx, 3
  jne .L2202
  .L2200x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rax, [rbp-264]
  mov qword ptr [rbp-296], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L2203
  .L2202:
  cmp rbx, 2
  jne .L2204
  .L2202x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  jmp .L2205
  .L2204:
  cmp rbx, 18
  jne .L2206
  .L2204x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-416], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-440], rdx
  call rt_alloc32
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-408]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-440]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-456], rdx
  call rt_alloc32
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-472], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_altBodies
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L2207
  .L2206:
  cmp rbx, 17
  jne .L2208
  .L2206x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-512], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-520]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_altBodiesOf
  mov qword ptr [rbp-536], rax
  call rt_alloc32
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-528]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-536]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L2209
  .L2208:
  cmp rbx, 16
  jne .L2210
  .L2208x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-552], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-568]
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
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-584]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-616]
  mov rdx, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-632], rdx
  call rt_alloc32
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-576]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-632]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L2211
  .L2210:
  cmp rbx, 14
  jne .L2212
  .L2210x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-656], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-680], rax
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
  call rt_alloc32
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-672]
  mov rdx, [rbp-712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-704]
  mov rdx, [rbp-712]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L2213
  .L2212:
  cmp rbx, 12
  jne .L2214
  .L2212x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-728], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-736]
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
  call rt_alloc32
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-744]
  mov rdx, [rbp-784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-776]
  mov rdx, [rbp-784]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L2215
  .L2214:
  cmp rbx, 13
  jne .L2216
  .L2214x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-816], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-824], rax
  call rt_alloc32
  mov qword ptr [rbp-832], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-816]
  mov rdx, [rbp-832]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-824]
  mov rdx, [rbp-832]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L2217
  .L2216:
  lea rax, [rip + rt_zero_ctor]
  .L2217:
  .L2215:
  .L2213:
  .L2211:
  .L2209:
  .L2207:
  .L2205:
  .L2203:
  .L2201:
  .L2199:
  .L2197:
  .L2195:
  .L2193:
  .L2191:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_countCse
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_countCse:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L2218:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 6
  jne .L2219
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  call vuna_Eq_e3b81211eb806eeb_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_a
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_exprKey
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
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
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, rax
  mov qword ptr [rbp-96], 0
  call vuna_Core_x46__x61__x61_
  test rax, rax
  je .L2221
  mov rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_childrenOf
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sumCount
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L2221:
  mov rax, 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_childrenOf
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sumCount
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L2219:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_childrenOf
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sumCount
  .L2220:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sumCount
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sumCount:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L2223:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L2224
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_countCse
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_sumCount
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L2224:
  cmp qword ptr [rbp-40], 0
  jne .L2226
  .L2224x:
  mov rax, 0
  jmp .L2227
  .L2226:
  call rt_trap_impossible
  .L2227:
  .L2225:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCse
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCse:
  push rbp
  mov rbp, rsp
  sub rsp, 816
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L2228:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 20
  jne .L2229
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
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-32], rax
  jmp .L2228
  .L2229:
  cmp qword ptr [rbp-48], 19
  jne .L2231
  .L2229x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCseList
  .L2231:
  cmp qword ptr [rbp-48], 15
  jne .L2233
  .L2231x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-32], rax
  jmp .L2228
  .L2233:
  cmp qword ptr [rbp-48], 7
  jne .L2235
  .L2233x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-32], rax
  jmp .L2228
  .L2235:
  cmp qword ptr [rbp-48], 4
  jne .L2237
  .L2235x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCse
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L2239
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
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
  jmp .L2240
  .L2239:
  cmp qword ptr [rbp-176], 0
  jne .L2241
  .L2239x:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-152]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCseFields
  .L2241:
  call rt_trap_impossible
  .L2242:
  .L2240:
  jmp .L2238
  .L2237:
  cmp qword ptr [rbp-48], 3
  jne .L2243
  .L2237x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-32], rax
  jmp .L2228
  .L2243:
  cmp qword ptr [rbp-48], 2
  jne .L2245
  .L2243x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCseList
  .L2245:
  cmp qword ptr [rbp-48], 18
  jne .L2247
  .L2245x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-272]
  mov qword ptr [rbp-272], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCse
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  cmp qword ptr [rbp-320], 1
  jne .L2249
  mov rdx, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-344], 0
  jmp .L2250
  .L2249:
  cmp qword ptr [rbp-320], 0
  jne .L2251
  .L2249x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-288]
  mov qword ptr [rbp-288], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCseAltM
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  cmp qword ptr [rbp-360], 1
  jne .L2253
  mov rdx, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-384], 0
  jmp .L2254
  .L2253:
  cmp qword ptr [rbp-360], 0
  jne .L2255
  .L2253x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-296]
  mov qword ptr [rbp-296], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCseAltM
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-400], rax
  cmp qword ptr [rbp-400], 1
  jne .L2257
  mov rdx, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rax, [rdx+8]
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
  jmp .L2258
  .L2257:
  cmp qword ptr [rbp-400], 0
  jne .L2259
  .L2257x:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-304]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCseAltM
  .L2259:
  call rt_trap_impossible
  .L2260:
  .L2258:
  jmp .L2256
  .L2255:
  call rt_trap_impossible
  .L2256:
  .L2254:
  jmp .L2252
  .L2251:
  call rt_trap_impossible
  .L2252:
  .L2250:
  jmp .L2248
  .L2247:
  cmp qword ptr [rbp-48], 17
  jne .L2261
  .L2247x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCseAlts
  .L2261:
  cmp qword ptr [rbp-48], 16
  jne .L2263
  .L2261x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-464]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCse
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-496], rax
  cmp qword ptr [rbp-496], 1
  jne .L2265
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-520], 0
  jmp .L2266
  .L2265:
  cmp qword ptr [rbp-496], 0
  jne .L2267
  .L2265x:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-472]
  mov qword ptr [rbp-472], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCse
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-536], rax
  cmp qword ptr [rbp-536], 1
  jne .L2269
  mov rdx, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rax, [rdx+8]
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
  jmp .L2270
  .L2269:
  cmp qword ptr [rbp-536], 0
  jne .L2271
  .L2269x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-32], rax
  jmp .L2228
  .L2271:
  call rt_trap_impossible
  .L2272:
  .L2270:
  jmp .L2268
  .L2267:
  call rt_trap_impossible
  .L2268:
  .L2266:
  jmp .L2264
  .L2263:
  cmp qword ptr [rbp-48], 14
  jne .L2273
  .L2263x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-576]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCse
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-600], rax
  cmp qword ptr [rbp-600], 1
  jne .L2275
  mov rdx, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rax, [rdx+8]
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
  jmp .L2276
  .L2275:
  cmp qword ptr [rbp-600], 0
  jne .L2277
  .L2275x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-32], rax
  jmp .L2228
  .L2277:
  call rt_trap_impossible
  .L2278:
  .L2276:
  jmp .L2274
  .L2273:
  cmp qword ptr [rbp-48], 12
  jne .L2279
  .L2273x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-640], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-648], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-640]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCse
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-664], rax
  cmp qword ptr [rbp-664], 1
  jne .L2281
  mov rdx, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-680], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-688], 0
  jmp .L2282
  .L2281:
  cmp qword ptr [rbp-664], 0
  jne .L2283
  .L2281x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-32], rax
  jmp .L2228
  .L2283:
  call rt_trap_impossible
  .L2284:
  .L2282:
  jmp .L2280
  .L2279:
  cmp qword ptr [rbp-48], 13
  jne .L2285
  .L2279x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-32], rax
  jmp .L2228
  .L2285:
  cmp qword ptr [rbp-48], 6
  jne .L2287
  .L2285x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_cseKey
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-744], rax
  cmp qword ptr [rbp-744], 1
  jne .L2289
  mov rdx, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-752], rax
  mov rdi, rax
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_countCse
  mov qword ptr [rbp-760], rax
  mov rax, 2
  mov qword ptr [rbp-768], rax
  mov rdi, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L2291
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-784], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rdx, [rbp-792]
  mov qword ptr [rdx], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rdx, [rbp-792]
  mov qword ptr [rdx+8], rax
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
  jmp .L2292
  .L2291:
  lea rax, [rip + rt_zero_ctor]
  .L2292:
  jmp .L2290
  .L2289:
  cmp qword ptr [rbp-744], 0
  jne .L2293
  .L2289x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L2294
  .L2293:
  call rt_trap_impossible
  .L2294:
  .L2290:
  jmp .L2288
  .L2287:
  lea rax, [rip + rt_zero_ctor]
  .L2288:
  .L2286:
  .L2280:
  .L2274:
  .L2264:
  .L2262:
  .L2248:
  .L2246:
  .L2244:
  .L2238:
  .L2236:
  .L2234:
  .L2232:
  .L2230:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCseList
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCseList:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L2295:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L2296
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
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCse
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L2298
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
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
  jmp .L2299
  .L2298:
  cmp qword ptr [rbp-80], 0
  jne .L2300
  .L2298x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L2295
  .L2300:
  call rt_trap_impossible
  .L2301:
  .L2299:
  jmp .L2297
  .L2296:
  cmp qword ptr [rbp-48], 0
  jne .L2302
  .L2296x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L2303
  .L2302:
  call rt_trap_impossible
  .L2303:
  .L2297:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCseFields
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCseFields:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L2304:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L2305
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCse
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L2307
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
  jmp .L2308
  .L2307:
  cmp qword ptr [rbp-104], 0
  jne .L2309
  .L2307x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L2304
  .L2309:
  call rt_trap_impossible
  .L2310:
  .L2308:
  jmp .L2306
  .L2305:
  cmp qword ptr [rbp-48], 0
  jne .L2311
  .L2305x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L2312
  .L2311:
  call rt_trap_impossible
  .L2312:
  .L2306:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCseAlts
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCseAlts:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L2313:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCse
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L2314
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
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
  mov qword ptr [rbp-80], 0
  jmp .L2315
  .L2314:
  cmp qword ptr [rbp-56], 0
  jne .L2316
  .L2314x:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCseAltsGo
  .L2316:
  call rt_trap_impossible
  .L2317:
  .L2315:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCseAltsGo
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCseAltsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L2318:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L2319
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCse
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L2321
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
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
  jmp .L2322
  .L2321:
  cmp qword ptr [rbp-112], 0
  jne .L2323
  .L2321x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L2318
  .L2323:
  call rt_trap_impossible
  .L2324:
  .L2322:
  jmp .L2320
  .L2319:
  cmp qword ptr [rbp-48], 0
  jne .L2325
  .L2319x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L2326
  .L2325:
  call rt_trap_impossible
  .L2326:
  .L2320:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCseAltM
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCseAltM:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L2327:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L2328
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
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
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCse
  .L2328:
  cmp qword ptr [rbp-48], 0
  jne .L2330
  .L2328x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L2331
  .L2330:
  call rt_trap_impossible
  .L2331:
  .L2329:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_cseDef
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_cseDef:
  push rbp
  mov rbp, rsp
  sub rsp, 464
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L2332:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L2333
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 13
  jne .L2335
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-104]
  mov rax, [rdx+24]
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Model_x46_irSize
  mov qword ptr [rbp-144], rax
  mov rax, 512
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L2337
  mov rax, [rbp-72]
  jmp .L2338
  .L2337:
  mov rdi, [rbp-120]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_binderIds
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_findCse
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 0
  jne .L2339
  mov rax, [rbp-72]
  jmp .L2340
  .L2339:
  cmp qword ptr [rbp-200], 1
  jne .L2341
  .L2339x:
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdi, 500
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_backendBinderId
  mov qword ptr [rbp-240], rax
  lea rax, [rip + .Llit_51]
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-264], rdx
  mov rax, 0
  mov qword ptr [rbp-272], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-280], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-296], rdx
  mov rax, [rbp-120]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-320], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-344], rdx
  mov rax, [rbp-232]
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-224]
  mov rsi, [rbp-296]
  mov rdx, [rbp-136]
  call vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_replaceCse
  mov qword ptr [rbp-360], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-344]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-360]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-376], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-304]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-376]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L2342
  .L2341:
  call rt_trap_impossible
  .L2342:
  .L2340:
  .L2338:
  jmp .L2336
  .L2335:
  mov rax, [rbp-72]
  .L2336:
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-456], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-400]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-408]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-432]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-440]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+64], rax
  mov rax, rdx
  jmp .L2334
  .L2333:
  call rt_trap_impossible
  .L2334:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_cseDef
vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_cseDef:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_cseDef
.globl vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_cseDefs
vuna_Vuna_x46_Target_x46_Native_x46_Inline_x46_cseDefs:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L2343:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Inline_x46_cseDef_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.section .note.GNU-stack,"",@progbits
