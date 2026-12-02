.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 1
  .ascii "0"
.Llit_1:
  .quad 1
  .ascii "-"
.Llit_2:
  .quad 1
  .ascii "+"
.Llit_3:
  .quad 5
  .ascii "0e+00"
.Llit_4:
  .quad 1
  .ascii "e"
.Llit_5:
  .quad 1
  .ascii "."
.Llit_6:
  .quad 0
  .ascii ""
.Llit_7:
  .quad 2
  .ascii "0."
.Llit_8:
  .quad 3
  .ascii "nan"
.Llit_9:
  .quad 3
  .ascii "inf"
.Llit_10:
  .quad 4
  .ascii "-inf"
.Llit_11:
  .quad 3
  .ascii "-0."
.align 8
.Lflt_0:
  .double 10.0
.align 8
.Lflt_1:
  .double 1.0
.align 8
.Lflt_2:
  .double 0.0
.section .text
.globl vuna_Base_x46_Data_x46_Float_x46_intToFloat
vuna_Base_x46_Data_x46_Float_x46_intToFloat:
  lea rax, [rip + vuna_static_rt_gv_floatFromInt_1]
  ret
.globl vuna_Base_x46_Data_x46_Float_x46_floatToIntTrunc
vuna_Base_x46_Data_x46_Float_x46_floatToIntTrunc:
  lea rax, [rip + vuna_static_rt_gv_intFromFloat_1]
  ret
.globl vuna_Base_x46_Data_x46_Float_x46_normStep
vuna_Base_x46_Data_x46_Float_x46_normStep:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rax, rsi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  movsd xmm0, qword ptr [rax]
  movsd xmm1, qword ptr [rip + .Lflt_0]
  ucomisd xmm0, xmm1
  setnp al
  movzx rax, al
  setae dl
  and rdx, 1
  and rax, rdx
  je .L1
  mov rax, [rbp-56]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  mov rdi, 8
  call rt_alloc_leaf
  mov r11, rax
  mov rax, [rbp-88]
  movsd xmm0, qword ptr [rax]
  divsd xmm0, qword ptr [rip + .Lflt_0]
  movsd qword ptr [r11], xmm0
  mov qword ptr [rbp-104], r11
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
  jmp .L2
  .L1:
  mov rax, [rbp-88]
  movsd xmm0, qword ptr [rax]
  movsd xmm1, qword ptr [rip + .Lflt_1]
  ucomisd xmm0, xmm1
  setnp al
  movzx rax, al
  setb dl
  and rdx, 1
  and rax, rdx
  je .L3
  mov rax, [rbp-56]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-120], rax
  mov rdi, 8
  call rt_alloc_leaf
  mov r11, rax
  mov rax, [rbp-88]
  movsd xmm0, qword ptr [rax]
  mulsd xmm0, qword ptr [rip + .Lflt_0]
  movsd qword ptr [r11], xmm0
  mov qword ptr [rbp-128], r11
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
  jmp .L4
  .L3:
  mov rax, [rbp-16]
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_Float_x46_digStep
vuna_Base_x46_Data_x46_Float_x46_digStep:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rax, rsi
  .L5:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov rax, [rdx]
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  movsd xmm0, qword ptr [rax]
  cvttsd2si rax, xmm0
  mov qword ptr [rbp-96], rax
  mov rdi, 8
  call rt_alloc_leaf
  mov r11, rax
  mov rax, [rbp-56]
  movsd xmm0, qword ptr [rax]
  mov rax, [rbp-96]
  cvtsi2sd xmm1, rax
  subsd xmm0, xmm1
  mulsd xmm0, qword ptr [rip + .Lflt_0]
  movsd qword ptr [r11], xmm0
  mov qword ptr [rbp-104], r11
  mov rax, [rbp-88]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-120], rax
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-152]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_Float_x46_carryRev
vuna_Base_x46_Data_x46_Float_x46_carryRev:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-16], rdi
  .L6:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L7
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  cmp rax, 9
  jne .L9
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_Float_x46_carryRev
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L11
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  jmp .L12
  .L11:
  cmp qword ptr [rbp-64], 1
  jne .L13
  .L11x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  jmp .L14
  .L13:
  call rt_trap_impossible
  .L14:
  .L12:
  jmp .L10
  .L9:
  mov rax, [rbp-40]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  .L10:
  jmp .L8
  .L7:
  cmp qword ptr [rbp-32], 0
  jne .L15
  .L7x:
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  jmp .L16
  .L15:
  call rt_trap_impossible
  .L16:
  .L8:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_Float_x46_trimZerosRev
