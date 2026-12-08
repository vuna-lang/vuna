.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 1
  .ascii ":"
.Llit_1:
  .quad 1
  .ascii "1"
.Llit_2:
  .quad 1
  .ascii "0"
.Llit_3:
  .quad 1
  .ascii "F"
.Llit_4:
  .quad 1
  .ascii "d"
.Llit_5:
  .quad 1
  .ascii "r"
.Llit_6:
  .quad 1
  .ascii "a"
.Llit_7:
  .quad 1
  .ascii "o"
.Llit_8:
  .quad 1
  .ascii "f"
.Llit_9:
  .quad 1
  .ascii "b"
.Llit_10:
  .quad 1
  .ascii "s"
.Llit_11:
  .quad 1
  .ascii "i"
.Llit_12:
  .quad 1
  .ascii "v"
.Llit_13:
  .quad 1
  .ascii "e"
.Llit_14:
  .quad 1
  .ascii "h"
.Llit_15:
  .quad 1
  .ascii "y"
.Llit_16:
  .quad 1
  .ascii "N"
.Llit_17:
  .quad 1
  .ascii "K"
.Llit_18:
  .quad 1
  .ascii "I"
.Llit_19:
  .quad 1
  .ascii "L"
.Llit_20:
  .quad 1
  .ascii "l"
.Llit_21:
  .quad 2
  .ascii "B1"
.Llit_22:
  .quad 2
  .ascii "B0"
.Llit_23:
  .quad 1
  .ascii "C"
.Llit_24:
  .quad 1
  .ascii "T"
.Llit_25:
  .quad 1
  .ascii "t"
.Llit_26:
  .quad 1
  .ascii "u"
.Llit_27:
  .quad 1
  .ascii "j"
.Llit_28:
  .quad 1
  .ascii "c"
.Llit_29:
  .quad 1
  .ascii "g"
.Llit_30:
  .quad 1
  .ascii "+"
.Llit_31:
  .quad 1
  .ascii "-"
.Llit_32:
  .quad 1
  .ascii "*"
.Llit_33:
  .quad 6
  .ascii "bitAnd"
.Llit_34:
  .quad 5
  .ascii "bitOr"
.Llit_35:
  .quad 6
  .ascii "bitXor"
.Llit_36:
  .quad 6
  .ascii "bitNot"
.Llit_37:
  .quad 6
  .ascii "bitShl"
.Llit_38:
  .quad 6
  .ascii "bitShr"
.Llit_39:
  .quad 9
  .ascii "bi_eq_int"
.Llit_40:
  .quad 10
  .ascii "bi_neq_int"
.Llit_41:
  .quad 9
  .ascii "bi_lt_int"
.Llit_42:
  .quad 9
  .ascii "bi_le_int"
.Llit_43:
  .quad 9
  .ascii "bi_gt_int"
.Llit_44:
  .quad 9
  .ascii "bi_ge_int"
.Llit_45:
  .quad 10
  .ascii "bi_eq_bool"
.Llit_46:
  .quad 11
  .ascii "bi_neq_bool"
.Llit_47:
  .quad 10
  .ascii "bi_lt_bool"
.Llit_48:
  .quad 10
  .ascii "bi_le_bool"
.Llit_49:
  .quad 10
  .ascii "bi_gt_bool"
.Llit_50:
  .quad 10
  .ascii "bi_ge_bool"
.Llit_51:
  .quad 6
  .ascii "natAdd"
.Llit_52:
  .quad 6
  .ascii "natSub"
.Llit_53:
  .quad 6
  .ascii "natMul"
.Llit_54:
  .quad 8
  .ascii "natToInt"
.Llit_55:
  .quad 10
  .ascii "natFromInt"
.Llit_56:
  .quad 1
  .ascii "/"
.Llit_57:
  .quad 1
  .ascii "%"
.Llit_58:
  .quad 3
  .ascii "mod"
.Llit_59:
  .quad 5
  .ascii "Dict_"
.Llit_60:
  .quad 2
  .ascii "$s"
.Llit_61:
  .quad 1
  .ascii "@"
