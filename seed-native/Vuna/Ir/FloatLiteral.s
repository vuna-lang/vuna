.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 37
  .ascii "Vuna.Ir.FloatLiteral.irDropFirstChar\000"
.Llit_1:
  .quad 36
  .ascii "Vuna.Ir.FloatLiteral.irStripZerosGo\000"
.Llit_2:
  .quad 40
  .ascii "Vuna.Ir.FloatLiteral.irFloatIntDigitsOf\000"
.Llit_3:
  .quad 1
  .ascii "."
.Llit_4:
  .quad 33
  .ascii "Vuna.Ir.FloatLiteral.irDigitGeGo\000"
.Llit_5:
  .quad 309
  .ascii "179769313486231580793728971405303415079934132710037826936173778980444968292764750946649017977587207096330286416692887910946555547851940402630657488671505820681908902000708383676273854845817711531764475730270069855571366959622842914819860834936475292719074168444365510704342711559699508093042880177904174497792"
.Llit_6:
  .quad 4
  .ascii "-inf"
.Llit_7:
  .quad 3
  .ascii "inf"
.section .text
.globl vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irFloatLitNegative
vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irFloatLitNegative:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rax, [rbp-16]
  mov r11, 0
  mov r10, [rax]
  test r11, r11
  jl .L1
  cmp r11, r10
  jge .L1
  movzx rax, byte ptr [rax+r11+8]
  jmp .L2
  .L1:
  mov rax, -1
  .L2:
  mov qword ptr [rbp-24], rax
  mov rax, 45
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_eq_int
.globl vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irDropFirstChar
vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irDropFirstChar:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L3:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L4
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  jmp .L5
  .L4:
  test rbx, rbx
  jne .L6
  .L4x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L7
  .L6:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L7:
  .L5:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irStrDropFirst
vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irStrDropFirst:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L8:
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irDropFirstChar
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_strPack
.globl vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irStripZerosGo
vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irStripZerosGo:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  .L9:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L10
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  cmp rax, 48
  jne .L12
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L9
  .L12:
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L13:
  jmp .L11
  .L10:
  cmp qword ptr [rbp-32], 0
  jne .L14
  .L10x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L15
  .L14:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L15:
  .L11:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irStripLeadingZeros
vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irStripLeadingZeros:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L16:
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irStripZerosGo
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_strPack
.globl vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irFloatIntDigitsOf
vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irFloatIntDigitsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L17:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irFloatLitNegative
  test rax, rax
  je .L18
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irStrDropFirst
  jmp .L19
  .L18:
  mov rax, [rbp-16]
  .L19:
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_split
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L20
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L22
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L24
  mov rdi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irStripLeadingZeros
  .L24:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irStripLeadingZeros
  .L22:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irStripLeadingZeros
  .L23:
  jmp .L21
  .L20:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irStripLeadingZeros
  .L21:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irDigitGeGo
vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irDigitGeGo:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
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
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L29
  mov rax, 1
  jmp .L30
  .L29:
  cmp qword ptr [rbp-72], 1
  jne .L31
  .L29x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  cmp rax, [rbp-80]
  je .L33
  mov r11, rax
  mov r10, [rbp-80]
  xor rax, rax
  cmp r11, r10
  setg al
  jmp .L34
  .L33:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], rax
  jmp .L26
  .L34:
  jmp .L32
  .L31:
  lea rdi, [rip + .Llit_4]
  add rdi, 8
  mov rsi, [rbp-72]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_trap_case
  .L32:
  .L30:
  jmp .L28
  .L27:
  cmp qword ptr [rbp-40], 0
  jne .L35
  .L27x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L37
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L38
  .L37:
  cmp qword ptr [rbp-104], 0
  jne .L39
  .L37x:
  mov rax, 1
  jmp .L40
  .L39:
  lea rdi, [rip + .Llit_4]
  add rdi, 8
  mov rsi, [rbp-104]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_trap_case
  .L40:
  .L38:
  jmp .L36
  .L35:
  lea rdi, [rip + .Llit_4]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L36:
  .L28:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irDigitsGe
vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irDigitsGe:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L41:
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov rax, [rax]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_neq_int
  test rax, rax
  je .L42
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov rax, [rax]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_gt_int
  .L42:
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  call rt_strUnpack
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irDigitGeGo
.globl vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irFloatOverflowMidDigits
vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irFloatOverflowMidDigits:
  lea rax, [rip + .Llit_5]
  ret
.globl vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irFloatLitOverflows
vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irFloatLitOverflows:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L44:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irFloatIntDigitsOf
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Vuna_x46_Ir_x46_FloatLiteral_x46_irFloatOverflowMidDigits]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irDigitsGe
.globl vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irFloatLitText
vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irFloatLitText:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L45:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irFloatLitOverflows
  test rax, rax
  je .L46
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_FloatLiteral_x46_irFloatLitNegative
  test rax, rax
  je .L48
  lea rax, [rip + .Llit_6]
  jmp .L49
  .L48:
  lea rax, [rip + .Llit_7]
  .L49:
  jmp .L47
  .L46:
  mov rax, [rbp-16]
  .L47:
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