vuna_Base_x46_Data_x46_Float_x46_trimZerosRev:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L17:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L18
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  test rax, rax
  jne .L20
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L17
  .L20:
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  .L21:
  jmp .L19
  .L18:
  cmp qword ptr [rbp-32], 0
  jne .L22
  .L18x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 0
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L23
  .L22:
  call rt_trap_impossible
  .L23:
  .L19:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_Float_x46_trimZeros
vuna_Base_x46_Data_x46_Float_x46_trimZeros:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L24:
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
  call vuna_Base_x46_Data_x46_List_x46_reverseOnto
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_Float_x46_trimZerosRev
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-72]
  call vuna_Base_x46_Data_x46_List_x46_reverseOnto
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L25
  mov rax, 0
  mov qword ptr [rbp-96], rax
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  jmp .L26
  .L25:
  mov rax, [rbp-80]
  .L26:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_Float_x46_dsLen
vuna_Base_x46_Data_x46_Float_x46_dsLen:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L27:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L28
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, 1
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_Float_x46_dsLen
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L28:
  cmp qword ptr [rbp-32], 0
  jne .L30
  .L28x:
  mov rax, 0
  jmp .L31
  .L30:
  call rt_trap_impossible
  .L31:
  .L29:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_Float_x46_expSuffix
vuna_Base_x46_Data_x46_Float_x46_expSuffix:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L32:
  mov rax, [rbp-16]
  test rax, rax
  jge .L33
  mov rax, 0
  mov r11, [rbp-16]
  sub rax, r11
  shl rax, 1
  sar rax, 1
  jmp .L34
  .L33:
  mov rax, [rbp-16]
  .L34:
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  test rax, rax
  jge .L35
  lea rax, [rip + .Llit_1]
  jmp .L36
  .L35:
  lea rax, [rip + .Llit_2]
  .L36:
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  cmp rax, 10
  jge .L37
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  call rt_str_from_int
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  call rt_str_concat
  jmp .L38
  .L37:
  mov rdi, [rbp-24]
  call rt_str_from_int
  .L38:
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
.globl vuna_Base_x46_Data_x46_Float_x46_expForm
vuna_Base_x46_Data_x46_Float_x46_expForm:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L39:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L40
  lea rax, [rip + .Llit_3]
  jmp .L41
  .L40:
  cmp qword ptr [rbp-40], 1
  jne .L42
  .L40x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L44
  mov rdi, [rbp-48]
  call rt_str_from_int
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_4]
  mov rsi, rax
  mov rdi, [rbp-80]
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Float_x46_expSuffix
  mov rsi, rax
  mov rdi, [rbp-80]
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  jmp .L45
  .L44:
  mov rdi, [rbp-48]
  call rt_str_from_int
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_5]
  mov rsi, rax
  mov rdi, [rbp-88]
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  call vuna_Base_x46_Data_x46_List_x46_foldl_x36_s3
  mov rsi, rax
  mov rdi, [rbp-88]
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_4]
  mov rsi, rax
  mov rdi, [rbp-88]
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_Float_x46_expSuffix
  mov rsi, rax
  mov rdi, [rbp-88]
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  .L45:
  jmp .L43
  .L42:
  call rt_trap_impossible
  .L43:
  .L41:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_Float_x46_fixedForm