.section .text
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_idsOf
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_idsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1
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
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_idsOf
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
  jmp .L2
  .L1:
  cmp qword ptr [rbp-32], 0
  jne .L3
  .L1x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L4
  .L3:
  call rt_trap_impossible
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_wrapKey
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_wrapKey:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L5:
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_0]
  mov rsi, rax
  mov rdi, [rbp-32]
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov rsi, [rbp-16]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-32], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_ctorKeyOf
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_ctorKeyOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L6:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L7
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_wrapKey
  mov rsi, rax
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_wrapKey
  mov rsi, rax
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  jmp .L8
  .L7:
  cmp qword ptr [rbp-32], 0
  jne .L9
  .L7x:
  lea rax, [rip + .Llit_2]
  jmp .L10
  .L9:
  call rt_trap_impossible
  .L10:
  .L8:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_tysKey
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_tysKey:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  .L11:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L12
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_tyKey1
  mov rsi, rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_tysKey
  mov rsi, rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  jmp .L13
  .L12:
  cmp qword ptr [rbp-32], 0
  jne .L14
  .L12x:
  lea rax, [rip + .Llit_2]
  jmp .L15
  .L14:
  call rt_trap_impossible
  .L15:
  .L13:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_tyKey1
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_tyKey1:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L16:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 9
  jne .L17
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_tyKey1
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_wrapKey
  mov rsi, rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_tyKey1
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_wrapKey
  mov rsi, rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  jmp .L18
  .L17:
  cmp rbx, 8
  jne .L19
  .L17x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_wrapKey
  mov rsi, rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_tysKey
  mov rsi, rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  jmp .L20
  .L19:
  cmp rbx, 7
  jne .L21
  .L19x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_tyKey1
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_wrapKey
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L21:
  cmp rbx, 6
  jne .L23
  .L21x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_tyKey1
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_wrapKey
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L23:
  cmp rbx, 5
  jne .L25
  .L23x:
  lea rax, [rip + .Llit_7]
  jmp .L26
  .L25:
  cmp rbx, 4
  jne .L27
  .L25x:
  lea rax, [rip + .Llit_8]
  jmp .L28
  .L27:
  cmp rbx, 3
  jne .L29
  .L27x:
  lea rax, [rip + .Llit_9]
  jmp .L30
  .L29:
  cmp rbx, 2
  jne .L31
  .L29x:
  lea rax, [rip + .Llit_10]
  jmp .L32
  .L31:
  cmp rbx, 1
  jne .L33
  .L31x:
  lea rax, [rip + .Llit_11]
  jmp .L34
  .L33:
  test rbx, rbx
  jne .L35
  .L33x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  call rt_str_from_int
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_wrapKey
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L35:
  call rt_trap_impossible
  .L36:
  .L34:
  .L32:
  .L30:
  .L28:
  .L26:
  .L24:
  .L22:
  .L20:
  .L18:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_tyKey
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_tyKey:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L37:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L38
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_tyKey1
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L38:
  cmp qword ptr [rbp-32], 0
  jne .L40
  .L38x:
  lea rax, [rip + .Llit_2]
  jmp .L41
  .L40:
  call rt_trap_impossible
  .L41:
  .L39:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_binderKey
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_binderKey:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L42:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_wrapKey
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+16]
  test rax, rax
  je .L43
  lea rax, [rip + .Llit_13]
  jmp .L44
  .L43:
  lea rax, [rip + .Llit_5]
  .L44:
  mov rsi, rax
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_tyKey
  mov rsi, rax
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_bindersKey
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_bindersKey:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  .L45:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L46
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_binderKey
  mov rsi, rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_bindersKey
  mov rsi, rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  jmp .L47
  .L46:
  cmp qword ptr [rbp-32], 0
  jne .L48
  .L46x:
  lea rax, [rip + .Llit_2]
  jmp .L49
  .L48:
  call rt_trap_impossible
  .L49:
  .L47:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_tyListKey
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_tyListKey:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L50:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L51
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_tysKey
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L51:
  cmp qword ptr [rbp-32], 0
  jne .L53
  .L51x:
  lea rax, [rip + .Llit_2]
  jmp .L54
  .L53:
  call rt_trap_impossible
  .L54:
  .L52:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irKey
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irKey:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L55:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irKeyBody
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_wrapKey
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irKeyBody
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irKeyBody:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 736
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L56:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 20
  jne .L57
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
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_wrapKey
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_wrapKey
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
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
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_tyKey
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  call rt_str_from_int
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_wrapKey
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irKey
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  jmp .L58
  .L57:
  cmp rbx, 19
  jne .L59
  .L57x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irsKey
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L59:
  cmp rbx, 18
  jne .L61
  .L59x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-176], rax
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irKey
  mov rsi, rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call rt_str_concat
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-152]
  call rt_str_from_int
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_wrapKey
  mov rsi, rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call rt_str_concat
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_altMaybeKey
  mov rsi, rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call rt_str_concat
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_altMaybeKey
  mov rsi, rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call rt_str_concat
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_altMaybeKey
  mov rsi, rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call rt_str_concat
  mov qword ptr [rbp-184], rax
  jmp .L62
  .L61:
  cmp rbx, 17
  jne .L63
  .L61x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-224], rax
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_tyKey
  mov rsi, rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  call rt_str_concat
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_tyKey
  mov rsi, rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  call rt_str_concat
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irKey
  mov rsi, rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  call rt_str_concat
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_altsKey
  mov rsi, rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
  call rt_str_concat
  mov qword ptr [rbp-232], rax
  jmp .L64
  .L63:
  cmp rbx, 16
  jne .L65
  .L63x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-256], rax
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irKey
  mov rsi, rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  call rt_str_concat
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-248]
  mov qword ptr [rbp-248], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irKey
  mov rsi, rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  call rt_str_concat
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irKey
  mov rsi, rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  call rt_str_concat
  mov qword ptr [rbp-264], rax
  jmp .L66
  .L65:
  cmp rbx, 15
  jne .L67
  .L65x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irKey
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L67:
  cmp rbx, 14
  jne .L69
  .L67x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-312], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irKey
  mov rsi, rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  call rt_str_concat
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-312]
  mov qword ptr [rbp-312], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irKey
  mov rsi, rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  call rt_str_concat
  mov qword ptr [rbp-320], rax
  jmp .L70
  .L69:
  cmp rbx, 13
  jne .L71
  .L69x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-344], rax
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-328]
  mov qword ptr [rbp-328], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_bindersKey
  mov rsi, rax
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  call rt_str_concat
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-336]
  mov qword ptr [rbp-336], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_tyKey
  mov rsi, rax
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  call rt_str_concat
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irKey
  mov rsi, rax
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  call rt_str_concat
  mov qword ptr [rbp-352], rax
  jmp .L72
  .L71:
  cmp rbx, 12
  jne .L73
  .L71x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-376], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_bindersKey
  mov rsi, rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  call rt_str_concat
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irKey
  mov rsi, rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  call rt_str_concat
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irKey
  mov rsi, rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  call rt_str_concat
  mov qword ptr [rbp-384], rax
  jmp .L74
  .L73:
  cmp rbx, 11
  jne .L75
  .L73x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-392]
  mov qword ptr [rbp-392], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_wrapKey
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L75:
  cmp rbx, 10
  jne .L77
  .L75x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  test rax, rax
  je .L79
  lea rax, [rip + .Llit_21]
  jmp .L80
  .L79:
  lea rax, [rip + .Llit_22]
  .L80:
  jmp .L78
  .L77:
  cmp rbx, 9
  jne .L81
  .L77x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-424], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_wrapKey
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L81:
  cmp rbx, 8
  jne .L83
  .L81x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-448], rax
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-448]
  call rt_str_from_int
  mov qword ptr [rbp-464], rax
  mov rdi, rax
  mov qword ptr [rbp-464], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_wrapKey
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L83:
  cmp rbx, 7
  jne .L85
  .L83x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-496], rax
  lea rax, [rip + .Llit_23]
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-480]
  mov qword ptr [rbp-480], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_tyKey
  mov rsi, rax
  mov rdi, [rbp-504]
  mov qword ptr [rbp-504], 0
  call rt_str_concat
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-488]
  mov qword ptr [rbp-488], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_tyKey
  mov rsi, rax
  mov rdi, [rbp-504]
  mov qword ptr [rbp-504], 0
  call rt_str_concat
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-496]
  mov qword ptr [rbp-496], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irKey
  mov rsi, rax
  mov rdi, [rbp-504]
  mov qword ptr [rbp-504], 0
  call rt_str_concat
  mov qword ptr [rbp-504], rax
  jmp .L86
  .L85:
  cmp rbx, 6
  jne .L87
  .L85x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-512], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-520], rax
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-536], rax
  mov rdi, rax
  mov qword ptr [rbp-536], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_wrapKey
  mov rsi, rax
  mov rdi, [rbp-528]
  mov qword ptr [rbp-528], 0
  call rt_str_concat
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-520]
  mov qword ptr [rbp-520], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irsKey
  mov rsi, rax
  mov rdi, [rbp-528]
  mov qword ptr [rbp-528], 0
  call rt_str_concat
  mov qword ptr [rbp-528], rax
  jmp .L88
  .L87:
  cmp rbx, 5
  jne .L89
  .L87x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-544], rax
  lea rax, [rip + .Llit_25]
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-544]
  mov qword ptr [rbp-544], 0
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-560], rax
  mov rdi, rax
  mov qword ptr [rbp-560], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_wrapKey
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L89:
  cmp rbx, 4
  jne .L91
  .L89x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-592], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-600], rax
  lea rax, [rip + .Llit_26]
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-576]
  mov qword ptr [rbp-576], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irKey
  mov rsi, rax
  mov rdi, [rbp-608]
  mov qword ptr [rbp-608], 0
  call rt_str_concat
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-584]
  mov qword ptr [rbp-584], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_wrapKey
  mov rsi, rax
  mov rdi, [rbp-608]
  mov qword ptr [rbp-608], 0
  call rt_str_concat
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-592]
  mov qword ptr [rbp-592], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_fieldsKey
  mov rsi, rax
  mov rdi, [rbp-608]
  mov qword ptr [rbp-608], 0
  call rt_str_concat
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-600]
  mov qword ptr [rbp-600], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_tyKey
  mov rsi, rax
  mov rdi, [rbp-608]
  mov qword ptr [rbp-608], 0
  call rt_str_concat
  mov qword ptr [rbp-608], rax
  jmp .L92
  .L91:
  cmp rbx, 3
  jne .L93
  .L91x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-616], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-624], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-632], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-640], rax
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-648], rax
  mov rdi, [rbp-616]
  mov qword ptr [rbp-616], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irKey
  mov rsi, rax
  mov rdi, [rbp-648]
  mov qword ptr [rbp-648], 0
  call rt_str_concat
  mov qword ptr [rbp-648], rax
  mov rdi, [rbp-624]
  mov qword ptr [rbp-624], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_wrapKey
  mov rsi, rax
  mov rdi, [rbp-648]
  mov qword ptr [rbp-648], 0
  call rt_str_concat
  mov qword ptr [rbp-648], rax
  mov rdi, [rbp-632]
  mov qword ptr [rbp-632], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_wrapKey
  mov rsi, rax
  mov rdi, [rbp-648]
  mov qword ptr [rbp-648], 0
  call rt_str_concat
  mov qword ptr [rbp-648], rax
  mov rdi, [rbp-640]
  mov qword ptr [rbp-640], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_tyKey
  mov rsi, rax
  mov rdi, [rbp-648]
  mov qword ptr [rbp-648], 0
  call rt_str_concat
  mov qword ptr [rbp-648], rax
  jmp .L94
  .L93:
  cmp rbx, 2
  jne .L95
  .L93x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-656], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-664], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-672], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-680], rax
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-688], rax
  mov rdi, [rbp-656]
  mov qword ptr [rbp-656], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_wrapKey
  mov rsi, rax
  mov rdi, [rbp-688]
  mov qword ptr [rbp-688], 0
  call rt_str_concat
  mov qword ptr [rbp-688], rax
  mov rdi, [rbp-664]
  mov qword ptr [rbp-664], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_wrapKey
  mov rsi, rax
  mov rdi, [rbp-688]
  mov qword ptr [rbp-688], 0
  call rt_str_concat
  mov qword ptr [rbp-688], rax
  mov rdi, [rbp-672]
  mov qword ptr [rbp-672], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_tyListKey
  mov rsi, rax
  mov rdi, [rbp-688]
  mov qword ptr [rbp-688], 0
  call rt_str_concat
  mov qword ptr [rbp-688], rax
  mov rdi, [rbp-680]
  mov qword ptr [rbp-680], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irsKey
  mov rsi, rax
  mov rdi, [rbp-688]
  mov qword ptr [rbp-688], 0
  call rt_str_concat
  mov qword ptr [rbp-688], rax
  jmp .L96
  .L95:
  cmp rbx, 1
  jne .L97
  .L95x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-696], rax
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-696]
  mov qword ptr [rbp-696], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_wrapKey
  mov qword ptr [rbp-712], rax
  mov rdi, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L97:
  test rbx, rbx
  jne .L99
  .L97x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-720], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-728], rax
  mov rdi, [rbp-720]
  mov qword ptr [rbp-720], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_binderKey
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L99:
  call rt_trap_impossible
  .L100:
  .L98:
  .L96:
  .L94:
  .L92:
  .L90:
  .L88:
  .L86:
  .L84:
  .L82:
  .L78:
  .L76:
  .L74:
  .L72:
  .L70:
  .L68:
  .L66:
  .L64:
  .L62:
  .L60:
  .L58:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irsKey
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irsKey:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  .L101:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L102
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irKey
  mov rsi, rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irsKey
  mov rsi, rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  jmp .L103
  .L102:
  cmp qword ptr [rbp-32], 0
  jne .L104
  .L102x:
  lea rax, [rip + .Llit_2]
  jmp .L105
  .L104:
  call rt_trap_impossible
  .L105:
  .L103:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_fieldsKey
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_fieldsKey:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  .L106:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L107
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_wrapKey
  mov rsi, rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irKey
  mov rsi, rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_fieldsKey
  mov rsi, rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  jmp .L108
  .L107:
  cmp qword ptr [rbp-32], 0
  jne .L109
  .L107x:
  lea rax, [rip + .Llit_2]
  jmp .L110
  .L109:
  call rt_trap_impossible
  .L110:
  .L108:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_altsKey
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_altsKey:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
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
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_altKey
  mov rsi, rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_altsKey
  mov rsi, rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_str_concat
  mov qword ptr [rbp-56], rax
  jmp .L113
  .L112:
  cmp qword ptr [rbp-32], 0
  jne .L114
  .L112x:
  lea rax, [rip + .Llit_2]
  jmp .L115
  .L114:
  call rt_trap_impossible
  .L115:
  .L113:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_altKey
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_altKey:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L116:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_ctorKeyOf
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_wrapKey
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_bindersKey
  mov rsi, rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irKey
  mov rsi, rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_altMaybeKey
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_altMaybeKey:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  .L117:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L118
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_altKey
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L118:
  cmp qword ptr [rbp-32], 0
  jne .L120
  .L118x:
  lea rax, [rip + .Llit_2]
  jmp .L121
  .L120:
  call rt_trap_impossible
  .L121:
  .L119:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_scalarArgSyms
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_scalarArgSyms:
  push rbp
  mov rbp, rsp
  sub rsp, 640
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_34]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_35]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_36]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_38]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_39]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_41]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_42]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_43]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_44]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_45]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_46]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_48]
  mov qword ptr [rbp-160], rax
  lea rax, [rip + .Llit_49]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_50]
  mov qword ptr [rbp-176], rax
  lea rax, [rip + .Llit_51]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_52]
  mov qword ptr [rbp-192], rax
  lea rax, [rip + .Llit_53]
  mov qword ptr [rbp-200], rax
  lea rax, [rip + .Llit_54]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + .Llit_55]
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
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_isDivLike
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_isDivLike:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L122:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_56]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L123
  mov rax, 1
  jmp .L124
  .L123:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_57]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L125
  mov rax, 1
  jmp .L126
  .L125:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_58]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  .L126:
  .L124:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_divisorSafe
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_divisorSafe:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L127:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L128
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L130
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
  jne .L132
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-80]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L134
  xor rax, rax
  mov r11, [rbp-104]
  test r11, r11
  setne al
  jmp .L135
  .L134:
  mov rax, 0
  .L135:
  jmp .L133
  .L132:
  mov rax, 0
  .L133:
  jmp .L131
  .L130:
  mov rax, 0
  .L131:
  jmp .L129
  .L128:
  mov rax, 0
  .L129:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_runtimeBindersOf
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_runtimeBindersOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L136:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L137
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
  je .L139
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L136
  .L139:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_runtimeBindersOf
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
  .L140:
  jmp .L138
  .L137:
  cmp qword ptr [rbp-32], 0
  jne .L141
  .L137x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L142
  .L141:
  call rt_trap_impossible
  .L142:
  .L138:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_existsDef
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_existsDef:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L143:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L144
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
  je .L146
  mov rax, 1
  jmp .L147
  .L146:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L143
  .L147:
  jmp .L145
  .L144:
  cmp qword ptr [rbp-40], 0
  jne .L148
  .L144x:
  mov rax, 0
  jmp .L149
  .L148:
  call rt_trap_impossible
  .L149:
  .L145:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_findDef
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_findDef:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L150:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L151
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
  je .L153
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
  jmp .L154
  .L153:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L150
  .L154:
  jmp .L152
  .L151:
  cmp qword ptr [rbp-40], 0
  jne .L155
  .L151x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L156
  .L155:
  call rt_trap_impossible
  .L156:
  .L152:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_partialArity
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_partialArity:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L157:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_findDef
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L158
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L160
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
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+48]
  mov rdx, [rbp-64]
  mov rax, [rdx+56]
  mov rdx, [rbp-64]
  mov rax, [rdx+64]
  mov rax, [rbp-112]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 13
  jne .L162
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-144]
  mov rax, [rdx+16]
  mov rdx, [rbp-144]
  mov rax, [rdx+24]
  mov rdi, [rbp-160]
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_runtimeBindersOf
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  call rt_nat_to_int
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
  jmp .L163
  .L162:
  lea rax, [rip + rt_zero_ctor]
  .L163:
  jmp .L161
  .L160:
  call rt_trap_impossible
  .L161:
  jmp .L159
  .L158:
  lea rax, [rip + rt_zero_ctor]
  .L159:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_isFunTy
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_isFunTy:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L164:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L165
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 9
  jne .L167
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L168
  .L167:
  mov rax, 0
  .L168:
  jmp .L166
  .L165:
  mov rax, 0
  .L166:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr_lam174
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr_lam174:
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
  mov rsi, rax
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr_lam181
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr_lam181:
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
  mov rsi, rax
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr_lam184
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr_lam184:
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
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr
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
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr_lam189
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr_lam189:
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
  mov rsi, rax
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr_lam194
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr_lam194:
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
  mov rsi, rax
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substAlt
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 1056
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L169:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 20
  jne .L170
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
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr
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
  jmp .L171
  .L170:
  cmp r12, 19
  jne .L172
  .L170x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr_lam174]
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
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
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
  jmp .L173
  .L172:
  cmp r12, 15
  jne .L175
  .L172x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr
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
  jmp .L176
  .L175:
  cmp r12, 7
  jne .L177
  .L175x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-248], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-232]
  mov qword ptr [rbp-232], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr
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
  jmp .L178
  .L177:
  cmp r12, 6
  jne .L179
  .L177x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-288], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-296], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr_lam181]
  mov rdx, [rbp-296]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rsi, rax
  mov qword ptr [rbp-312], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-328], 0
  jmp .L180
  .L179:
  cmp r12, 4
  jne .L182
  .L179x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-360], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov rdx, [rbp-336]
  mov qword ptr [rbp-336], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-376], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-384], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr_lam184]
  mov rdx, [rbp-384]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rsi, rax
  mov qword ptr [rbp-400], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-416], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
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
  jmp .L183
  .L182:
  cmp r12, 3
  jne .L185
  .L182x:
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
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-432]
  mov qword ptr [rbp-432], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-488], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-496], 0
  jmp .L186
  .L185:
  cmp r12, 2
  jne .L187
  .L185x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-512], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-552], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-560], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr_lam189]
  mov rdx, [rbp-560]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rsi, rax
  mov qword ptr [rbp-576], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-584], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, [rbp-592]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-592]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, [rbp-592]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-592], 0
  jmp .L188
  .L187:
  cmp r12, 18
  jne .L190
  .L187x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-600], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-608], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-616], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-624], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-632], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov rdx, [rbp-600]
  mov qword ptr [rbp-600], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-648], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov rdx, [rbp-616]
  mov qword ptr [rbp-616], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substAltMaybe
  mov qword ptr [rbp-656], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov rdx, [rbp-624]
  mov qword ptr [rbp-624], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substAltMaybe
  mov qword ptr [rbp-664], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-632]
  mov qword ptr [rbp-632], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substAltMaybe
  mov qword ptr [rbp-672], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-648]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-680], 0
  jmp .L191
  .L190:
  cmp r12, 17
  jne .L192
  .L190x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-688], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-696], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-704], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-728], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov rdx, [rbp-704]
  mov qword ptr [rbp-704], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr
  mov qword ptr [rbp-736], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-744], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr_lam194]
  mov rdx, [rbp-744]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-744]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-744]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-744]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-760], rax
  mov rdi, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rsi, rax
  mov qword ptr [rbp-760], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-768], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdx, [rbp-776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rdx, [rbp-776]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov rdx, [rbp-776]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rdx, [rbp-776]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-776], 0
  jmp .L193
  .L192:
  cmp r12, 16
  jne .L195
  .L192x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-784], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-792], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-800], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov rdx, [rbp-784]
  mov qword ptr [rbp-784], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr
  mov qword ptr [rbp-808], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov rdx, [rbp-792]
  mov qword ptr [rbp-792], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr
  mov qword ptr [rbp-816], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-800]
  mov qword ptr [rbp-800], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr
  mov qword ptr [rbp-824], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-832], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov rdx, [rbp-832]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rdx, [rbp-832]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rdx, [rbp-832]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-832], 0
  jmp .L196
  .L195:
  cmp r12, 14
  jne .L197
  .L195x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-840], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-848], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-864], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov rdx, [rbp-848]
  mov qword ptr [rbp-848], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr
  mov qword ptr [rbp-872], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-856]
  mov qword ptr [rbp-856], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr
  mov qword ptr [rbp-880], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-888], 0
  jmp .L198
  .L197:
  cmp r12, 12
  jne .L199
  .L197x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-896], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-904], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-920], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov rdx, [rbp-904]
  mov qword ptr [rbp-904], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr
  mov qword ptr [rbp-928], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-912]
  mov qword ptr [rbp-912], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr
  mov qword ptr [rbp-936], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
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
  jmp .L200
  .L199:
  cmp r12, 13
  jne .L201
  .L199x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-952], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-960], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov qword ptr [rbp-976], rax
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-984], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-968]
  mov qword ptr [rbp-968], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr
  mov qword ptr [rbp-992], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1000], 0
  jmp .L202
  .L201:
  test r12, r12
  jne .L203
  .L201x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1008], rax
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rbp-1016], 0
  mov rax, [rdx]
  mov qword ptr [rbp-1024], rax
  mov r11, rbx
  mov rdi, rax
  mov qword ptr [rbp-1024], 0
  mov rsi, r11
  call rt_eq_int
  test rax, rax
  je .L205
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L206
  .L205:
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rbp-1040], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L206:
  jmp .L204
  .L203:
  mov rax, [rbp-32]
  .L204:
  .L202:
  .L200:
  .L198:
  .L196:
  .L193:
  .L191:
  .L188:
  .L186:
  .L183:
  .L180:
  .L178:
  .L176:
  .L173:
  .L171:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substAlt
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L207:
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
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr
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
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substAltMaybe
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substAltMaybe:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L208:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L209
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substAlt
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
  jmp .L210
  .L209:
  cmp qword ptr [rbp-48], 0
  jne .L211
  .L209x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L212
  .L211:
  call rt_trap_impossible
  .L212:
  .L210:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_dropOne
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_dropOne:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L213:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L214
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  jmp .L215
  .L214:
  cmp qword ptr [rbp-32], 0
  jne .L216
  .L214x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L217
  .L216:
  call rt_trap_impossible
  .L217:
  .L215:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_dropOneAt
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_dropOneAt:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L218:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L219
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  test rax, rax
  jg .L221
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L222
  .L221:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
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
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_dropOneAt
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L222:
  jmp .L220
  .L219:
  cmp qword ptr [rbp-40], 0
  jne .L223
  .L219x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L224
  .L223:
  call rt_trap_impossible
  .L224:
  .L220:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_dropAt
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_dropAt:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L225:
  mov rax, [rbp-16]
  test rax, rax
  jg .L226
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_dropOne
  .L226:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_dropOneAt
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_dropRuntimeGo
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_dropRuntimeGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L228:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L229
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
  mov rax, [rdx+16]
  test rax, rax
  je .L231
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdi, rbx
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_dropRuntimeGo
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
  jmp .L232
  .L231:
  test rbx, rbx
  jg .L233
  .L231x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L234
  .L233:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_dropRuntimeGo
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
  .L234:
  .L232:
  jmp .L230
  .L229:
  cmp qword ptr [rbp-40], 0
  jne .L235
  .L229x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L236
  .L235:
  call rt_trap_impossible
  .L236:
  .L230:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_dropRuntimeBinderAt
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_dropRuntimeBinderAt:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L237:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_dropRuntimeGo
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_callKeyAt
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_callKeyAt:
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
  .L238:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L239
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test rbx, rbx
  jg .L241
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irKey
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
  jmp .L242
  .L241:
  sub rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L238
  .L242:
  jmp .L240
  .L239:
  cmp qword ptr [rbp-40], 0
  jne .L243
  .L239x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L244
  .L243:
  call rt_trap_impossible
  .L244:
  .L240:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf_lam250
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf_lam250:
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
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rax, rsi
  mov qword ptr [rbp-56], 0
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
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteAlt
vuna_gv_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov rax, rdx
  mov qword ptr [rbp-24], rax
  mov rax, rcx
  mov qword ptr [rbp-32], rax
  mov rax, r8
  mov qword ptr [rbp-40], rax
  mov rax, r9
  mov qword ptr [rbp-48], rax
  mov rax, [rbp+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov r9, [rbp-56]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteAlt
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf_lam271
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf_lam271:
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
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rax, rsi
  mov qword ptr [rbp-56], 0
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
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf_lam276
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf_lam276:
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
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov qword ptr [rbp-64], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rcx, [rbp-104]
  mov r8, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov r9, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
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
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf_lam279
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf_lam279:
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
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rax, rsi
  mov qword ptr [rbp-56], 0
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
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf_lam286
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf_lam286:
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
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rax, rsi
  mov qword ptr [rbp-56], 0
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
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 2112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-2112], 0
  mov qword ptr [rbp-2104], 0
  mov qword ptr [rbp-2096], 0
  mov qword ptr [rbp-2088], 0
  mov qword ptr [rbp-2080], 0
  mov qword ptr [rbp-2072], 0
  mov qword ptr [rbp-2064], 0
  mov qword ptr [rbp-2056], 0
  mov qword ptr [rbp-2016], 0
  mov qword ptr [rbp-1832], 0
  mov qword ptr [rbp-1760], 0
  mov qword ptr [rbp-1544], 0
  mov qword ptr [rbp-1424], 0
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rbp-1120], 0
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rbx, rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L245:
  test r12, r12
  jg .L246
  .L245x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L247
  .L246:
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r13, rax
  cmp r13, 14
  jne .L248
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_flattenApp
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-120], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-128], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf_lam250]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], 1
  mov rax, r12
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov rax, rbx
  mov rdx, [rbp-128]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov qword ptr [rbp-144], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 1
  jne .L251
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdi, rax
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_str_eq
  test rax, rax
  je .L253
  mov rdi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  call vuna_Eq_e3b81211eb806eeb_Base_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_a
  mov qword ptr [rbp-184], rax
  mov rdi, rbx
  mov rsi, [rbp-152]
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_callKeyAt
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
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
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, rax
  mov qword ptr [rbp-216], 0
  call vuna_Core_x46__x61__x61_
  jmp .L254
  .L253:
  mov rax, 0
  .L254:
  test rax, rax
  je .L255
  .L254x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  mov rdi, rbx
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_dropAt
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  .L255:
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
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
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  .L251:
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-304], rax
  mov r11, rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-288]
  mov rsi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rcx, r11
  mov r8, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov r9, rax
  mov qword ptr [rbp-328], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  .L252:
  jmp .L249
  .L248:
  cmp r13, 13
  jne .L257
  .L248x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-384], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-408], rax
  mov r11, rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-392]
  mov rsi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rcx, r11
  mov r8, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov r9, rax
  mov qword ptr [rbp-432], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf
  mov qword ptr [rbp-440], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-448], 0
  jmp .L258
  .L257:
  cmp r13, 12
  jne .L259
  .L257x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-480], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-504], rax
  mov r11, rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-488]
  mov rsi, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rcx, r11
  mov r8, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov r9, rax
  mov qword ptr [rbp-528], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf
  mov qword ptr [rbp-536], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-560], rax
  mov r11, rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-544]
  mov rsi, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rcx, r11
  mov r8, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov r9, rax
  mov qword ptr [rbp-584], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf
  mov qword ptr [rbp-592], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-600]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, [rbp-600]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-600], 0
  jmp .L260
  .L259:
  cmp r13, 16
  jne .L261
  .L259x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-608], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-616], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-624], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-648], rax
  mov r11, rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-672], rax
  mov rdi, [rbp-632]
  mov rsi, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rdx, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rcx, r11
  mov r8, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov r9, rax
  mov qword ptr [rbp-672], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf
  mov qword ptr [rbp-680], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-704], rax
  mov r11, rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-728], rax
  mov rdi, [rbp-688]
  mov rsi, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rdx, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rcx, r11
  mov r8, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov r9, rax
  mov qword ptr [rbp-728], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf
  mov qword ptr [rbp-736], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-760], rax
  mov r11, rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-784], rax
  mov rdi, [rbp-744]
  mov rsi, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rdx, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rcx, r11
  mov r8, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov r9, rax
  mov qword ptr [rbp-784], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf
  mov qword ptr [rbp-792], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rdx, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov rdx, [rbp-800]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rdx, [rbp-800]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-800], 0
  jmp .L262
  .L261:
  cmp r13, 17
  jne .L263
  .L261x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-808], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-816], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-824], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-832], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-840], rax
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-848], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-872], rax
  mov r11, rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-896], rax
  mov rdi, [rbp-856]
  mov rsi, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rdx, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rcx, r11
  mov r8, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov r9, rax
  mov qword ptr [rbp-896], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf
  mov qword ptr [rbp-904], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteAlt_6]
  mov qword ptr [rbp-912], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-936], rax
  mov qword ptr [rbp-944], rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-912]
  mov rax, [rax+8]
  cmp rax, 5
  jne .L265
  mov rsi, [rbp-920]
  mov rdx, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rcx, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov r8, rbx
  mov r9, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rdi, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov r11, [rdi]
  call r11
  jmp .L266
  .L265:
  sub rsp, 8
  mov rax, [rbp-952]
  push rax
  mov rax, [rbp-944]
  push rax
  mov rax, [rbp-936]
  push rax
  mov rax, [rbp-928]
  push rax
  mov rax, [rbp-920]
  push rax
  mov rdx, rsp
  mov rsi, 5
  mov rdi, [rbp-912]
  call rt_apply
  add rsp, 48
  .L266:
  mov qword ptr [rbp-960], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-968], rax
  mov rdi, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov rsi, rax
  mov qword ptr [rbp-968], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-976], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-984], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rdx, [rbp-984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov rdx, [rbp-984]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov rdx, [rbp-984]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rdx, [rbp-984]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-984], 0
  jmp .L264
  .L263:
  cmp r13, 18
  jne .L267
  .L263x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-992], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1000], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1008], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1016], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1024], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1048], rax
  mov r11, rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-1064], rax
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-1072], rax
  mov rdi, [rbp-1032]
  mov rsi, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov rdx, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rcx, r11
  mov r8, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov r9, rax
  mov qword ptr [rbp-1072], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1088], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1112], rax
  mov r11, rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-1128], rax
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rbp-1136], rax
  mov rdi, [rbp-1096]
  mov rsi, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov rdx, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rcx, r11
  mov r8, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov r9, rax
  mov qword ptr [rbp-1136], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteAltM
  mov qword ptr [rbp-1144], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1168], rax
  mov r11, rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-1184], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1192], rax
  mov rdi, [rbp-1152]
  mov rsi, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov rdx, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov rcx, r11
  mov r8, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov r9, rax
  mov qword ptr [rbp-1192], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteAltM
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
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rbp-1248], rax
  mov rdi, [rbp-1208]
  mov rsi, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov rdx, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov rcx, r11
  mov r8, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov r9, rax
  mov qword ptr [rbp-1248], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteAltM
  mov qword ptr [rbp-1256], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1088]
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1264], 0
  jmp .L268
  .L267:
  cmp r13, 2
  jne .L269
  .L267x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1272], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1280], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1288], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1296], rax
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov qword ptr [rbp-1312], rax
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov qword ptr [rbp-1320], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-1328], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf_lam271]
  mov rdx, [rbp-1328]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+8], 1
  mov rax, r12
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+32], rax
  mov rax, rbx
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rbp-1336], rax
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov qword ptr [rbp-1344], rax
  mov rdi, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov rsi, rax
  mov qword ptr [rbp-1344], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1352], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1360], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov rdx, [rbp-1360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov rdx, [rbp-1360]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov rdx, [rbp-1360]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov rdx, [rbp-1360]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1360], 0
  jmp .L270
  .L269:
  cmp r13, 3
  jne .L272
  .L269x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1368], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1376], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1384], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1392], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1400], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1408], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1416], rax
  mov r11, rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1432], rax
  mov rax, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov qword ptr [rbp-1440], rax
  mov rdi, [rbp-1400]
  mov rsi, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov rdx, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  mov rcx, r11
  mov r8, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov r9, rax
  mov qword ptr [rbp-1440], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf
  mov qword ptr [rbp-1448], rax
  mov rax, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rbp-1456], rax
  mov rax, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov qword ptr [rbp-1464], rax
  mov rax, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rbp-1472], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1480], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov rdx, [rbp-1480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov rdx, [rbp-1480]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rdx, [rbp-1480]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov rdx, [rbp-1480]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1480], 0
  jmp .L273
  .L272:
  cmp r13, 4
  jne .L274
  .L272x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1488], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1496], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1504], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1512], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1520], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1528], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1536], rax
  mov r11, rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-1552], rax
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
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
  mov qword ptr [rbp-1560], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf
  mov qword ptr [rbp-1568], rax
  mov rax, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov qword ptr [rbp-1576], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-1584], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf_lam276]
  mov rdx, [rbp-1584]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+8], 1
  mov rax, r12
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+32], rax
  mov rax, rbx
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-1584], 0
  mov qword ptr [rbp-1592], rax
  mov rax, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov qword ptr [rbp-1600], rax
  mov rdi, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  mov rsi, rax
  mov qword ptr [rbp-1600], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1608], rax
  mov rax, [rbp-1512]
  mov qword ptr [rbp-1512], 0
  mov qword ptr [rbp-1616], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1624], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  mov rdx, [rbp-1624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1576]
  mov qword ptr [rbp-1576], 0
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
  jmp .L275
  .L274:
  cmp r13, 6
  jne .L277
  .L274x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1632], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1640], rax
  mov rax, [rbp-1632]
  mov qword ptr [rbp-1632], 0
  mov qword ptr [rbp-1648], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-1656], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf_lam279]
  mov rdx, [rbp-1656]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1656]
  mov qword ptr [rdx+8], 1
  mov rax, r12
  mov rdx, [rbp-1656]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-1656]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-1656]
  mov qword ptr [rdx+32], rax
  mov rax, rbx
  mov rdx, [rbp-1656]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-1656]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-1656], 0
  mov qword ptr [rbp-1664], rax
  mov rax, [rbp-1640]
  mov qword ptr [rbp-1640], 0
  mov qword ptr [rbp-1672], rax
  mov rdi, [rbp-1664]
  mov qword ptr [rbp-1664], 0
  mov rsi, rax
  mov qword ptr [rbp-1672], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1680], rax
  call rt_alloc32
  mov qword ptr [rbp-1688], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1648]
  mov qword ptr [rbp-1648], 0
  mov rdx, [rbp-1688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rdx, [rbp-1688]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1688], 0
  jmp .L278
  .L277:
  cmp r13, 7
  jne .L280
  .L277x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1696], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1704], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1712], rax
  mov rax, [rbp-1696]
  mov qword ptr [rbp-1696], 0
  mov qword ptr [rbp-1720], rax
  mov rax, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov qword ptr [rbp-1728], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1736], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1744], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1752], rax
  mov r11, rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1768], rax
  mov rax, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  mov qword ptr [rbp-1776], rax
  mov rdi, [rbp-1736]
  mov rsi, [rbp-1744]
  mov qword ptr [rbp-1744], 0
  mov rdx, [rbp-1752]
  mov qword ptr [rbp-1752], 0
  mov rcx, r11
  mov r8, [rbp-1768]
  mov qword ptr [rbp-1768], 0
  mov r9, rax
  mov qword ptr [rbp-1776], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf
  mov qword ptr [rbp-1784], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1792], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  mov rdx, [rbp-1792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  mov rdx, [rbp-1792]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1784]
  mov qword ptr [rbp-1784], 0
  mov rdx, [rbp-1792]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1792], 0
  jmp .L281
  .L280:
  cmp r13, 15
  jne .L282
  .L280x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1800], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1808], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1816], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1824], rax
  mov r11, rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1840], rax
  mov rax, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov qword ptr [rbp-1848], rax
  mov rdi, [rbp-1808]
  mov rsi, [rbp-1816]
  mov qword ptr [rbp-1816], 0
  mov rdx, [rbp-1824]
  mov qword ptr [rbp-1824], 0
  mov rcx, r11
  mov r8, [rbp-1840]
  mov qword ptr [rbp-1840], 0
  mov r9, rax
  mov qword ptr [rbp-1848], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf
  mov qword ptr [rbp-1856], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1864], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-1856]
  mov qword ptr [rbp-1856], 0
  mov rdx, [rbp-1864]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1864], 0
  jmp .L283
  .L282:
  cmp r13, 19
  jne .L284
  .L282x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1872], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-1880], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf_lam286]
  mov rdx, [rbp-1880]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1880]
  mov qword ptr [rdx+8], 1
  mov rax, r12
  mov rdx, [rbp-1880]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-1880]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-1880]
  mov qword ptr [rdx+32], rax
  mov rax, rbx
  mov rdx, [rbp-1880]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-1880]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-1880], 0
  mov qword ptr [rbp-1888], rax
  mov rax, [rbp-1872]
  mov qword ptr [rbp-1872], 0
  mov qword ptr [rbp-1896], rax
  mov rdi, [rbp-1888]
  mov qword ptr [rbp-1888], 0
  mov rsi, rax
  mov qword ptr [rbp-1896], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1904], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1912], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, [rbp-1904]
  mov qword ptr [rbp-1904], 0
  mov rdx, [rbp-1912]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1912], 0
  jmp .L285
  .L284:
  cmp r13, 20
  jne .L287
  .L284x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1920], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1928], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1936], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1944], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1952], rax
  mov rax, [rbp-1920]
  mov qword ptr [rbp-1920], 0
  mov qword ptr [rbp-1960], rax
  mov rax, [rbp-1928]
  mov qword ptr [rbp-1928], 0
  mov qword ptr [rbp-1968], rax
  mov rax, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  mov qword ptr [rbp-1976], rax
  mov rax, [rbp-1944]
  mov qword ptr [rbp-1984], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1992], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2000], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2008], rax
  mov r11, rbx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-2024], rax
  mov rax, [rbp-1952]
  mov qword ptr [rbp-1952], 0
  mov qword ptr [rbp-2032], rax
  mov rdi, [rbp-1992]
  mov rsi, [rbp-2000]
  mov qword ptr [rbp-2000], 0
  mov rdx, [rbp-2008]
  mov qword ptr [rbp-2008], 0
  mov rcx, r11
  mov r8, [rbp-2024]
  mov qword ptr [rbp-2024], 0
  mov r9, rax
  mov qword ptr [rbp-2032], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf
  mov qword ptr [rbp-2040], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2048], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, [rbp-1960]
  mov qword ptr [rbp-1960], 0
  mov rdx, [rbp-2048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1968]
  mov qword ptr [rbp-1968], 0
  mov rdx, [rbp-2048]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1976]
  mov qword ptr [rbp-1976], 0
  mov rdx, [rbp-2048]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1984]
  mov rdx, [rbp-2048]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2040]
  mov qword ptr [rbp-2040], 0
  mov rdx, [rbp-2048]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-2048], 0
  jmp .L288
  .L287:
  test r13, r13
  jne .L289
  .L287x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L290
  .L289:
  cmp r13, 1
  jne .L291
  .L289x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L292
  .L291:
  cmp r13, 5
  jne .L293
  .L291x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L294
  .L293:
  cmp r13, 8
  jne .L295
  .L293x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L296
  .L295:
  cmp r13, 9
  jne .L297
  .L295x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L298
  .L297:
  cmp r13, 10
  jne .L299
  .L297x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L300
  .L299:
  cmp r13, 11
  jne .L301
  .L299x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  jmp .L302
  .L301:
  call rt_trap_impossible
  .L302:
  .L300:
  .L298:
  .L296:
  .L294:
  .L292:
  .L290:
  .L288:
  .L285:
  .L283:
  .L281:
  .L278:
  .L275:
  .L273:
  .L270:
  .L268:
  .L264:
  .L262:
  .L260:
  .L258:
  .L249:
  .L247:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteAlt
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteAlt:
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
  .L303:
  mov rax, [rbp-56]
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
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rcx, [rbp-120]
  mov r8, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov r9, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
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
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteAltM
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteAltM:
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
  .L304:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L305
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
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
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteAlt
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L306
  .L305:
  cmp qword ptr [rbp-72], 0
  jne .L307
  .L305x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L308
  .L307:
  call rt_trap_impossible
  .L308:
  .L306:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_isEmptyList
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_isEmptyList:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L309:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L310
  mov rax, 1
  jmp .L311
  .L310:
  mov rax, 0
  .L311:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_memInt
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_memInt:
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
  .L312:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L313
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  cmp rbx, [rbp-48]
  jne .L315
  mov rax, 1
  jmp .L316
  .L315:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L312
  .L316:
  jmp .L314
  .L313:
  cmp qword ptr [rbp-40], 0
  jne .L317
  .L313x:
  mov rax, 0
  jmp .L318
  .L317:
  call rt_trap_impossible
  .L318:
  .L314:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsIn
