.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 38
  .ascii "Vunac.Base.TupleArity.tupleFamilyName\000"
.Llit_1:
  .quad 21
  .ascii "Base.Data.Tuple.Tuple"
.Llit_2:
  .quad 36
  .ascii "Vunac.Base.TupleArity.tupleCtorName\000"
.Llit_3:
  .quad 5
  .ascii "Tuple"
.Llit_4:
  .quad 43
  .ascii "Vunac.Base.TupleArity.tupleArityOfFamilyGo\000"
.section .text
.globl vuna_Vunac_x46_Base_x46_TupleArity_x46_tupleArities
vuna_Vunac_x46_Base_x46_TupleArity_x46_tupleArities:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-16], rax
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-32], rdx
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-64], rdx
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-80], rdx
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-96], rdx
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov qword ptr [rbp-112], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-136], rdx
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-152], rdx
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-200], rdx
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-216], rdx
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_TupleArity_x46_tupleArityOfInt
vuna_Vunac_x46_Base_x46_TupleArity_x46_tupleArityOfInt:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  .L0:
  cmp rbx, 2
  jne .L1
  .L0x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L2
  .L1:
  cmp rbx, 3
  jne .L3
  .L1x:
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-48], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L4
  .L3:
  cmp rbx, 4
  jne .L5
  .L3x:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-72], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L6
  .L5:
  cmp rbx, 5
  jne .L7
  .L5x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L8
  .L7:
  cmp rbx, 6
  jne .L9
  .L7x:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-120], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L10
  .L9:
  cmp rbx, 7
  jne .L11
  .L9x:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-144], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L12
  .L11:
  cmp rbx, 8
  jne .L13
  .L11x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L14
  .L13:
  lea rax, [rip + rt_zero_ctor]
  .L14:
  .L12:
  .L10:
  .L8:
  .L6:
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_TupleArity_x46_maxTupleArity
vuna_Vunac_x46_Base_x46_TupleArity_x46_maxTupleArity:
  mov rax, 8
  ret
.globl vuna_Vunac_x46_Base_x46_TupleArity_x46_tupleFamilyName
vuna_Vunac_x46_Base_x46_TupleArity_x46_tupleFamilyName:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L15:
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 6
  jne .L16
  mov rax, 8
  jmp .L17
  .L16:
  cmp rbx, 5
  jne .L18
  .L16x:
  mov rax, 7
  jmp .L19
  .L18:
  cmp rbx, 4
  jne .L20
  .L18x:
  mov rax, 6
  jmp .L21
  .L20:
  cmp rbx, 3
  jne .L22
  .L20x:
  mov rax, 5
  jmp .L23
  .L22:
  cmp rbx, 2
  jne .L24
  .L22x:
  mov rax, 4
  jmp .L25
  .L24:
  cmp rbx, 1
  jne .L26
  .L24x:
  mov rax, 3
  jmp .L27
  .L26:
  test rbx, rbx
  jne .L28
  .L26x:
  mov rax, 2
  jmp .L29
  .L28:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  call rt_trap_case
  .L29:
  .L27:
  .L25:
  .L23:
  .L21:
  .L19:
  .L17:
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
.globl vuna_Vunac_x46_Base_x46_TupleArity_x46_tupleCtorName
vuna_Vunac_x46_Base_x46_TupleArity_x46_tupleCtorName:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L30:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 6
  jne .L31
  mov rax, 8
  jmp .L32
  .L31:
  cmp rbx, 5
  jne .L33
  .L31x:
  mov rax, 7
  jmp .L34
  .L33:
  cmp rbx, 4
  jne .L35
  .L33x:
  mov rax, 6
  jmp .L36
  .L35:
  cmp rbx, 3
  jne .L37
  .L35x:
  mov rax, 5
  jmp .L38
  .L37:
  cmp rbx, 2
  jne .L39
  .L37x:
  mov rax, 4
  jmp .L40
  .L39:
  cmp rbx, 1
  jne .L41
  .L39x:
  mov rax, 3
  jmp .L42
  .L41:
  test rbx, rbx
  jne .L43
  .L41x:
  mov rax, 2
  jmp .L44
  .L43:
  lea rdi, [rip + .Llit_2]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  call rt_trap_case
  .L44:
  .L42:
  .L40:
  .L38:
  .L36:
  .L34:
  .L32:
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
.globl vuna_Vunac_x46_Base_x46_TupleArity_x46_tupleArityOfFamilyGo
vuna_Vunac_x46_Base_x46_TupleArity_x46_tupleArityOfFamilyGo:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L45:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L46
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 6
  jne .L48
  mov rax, 8
  jmp .L49
  .L48:
  cmp qword ptr [rbp-80], 5
  jne .L50
  .L48x:
  mov rax, 7
  jmp .L51
  .L50:
  cmp qword ptr [rbp-80], 4
  jne .L52
  .L50x:
  mov rax, 6
  jmp .L53
  .L52:
  cmp qword ptr [rbp-80], 3
  jne .L54
  .L52x:
  mov rax, 5
  jmp .L55
  .L54:
  cmp qword ptr [rbp-80], 2
  jne .L56
  .L54x:
  mov rax, 4
  jmp .L57
  .L56:
  cmp qword ptr [rbp-80], 1
  jne .L58
  .L56x:
  mov rax, 3
  jmp .L59
  .L58:
  cmp qword ptr [rbp-80], 0
  jne .L60
  .L58x:
  mov rax, 2
  jmp .L61
  .L60:
  lea rdi, [rip + .Llit_4]
  add rdi, 8
  mov rsi, [rbp-80]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_trap_case
  .L61:
  .L59:
  .L57:
  .L55:
  .L53:
  .L51:
  .L49:
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call rt_str_from_int
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L62
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L63
  .L62:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L45
  .L63:
  jmp .L47
  .L46:
  cmp qword ptr [rbp-40], 0
  jne .L64
  .L46x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L65
  .L64:
  lea rdi, [rip + .Llit_4]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L65:
  .L47:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_TupleArity_x46_tupleArityOfFamily
vuna_Vunac_x46_Base_x46_TupleArity_x46_tupleArityOfFamily:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L66:
  mov rdi, [rip + rt_caf_Vunac_x46_Base_x46_TupleArity_x46_tupleArities]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_TupleArity_x46_tupleArityOfFamilyGo
.section .note.GNU-stack,"",@progbits