vuna_Base_x46_Data_x46_Float_x46_fixedForm:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L46:
  mov rax, [rbp-16]
  test rax, rax
  jl .L47
  mov rax, [rbp-16]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Float_x46_dsLen
  mov qword ptr [rbp-40], rax
  cmp rax, [rbp-32]
  jg .L49
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  call vuna_Base_x46_Data_x46_List_x46_foldl_x36_s3
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov r11, [rbp-40]
  sub rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  call vuna_Base_x46_Data_x46_List_x46_rangeFrom
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-96]
  call vuna_Base_x46_Data_x46_List_x46_map_x36_s4
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-104]
  call vuna_Base_x46_Data_x46_List_x46_foldl_x36_s3
  mov rsi, rax
  mov rdi, [rbp-64]
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_5]
  mov rsi, rax
  mov rdi, [rbp-64]
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  jmp .L50
  .L49:
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_take
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  call vuna_Base_x46_Data_x46_List_x46_foldl_x36_s3
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_5]
  mov rsi, rax
  mov rdi, [rbp-128]
  call rt_str_concat
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_drop
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  call vuna_Base_x46_Data_x46_List_x46_foldl_x36_s3
  mov rsi, rax
  mov rdi, [rbp-128]
  call rt_str_concat
  mov qword ptr [rbp-128], rax
  .L50:
  jmp .L48
  .L47:
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-160], rax
  mov rax, 0
  mov qword ptr [rbp-168], rax
  mov rax, 0
  mov r11, [rbp-16]
  sub rax, r11
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  call vuna_Base_x46_Data_x46_List_x46_rangeFrom
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-184]
  call vuna_Base_x46_Data_x46_List_x46_map_x36_s4
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-192]
  call vuna_Base_x46_Data_x46_List_x46_foldl_x36_s3
  mov rsi, rax
  mov rdi, [rbp-152]
  call rt_str_concat
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-208]
  call vuna_Base_x46_Data_x46_List_x46_foldl_x36_s3
  mov rsi, rax
  mov rdi, [rbp-152]
  call rt_str_concat
  mov qword ptr [rbp-152], rax
  .L48:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Base_x46_Data_x46_Float_x46_floatRender