vuna_gv_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsIn:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsIn
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsField
vuna_gv_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsField:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsField
.globl vuna_gv_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsAlt
vuna_gv_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsAlt:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsAlt
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsIn
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsIn:
  push rbp
  mov rbp, rsp
  sub rsp, 816
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L319:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 19
  jne .L320
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsIn_2]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L322
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov r11, [rdi]
  call r11
  jmp .L323
  .L322:
  sub rsp, 8
  mov rax, [rbp-64]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 16
  .L323:
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMap
  .L320:
  cmp qword ptr [rbp-40], 16
  jne .L324
  .L320x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsIn
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsIn
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsIn
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, rax
  mov qword ptr [rbp-128], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L324:
  cmp qword ptr [rbp-40], 15
  jne .L326
  .L324x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-24], rax
  jmp .L319
  .L326:
  cmp qword ptr [rbp-40], 7
  jne .L328
  .L326x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-24], rax
  jmp .L319
  .L328:
  cmp qword ptr [rbp-40], 6
  jne .L330
  .L328x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsIn_2]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-192]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L332
  mov rsi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov r11, [rdi]
  call r11
  jmp .L333
  .L332:
  sub rsp, 8
  mov rax, [rbp-200]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-192]
  call rt_apply
  add rsp, 16
  .L333:
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMap
  .L330:
  cmp qword ptr [rbp-40], 4
  jne .L334
  .L330x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-16]
  mov rsi, [rbp-224]
  mov qword ptr [rbp-224], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsIn
  mov qword ptr [rbp-256], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsField_2]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-264]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L336
  mov rsi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov r11, [rdi]
  call r11
  jmp .L337
  .L336:
  sub rsp, 8
  mov rax, [rbp-272]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-264]
  call rt_apply
  add rsp, 16
  .L337:
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rsi, rax
  mov qword ptr [rbp-288], 0
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L334:
  cmp qword ptr [rbp-40], 3
  jne .L338
  .L334x:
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
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-24], rax
  jmp .L319
  .L338:
  cmp qword ptr [rbp-40], 2
  jne .L340
  .L338x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-360], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsIn_2]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-368]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L342
  mov rsi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov r11, [rdi]
  call r11
  jmp .L343
  .L342:
  sub rsp, 8
  mov rax, [rbp-376]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-368]
  call rt_apply
  add rsp, 16
  .L343:
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMap
  .L340:
  cmp qword ptr [rbp-40], 20
  jne .L344
  .L340x:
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
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-24], rax
  jmp .L319
  .L344:
  cmp qword ptr [rbp-40], 18
  jne .L346
  .L344x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-440]
  mov qword ptr [rbp-440], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsIn
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-456]
  mov qword ptr [rbp-456], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsAltMaybe
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-464]
  mov qword ptr [rbp-464], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsAltMaybe
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-472]
  mov qword ptr [rbp-472], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsAltMaybe
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rsi, rax
  mov qword ptr [rbp-504], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rsi, rax
  mov qword ptr [rbp-512], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L346:
  cmp qword ptr [rbp-40], 17
  jne .L348
  .L346x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-544], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-544]
  mov qword ptr [rbp-544], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsIn
  mov qword ptr [rbp-560], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsAlt_2]
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-568]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L350
  mov rsi, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdi, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov r11, [rdi]
  call r11
  jmp .L351
  .L350:
  sub rsp, 8
  mov rax, [rbp-576]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-568]
  call rt_apply
  add rsp, 16
  .L351:
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rsi, rax
  mov qword ptr [rbp-592], 0
  call vuna_Base_x46_Data_x46_List_x46_concatMap
  mov qword ptr [rbp-600], rax
  mov rdi, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L348:
  cmp qword ptr [rbp-40], 14
  jne .L352
  .L348x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-616], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-616]
  mov qword ptr [rbp-616], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsIn
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-624]
  mov qword ptr [rbp-624], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsIn
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L352:
  cmp qword ptr [rbp-40], 12
  jne .L354
  .L352x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-648], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-656], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-656]
  mov qword ptr [rbp-656], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsIn
  mov qword ptr [rbp-672], rax
  mov rdi, [rbp-648]
  mov qword ptr [rbp-648], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_idsOf
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-688], rax
  mov rdi, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rsi, rax
  mov qword ptr [rbp-688], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rsi, rax
  mov qword ptr [rbp-704], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsIn
  mov qword ptr [rbp-712], rax
  mov rdi, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L354:
  cmp qword ptr [rbp-40], 13
  jne .L356
  .L354x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-720], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-720]
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_idsOf
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-752], rax
  mov rdi, [rbp-744]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-24], rax
  jmp .L319
  .L356:
  cmp qword ptr [rbp-40], 0
  jne .L358
  .L356x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-760], rax
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rbp-768], 0
  mov rax, [rdx]
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-784], rax
  mov rdi, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rsi, rax
  mov qword ptr [rbp-784], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_memInt
  test rax, rax
  je .L360
  lea rax, [rip + rt_zero_ctor]
  jmp .L361
  .L360:
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rbp-792], 0
  mov rax, [rdx]
  mov qword ptr [rbp-800], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-808], rax
  call rt_alloc32
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rdx, [rbp-816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov rdx, [rbp-816]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L361:
  jmp .L359
  .L358:
  lea rax, [rip + rt_zero_ctor]
  .L359:
  .L357:
  .L355:
  .L353:
  .L349:
  .L347:
  .L345:
  .L341:
  .L339:
  .L335:
  .L331:
  .L329:
  .L327:
  .L325:
  .L321:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsField
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsField:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L362:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsIn
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsAlt
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L363:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_idsOf
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_List_x46_append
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
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsIn
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsAltMaybe
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsAltMaybe:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L364:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L365
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsAlt
  .L365:
  cmp qword ptr [rbp-40], 0
  jne .L367
  .L365x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L368
  .L367:
  call rt_trap_impossible
  .L368:
  .L366:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsOf
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L369:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsIn
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_memStr
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_memStr:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L370:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L371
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
  je .L373
  mov rax, 1
  jmp .L374
  .L373:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L370
  .L374:
  jmp .L372
  .L371:
  cmp qword ptr [rbp-40], 0
  jne .L375
  .L371x:
  mov rax, 0
  jmp .L376
  .L375:
  call rt_trap_impossible
  .L376:
  .L372:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_allSimpleArg
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_allSimpleArg:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L377:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L378
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_simpleArg
  test rax, rax
  je .L380
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L377
  .L380:
  mov rax, 0
  .L381:
  jmp .L379
  .L378:
  cmp qword ptr [rbp-32], 0
  jne .L382
  .L378x:
  mov rax, 1
  jmp .L383
  .L382:
  call rt_trap_impossible
  .L383:
  .L379:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_simpleArg
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_simpleArg:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L384:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 6
  jne .L385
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
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_isDivLike
  test rax, rax
  je .L387
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_divisorSafe
  test rax, rax
  je .L389
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_allSimpleArg
  .L389:
  mov rax, 0
  .L390:
  jmp .L388
  .L387:
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Specialize_x46_scalarArgSyms]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_memStr
  test rax, rax
  je .L391
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_allSimpleArg
  .L391:
  mov rax, 0
  .L392:
  .L388:
  jmp .L386
  .L385:
  cmp rbx, 11
  jne .L393
  .L385x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L394
  .L393:
  cmp rbx, 10
  jne .L395
  .L393x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L396
  .L395:
  cmp rbx, 9
  jne .L397
  .L395x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L398
  .L397:
  cmp rbx, 8
  jne .L399
  .L397x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L400
  .L399:
  cmp rbx, 5
  jne .L401
  .L399x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L402
  .L401:
  cmp rbx, 1
  jne .L403
  .L401x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L404
  .L403:
  test rbx, rbx
  jne .L405
  .L403x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L406
  .L405:
  mov rax, 0
  .L406:
  .L404:
  .L402:
  .L400:
  .L398:
  .L396:
  .L394:
  .L386:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_fnKeyOf
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_fnKeyOf:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 656
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L407:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L408
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_existsDef
  test rax, rax
  je .L410
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irKey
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
  jmp .L411
  .L410:
  lea rax, [rip + rt_zero_ctor]
  .L411:
  jmp .L409
  .L408:
  cmp rbx, 5
  jne .L412
  .L408x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irKey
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
  jmp .L413
  .L412:
  cmp rbx, 13
  jne .L414
  .L412x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_idsOf
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsIn
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_isEmptyList
  test rax, rax
  je .L416
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irKey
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
  jmp .L417
  .L416:
  lea rax, [rip + rt_zero_ctor]
  .L417:
  jmp .L415
  .L414:
  cmp rbx, 14
  jne .L418
  .L414x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_flattenApp
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L420
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_partialArity
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 1
  jne .L422
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-184]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-240], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_isEmptyList
  mov qword ptr [rbp-248], rax
  mov rdi, rax
  call vuna_Core_x46_not
  test rax, rax
  je .L424
  mov rdi, [rbp-240]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-256], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov rsi, rax
  call rt_lt_int
  jmp .L425
  .L424:
  mov rax, 0
  .L425:
  test rax, rax
  je .L426
  .L425x:
  mov rdi, [rbp-240]
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_allSimpleArg
  jmp .L427
  .L426:
  mov rax, 0
  .L427:
  test rax, rax
  je .L428
  .L427x:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_freeVarsOf
  mov qword ptr [rbp-280], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_isEmptyList
  jmp .L429
  .L428:
  mov rax, 0
  .L429:
  test rax, rax
  je .L430
  .L429x:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irKey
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
  jmp .L431
  .L430:
  lea rax, [rip + rt_zero_ctor]
  .L431:
  jmp .L423
  .L422:
  cmp qword ptr [rbp-224], 0
  jne .L432
  .L422x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L433
  .L432:
  call rt_trap_impossible
  .L433:
  .L423:
  jmp .L421
  .L420:
  lea rax, [rip + rt_zero_ctor]
  .L421:
  jmp .L419
  .L418:
  test rbx, rbx
  jne .L434
  .L418x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L435
  .L434:
  cmp rbx, 2
  jne .L436
  .L434x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  lea rax, [rip + rt_zero_ctor]
  jmp .L437
  .L436:
  cmp rbx, 3
  jne .L438
  .L436x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  lea rax, [rip + rt_zero_ctor]
  jmp .L439
  .L438:
  cmp rbx, 4
  jne .L440
  .L438x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  lea rax, [rip + rt_zero_ctor]
  jmp .L441
  .L440:
  cmp rbx, 6
  jne .L442
  .L440x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  lea rax, [rip + rt_zero_ctor]
  jmp .L443
  .L442:
  cmp rbx, 7
  jne .L444
  .L442x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  lea rax, [rip + rt_zero_ctor]
  jmp .L445
  .L444:
  cmp rbx, 8
  jne .L446
  .L444x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L447
  .L446:
  cmp rbx, 9
  jne .L448
  .L446x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L449
  .L448:
  cmp rbx, 10
  jne .L450
  .L448x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L451
  .L450:
  cmp rbx, 11
  jne .L452
  .L450x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L453
  .L452:
  cmp rbx, 12
  jne .L454
  .L452x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  lea rax, [rip + rt_zero_ctor]
  jmp .L455
  .L454:
  cmp rbx, 15
  jne .L456
  .L454x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L457
  .L456:
  cmp rbx, 16
  jne .L458
  .L456x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  lea rax, [rip + rt_zero_ctor]
  jmp .L459
  .L458:
  cmp rbx, 17
  jne .L460
  .L458x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  lea rax, [rip + rt_zero_ctor]
  jmp .L461
  .L460:
  cmp rbx, 18
  jne .L462
  .L460x:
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
  lea rax, [rip + rt_zero_ctor]
  jmp .L463
  .L462:
  cmp rbx, 19
  jne .L464
  .L462x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L465
  .L464:
  cmp rbx, 20
  jne .L466
  .L464x:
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
  lea rax, [rip + rt_zero_ctor]
  jmp .L467
  .L466:
  call rt_trap_impossible
  .L467:
  .L465:
  .L463:
  .L461:
  .L459:
  .L457:
  .L455:
  .L453:
  .L451:
  .L449:
  .L447:
  .L445:
  .L443:
  .L441:
  .L439:
  .L437:
  .L435:
  .L419:
  .L415:
  .L413:
  .L409:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_perDefOf
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_perDefOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L468:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L469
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
  je .L471
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  .L471:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L468
  .L469:
  cmp qword ptr [rbp-40], 0
  jne .L473
  .L469x:
  mov rax, 0
  jmp .L474
  .L473:
  call rt_trap_impossible
  .L474:
  .L470:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_bumpPerDef
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_bumpPerDef:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L475:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L476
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
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call rt_str_eq
  test rax, rax
  je .L478
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-88], rax
  mov rax, 1
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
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
  jmp .L479
  .L478:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_bumpPerDef
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L479:
  jmp .L477
  .L476:
  cmp qword ptr [rbp-40], 0
  jne .L480
  .L476x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-168], rax
  mov rax, 1
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  lea rax, [rip + rt_zero_ctor]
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
  jmp .L481
  .L480:
  call rt_trap_impossible
  .L481:
  .L477:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_cloneBudget
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_cloneBudget:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_PassTable_x46_defaultOptConfig]
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov rax, [rdx+56]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_perDefBudget
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_perDefBudget:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_PassTable_x46_defaultOptConfig]
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_allErasedBinders
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_allErasedBinders:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  .L482:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L483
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
  je .L485
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L482
  .L485:
  mov rax, 0
  .L486:
  jmp .L484
  .L483:
  cmp qword ptr [rbp-32], 0
  jne .L487
  .L483x:
  mov rax, 1
  jmp .L488
  .L487:
  call rt_trap_impossible
  .L488:
  .L484:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_stripDictBody
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_stripDictBody:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  .L489:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 13
  jne .L490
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
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_allErasedBinders
  test rax, rax
  je .L492
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  jmp .L489
  .L492:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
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
  .L493:
  jmp .L491
  .L490:
  cmp qword ptr [rbp-32], 15
  jne .L494
  .L490x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-16], rax
  jmp .L489
  .L494:
  cmp qword ptr [rbp-32], 7
  jne .L496
  .L494x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-16], rax
  jmp .L489
  .L496:
  mov rax, [rbp-16]
  .L497:
  .L495:
  .L491:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_isDictGlobalArg
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_isDictGlobalArg:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L498:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L499
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_findDef
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L501
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefBody
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L503
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_stripDictBody
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 2
  jne .L505
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov rdx, [rbp-104]
  mov rax, [rdx+24]
  mov rdx, [rbp-104]
  mov rax, [rdx+32]
  lea rax, [rip + .Llit_59]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_startsWith
  .L505:
  mov rax, 0
  .L506:
  jmp .L504
  .L503:
  cmp qword ptr [rbp-88], 0
  jne .L507
  .L503x:
  mov rax, 0
  jmp .L508
  .L507:
  call rt_trap_impossible
  .L508:
  .L504:
  jmp .L502
  .L501:
  cmp qword ptr [rbp-64], 0
  jne .L509
  .L501x:
  mov rax, 0
  jmp .L510
  .L509:
  call rt_trap_impossible
  .L510:
  .L502:
  jmp .L500
  .L499:
  mov rax, 0
  .L500:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_firstSpecGo
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_firstSpecGo:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L511:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L512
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
  jne .L514
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-96]
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_fnKeyOf
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L516
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_isFunTy
  test rax, rax
  je .L518
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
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
  jmp .L519
  .L518:
  mov rdi, [rbp-16]
  mov rsi, [rbp-96]
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_isDictGlobalArg
  test rax, rax
  je .L520
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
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
  jmp .L521
  .L520:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-40], rax
  jmp .L511
  .L521:
  .L519:
  jmp .L517
  .L516:
  cmp qword ptr [rbp-120], 0
  jne .L522
  .L516x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-40], rax
  jmp .L511
  .L522:
  call rt_trap_impossible
  .L523:
  .L517:
  jmp .L515
  .L514:
  cmp qword ptr [rbp-88], 0
  jne .L524
  .L514x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L525
  .L524:
  call rt_trap_impossible
  .L525:
  .L515:
  jmp .L513
  .L512:
  cmp qword ptr [rbp-56], 0
  jne .L526
  .L512x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L527
  .L526:
  call rt_trap_impossible
  .L527:
  .L513:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_indexOfId
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_indexOfId:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  .L528:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L529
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
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L531
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  jmp .L532
  .L531:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  add rbx, 1
  jmp .L528
  .L532:
  jmp .L530
  .L529:
  cmp qword ptr [rbp-48], 0
  jne .L533
  .L529x:
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  jmp .L534
  .L533:
  call rt_trap_impossible
  .L534:
  .L530:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_indexOfBinder
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_indexOfBinder:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L535:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, 0
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_indexOfId
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_firstSpecializable
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_firstSpecializable:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L536:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_firstSpecGo
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L537
  lea rax, [rip + rt_zero_ctor]
  jmp .L538
  .L537:
  cmp qword ptr [rbp-64], 1
  jne .L539
  .L537x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_indexOfBinder
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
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
  jmp .L540
  .L539:
  call rt_trap_impossible
  .L540:
  .L538:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_lookupClone
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_lookupClone:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L541:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L542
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
  je .L544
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
  jmp .L545
  .L544:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L541
  .L545:
  jmp .L543
  .L542:
  cmp qword ptr [rbp-40], 0
  jne .L546
  .L542x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L547
  .L546:
  call rt_trap_impossible
  .L547:
  .L543:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_specializeCall
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_specializeCall:
  push rbp
  mov rbp, rsp
  sub rsp, 1088
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L548:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_findDef
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L549
  lea rax, [rip + rt_zero_ctor]
  jmp .L550
  .L549:
  cmp qword ptr [rbp-72], 1
  jne .L551
  .L549x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L553
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rdx, [rbp-88]
  mov rax, [rdx+32]
  mov rdx, [rbp-88]
  mov rax, [rdx+40]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+48]
  mov rdx, [rbp-88]
  mov rax, [rdx+56]
  mov rdx, [rbp-88]
  mov rax, [rdx+64]
  mov rax, [rbp-136]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 13
  jne .L555
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+24]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-184]
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_runtimeBindersOf
  mov qword ptr [rbp-208], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-216], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-232], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  call rt_neq_int
  test rax, rax
  je .L557
  lea rax, [rip + rt_zero_ctor]
  jmp .L558
  .L557:
  mov rax, [rbp-16]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-256]
  mov rsi, [rbp-264]
  mov rdx, [rbp-272]
  mov rcx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_firstSpecializable
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  cmp qword ptr [rbp-304], 1
  jne .L559
  mov rdx, [rbp-296]
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-320]
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-320]
  mov rax, [rdx+16]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-352], rax
  lea rax, [rip + .Llit_61]
  mov rsi, rax
  mov rdi, [rbp-352]
  call rt_str_concat
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-328]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-352]
  call rt_str_concat
  mov qword ptr [rbp-352], rax
  lea rax, [rip + .Llit_61]
  mov rsi, rax
  mov rdi, [rbp-352]
  call rt_str_concat
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-344]
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irKey
  mov rsi, rax
  mov rdi, [rbp-352]
  call rt_str_concat
  mov qword ptr [rbp-352], rax
  mov qword ptr [rbp-360], rax
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-368]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_lookupClone
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-400], rax
  cmp qword ptr [rbp-400], 1
  jne .L561
  mov rdx, [rbp-392]
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-432], rax
  call rt_alloc32
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-440]
  mov qword ptr [rdx], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-448], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-448]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L562
  .L561:
  cmp qword ptr [rbp-400], 0
  jne .L563
  .L561x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-472], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Specialize_x46_cloneBudget]
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-472]
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L565
  mov rax, 1
  jmp .L566x
  .L565:
  mov rax, [rbp-24]
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-488]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_perDefOf
  mov qword ptr [rbp-512], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Specialize_x46_perDefBudget]
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-512]
  mov rsi, rax
  call rt_ge_int
  .L566:
  test rax, rax
  je .L567
  .L566x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L568
  .L567:
  mov rax, [rbp-24]
  mov qword ptr [rbp-528], rax
  lea rax, [rip + .Llit_60]
  mov rsi, rax
  mov rdi, [rbp-528]
  call rt_str_concat
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-544], rax
  mov rdi, rax
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-528]
  call rt_str_concat
  mov qword ptr [rbp-528], rax
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-336]
  mov rsi, [rbp-344]
  mov rdx, [rbp-200]
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_substIr
  mov qword ptr [rbp-560], rax
  mov rax, 64
  mov qword ptr [rbp-568], rax
  mov rax, 8
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-560]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irSize
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-576]
  mov rsi, rax
  call rt_mul
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-568]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-344]
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_irKey
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-600]
  mov rsi, [rbp-608]
  mov rdx, [rbp-616]
  mov rcx, [rbp-624]
  mov r8, [rbp-632]
  mov r9, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rewriteSelf
  mov qword ptr [rbp-648], rax
  mov rdi, [rbp-328]
  mov rsi, [rbp-184]
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_dropRuntimeBinderAt
  mov qword ptr [rbp-656], rax
  mov rdi, [rbp-184]
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_runtimeBindersOf
  mov qword ptr [rbp-664], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-672], rax
  mov rax, 1
  mov qword ptr [rbp-680], rax
  mov rdi, [rbp-672]
  mov rsi, rax
  call rt_nat_sub
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefDeps
  mov qword ptr [rbp-712], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefTy
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-744], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-728]
  mov rdx, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-736]
  mov rdx, [rbp-752]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-744]
  mov rdx, [rbp-752]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-760], rdx
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefRecValueOk
  mov qword ptr [rbp-768], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefInitGuard
  mov qword ptr [rbp-776], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefSpan
  mov qword ptr [rbp-784], rax
  mov rdi, 72
  call rt_alloc_fast
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-696]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-704]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-712]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-720]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-760]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-768]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-776]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-784]
  mov rdx, [rbp-792]
  mov qword ptr [rdx+64], rax
  mov qword ptr [rbp-800], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-824], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-832], rax
  call rt_alloc32
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-824]
  mov rdx, [rbp-840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-832]
  mov rdx, [rbp-840]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-848], rax
  mov rdi, [rbp-816]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-872], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-864]
  mov rdx, [rbp-880]
  mov qword ptr [rdx], rax
  mov rax, [rbp-872]
  mov rdx, [rbp-880]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-888], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-904], rax
  call rt_alloc32
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-888]
  mov rdx, [rbp-912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-904]
  mov rdx, [rbp-912]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-920], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-936], rax
  mov rax, 1
  mov qword ptr [rbp-944], rax
  mov rdi, [rbp-936]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-968], rax
  mov rax, 1
  mov qword ptr [rbp-976], rax
  mov rdi, [rbp-968]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-984], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-992], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-1008], rax
  mov rdi, [rbp-992]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_bumpPerDef
  mov qword ptr [rbp-1016], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-856]
  mov rdx, [rbp-1024]
  mov qword ptr [rdx], rax
  mov rax, [rbp-920]
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-952]
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-984]
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1016]
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-1032], rdx
  mov rax, [rbp-552]
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1056], rax
  call rt_alloc32
  mov qword ptr [rbp-1064], rax
  mov rax, [rbp-1040]
  mov rdx, [rbp-1064]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1048]
  mov rdx, [rbp-1064]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1056]
  mov rdx, [rbp-1064]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1072], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1072]
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L568:
  jmp .L564
  .L563:
  call rt_trap_impossible
  .L564:
  .L562:
  jmp .L560
  .L559:
  cmp qword ptr [rbp-304], 0
  jne .L569
  .L559x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L570
  .L569:
  call rt_trap_impossible
  .L570:
  .L560:
  .L558:
  jmp .L556
  .L555:
  lea rax, [rip + rt_zero_ctor]
  .L556:
  jmp .L554
  .L553:
  call rt_trap_impossible
  .L554:
  jmp .L552
  .L551:
  call rt_trap_impossible
  .L552:
  .L550:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwIr
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwIr:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 2512
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-2512], 0
  mov qword ptr [rbp-2480], 0
  mov qword ptr [rbp-2448], 0
  mov qword ptr [rbp-2416], 0
  mov qword ptr [rbp-2384], 0
  mov qword ptr [rbp-2352], 0
  mov qword ptr [rbp-2320], 0
  mov qword ptr [rbp-2288], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L571:
  test rbx, rbx
  jg .L572
  .L571x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  jmp .L573
  .L572:
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 14
  jne .L574
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Ir_x46_Analysis_x46_flattenApp
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L576
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-120]
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_specializeCall
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 0
  jne .L578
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
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwIr
  mov qword ptr [rbp-200], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, rax
  mov qword ptr [rbp-224], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwList
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rsi, rax
  mov qword ptr [rbp-248], 0
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-232]
  mov qword ptr [rbp-232], 0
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
  jmp .L579
  .L578:
  cmp qword ptr [rbp-168], 1
  jne .L580
  .L578x:
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-288]
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-312], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-320]
  mov rsi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, rax
  mov qword ptr [rbp-336], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwList
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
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
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-344]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rsi, rax
  mov qword ptr [rbp-384], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_dropAt
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rsi, rax
  mov qword ptr [rbp-392], 0
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-408], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-416], 0
  jmp .L581
  .L580:
  call rt_trap_impossible
  .L581:
  .L579:
  jmp .L577
  .L576:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-424]
  mov rsi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, rax
  mov qword ptr [rbp-440], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwIr
  mov qword ptr [rbp-448], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-448]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-456]
  mov rsi, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, rax
  mov qword ptr [rbp-472], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwList
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-448]
  mov qword ptr [rbp-448], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-480]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rsi, rax
  mov qword ptr [rbp-496], 0
  call vuna_Vuna_x46_Ir_x46_Synthetic_x46_applyAllIr
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-480]
  mov qword ptr [rbp-480], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L577:
  jmp .L575
  .L574:
  cmp r12, 13
  jne .L582
  .L574x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-544], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-552]
  mov rsi, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rdx, rax
  mov qword ptr [rbp-568], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwIr
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-576]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-600], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-576]
  mov qword ptr [rbp-576], 0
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
  jmp .L583
  .L582:
  cmp r12, 12
  jne .L584
  .L582x:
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
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-680], rax
  mov rdi, [rbp-664]
  mov rsi, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, rax
  mov qword ptr [rbp-680], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwIr
  mov qword ptr [rbp-688], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-696], rax
  mov rdi, [rbp-688]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-712], rax
  mov rdi, [rbp-696]
  mov rsi, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rdx, rax
  mov qword ptr [rbp-712], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwIr
  mov qword ptr [rbp-720], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-728], rax
  mov rdi, [rbp-688]
  mov qword ptr [rbp-688], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-720]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-744], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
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
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-760], rax
  mov rdi, [rbp-720]
  mov qword ptr [rbp-720], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-768], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rdx, [rbp-776]
  mov qword ptr [rdx], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rdx, [rbp-776]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-776], 0
  jmp .L585
  .L584:
  cmp r12, 16
  jne .L586
  .L584x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-784], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-792], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-800], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-824], rax
  mov rdi, [rbp-808]
  mov rsi, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rdx, rax
  mov qword ptr [rbp-824], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwIr
  mov qword ptr [rbp-832], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-832]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-856], rax
  mov rdi, [rbp-840]
  mov rsi, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov rdx, rax
  mov qword ptr [rbp-856], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwIr
  mov qword ptr [rbp-864], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-872], rax
  mov rdi, [rbp-864]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-888], rax
  mov rdi, [rbp-872]
  mov rsi, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, rax
  mov qword ptr [rbp-888], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwIr
  mov qword ptr [rbp-896], rax
  mov rdi, [rbp-832]
  mov qword ptr [rbp-832], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-904], rax
  mov rdi, [rbp-864]
  mov qword ptr [rbp-864], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-896]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-920], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov rdx, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov rdx, [rbp-928]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rdx, [rbp-928]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-936], rax
  mov rdi, [rbp-896]
  mov qword ptr [rbp-896], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-944], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rdx, [rbp-952]
  mov qword ptr [rdx], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rdx, [rbp-952]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-952], 0
  jmp .L587
  .L586:
  cmp r12, 17
  jne .L588
  .L586x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-960], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-968], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-976], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-984], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-992], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-1008], rax
  mov rdi, [rbp-992]
  mov rsi, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rdx, rax
  mov qword ptr [rbp-1008], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwIr
  mov qword ptr [rbp-1016], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1024], rax
  mov rdi, [rbp-1016]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov qword ptr [rbp-1040], rax
  mov rdi, [rbp-1024]
  mov rsi, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov rdx, rax
  mov qword ptr [rbp-1040], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwAlts
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-1064], rax
  mov rdi, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1072], rax
  mov rdi, [rbp-1048]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1080], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1096], rax
  mov rdi, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rdx, [rbp-1112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov rdx, [rbp-1112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1112], 0
  jmp .L589
  .L588:
  cmp r12, 18
  jne .L590
  .L588x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1120], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1128], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1136], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1144], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1152], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1168], rax
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov qword ptr [rbp-1176], rax
  mov rdi, [rbp-1160]
  mov rsi, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov rdx, rax
  mov qword ptr [rbp-1176], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwIr
  mov qword ptr [rbp-1184], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1192], rax
  mov rdi, [rbp-1184]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1200], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rbp-1208], rax
  mov rdi, [rbp-1192]
  mov rsi, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov rdx, rax
  mov qword ptr [rbp-1208], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwAltM
  mov qword ptr [rbp-1216], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1224], rax
  mov rdi, [rbp-1216]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1232], rax
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rbp-1240], rax
  mov rdi, [rbp-1224]
  mov rsi, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rdx, rax
  mov qword ptr [rbp-1240], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwAltM
  mov qword ptr [rbp-1248], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1256], rax
  mov rdi, [rbp-1248]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rbp-1272], rax
  mov rdi, [rbp-1256]
  mov rsi, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov rdx, rax
  mov qword ptr [rbp-1272], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwAltM
  mov qword ptr [rbp-1280], rax
  mov rdi, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1288], rax
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1296], rax
  mov rdi, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1304], rax
  mov rdi, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1312], rax
  mov rdi, [rbp-1280]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1320], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1296]
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rbp-1336], rax
  mov rdi, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1352], rax
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov rdx, [rbp-1352]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov rdx, [rbp-1352]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1352], 0
  jmp .L591
  .L590:
  cmp r12, 2
  jne .L592
  .L590x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1360], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1368], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1376], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1384], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1392], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1400], rax
  mov rax, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov qword ptr [rbp-1408], rax
  mov rdi, [rbp-1392]
  mov rsi, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov rdx, rax
  mov qword ptr [rbp-1408], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwList
  mov qword ptr [rbp-1416], rax
  mov rax, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov qword ptr [rbp-1424], rax
  mov rax, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov qword ptr [rbp-1432], rax
  mov rax, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rbp-1440], rax
  mov rdi, [rbp-1416]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1448], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1456], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov rdx, [rbp-1456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov rdx, [rbp-1456]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov rdx, [rbp-1456]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov rdx, [rbp-1456]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1456], 0
  mov qword ptr [rbp-1464], rax
  mov rdi, [rbp-1416]
  mov qword ptr [rbp-1416], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1472], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1480], rax
  mov rax, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rdx, [rbp-1480]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov rdx, [rbp-1480]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1480], 0
  jmp .L593
  .L592:
  cmp r12, 3
  jne .L594
  .L592x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1488], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1496], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1504], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1512], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1520], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1528], rax
  mov rax, [rbp-1488]
  mov qword ptr [rbp-1488], 0
  mov qword ptr [rbp-1536], rax
  mov rdi, [rbp-1520]
  mov rsi, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  mov rdx, rax
  mov qword ptr [rbp-1536], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwIr
  mov qword ptr [rbp-1544], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1552], rax
  mov rax, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov qword ptr [rbp-1560], rax
  mov rax, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov qword ptr [rbp-1568], rax
  mov rax, [rbp-1512]
  mov qword ptr [rbp-1512], 0
  mov qword ptr [rbp-1576], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1584], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-1552]
  mov qword ptr [rbp-1552], 0
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1584], 0
  mov qword ptr [rbp-1592], rax
  mov rdi, [rbp-1544]
  mov qword ptr [rbp-1544], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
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
  jmp .L595
  .L594:
  cmp r12, 4
  jne .L596
  .L594x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1616], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1624], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1632], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-1640], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1648], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1656], rax
  mov rax, [rbp-1616]
  mov qword ptr [rbp-1616], 0
  mov qword ptr [rbp-1664], rax
  mov rdi, [rbp-1648]
  mov rsi, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov rdx, rax
  mov qword ptr [rbp-1664], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwIr
  mov qword ptr [rbp-1672], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1680], rax
  mov rdi, [rbp-1672]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1688], rax
  mov rax, [rbp-1632]
  mov qword ptr [rbp-1632], 0
  mov qword ptr [rbp-1696], rax
  mov rdi, [rbp-1680]
  mov rsi, [rbp-1688]
  mov qword ptr [rbp-1688], 0
  mov rdx, rax
  mov qword ptr [rbp-1696], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwFields
  mov qword ptr [rbp-1704], rax
  mov rdi, [rbp-1672]
  mov qword ptr [rbp-1672], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1712], rax
  mov rax, [rbp-1624]
  mov qword ptr [rbp-1624], 0
  mov qword ptr [rbp-1720], rax
  mov rdi, [rbp-1704]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1728], rax
  mov rax, [rbp-1640]
  mov qword ptr [rbp-1640], 0
  mov qword ptr [rbp-1736], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1744], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-1712]
  mov qword ptr [rbp-1712], 0
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1736]
  mov qword ptr [rbp-1736], 0
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1744], 0
  mov qword ptr [rbp-1752], rax
  mov rdi, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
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
  jmp .L597
  .L596:
  cmp r12, 6
  jne .L598
  .L596x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1776], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1784], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1792], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1800], rax
  mov rax, [rbp-1784]
  mov qword ptr [rbp-1784], 0
  mov qword ptr [rbp-1808], rax
  mov rdi, [rbp-1792]
  mov rsi, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov rdx, rax
  mov qword ptr [rbp-1808], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwList
  mov qword ptr [rbp-1816], rax
  mov rax, [rbp-1776]
  mov qword ptr [rbp-1776], 0
  mov qword ptr [rbp-1824], rax
  mov rdi, [rbp-1816]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1832], rax
  call rt_alloc32
  mov qword ptr [rbp-1840], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-1824]
  mov qword ptr [rbp-1824], 0
  mov rdx, [rbp-1840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  mov rdx, [rbp-1840]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1840], 0
  mov qword ptr [rbp-1848], rax
  mov rdi, [rbp-1816]
  mov qword ptr [rbp-1816], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1856], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1864], rax
  mov rax, [rbp-1848]
  mov qword ptr [rbp-1848], 0
  mov rdx, [rbp-1864]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1856]
  mov qword ptr [rbp-1856], 0
  mov rdx, [rbp-1864]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1864], 0
  jmp .L599
  .L598:
  cmp r12, 7
  jne .L600
  .L598x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1872], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1880], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1888], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1896], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1904], rax
  mov rax, [rbp-1888]
  mov qword ptr [rbp-1888], 0
  mov qword ptr [rbp-1912], rax
  mov rdi, [rbp-1896]
  mov rsi, [rbp-1904]
  mov qword ptr [rbp-1904], 0
  mov rdx, rax
  mov qword ptr [rbp-1912], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwIr
  mov qword ptr [rbp-1920], rax
  mov rax, [rbp-1872]
  mov qword ptr [rbp-1872], 0
  mov qword ptr [rbp-1928], rax
  mov rax, [rbp-1880]
  mov qword ptr [rbp-1880], 0
  mov qword ptr [rbp-1936], rax
  mov rdi, [rbp-1920]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-1944], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1952], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-1928]
  mov qword ptr [rbp-1928], 0
  mov rdx, [rbp-1952]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  mov rdx, [rbp-1952]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1944]
  mov qword ptr [rbp-1944], 0
  mov rdx, [rbp-1952]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1952], 0
  mov qword ptr [rbp-1960], rax
  mov rdi, [rbp-1920]
  mov qword ptr [rbp-1920], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-1968], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1976], rax
  mov rax, [rbp-1960]
  mov qword ptr [rbp-1960], 0
  mov rdx, [rbp-1976]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1968]
  mov qword ptr [rbp-1968], 0
  mov rdx, [rbp-1976]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1976], 0
  jmp .L601
  .L600:
  cmp r12, 15
  jne .L602
  .L600x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1984], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1992], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2000], rax
  mov rax, [rbp-1984]
  mov qword ptr [rbp-1984], 0
  mov qword ptr [rbp-2008], rax
  mov rdi, [rbp-1992]
  mov rsi, [rbp-2000]
  mov qword ptr [rbp-2000], 0
  mov rdx, rax
  mov qword ptr [rbp-2008], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwIr
  mov qword ptr [rbp-2016], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-2024], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2032], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-2024]
  mov qword ptr [rbp-2024], 0
  mov rdx, [rbp-2032]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2032], 0
  mov qword ptr [rbp-2040], rax
  mov rdi, [rbp-2016]
  mov qword ptr [rbp-2016], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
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
  jmp .L603
  .L602:
  cmp r12, 19
  jne .L604
  .L602x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2064], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2072], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2080], rax
  mov rax, [rbp-2064]
  mov qword ptr [rbp-2064], 0
  mov qword ptr [rbp-2088], rax
  mov rdi, [rbp-2072]
  mov rsi, [rbp-2080]
  mov qword ptr [rbp-2080], 0
  mov rdx, rax
  mov qword ptr [rbp-2088], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwList
  mov qword ptr [rbp-2096], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-2104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2112], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, [rbp-2104]
  mov qword ptr [rbp-2104], 0
  mov rdx, [rbp-2112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2112], 0
  mov qword ptr [rbp-2120], rax
  mov rdi, [rbp-2096]
  mov qword ptr [rbp-2096], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-2128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2136], rax
  mov rax, [rbp-2120]
  mov qword ptr [rbp-2120], 0
  mov rdx, [rbp-2136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2128]
  mov qword ptr [rbp-2128], 0
  mov rdx, [rbp-2136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2136], 0
  jmp .L605
  .L604:
  cmp r12, 20
  jne .L606
  .L604x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2144], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2152], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2160], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov qword ptr [rbp-2168], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-2176], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-2184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2192], rax
  mov rax, [rbp-2176]
  mov qword ptr [rbp-2176], 0
  mov qword ptr [rbp-2200], rax
  mov rdi, [rbp-2184]
  mov rsi, [rbp-2192]
  mov qword ptr [rbp-2192], 0
  mov rdx, rax
  mov qword ptr [rbp-2200], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwIr
  mov qword ptr [rbp-2208], rax
  mov rax, [rbp-2144]
  mov qword ptr [rbp-2144], 0
  mov qword ptr [rbp-2216], rax
  mov rax, [rbp-2152]
  mov qword ptr [rbp-2152], 0
  mov qword ptr [rbp-2224], rax
  mov rax, [rbp-2160]
  mov qword ptr [rbp-2160], 0
  mov qword ptr [rbp-2232], rax
  mov rax, [rbp-2168]
  mov qword ptr [rbp-2240], rax
  mov rdi, [rbp-2208]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-2248], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2256], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, [rbp-2216]
  mov qword ptr [rbp-2216], 0
  mov rdx, [rbp-2256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2224]
  mov qword ptr [rbp-2224], 0
  mov rdx, [rbp-2256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2232]
  mov qword ptr [rbp-2232], 0
  mov rdx, [rbp-2256]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2240]
  mov rdx, [rbp-2256]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2248]
  mov qword ptr [rbp-2248], 0
  mov rdx, [rbp-2256]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-2256], 0
  mov qword ptr [rbp-2264], rax
  mov rdi, [rbp-2208]
  mov qword ptr [rbp-2208], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-2272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2280], rax
  mov rax, [rbp-2264]
  mov qword ptr [rbp-2264], 0
  mov rdx, [rbp-2280]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2272]
  mov qword ptr [rbp-2272], 0
  mov rdx, [rbp-2280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2280], 0
  jmp .L607
  .L606:
  test r12, r12
  jne .L608
  .L606x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2312], rax
  mov rax, [rbp-2296]
  mov qword ptr [rbp-2296], 0
  mov rdx, [rbp-2312]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2304]
  mov qword ptr [rbp-2304], 0
  mov rdx, [rbp-2312]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2312], 0
  jmp .L609
  .L608:
  cmp r12, 1
  jne .L610
  .L608x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  jmp .L611
  .L610:
  cmp r12, 5
  jne .L612
  .L610x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2360], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2376], rax
  mov rax, [rbp-2360]
  mov qword ptr [rbp-2360], 0
  mov rdx, [rbp-2376]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2368]
  mov qword ptr [rbp-2368], 0
  mov rdx, [rbp-2376]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2376], 0
  jmp .L613
  .L612:
  cmp r12, 8
  jne .L614
  .L612x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2392], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2408], rax
  mov rax, [rbp-2392]
  mov qword ptr [rbp-2392], 0
  mov rdx, [rbp-2408]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2400]
  mov qword ptr [rbp-2400], 0
  mov rdx, [rbp-2408]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2408], 0
  jmp .L615
  .L614:
  cmp r12, 9
  jne .L616
  .L614x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2424], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2432], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2440], rax
  mov rax, [rbp-2424]
  mov qword ptr [rbp-2424], 0
  mov rdx, [rbp-2440]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2432]
  mov qword ptr [rbp-2432], 0
  mov rdx, [rbp-2440]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2440], 0
  jmp .L617
  .L616:
  cmp r12, 10
  jne .L618
  .L616x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2456], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2472], rax
  mov rax, [rbp-2456]
  mov qword ptr [rbp-2456], 0
  mov rdx, [rbp-2472]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2464]
  mov qword ptr [rbp-2464], 0
  mov rdx, [rbp-2472]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2472], 0
  jmp .L619
  .L618:
  cmp r12, 11
  jne .L620
  .L618x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-2488], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-2496], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2504], rax
  mov rax, [rbp-2488]
  mov qword ptr [rbp-2488], 0
  mov rdx, [rbp-2504]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2496]
  mov qword ptr [rbp-2496], 0
  mov rdx, [rbp-2504]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2504], 0
  jmp .L621
  .L620:
  call rt_trap_impossible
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
  .L601:
  .L599:
  .L597:
  .L595:
  .L593:
  .L591:
  .L589:
  .L587:
  .L585:
  .L583:
  .L575:
  .L573:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwList
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwList:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L622:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L623
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  test rbx, rbx
  jg .L625
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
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
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  jmp .L626
  .L625:
  mov rax, rbx
  sub rax, 1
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
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwIr
  mov qword ptr [rbp-144], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, rax
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwList
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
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
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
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
  .L626:
  jmp .L624
  .L623:
  cmp qword ptr [rbp-48], 0
  jne .L627
  .L623x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  jmp .L628
  .L627:
  call rt_trap_impossible
  .L628:
  .L624:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwFields
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwFields:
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
  .L629:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L630
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  test rbx, rbx
  jg .L632
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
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
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  jmp .L633
  .L632:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-56]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwIr
  mov qword ptr [rbp-144], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, rax
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwFields
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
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
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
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
  .L633:
  jmp .L631
  .L630:
  cmp qword ptr [rbp-48], 0
  jne .L634
  .L630x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  jmp .L635
  .L634:
  call rt_trap_impossible
  .L635:
  .L631:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwAlt
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L636:
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwIr
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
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
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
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
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwAltM
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwAltM:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L637:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L638
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwAlt
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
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
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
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
  jmp .L639
  .L638:
  cmp qword ptr [rbp-48], 0
  jne .L640
  .L638x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  jmp .L641
  .L640:
  call rt_trap_impossible
  .L641:
  .L639:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwAlts
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwAlts:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L642:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L643
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  test rbx, rbx
  jg .L645
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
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
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  jmp .L646
  .L645:
  mov rax, rbx
  sub rax, 1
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
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwAlt
  mov qword ptr [rbp-144], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, rax
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwAlts
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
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
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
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
  .L646:
  jmp .L644
  .L643:
  cmp qword ptr [rbp-48], 0
  jne .L647
  .L643x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  jmp .L648
  .L647:
  call rt_trap_impossible
  .L648:
  .L644:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_replaceDefBody_lam650
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_replaceDefBody_lam650:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-104], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, rsi
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefName
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L651
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L653
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+40]
  mov rdx, [rbp-56]
  mov rax, [rdx+48]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+56]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+64]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-128]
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
  jmp .L654
  .L653:
  mov rax, [rbp-32]
  .L654:
  jmp .L652
  .L651:
  mov rax, [rbp-32]
  .L652:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_replaceDefBody
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_replaceDefBody:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L649:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_replaceDefBody_lam650]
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
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_drain
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_drain:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L655:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L656
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  test rbx, rbx
  jg .L658
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L659
  .L658:
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L660
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov rdx, [rbp-72]
  mov rax, [rdx+32]
  mov rdx, [rbp-72]
  mov rax, [rdx+40]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+48]
  mov rdx, [rbp-72]
  mov rax, [rdx+56]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+64]
  mov rax, [rbp-24]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-168], rax
  mov rax, 64
  mov qword ptr [rbp-176], rax
  mov rax, 8
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-120]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irSize
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call rt_mul
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-216]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_rwIr
  mov qword ptr [rbp-232], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-240], rax
  mov qword ptr [rbp-248], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefName
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-232]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-264]
  mov rsi, [rbp-272]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_replaceDefBody
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-248]
  mov rax, [rdx+16]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-248]
  mov rax, [rdx+24]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-248]
  mov rax, [rdx+32]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-256]
  mov qword ptr [rbp-336], rax
  sub rbx, 1
  mov rax, [rbp-336]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-352]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_drop
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-344]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-32], rax
  jmp .L655
  .L660:
  call rt_trap_impossible
  .L661:
  .L659:
  jmp .L657
  .L656:
  cmp qword ptr [rbp-48], 0
  jne .L662
  .L656x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L663
  .L662:
  call rt_trap_impossible
  .L663:
  .L657:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_specializeRounds
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_specializeRounds:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L664:
  test rbx, rbx
  jg .L665
  .L664x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L666
  .L665:
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Specialize_x46_cloneBudget]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-56], rax
  mov rax, 16
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-104], rax
  mov rax, 0
  mov qword ptr [rbp-112], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-120], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-136], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-136]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_drain
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L667
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L668
  .L667:
  sub rbx, 1
  mov rax, [rbp-160]
  mov qword ptr [rbp-24], rax
  jmp .L664
  .L668:
  .L666:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_specializeDefs
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_specializeDefs:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L669:
  mov rdi, 1
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_specializeRounds
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_originOf
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_originOf:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L670:
  lea rax, [rip + .Llit_60]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_split
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L671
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
  jne .L673
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov rax, [rbp-64]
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
  jmp .L674
  .L673:
  lea rax, [rip + rt_zero_ctor]
  .L674:
  jmp .L672
  .L671:
  lea rax, [rip + rt_zero_ctor]
  .L672:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_putIfNew
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_putIfNew:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L675:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_memStr
  test rax, rax
  je .L676
  mov rax, [rbp-24]
  jmp .L677
  .L676:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L677:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_recursiveNamesWithClones_lam679
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_recursiveNamesWithClones_lam679:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rdi, rdx
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefName
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_originOf
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L680
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_memStr
  test rax, rax
  je .L682
  mov rdi, [rbp-40]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_putIfNew
  .L682:
  mov rax, [rbp-24]
  .L683:
  jmp .L681
  .L680:
  cmp qword ptr [rbp-56], 0
  jne .L684
  mov rax, [rbp-24]
  jmp .L685
  .L684:
  call rt_trap_impossible
  .L685:
  .L681:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_recursiveNamesWithClones
vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_recursiveNamesWithClones:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L678:
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vuna_x46_Target_x46_Native_x46_Specialize_x46_recursiveNamesWithClones_lam679]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_foldl
.section .note.GNU-stack,"",@progbits