vuna_Base_x46_Data_x46_Float_x46_floatRender:
  push rbp
  mov rbp, rsp
  sub rsp, 800
  mov qword ptr [rbp-8], 0
  movsd xmm8, qword ptr [rdi]
  movsd qword ptr [rbp-16], xmm8
  .L51:
  movapd xmm0, xmm8
  movapd xmm1, xmm8
  ucomisd xmm0, xmm1
  setne al
  movzx rax, al
  setp dl
  and rdx, 1
  or rax, rdx
  je .L52
  lea rax, [rip + .Llit_8]
  jmp .L53
  .L52:
  mov rdi, 8
  movsd qword ptr [rbp-16], xmm8
  call rt_alloc_leaf
  movsd xmm8, qword ptr [rbp-16]
  mov r11, rax
  movsd xmm0, qword ptr [rip + .Lflt_1]
  divsd xmm0, qword ptr [rip + .Lflt_2]
  movsd qword ptr [r11], xmm0
  mov qword ptr [rbp-24], r11
  movapd xmm0, xmm8
  mov rax, [rbp-24]
  movsd xmm1, qword ptr [rax]
  ucomisd xmm0, xmm1
  setnp al
  movzx rax, al
  sete dl
  and rdx, 1
  and rax, rdx
  je .L54
  lea rax, [rip + .Llit_9]
  jmp .L55
  .L54:
  mov rdi, 8
  movsd qword ptr [rbp-16], xmm8
  call rt_alloc_leaf
  movsd xmm8, qword ptr [rbp-16]
  mov r11, rax
  movsd qword ptr [r11], xmm8
  mov qword ptr [rbp-32], r11
  mov rdi, 8
  movsd qword ptr [rbp-16], xmm8
  call rt_alloc_leaf
  movsd xmm8, qword ptr [rbp-16]
  mov r11, rax
  movsd xmm0, qword ptr [rip + .Lflt_2]
  mov rax, [rbp-24]
  movsd xmm1, qword ptr [rax]
  subsd xmm0, xmm1
  movsd qword ptr [r11], xmm0
  mov qword ptr [rbp-40], r11
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  movsd qword ptr [rbp-16], xmm8
  call rt_float_eq
  movsd xmm8, qword ptr [rbp-16]
  test rax, rax
  je .L56
  lea rax, [rip + .Llit_10]
  jmp .L57
  .L56:
  movapd xmm0, xmm8
  movsd xmm1, qword ptr [rip + .Lflt_2]
  ucomisd xmm0, xmm1
  setnp al
  movzx rax, al
  sete dl
  and rdx, 1
  and rax, rdx
  je .L58
  mov rdi, 8
  movsd qword ptr [rbp-16], xmm8
  call rt_alloc_leaf
  movsd xmm8, qword ptr [rbp-16]
  mov r11, rax
  movsd xmm0, qword ptr [rip + .Lflt_1]
  movapd xmm1, xmm8
  divsd xmm0, xmm1
  movsd qword ptr [r11], xmm0
  mov rax, r11
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Lflt_2]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  movsd qword ptr [rbp-16], xmm8
  call rt_float_lt
  movsd xmm8, qword ptr [rbp-16]
  test rax, rax
  je .L60
  lea rax, [rip + .Llit_11]
  jmp .L61
  .L60:
  lea rax, [rip + .Llit_7]
  .L61:
  jmp .L59
  .L58:
  movapd xmm0, xmm8
  movsd xmm1, qword ptr [rip + .Lflt_2]
  ucomisd xmm0, xmm1
  setnp al
  movzx rax, al
  setb dl
  and rdx, 1
  and rax, rdx
  mov qword ptr [rbp-64], rax
  test rax, rax
  je .L62
  mov rdi, 8
  movsd qword ptr [rbp-16], xmm8
  call rt_alloc_leaf
  movsd xmm8, qword ptr [rbp-16]
  mov r11, rax
  movsd xmm0, qword ptr [rip + .Lflt_2]
  movapd xmm1, xmm8
  subsd xmm0, xmm1
  movsd qword ptr [r11], xmm0
  mov rax, r11
  jmp .L63
  .L62:
  mov rdi, 8
  movsd qword ptr [rbp-16], xmm8
  call rt_alloc_leaf
  movsd xmm8, qword ptr [rbp-16]
  mov r11, rax
  movsd qword ptr [r11], xmm8
  mov rax, r11
  .L63:
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  movsd qword ptr [rbp-16], xmm8
  call rt_alloc32
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
  mov rdi, 0
  mov rsi, 700
  movsd qword ptr [rbp-16], xmm8
  call vuna_Base_x46_Data_x46_List_x46_range
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  movsd qword ptr [rbp-16], xmm8
  call vuna_Base_x46_Data_x46_List_x46_foldl_x36_s7
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-120]
  movsd qword ptr [rbp-16], xmm8
  call vuna_Base_x46_Data_x46_Pair_x46_firstOf
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  movsd qword ptr [rbp-16], xmm8
  call vuna_Base_x46_Data_x46_Pair_x46_secondOf
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rbp-144], rax
  movsd qword ptr [rbp-16], xmm8
  call rt_alloc16
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov qword ptr [rbp-160], rax
  movsd qword ptr [rbp-16], xmm8
  call rt_alloc32
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-176], rax
  mov rdi, 0
  mov rsi, 12
  movsd qword ptr [rbp-16], xmm8
  call vuna_Base_x46_Data_x46_List_x46_rangeFrom
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-184]
  movsd qword ptr [rbp-16], xmm8
  call vuna_Base_x46_Data_x46_List_x46_foldl_x36_s6
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rbp-192], rax
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov rax, [rbp-208]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-224]
  movsd qword ptr [rbp-16], xmm8
  call rt_int_from_float
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov rax, [rdx]
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-232]
  cmp rax, 5
  jl .L64
  mov rax, [rbp-264]
  mov qword ptr [rbp-272], rax
  movsd qword ptr [rbp-16], xmm8
  call rt_alloc16
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-280]
  mov qword ptr [rdx], 0
  mov rax, [rbp-280]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-272]
  mov rsi, [rbp-288]
  movsd qword ptr [rbp-16], xmm8
  call vuna_Base_x46_Data_x46_List_x46_reverseOnto
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-296]
  movsd qword ptr [rbp-16], xmm8
  call vuna_Base_x46_Data_x46_Float_x46_carryRev
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  cmp qword ptr [rbp-312], 1
  jne .L66
  mov rdx, [rbp-304]
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-336], rax
  movsd qword ptr [rbp-16], xmm8
  call rt_alloc16
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-344]
  mov qword ptr [rdx], 0
  mov rax, [rbp-344]
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-336]
  mov rsi, [rbp-352]
  movsd qword ptr [rbp-16], xmm8
  call vuna_Base_x46_Data_x46_List_x46_reverseOnto
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rbp-360], rax
  movsd qword ptr [rbp-16], xmm8
  call rt_alloc16
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-368]
  mov qword ptr [rdx], 0
  mov rax, [rbp-368]
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-360]
  mov rsi, [rbp-376]
  movsd qword ptr [rbp-16], xmm8
  call vuna_Base_x46_Data_x46_List_x46_reverseOnto
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-384]
  movsd qword ptr [rbp-16], xmm8
  call vuna_Base_x46_Data_x46_Float_x46_trimZerosRev
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rbp-392], rax
  movsd qword ptr [rbp-16], xmm8
  call rt_alloc16
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-400]
  mov qword ptr [rdx], 0
  mov rax, [rbp-400]
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-392]
  mov rsi, [rbp-408]
  movsd qword ptr [rbp-16], xmm8
  call vuna_Base_x46_Data_x46_List_x46_reverseOnto
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-424], rax
  cmp qword ptr [rbp-424], 0
  jne .L68
  mov rax, 0
  mov qword ptr [rbp-432], rax
  movsd qword ptr [rbp-16], xmm8
  call rt_alloc16
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-440]
  mov qword ptr [rdx], 0
  mov rax, [rbp-440]
  mov qword ptr [rbp-448], rax
  movsd qword ptr [rbp-16], xmm8
  call rt_alloc32
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-456]
  mov qword ptr [rdx], 1
  mov rax, [rbp-432]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-456]
  jmp .L69
  .L68:
  mov rax, [rbp-416]
  .L69:
  mov qword ptr [rbp-472], rax
  movsd qword ptr [rbp-16], xmm8
  call rt_alloc32
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-480]
  mov qword ptr [rdx], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  jmp .L67
  .L66:
  cmp qword ptr [rbp-312], 0
  jne .L70
  .L66x:
  mov rax, [rbp-128]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-488], rax
  mov rax, 1
  mov qword ptr [rbp-496], rax
  mov rax, 0
  mov qword ptr [rbp-504], rax
  mov rax, 11
  sub rax, 0
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-504]
  mov rsi, [rbp-512]
  movsd qword ptr [rbp-16], xmm8
  call vuna_Base_x46_Data_x46_List_x46_rangeFrom
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-520]
  movsd qword ptr [rbp-16], xmm8
  call vuna_Base_x46_Data_x46_List_x46_map_x36_s5
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rbp-528], rax
  movsd qword ptr [rbp-16], xmm8
  call rt_alloc32
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-536]
  mov qword ptr [rdx], 1
  mov rax, [rbp-496]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-544]
  movsd qword ptr [rbp-16], xmm8
  call vuna_Base_x46_Data_x46_Float_x46_trimZeros
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rbp-552], rax
  movsd qword ptr [rbp-16], xmm8
  call rt_alloc32
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-488]
  mov rdx, [rbp-560]
  mov qword ptr [rdx], rax
  mov rax, [rbp-552]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-560]
  jmp .L71
  .L70:
  movsd qword ptr [rbp-16], xmm8
  call rt_trap_impossible
  movsd xmm8, qword ptr [rbp-16]
  .L71:
  .L67:
  jmp .L65
  .L64:
  mov rax, [rbp-128]
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-576], rax
  movsd qword ptr [rbp-16], xmm8
  call rt_alloc16
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-584]
  mov qword ptr [rdx], 0
  mov rax, [rbp-584]
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-576]
  mov rsi, [rbp-592]
  movsd qword ptr [rbp-16], xmm8
  call vuna_Base_x46_Data_x46_List_x46_reverseOnto
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rbp-600], rax
  mov rdi, [rbp-600]
  movsd qword ptr [rbp-16], xmm8
  call vuna_Base_x46_Data_x46_Float_x46_trimZerosRev
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rbp-608], rax
  movsd qword ptr [rbp-16], xmm8
  call rt_alloc16
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rbp-616], rax
  mov rdx, [rbp-616]
  mov qword ptr [rdx], 0
  mov rax, [rbp-616]
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-608]
  mov rsi, [rbp-624]
  movsd qword ptr [rbp-16], xmm8
  call vuna_Base_x46_Data_x46_List_x46_reverseOnto
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-640], rax
  cmp qword ptr [rbp-640], 0
  jne .L72
  mov rax, 0
  mov qword ptr [rbp-648], rax
  movsd qword ptr [rbp-16], xmm8
  call rt_alloc16
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rbp-656], rax
  mov rdx, [rbp-656]
  mov qword ptr [rdx], 0
  mov rax, [rbp-656]
  mov qword ptr [rbp-664], rax
  movsd qword ptr [rbp-16], xmm8
  call rt_alloc32
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rbp-672], rax
  mov rdx, [rbp-672]
  mov qword ptr [rdx], 1
  mov rax, [rbp-648]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-664]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-672]
  jmp .L73
  .L72:
  mov rax, [rbp-632]
  .L73:
  mov qword ptr [rbp-688], rax
  movsd qword ptr [rbp-16], xmm8
  call rt_alloc32
  movsd xmm8, qword ptr [rbp-16]
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-568]
  mov rdx, [rbp-696]
  mov qword ptr [rdx], rax
  mov rax, [rbp-688]
  mov rdx, [rbp-696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-696]
  .L65:
  mov qword ptr [rbp-704], rax
  mov qword ptr [rbp-712], rax
  mov rdx, [rbp-712]
  mov rax, [rdx]
  mov qword ptr [rbp-720], rax
  mov rdx, [rbp-712]
  mov rax, [rdx+8]
  mov rax, [rbp-720]
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-744], rax
  mov rdx, [rbp-744]
  mov rax, [rdx]
  mov rdx, [rbp-744]
  mov rax, [rdx+8]
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-736]
  cmp rax, -4
  jge .L74
  mov rax, 1
  jmp .L75x
  .L74:
  xor rax, rax
  mov r11, [rbp-736]
  cmp r11, 12
  setge al
  .L75:
  test rax, rax
  je .L76
  .L75x:
  mov rdi, [rbp-736]
  mov rsi, [rbp-768]
  movsd qword ptr [rbp-16], xmm8
  call vuna_Base_x46_Data_x46_Float_x46_expForm
  movsd xmm8, qword ptr [rbp-16]
  jmp .L77
  .L76:
  mov rdi, [rbp-736]
  mov rsi, [rbp-768]
  movsd qword ptr [rbp-16], xmm8
  call vuna_Base_x46_Data_x46_Float_x46_fixedForm
  movsd xmm8, qword ptr [rbp-16]
  .L77:
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-64]
  test rax, rax
  je .L78
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-792], rax
  mov rdi, [rbp-784]
  mov rsi, [rbp-792]
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L78:
  mov rax, [rbp-776]
  .L79:
  .L59:
  .L57:
  .L55:
  .L53:
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
