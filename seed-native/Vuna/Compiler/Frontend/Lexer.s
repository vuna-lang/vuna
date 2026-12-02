.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 0
  .ascii ""
.Llit_1:
  .quad 4
  .ascii "data"
.Llit_2:
  .quad 7
  .ascii "newtype"
.Llit_3:
  .quad 5
  .ascii "axiom"
.Llit_4:
  .quad 6
  .ascii "extern"
.Llit_5:
  .quad 4
  .ascii "case"
.Llit_6:
  .quad 2
  .ascii "of"
.Llit_7:
  .quad 3
  .ascii "let"
.Llit_8:
  .quad 2
  .ascii "in"
.Llit_9:
  .quad 2
  .ascii "if"
.Llit_10:
  .quad 4
  .ascii "then"
.Llit_11:
  .quad 4
  .ascii "else"
.Llit_12:
  .quad 5
  .ascii "where"
.Llit_13:
  .quad 6
  .ascii "linear"
.Llit_14:
  .quad 11
  .ascii "transparent"
.Llit_15:
  .quad 6
  .ascii "opaque"
.Llit_16:
  .quad 4
  .ascii "Type"
.Llit_17:
  .quad 6
  .ascii "import"
.Llit_18:
  .quad 6
  .ascii "module"
.Llit_19:
  .quad 9
  .ascii "qualified"
.Llit_20:
  .quad 2
  .ascii "as"
.Llit_21:
  .quad 6
  .ascii "record"
.Llit_22:
  .quad 5
  .ascii "class"
.Llit_23:
  .quad 8
  .ascii "instance"
.Llit_24:
  .quad 8
  .ascii "deriving"
.Llit_25:
  .quad 2
  .ascii "do"
.Llit_26:
  .quad 7
  .ascii "perform"
.Llit_27:
  .quad 6
  .ascii "handle"
.Llit_28:
  .quad 6
  .ascii "infixl"
.Llit_29:
  .quad 6
  .ascii "infixr"
.Llit_30:
  .quad 5
  .ascii "infix"
.Llit_31:
  .quad 5
  .ascii "lexer"
.Llit_32:
  .quad 1
  .ascii "{"
.Llit_33:
  .quad 1
  .ascii "}"
.Llit_34:
  .quad 26
  .ascii "lexOneToken on empty input"
.Llit_35:
  .quad 1
  .ascii "`"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call rt_str_length
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_ge_int
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L2:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_at
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeekAt
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeekAt:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L3:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_at
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L4:
  mov rax, [rbp-16]
  cmp rax, 10
  jne .L5
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, 1
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, 1
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-104], rax
  mov rax, 1
  mov qword ptr [rbp-112], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L6
  .L5:
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rax, 1
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-200], rax
  mov rax, 1
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-216], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L6:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L7:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext2
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext2:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L8:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_posWithEnd
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_posWithEnd:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L9:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_posLine
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_posCol
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_posOffset
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSpanAt
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSpanAt:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L10:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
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
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_advanceChar
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_advanceChar:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L11:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rbx, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  cmp rax, 10
  jne .L12
  mov rax, [rbp-40]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L13
  .L12:
  mov rax, [rbp-40]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-136], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L13:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos2
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos2:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L14:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_advanceChar
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isUpperChar
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isUpperChar:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L15:
  mov rax, rdi
  cmp rax, 65
  jl .L16
  xor rax, rax
  cmp rdi, 90
  setle al
  jmp .L17
  .L16:
  mov rax, 0
  .L17:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isLowerChar
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isLowerChar:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L18:
  mov rax, rdi
  cmp rax, 97
  jl .L19
  xor rax, rax
  cmp rdi, 122
  setle al
  jmp .L20
  .L19:
  mov rax, 0
  .L20:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isIdentStart
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isIdentStart:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  .L21:
  mov rdi, rbx
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isUpperChar
  test rax, rax
  je .L22
  mov rax, 1
  jmp .L23x
  .L22:
  mov rdi, rbx
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isLowerChar
  .L23:
  test rax, rax
  je .L24
  .L23x:
  mov rax, 1
  jmp .L25
  .L24:
  xor rax, rax
  cmp rbx, 95
  sete al
  .L25:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isDigit
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isDigit:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L26:
  mov rax, rdi
  cmp rax, 48
  jl .L27
  xor rax, rax
  cmp rdi, 57
  setle al
  jmp .L28
  .L27:
  mov rax, 0
  .L28:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isIdentChar
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isIdentChar:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  .L29:
  mov rdi, rbx
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isIdentStart
  test rax, rax
  je .L30
  mov rax, 1
  jmp .L31x
  .L30:
  mov rdi, rbx
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isDigit
  .L31:
  test rax, rax
  je .L32
  .L31x:
  mov rax, 1
  jmp .L33
  .L32:
  xor rax, rax
  cmp rbx, 39
  sete al
  .L33:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isSpace
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isSpace:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .L34:
  cmp rdi, 32
  jne .L35
  .L34x:
  mov rax, 1
  jmp .L36x
  .L35:
  xor rax, rax
  cmp rdi, 9
  sete al
  .L36:
  test rax, rax
  je .L37
  .L36x:
  mov rax, 1
  jmp .L38x
  .L37:
  xor rax, rax
  cmp rdi, 10
  sete al
  .L38:
  test rax, rax
  je .L39
  .L38x:
  mov rax, 1
  jmp .L40
  .L39:
  xor rax, rax
  cmp rdi, 13
  sete al
  .L40:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isOpChar
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isOpChar:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .L41:
  cmp rdi, 33
  jne .L42
  .L41x:
  mov rax, 1
  jmp .L43x
  .L42:
  xor rax, rax
  cmp rdi, 36
  sete al
  .L43:
  test rax, rax
  je .L44
  .L43x:
  mov rax, 1
  jmp .L45x
  .L44:
  xor rax, rax
  cmp rdi, 37
  sete al
  .L45:
  test rax, rax
  je .L46
  .L45x:
  mov rax, 1
  jmp .L47x
  .L46:
  xor rax, rax
  cmp rdi, 38
  sete al
  .L47:
  test rax, rax
  je .L48
  .L47x:
  mov rax, 1
  jmp .L49x
  .L48:
  xor rax, rax
  cmp rdi, 42
  sete al
  .L49:
  test rax, rax
  je .L50
  .L49x:
  mov rax, 1
  jmp .L51x
  .L50:
  xor rax, rax
  cmp rdi, 43
  sete al
  .L51:
  test rax, rax
  je .L52
  .L51x:
  mov rax, 1
  jmp .L53x
  .L52:
  xor rax, rax
  cmp rdi, 45
  sete al
  .L53:
  test rax, rax
  je .L54
  .L53x:
  mov rax, 1
  jmp .L55x
  .L54:
  xor rax, rax
  cmp rdi, 46
  sete al
  .L55:
  test rax, rax
  je .L56
  .L55x:
  mov rax, 1
  jmp .L57x
  .L56:
  xor rax, rax
  cmp rdi, 47
  sete al
  .L57:
  test rax, rax
  je .L58
  .L57x:
  mov rax, 1
  jmp .L59x
  .L58:
  xor rax, rax
  cmp rdi, 60
  sete al
  .L59:
  test rax, rax
  je .L60
  .L59x:
  mov rax, 1
  jmp .L61x
  .L60:
  xor rax, rax
  cmp rdi, 61
  sete al
  .L61:
  test rax, rax
  je .L62
  .L61x:
  mov rax, 1
  jmp .L63x
  .L62:
  xor rax, rax
  cmp rdi, 62
  sete al
  .L63:
  test rax, rax
  je .L64
  .L63x:
  mov rax, 1
  jmp .L65x
  .L64:
  xor rax, rax
  cmp rdi, 63
  sete al
  .L65:
  test rax, rax
  je .L66
  .L65x:
  mov rax, 1
  jmp .L67x
  .L66:
  xor rax, rax
  cmp rdi, 64
  sete al
  .L67:
  test rax, rax
  je .L68
  .L67x:
  mov rax, 1
  jmp .L69x
  .L68:
  xor rax, rax
  cmp rdi, 92
  sete al
  .L69:
  test rax, rax
  je .L70
  .L69x:
  mov rax, 1
  jmp .L71x
  .L70:
  xor rax, rax
  cmp rdi, 94
  sete al
  .L71:
  test rax, rax
  je .L72
  .L71x:
  mov rax, 1
  jmp .L73x
  .L72:
  xor rax, rax
  cmp rdi, 124
  sete al
  .L73:
  test rax, rax
  je .L74
  .L73x:
  mov rax, 1
  jmp .L75x
  .L74:
  xor rax, rax
  cmp rdi, 126
  sete al
  .L75:
  test rax, rax
  je .L76
  .L75x:
  mov rax, 1
  jmp .L77
  .L76:
  xor rax, rax
  cmp rdi, 58
  sete al
  .L77:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_allOpChars
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_allOpChars:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L78:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L79
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isOpChar
  test rax, rax
  je .L81
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L78
  .L81:
  mov rax, 0
  .L82:
  jmp .L80
  .L79:
  cmp qword ptr [rbp-32], 0
  jne .L83
  .L79x:
  mov rax, 1
  jmp .L84
  .L83:
  call rt_trap_impossible
  .L84:
  .L80:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isSymbolName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isSymbolName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L85:
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L86
  mov rax, 0
  jmp .L87
  .L86:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_allOpChars
  .L87:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isKeyword
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isKeyword:
  push rbp
  mov rbp, rsp
  sub rsp, 496
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L88:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L89
  mov rax, 1
  jmp .L90x
  .L89:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  .L90:
  test rax, rax
  je .L91
  .L90x:
  mov rax, 1
  jmp .L92x
  .L91:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  .L92:
  test rax, rax
  je .L93
  .L92x:
  mov rax, 1
  jmp .L94x
  .L93:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  .L94:
  test rax, rax
  je .L95
  .L94x:
  mov rax, 1
  jmp .L96x
  .L95:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  .L96:
  test rax, rax
  je .L97
  .L96x:
  mov rax, 1
  jmp .L98x
  .L97:
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_str_eq
  .L98:
  test rax, rax
  je .L99
  .L98x:
  mov rax, 1
  jmp .L100x
  .L99:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_str_eq
  .L100:
  test rax, rax
  je .L101
  .L100x:
  mov rax, 1
  jmp .L102x
  .L101:
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call rt_str_eq
  .L102:
  test rax, rax
  je .L103
  .L102x:
  mov rax, 1
  jmp .L104x
  .L103:
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_str_eq
  .L104:
  test rax, rax
  je .L105
  .L104x:
  mov rax, 1
  jmp .L106x
  .L105:
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call rt_str_eq
  .L106:
  test rax, rax
  je .L107
  .L106x:
  mov rax, 1
  jmp .L108x
  .L107:
  mov rax, [rbp-16]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call rt_str_eq
  .L108:
  test rax, rax
  je .L109
  .L108x:
  mov rax, 1
  jmp .L110x
  .L109:
  mov rax, [rbp-16]
  mov qword ptr [rbp-200], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call rt_str_eq
  .L110:
  test rax, rax
  je .L111
  .L110x:
  mov rax, 1
  jmp .L112x
  .L111:
  mov rax, [rbp-16]
  mov qword ptr [rbp-216], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  call rt_str_eq
  .L112:
  test rax, rax
  je .L113
  .L112x:
  mov rax, 1
  jmp .L114x
  .L113:
  mov rax, [rbp-16]
  mov qword ptr [rbp-232], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  call rt_str_eq
  .L114:
  test rax, rax
  je .L115
  .L114x:
  mov rax, 1
  jmp .L116x
  .L115:
  mov rax, [rbp-16]
  mov qword ptr [rbp-248], rax
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  call rt_str_eq
  .L116:
  test rax, rax
  je .L117
  .L116x:
  mov rax, 1
  jmp .L118x
  .L117:
  mov rax, [rbp-16]
  mov qword ptr [rbp-264], rax
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov rsi, rax
  call rt_str_eq
  .L118:
  test rax, rax
  je .L119
  .L118x:
  mov rax, 1
  jmp .L120x
  .L119:
  mov rax, [rbp-16]
  mov qword ptr [rbp-280], rax
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-280]
  mov rsi, rax
  call rt_str_eq
  .L120:
  test rax, rax
  je .L121
  .L120x:
  mov rax, 1
  jmp .L122x
  .L121:
  mov rax, [rbp-16]
  mov qword ptr [rbp-296], rax
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  mov rsi, rax
  call rt_str_eq
  .L122:
  test rax, rax
  je .L123
  .L122x:
  mov rax, 1
  jmp .L124x
  .L123:
  mov rax, [rbp-16]
  mov qword ptr [rbp-312], rax
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-312]
  mov rsi, rax
  call rt_str_eq
  .L124:
  test rax, rax
  je .L125
  .L124x:
  mov rax, 1
  jmp .L126x
  .L125:
  mov rax, [rbp-16]
  mov qword ptr [rbp-328], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-328]
  mov rsi, rax
  call rt_str_eq
  .L126:
  test rax, rax
  je .L127
  .L126x:
  mov rax, 1
  jmp .L128x
  .L127:
  mov rax, [rbp-16]
  mov qword ptr [rbp-344], rax
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-344]
  mov rsi, rax
  call rt_str_eq
  .L128:
  test rax, rax
  je .L129
  .L128x:
  mov rax, 1
  jmp .L130x
  .L129:
  mov rax, [rbp-16]
  mov qword ptr [rbp-360], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-360]
  mov rsi, rax
  call rt_str_eq
  .L130:
  test rax, rax
  je .L131
  .L130x:
  mov rax, 1
  jmp .L132x
  .L131:
  mov rax, [rbp-16]
  mov qword ptr [rbp-376], rax
  lea rax, [rip + .Llit_23]
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov rsi, rax
  call rt_str_eq
  .L132:
  test rax, rax
  je .L133
  .L132x:
  mov rax, 1
  jmp .L134x
  .L133:
  mov rax, [rbp-16]
  mov qword ptr [rbp-392], rax
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-392]
  mov rsi, rax
  call rt_str_eq
  .L134:
  test rax, rax
  je .L135
  .L134x:
  mov rax, 1
  jmp .L136x
  .L135:
  mov rax, [rbp-16]
  mov qword ptr [rbp-408], rax
  lea rax, [rip + .Llit_25]
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  mov rsi, rax
  call rt_str_eq
  .L136:
  test rax, rax
  je .L137
  .L136x:
  mov rax, 1
  jmp .L138x
  .L137:
  mov rax, [rbp-16]
  mov qword ptr [rbp-424], rax
  lea rax, [rip + .Llit_26]
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-424]
  mov rsi, rax
  call rt_str_eq
  .L138:
  test rax, rax
  je .L139
  .L138x:
  mov rax, 1
  jmp .L140x
  .L139:
  mov rax, [rbp-16]
  mov qword ptr [rbp-440], rax
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-440]
  mov rsi, rax
  call rt_str_eq
  .L140:
  test rax, rax
  je .L141
  .L140x:
  mov rax, 1
  jmp .L142x
  .L141:
  mov rax, [rbp-16]
  mov qword ptr [rbp-456], rax
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-456]
  mov rsi, rax
  call rt_str_eq
  .L142:
  test rax, rax
  je .L143
  .L142x:
  mov rax, 1
  jmp .L144x
  .L143:
  mov rax, [rbp-16]
  mov qword ptr [rbp-472], rax
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-472]
  mov rsi, rax
  call rt_str_eq
  .L144:
  test rax, rax
  je .L145
  .L144x:
  mov rax, 1
  jmp .L146
  .L145:
  mov rax, [rbp-16]
  mov qword ptr [rbp-488], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-488]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L146:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_classifyIdent
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_classifyIdent:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L147:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isKeyword
  test rax, rax
  je .L148
  mov rax, [rbp-16]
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
  jmp .L149
  .L148:
  mov rax, [rbp-16]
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
  .L149:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_dropTrailingSpace
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_dropTrailingSpace:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L150:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L151
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  cmp rax, 32
  jne .L153
  mov rax, 1
  jmp .L154x
  .L153:
  xor rax, rax
  mov r11, [rbp-40]
  cmp r11, 9
  sete al
  .L154:
  test rax, rax
  je .L155
  .L154x:
  mov rax, 1
  jmp .L156x
  .L155:
  xor rax, rax
  mov r11, [rbp-40]
  cmp r11, 13
  sete al
  .L156:
  test rax, rax
  je .L157
  .L156x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L150
  .L157:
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
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L158:
  jmp .L152
  .L151:
  cmp qword ptr [rbp-32], 0
  jne .L159
  .L151x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L160
  .L159:
  call rt_trap_impossible
  .L160:
  .L152:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_trimTrailingSpace
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_trimTrailingSpace:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L161:
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_dropTrailingSpace
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_strPack
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectLineBody
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectLineBody:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L162:
  mov rax, rbx
  test rax, rax
  jg .L163
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icFuel
  .L163:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L165
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  call rt_strPack
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L166
  .L165:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-128], rax
  cmp rax, 10
  jne .L167
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  mov qword ptr [rbp-136], 0
  call rt_strPack
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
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
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  jmp .L168
  .L167:
  sub rbx, 1
  mov rdi, [rbp-128]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  mov qword ptr [rbp-32], rdx
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-24], rax
  jmp .L162
  .L168:
  .L166:
  .L164:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectBlockBody
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectBlockBody:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  mov rax, r8
  .L169:
  mov rax, r12
  test rax, rax
  jg .L170
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icFuel
  .L170:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L172
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSpanAt
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Frontend_x46_lexErr0At
  .L172:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-96], rax
  mov rdi, 1
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-104], rax
  test rax, rax
  jge .L174
  sub r12, 1
  mov rdi, [rbp-96]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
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
  mov qword ptr [rbp-40], rdx
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos
  mov rax, [rbp-112]
  mov qword ptr [rbp-24], rax
  jmp .L169
  .L174:
  mov rax, [rbp-96]
  cmp rax, 123
  jne .L176
  xor rax, rax
  mov r11, [rbp-104]
  cmp r11, 45
  sete al
  jmp .L177
  .L176:
  mov rax, 0
  .L177:
  test rax, rax
  je .L178
  .L177x:
  sub r12, 1
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-144], rax
  add rbx, 1
  shl rbx, 1
  sar rbx, 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos2
  mov rax, [rbp-144]
  mov qword ptr [rbp-24], rax
  jmp .L169
  .L178:
  mov rax, [rbp-96]
  cmp rax, 45
  jne .L180
  xor rax, rax
  mov r11, [rbp-104]
  cmp r11, 125
  sete al
  jmp .L181
  .L180:
  mov rax, 0
  .L181:
  test rax, rax
  je .L182
  .L181x:
  cmp rbx, 1
  jne .L184
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-200], rax
  mov rdi, rax
  mov qword ptr [rbp-200], 0
  call rt_strPack
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos2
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
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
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
  mov qword ptr [rdx], 0
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  jmp .L185
  .L184:
  sub r12, 1
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-272], rax
  sub rbx, 1
  shl rbx, 1
  sar rbx, 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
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
  mov qword ptr [rbp-312], rdx
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos2
  mov rax, [rbp-272]
  mov qword ptr [rbp-24], rax
  jmp .L169
  .L185:
  jmp .L183
  .L182:
  sub r12, 1
  mov rdi, [rbp-96]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos
  mov rax, [rbp-328]
  mov qword ptr [rbp-24], rax
  jmp .L169
  .L183:
  .L179:
  .L175:
  .L173:
  .L171:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_skipLineComment
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_skipLineComment:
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
  .L186:
  mov rax, rbx
  test rax, rax
  jg .L187
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icFuel
  .L187:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L189
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  jmp .L190
  .L189:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-56], rax
  cmp rax, 10
  jne .L191
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L192
  .L191:
  sub rbx, 1
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-24], rax
  jmp .L186
  .L192:
  .L190:
  .L188:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_skipBlockComment
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_skipBlockComment:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L193:
  mov rax, r12
  test rax, rax
  jg .L194
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icFuel
  .L194:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L196
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSpanAt
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Frontend_x46_lexErr0At
  .L196:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-80], rax
  mov rdi, 1
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-88], rax
  test rax, rax
  jge .L198
  sub r12, 1
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-32], rax
  jmp .L193
  .L198:
  mov rax, [rbp-80]
  cmp rax, 123
  jne .L200
  xor rax, rax
  mov r11, [rbp-88]
  cmp r11, 45
  sete al
  jmp .L201
  .L200:
  mov rax, 0
  .L201:
  test rax, rax
  je .L202
  .L201x:
  sub r12, 1
  add rbx, 1
  shl rbx, 1
  sar rbx, 1
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-32], rax
  jmp .L193
  .L202:
  mov rax, [rbp-80]
  cmp rax, 45
  jne .L204
  xor rax, rax
  mov r11, [rbp-88]
  mov qword ptr [rbp-88], 0
  cmp r11, 125
  sete al
  jmp .L205
  .L204:
  mov rax, 0
  .L205:
  test rax, rax
  je .L206
  .L205x:
  cmp rbx, 1
  jne .L208
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L209
  .L208:
  sub r12, 1
  sub rbx, 1
  shl rbx, 1
  sar rbx, 1
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-32], rax
  jmp .L193
  .L209:
  jmp .L207
  .L206:
  sub r12, 1
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-32], rax
  jmp .L193
  .L207:
  .L203:
  .L199:
  .L197:
  .L195:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_commentSpanOf
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_commentSpanOf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L210:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_posLine
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_posCol
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_posLine
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_posCol
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_posOffset
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_posOffset
  mov qword ptr [rbp-80], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_skipTrivia
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_skipTrivia:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L211:
  mov rax, rbx
  test rax, rax
  jg .L212
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icFuel
  .L212:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L214
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  jmp .L215
  .L214:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-56], rax
  mov rdi, 1
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isSpace
  test rax, rax
  je .L216
  sub rbx, 1
  mov rdi, [rbp-56]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-24], rax
  jmp .L211
  .L216:
  mov rax, [rbp-64]
  test rax, rax
  jge .L218
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L219
  .L218:
  mov rax, [rbp-56]
  cmp rax, 45
  jne .L220
  xor rax, rax
  mov r11, [rbp-64]
  cmp r11, 45
  sete al
  jmp .L221
  .L220:
  mov rax, 0
  .L221:
  test rax, rax
  je .L222
  .L221x:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_skipLineComment
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L224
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
  jmp .L225
  .L224:
  cmp qword ptr [rbp-112], 0
  jne .L226
  .L224x:
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  sub rbx, 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-24], rax
  jmp .L211
  .L226:
  call rt_trap_impossible
  .L227:
  .L225:
  jmp .L223
  .L222:
  mov rax, [rbp-56]
  cmp rax, 123
  jne .L228
  xor rax, rax
  mov r11, [rbp-64]
  mov qword ptr [rbp-64], 0
  cmp r11, 45
  sete al
  jmp .L229
  .L228:
  mov rax, 0
  .L229:
  test rax, rax
  je .L230
  .L229x:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, 1
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_skipBlockComment
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 1
  jne .L232
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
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
  jmp .L233
  .L232:
  cmp qword ptr [rbp-184], 0
  jne .L234
  .L232x:
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  sub rbx, 1
  mov rax, [rbp-216]
  mov qword ptr [rbp-24], rax
  jmp .L211
  .L234:
  call rt_trap_impossible
  .L235:
  .L233:
  jmp .L231
  .L230:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L231:
  .L223:
  .L219:
  .L217:
  .L215:
  .L213:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_skipTriviaCommentsGo
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_skipTriviaCommentsGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 608
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L236:
  mov rax, rbx
  test rax, rax
  jg .L237
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icFuel
  .L237:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L239
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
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
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L240
  .L239:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-88], rax
  mov rdi, 1
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isSpace
  test rax, rax
  je .L241
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-32], rax
  jmp .L236
  .L241:
  mov rax, [rbp-96]
  test rax, rax
  jge .L243
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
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
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L244
  .L243:
  mov rax, [rbp-88]
  cmp rax, 45
  jne .L245
  xor rax, rax
  mov r11, [rbp-96]
  cmp r11, 45
  sete al
  jmp .L246
  .L245:
  mov rax, 0
  .L246:
  test rax, rax
  je .L247
  .L246x:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-160], rax
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-176], rdx
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos2
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov rdx, [rbp-176]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectLineBody
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 0
  jne .L249
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  sub rbx, 1
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-280], rdx
  mov rdi, [rbp-232]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_trimTrailingSpace
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-264]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_commentSpanOf
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-304]
  mov qword ptr [rdx], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-312], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  mov qword ptr [rbp-24], rdx
  mov rax, [rbp-256]
  mov qword ptr [rbp-32], rax
  jmp .L236
  .L249:
  cmp qword ptr [rbp-208], 1
  jne .L251
  .L249x:
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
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
  jmp .L252
  .L251:
  call rt_trap_impossible
  .L252:
  .L250:
  jmp .L248
  .L247:
  mov rax, [rbp-88]
  cmp rax, 123
  jne .L253
  xor rax, rax
  mov r11, [rbp-96]
  mov qword ptr [rbp-96], 0
  cmp r11, 45
  sete al
  jmp .L254
  .L253:
  mov rax, 0
  .L254:
  test rax, rax
  je .L255
  .L254x:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-368], rax
  mov rax, 1
  mov qword ptr [rbp-376], rax
  call rt_alloc16
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-392], rdx
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos2
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-360]
  mov rsi, [rbp-368]
  mov rdx, [rbp-376]
  mov rcx, [rbp-392]
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectBlockBody
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-424], rax
  cmp qword ptr [rbp-424], 0
  jne .L257
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-440]
  mov rax, [rdx+8]
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-464]
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  sub rbx, 1
  call rt_alloc16
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-496], rdx
  mov rax, [rbp-448]
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-480]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_commentSpanOf
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-520]
  mov qword ptr [rdx], rax
  mov rax, [rbp-504]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-528], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  mov qword ptr [rbp-24], rdx
  mov rax, [rbp-472]
  mov qword ptr [rbp-32], rax
  jmp .L236
  .L257:
  cmp qword ptr [rbp-424], 1
  jne .L259
  .L257x:
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-560], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-568], 0
  jmp .L260
  .L259:
  call rt_trap_impossible
  .L260:
  .L258:
  jmp .L256
  .L255:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-584], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdx, [rbp-592]
  mov qword ptr [rdx], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-600], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L256:
  .L248:
  .L244:
  .L242:
  .L240:
  .L238:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_skipTriviaComments
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_skipTriviaComments:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L261:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_skipTriviaCommentsGo
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_startsWithVunaAt
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_startsWithVunaAt:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L262:
  mov rdi, 0
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-24], rax
  mov rax, 118
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L263
  mov rdi, 1
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-40], rax
  mov rax, 117
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_eq_int
  jmp .L264
  .L263:
  mov rax, 0
  .L264:
  test rax, rax
  je .L265
  .L264x:
  mov rdi, 2
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-56], rax
  mov rax, 110
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_eq_int
  jmp .L266
  .L265:
  mov rax, 0
  .L266:
  test rax, rax
  je .L267
  .L266x:
  mov rdi, 3
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-72], rax
  mov rax, 97
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_eq_int
  jmp .L268
  .L267:
  mov rax, 0
  .L268:
  test rax, rax
  je .L269
  .L268x:
  mov rdi, 4
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-88], rax
  mov rax, 64
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_eq_int
  .L269:
  mov rax, 0
  .L270:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectInternalIdent
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectInternalIdent:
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
  mov qword ptr [rbp-32], rdx
  .L271:
  mov rax, rbx
  test rax, rax
  jg .L272
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icFuel
  .L272:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L274
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov qword ptr [rbp-48], 0
  call rt_strPack
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  jmp .L275
  .L274:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isIdentChar
  test rax, rax
  je .L276
  mov rax, 1
  jmp .L277x
  .L276:
  xor rax, rax
  mov r11, [rbp-96]
  cmp r11, 64
  sete al
  .L277:
  test rax, rax
  je .L278
  .L277x:
  sub rbx, 1
  mov rdi, [rbp-96]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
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
  jmp .L271
  .L278:
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  mov qword ptr [rbp-128], 0
  call rt_strPack
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L279:
  .L275:
  .L273:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectIdent
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectIdent:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L280:
  mov rax, rbx
  test rax, rax
  jg .L281
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icFuel
  .L281:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L283
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov qword ptr [rbp-48], 0
  call rt_strPack
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  jmp .L284
  .L283:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isIdentChar
  test rax, rax
  je .L285
  sub rbx, 1
  mov rdi, [rbp-96]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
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
  jmp .L280
  .L285:
  mov rax, [rbp-96]
  cmp rax, 46
  jne .L287
  mov rdi, 1
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isIdentStart
  jmp .L288
  .L287:
  mov rax, 0
  .L288:
  test rax, rax
  je .L289
  .L288x:
  sub rbx, 1
  mov rdi, [rbp-96]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  mov qword ptr [rbp-32], rdx
  jmp .L280
  .L289:
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-160], rax
  mov rdi, rax
  mov qword ptr [rbp-160], 0
  call rt_strPack
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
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
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L290:
  .L286:
  .L284:
  .L282:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_maxIntLiteral
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_maxIntLiteral:
  mov rax, 4611686018427387903
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectInt
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectInt:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  .L291:
  mov rax, r12
  test rax, rax
  jg .L292
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icFuel
  .L292:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L294
  mov qword ptr [rbp-48], rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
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
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L295
  .L294:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isDigit
  test rax, rax
  je .L296
  mov rax, [rbp-88]
  sub rax, 48
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-104], rbx
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_maxIntLiteral]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-112], rax
  mov rax, 10
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call rt_div
  mov qword ptr [rbp-128], rax
  mov rdi, rbx
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L298
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSpanAt
  mov qword ptr [rbp-144], rax
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Frontend_x46_lexErr0At
  .L298:
  sub r12, 1
  mov rdi, [rbp-88]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-24], rax
  imul rbx, 10
  mov r11, [rbp-96]
  add rbx, r11
  shl rbx, 1
  sar rbx, 1
  jmp .L291
  .L296:
  mov qword ptr [rbp-168], rbx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, rbx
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
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L297:
  .L295:
  .L293:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_digitRunIsFloat
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_digitRunIsFloat:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L300:
  mov rax, rbx
  test rax, rax
  jg .L301
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icFuel
  .L301:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L303
  mov rax, 0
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
  jmp .L304
  .L303:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isDigit
  test rax, rax
  je .L305
  sub rbx, 1
  mov rdi, [rbp-56]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-24], rax
  jmp .L300
  .L305:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  cmp rax, 46
  jne .L307
  mov rdi, 1
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isDigit
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L308
  .L307:
  mov rax, 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L308:
  .L306:
  .L304:
  .L302:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectFrac
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectFrac:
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
  mov qword ptr [rbp-32], rdx
  .L309:
  mov rax, rbx
  test rax, rax
  jg .L310
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icFuel
  .L310:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L312
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov qword ptr [rbp-48], 0
  call rt_strPack
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  jmp .L313
  .L312:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isDigit
  test rax, rax
  je .L314
  sub rbx, 1
  mov rdi, [rbp-96]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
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
  jmp .L309
  .L314:
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  mov qword ptr [rbp-128], 0
  call rt_strPack
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L315:
  .L313:
  .L311:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectFloat
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectFloat:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L316:
  mov rax, rbx
  test rax, rax
  jg .L317
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icFuel
  .L317:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L319
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov qword ptr [rbp-48], 0
  call rt_strPack
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  jmp .L320
  .L319:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isDigit
  test rax, rax
  je .L321
  sub rbx, 1
  mov rdi, [rbp-96]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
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
  jmp .L316
  .L321:
  mov rax, [rbp-96]
  cmp rax, 46
  jne .L323
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectFrac
  .L323:
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-176], rax
  mov rdi, rax
  mov qword ptr [rbp-176], 0
  call rt_strPack
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L324:
  .L322:
  .L320:
  .L318:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectOp
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectOp:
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
  mov qword ptr [rbp-32], rdx
  .L325:
  mov rax, rbx
  test rax, rax
  jg .L326
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icFuel
  .L326:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L328
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov qword ptr [rbp-48], 0
  call rt_strPack
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  jmp .L329
  .L328:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isOpChar
  test rax, rax
  je .L330
  sub rbx, 1
  mov rdi, [rbp-96]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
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
  jmp .L325
  .L330:
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  mov qword ptr [rbp-128], 0
  call rt_strPack
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L331:
  .L329:
  .L327:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_decodeEscape
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_decodeEscape:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  .L332:
  cmp rbx, 110
  jne .L333
  .L332x:
  mov rax, 10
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
  jmp .L334
  .L333:
  cmp rbx, 116
  jne .L335
  .L333x:
  mov rax, 9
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
  jmp .L336
  .L335:
  cmp rbx, 114
  jne .L337
  .L335x:
  mov rax, 13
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
  jmp .L338
  .L337:
  cmp rbx, 34
  jne .L339
  .L337x:
  mov rax, 34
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
  jmp .L340
  .L339:
  cmp rbx, 92
  jne .L341
  .L339x:
  mov rax, 92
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
  jmp .L342
  .L341:
  cmp rbx, 39
  jne .L343
  .L341x:
  mov rax, 39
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
  jmp .L344
  .L343:
  cmp rbx, 36
  jne .L345
  .L343x:
  mov rax, 36
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L346
  .L345:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L346:
  .L344:
  .L342:
  .L340:
  .L338:
  .L336:
  .L334:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_dropOpeningNewline
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_dropOpeningNewline:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L347:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L348
  mov rax, [rbp-16]
  jmp .L349
  .L348:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-24], rax
  cmp rax, 10
  jne .L350
  mov rdi, rax
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  .L350:
  mov rax, [rbp-16]
  .L351:
  .L349:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_flushText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_flushText:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L352:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L353
  mov rax, [rbp-24]
  jmp .L354
  .L353:
  mov rdi, [rbp-16]
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call rt_strPack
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
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L354:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_depthAfter
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_depthAfter:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L355:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 5
  jne .L356
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L358
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  jmp .L359
  .L358:
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L360
  test rbx, rbx
  jle .L362
  mov rax, rbx
  sub rax, 1
  jmp .L363
  .L362:
  mov rax, 0
  .L363:
  jmp .L361
  .L360:
  mov rax, rbx
  .L361:
  .L359:
  jmp .L357
  .L356:
  mov rax, rbx
  .L357:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_sourceFuel
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_sourceFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L364:
  mov rax, 4
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_mul
  mov qword ptr [rbp-40], rax
  mov rax, 64
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsOffset
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsOffset:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L365:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_setTokEnd
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_setTokEnd:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L366:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_posLine
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_posCol
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_posOffset
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsOffset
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
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_scanTemplateText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_scanTemplateText:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 688
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L367:
  mov rax, r12
  test rax, rax
  jg .L368
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icFuel
  .L368:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L370
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSpanAt
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Frontend_x46_lexErr0At
  .L370:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-96], rax
  mov rdi, 1
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-104], rax
  mov rdi, 2
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-96]
  cmp rax, 36
  jne .L372
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  cmp rax, 123
  jne .L374
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-144], rax
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rdx, [rbp-144]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexHoleTokens
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 0
  jne .L376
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
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-224], rax
  mov rax, 125
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L378
  sub r12, 1
  mov rdi, [rbp-216]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-240], rdx
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-272], rdx
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_flushText
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-240]
  mov qword ptr [rbp-40], rax
  jmp .L367
  .L378:
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSpanAt
  mov qword ptr [rbp-296], rax
  call rt_alloc16
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Frontend_x46_lexErr0At
  .L376:
  cmp qword ptr [rbp-184], 1
  jne .L380
  .L376x:
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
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
  jmp .L381
  .L380:
  call rt_trap_impossible
  .L381:
  .L377:
  jmp .L375
  .L374:
  sub r12, 1
  mov rdi, [rbp-96]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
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
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L367
  .L375:
  jmp .L373
  .L372:
  mov rax, [rbp-96]
  cmp rax, 92
  jne .L382
  mov rax, [rbp-104]
  test rax, rax
  jge .L384
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSpanAt
  mov qword ptr [rbp-368], rax
  call rt_alloc16
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Frontend_x46_lexErr0At
  .L384:
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_decodeEscape
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-400], rax
  cmp qword ptr [rbp-400], 0
  jne .L386
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSpanAt
  mov qword ptr [rbp-408], rax
  call rt_alloc16
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Frontend_x46_lexErr0At
  .L386:
  cmp qword ptr [rbp-400], 1
  jne .L388
  .L386x:
  mov rdx, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  sub r12, 1
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-440]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L367
  .L388:
  call rt_trap_impossible
  .L389:
  .L387:
  .L385:
  jmp .L383
  .L382:
  test rbx, rbx
  je .L390
  .L382x:
  xor rax, rax
  mov r11, [rbp-96]
  cmp r11, 34
  sete al
  jmp .L391
  .L390:
  mov rax, 0
  .L391:
  test rax, rax
  je .L392
  .L391x:
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  cmp rax, 34
  jne .L394
  xor rax, rax
  mov r11, [rbp-112]
  mov qword ptr [rbp-112], 0
  cmp r11, 34
  sete al
  jmp .L395
  .L394:
  mov rax, 0
  .L395:
  test rax, rax
  je .L396
  .L395x:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos2
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_flushText
  mov qword ptr [rbp-472], rax
  mov rdi, rax
  mov qword ptr [rbp-472], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext
  mov qword ptr [rbp-488], rax
  mov rdi, rax
  mov qword ptr [rbp-488], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-528]
  mov qword ptr [rdx], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-536], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-544], 0
  jmp .L397
  .L396:
  sub r12, 1
  mov rdi, [rbp-96]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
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
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L367
  .L397:
  jmp .L393
  .L392:
  mov rdi, rbx
  call vuna_Base_x46_Data_x46_Bool_x46_not
  test rax, rax
  je .L398
  xor rax, rax
  mov r11, [rbp-96]
  cmp r11, 34
  sete al
  jmp .L399
  .L398:
  mov rax, 0
  .L399:
  test rax, rax
  je .L400
  .L399x:
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_flushText
  mov qword ptr [rbp-576], rax
  mov rdi, rax
  mov qword ptr [rbp-576], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-600], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-616], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-640], 0
  jmp .L401
  .L400:
  mov rdi, rbx
  call vuna_Base_x46_Data_x46_Bool_x46_not
  test rax, rax
  je .L402
  xor rax, rax
  mov r11, [rbp-96]
  cmp r11, 10
  sete al
  jmp .L403
  .L402:
  mov rax, 0
  .L403:
  test rax, rax
  je .L404
  .L403x:
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSpanAt
  mov qword ptr [rbp-648], rax
  call rt_alloc16
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Frontend_x46_lexErr0At
  .L404:
  sub r12, 1
  mov rdi, [rbp-96]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-680], rax
  call rt_alloc32
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-672]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-680]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L367
  .L401:
  .L393:
  .L383:
  .L373:
  .L371:
  .L369:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexHoleTokens
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexHoleTokens:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov r12, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L406:
  mov rax, rbx
  test rax, rax
  jg .L407
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icFuel
  .L407:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_skipTrivia
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L409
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
  jmp .L410
  .L409:
  cmp qword ptr [rbp-80], 0
  jne .L411
  .L409x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L413
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSpanAt
  mov qword ptr [rbp-128], rax
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Frontend_x46_lexErr0At
  .L413:
  mov rdi, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-152], rax
  mov rax, 125
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L415
  xor rax, rax
  test r12, r12
  sete al
  jmp .L416
  .L415:
  mov rax, 0
  .L416:
  test rax, rax
  je .L417
  .L416x:
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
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
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  jmp .L418
  .L417:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexOneToken
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 0
  jne .L419
  mov rdx, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-256]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  sub rbx, 1
  mov r11, r12
  mov rax, [rbp-264]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  mov rdi, r11
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_depthAfter
  mov r12, rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsi, [rbp-264]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_setTokEnd
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  jmp .L406
  .L419:
  cmp qword ptr [rbp-240], 1
  jne .L421
  .L419x:
  mov rdx, [rbp-232]
  mov qword ptr [rbp-232], 0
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
  jmp .L422
  .L421:
  call rt_trap_impossible
  .L422:
  .L420:
  .L418:
  .L414:
  jmp .L412
  .L411:
  call rt_trap_impossible
  .L412:
  .L410:
  .L408:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexOneToken
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexOneToken:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1408
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rbp-1360], 0
  mov qword ptr [rbp-1248], 0
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L423:
  mov rax, rbx
  test rax, rax
  jg .L424
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icFuel
  .L424:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L426
  lea rax, [rip + .Llit_34]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L426:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  cmp rax, 64
  jne .L428
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_startsWithVunaAt
  jmp .L429
  .L428:
  mov rax, 0
  .L429:
  test rax, rax
  je .L430
  .L429x:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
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
  mov qword ptr [rdx], 1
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
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectInternalIdent
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 0
  jne .L432
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_classifyIdent
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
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
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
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
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  jmp .L433
  .L432:
  cmp qword ptr [rbp-144], 1
  jne .L434
  .L432x:
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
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
  jmp .L435
  .L434:
  call rt_trap_impossible
  .L435:
  .L433:
  jmp .L431
  .L430:
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isIdentStart
  test rax, rax
  je .L436
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-288], rax
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-296], 0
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
  mov rdi, [rbp-272]
  mov rsi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, rax
  mov qword ptr [rbp-320], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectIdent
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-344], rax
  cmp qword ptr [rbp-344], 0
  jne .L438
  mov rdx, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_classifyIdent
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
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
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-416], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-432], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-440], 0
  jmp .L439
  .L438:
  cmp qword ptr [rbp-344], 1
  jne .L440
  .L438x:
  mov rdx, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-464], 0
  jmp .L441
  .L440:
  call rt_trap_impossible
  .L441:
  .L439:
  jmp .L437
  .L436:
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isDigit
  test rax, rax
  je .L442
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-472]
  mov rsi, rax
  mov qword ptr [rbp-480], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_digitRunIsFloat
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-504], rax
  cmp qword ptr [rbp-504], 0
  jne .L444
  mov rdx, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rax, [rdx+8]
  test rax, rax
  je .L446
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-536], rax
  call rt_alloc16
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-520]
  mov rsi, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, rax
  mov qword ptr [rbp-568], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectFloat
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-592], rax
  cmp qword ptr [rbp-592], 0
  jne .L448
  mov rdx, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-616], rax
  mov rdx, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-656], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rdx, [rbp-664]
  mov qword ptr [rdx], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rdx, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-680], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-688]
  mov qword ptr [rdx], rax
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
  mov qword ptr [rdx], 0
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-704], 0
  jmp .L449
  .L448:
  cmp qword ptr [rbp-592], 1
  jne .L450
  .L448x:
  mov rdx, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-720], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdx, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-728], 0
  jmp .L451
  .L450:
  call rt_trap_impossible
  .L451:
  .L449:
  jmp .L447
  .L446:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  sub rax, 48
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-752], rax
  mov rdi, [rbp-736]
  mov rsi, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectInt
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-776], rax
  cmp qword ptr [rbp-776], 0
  jne .L452
  mov rdx, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-800], rax
  mov rdx, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-816], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rdx, [rbp-824]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-832], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-840], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rdx, [rbp-848]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-864], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rdx, [rbp-872]
  mov qword ptr [rdx], rax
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
  mov qword ptr [rdx], 0
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-888], 0
  jmp .L453
  .L452:
  cmp qword ptr [rbp-776], 1
  jne .L454
  .L452x:
  mov rdx, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-904], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov rdx, [rbp-912]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-912], 0
  jmp .L455
  .L454:
  call rt_trap_impossible
  .L455:
  .L453:
  .L447:
  jmp .L445
  .L444:
  cmp qword ptr [rbp-504], 1
  jne .L456
  .L444x:
  mov rdx, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-928], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rdx, [rbp-936]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-936], 0
  jmp .L457
  .L456:
  call rt_trap_impossible
  .L457:
  .L445:
  jmp .L443
  .L442:
  mov rax, [rbp-48]
  cmp rax, 34
  jne .L458
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-960], rax
  mov rdi, [rbp-944]
  mov rsi, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexStringToken
  .L458:
  mov rax, [rbp-48]
  cmp rax, 40
  jne .L460
  mov rax, 1
  jmp .L461x
  .L460:
  xor rax, rax
  mov r11, [rbp-48]
  cmp r11, 41
  sete al
  .L461:
  test rax, rax
  je .L462
  .L461x:
  mov rax, 1
  jmp .L463x
  .L462:
  xor rax, rax
  mov r11, [rbp-48]
  cmp r11, 91
  sete al
  .L463:
  test rax, rax
  je .L464
  .L463x:
  mov rax, 1
  jmp .L465x
  .L464:
  xor rax, rax
  mov r11, [rbp-48]
  cmp r11, 93
  sete al
  .L465:
  test rax, rax
  je .L466
  .L465x:
  mov rax, 1
  jmp .L467x
  .L466:
  xor rax, rax
  mov r11, [rbp-48]
  cmp r11, 44
  sete al
  .L467:
  test rax, rax
  je .L468
  .L467x:
  mov rax, 1
  jmp .L469x
  .L468:
  xor rax, rax
  mov r11, [rbp-48]
  cmp r11, 123
  sete al
  .L469:
  test rax, rax
  je .L470
  .L469x:
  mov rax, 1
  jmp .L471x
  .L470:
  xor rax, rax
  mov r11, [rbp-48]
  cmp r11, 125
  sete al
  .L471:
  test rax, rax
  je .L472
  .L471x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-968], rax
  call rt_alloc16
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-984], rax
  call rt_alloc32
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rdx, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rdx, [rbp-992]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-1000], rax
  mov rdi, rax
  mov qword ptr [rbp-1000], 0
  call rt_strPack
  mov qword ptr [rbp-1008], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1032], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov rdx, [rbp-1040]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov rdx, [rbp-1040]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-1056], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1064], rax
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rdx, [rbp-1064]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov rdx, [rbp-1064]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rbp-1072], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1080], 0
  jmp .L473
  .L472:
  mov rax, [rbp-48]
  cmp rax, 96
  jne .L474
  lea rax, [rip + .Llit_35]
  mov qword ptr [rbp-1088], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1120], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov rdx, [rbp-1120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1120], 0
  mov qword ptr [rbp-1128], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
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
  mov qword ptr [rbp-1152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rdx, [rbp-1160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1160], 0
  jmp .L475
  .L474:
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isOpChar
  test rax, rax
  je .L476
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1168], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-1176], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1184], rax
  call rt_alloc16
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1200], rax
  call rt_alloc32
  mov qword ptr [rbp-1208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov rdx, [rbp-1208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov rdx, [rbp-1208]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1208], 0
  mov qword ptr [rbp-1216], rax
  mov rdi, [rbp-1168]
  mov rsi, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov rdx, rax
  mov qword ptr [rbp-1216], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectOp
  mov qword ptr [rbp-1232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1240], rax
  cmp qword ptr [rbp-1240], 0
  jne .L478
  mov rdx, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1264], rax
  mov rdx, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1272], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rbp-1280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1288], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1288], 0
  mov qword ptr [rbp-1296], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1312], rax
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov rdx, [rbp-1312]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov rdx, [rbp-1312]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1312], 0
  mov qword ptr [rbp-1320], rax
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rbp-1328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1336], rax
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov rdx, [rbp-1336]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov rdx, [rbp-1336]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rbp-1344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1352], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov rdx, [rbp-1352]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1352], 0
  jmp .L479
  .L478:
  cmp qword ptr [rbp-1240], 1
  jne .L480
  .L478x:
  mov rdx, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rax, [rdx+8]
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
  jmp .L481
  .L480:
  call rt_trap_impossible
  .L481:
  .L479:
  jmp .L477
  .L476:
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSpanAt
  mov qword ptr [rbp-1384], rax
  call rt_alloc16
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rbp-1400], rax
  mov rdi, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Frontend_x46_lexErr0At
  .L477:
  .L475:
  .L473:
  .L459:
  .L443:
  .L437:
  .L431:
  .L427:
  .L425:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexStringToken
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexStringToken:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L482:
  mov rax, rbx
  test rax, rax
  jg .L483
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icFuel
  .L483:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-48], rax
  mov rax, 34
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L485
  mov rdi, 1
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-64], rax
  mov rax, 34
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  call rt_eq_int
  jmp .L486
  .L485:
  mov rax, 0
  .L486:
  test rax, rax
  je .L487
  .L486x:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_dropOpeningNewline
  mov qword ptr [rbp-104], rax
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rcx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov r8, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_scanTemplateText
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 0
  jne .L489
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rax, 1
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-240], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-224]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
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
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-312], 0
  jmp .L490
  .L489:
  cmp qword ptr [rbp-160], 1
  jne .L491
  .L489x:
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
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
  jmp .L492
  .L491:
  call rt_trap_impossible
  .L492:
  .L490:
  jmp .L488
  .L487:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-344]
  mov rsi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSingleStringToken
  .L488:
  .L484:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSingleStringToken
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSingleStringToken:
  push rbp
  mov rbp, rsp
  sub rsp, 656
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L493:
  mov rax, [rbp-16]
  test rax, rax
  jg .L494
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icFuel
  .L494:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, 0
  mov qword ptr [rbp-56], rax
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
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rcx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov r8, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_scanTemplateText
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L496
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L498
  mov rdx, [rbp-192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 0
  jne .L500
  mov rdx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 0
  jne .L502
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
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
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-336], 0
  jmp .L503
  .L502:
  mov rax, 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-360], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-344]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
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
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L503:
  jmp .L501
  .L500:
  mov rax, 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-456], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-440]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-464]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-464]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L501:
  jmp .L499
  .L498:
  mov rax, 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-552], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-536]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rdx, [rbp-584]
  mov qword ptr [rdx], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-600], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-616], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L499:
  jmp .L497
  .L496:
  cmp qword ptr [rbp-120], 1
  jne .L504
  .L496x:
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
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
  jmp .L505
  .L504:
  call rt_trap_impossible
  .L505:
  .L497:
  .L495:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexCharsWithRev
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexCharsWithRev:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L506:
  mov rax, rbx
  test rax, rax
  jg .L507
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icFuel
  .L507:
  mov rdi, rbx
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_skipTriviaComments
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L509
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L511
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_posWithEnd
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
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
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rsi, rax
  mov qword ptr [rbp-200], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-208], rax
  mov rdi, rax
  mov qword ptr [rbp-208], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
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
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  jmp .L512
  .L511:
  mov rdi, rbx
  mov rsi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexOneToken
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 0
  jne .L513
  mov rdx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-280]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  sub rbx, 1
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-296]
  mov rsi, [rbp-288]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_setTokEnd
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-296]
  mov qword ptr [rbp-40], rax
  jmp .L506
  .L513:
  cmp qword ptr [rbp-264], 1
  jne .L515
  .L513x:
  mov rdx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rax, [rdx+8]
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
  jmp .L516
  .L515:
  call rt_trap_impossible
  .L516:
  .L514:
  .L512:
  jmp .L510
  .L509:
  cmp qword ptr [rbp-72], 1
  jne .L517
  .L509x:
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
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
  jmp .L518
  .L517:
  call rt_trap_impossible
  .L518:
  .L510:
  .L508:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexCharsWith
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexCharsWith:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L519:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-64], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-64]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexCharsWithRev
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L520
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-128]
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
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L521
  .L520:
  cmp qword ptr [rbp-96], 1
  jne .L522
  .L520x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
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
  jmp .L523
  .L522:
  call rt_trap_impossible
  .L523:
  .L521:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexCharsRev
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexCharsRev:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L524:
  mov rax, rbx
  test rax, rax
  jg .L525
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icFuel
  .L525:
  mov rdi, rbx
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_skipTrivia
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L527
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
  jmp .L528
  .L527:
  cmp qword ptr [rbp-56], 0
  jne .L529
  .L527x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L531
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_posWithEnd
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L532
  .L531:
  mov rdi, rbx
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexOneToken
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 0
  jne .L533
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  sub rbx, 1
  mov rdi, rax
  mov rsi, [rbp-224]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_setTokEnd
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  mov qword ptr [rbp-24], rdx
  mov rax, [rbp-232]
  mov qword ptr [rbp-32], rax
  jmp .L524
  .L533:
  cmp qword ptr [rbp-200], 1
  jne .L535
  .L533x:
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+8]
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
  jmp .L536
  .L535:
  call rt_trap_impossible
  .L536:
  .L534:
  .L532:
  jmp .L530
  .L529:
  call rt_trap_impossible
  .L530:
  .L528:
  .L526:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexChars
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexChars:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L537:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-48]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexCharsRev
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L538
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
  jmp .L539
  .L538:
  cmp qword ptr [rbp-72], 0
  jne .L540
  .L538x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L541
  .L540:
  call rt_trap_impossible
  .L541:
  .L539:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexCharsUpToRev
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexCharsUpToRev:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L542:
  mov rax, rbx
  test rax, rax
  jg .L543
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icFuel
  .L543:
  mov rdi, rbx
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_skipTrivia
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L545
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
  jmp .L546
  .L545:
  cmp qword ptr [rbp-64], 0
  jne .L547
  .L545x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L549
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-104], rax
  mov rax, 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L550
  .L549:
  mov rdi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-144], rax
  mov r11, r12
  mov rdi, rax
  mov rsi, r11
  call rt_ge_int
  test rax, rax
  je .L551
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-160], rax
  mov rax, 1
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
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L552
  .L551:
  mov rdi, rbx
  mov rsi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexOneToken
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 0
  jne .L553
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-232]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  sub rbx, 1
  mov rdi, rax
  mov rsi, [rbp-240]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_setTokEnd
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-248]
  mov qword ptr [rbp-40], rax
  jmp .L542
  .L553:
  cmp qword ptr [rbp-216], 1
  jne .L555
  .L553x:
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+8]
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
  jmp .L556
  .L555:
  call rt_trap_impossible
  .L556:
  .L554:
  .L552:
  .L550:
  jmp .L548
  .L547:
  call rt_trap_impossible
  .L548:
  .L546:
  .L544:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexCharsUpTo
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexCharsUpTo:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L557:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-64], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexCharsUpToRev
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSourceWithComments
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSourceWithComments:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L558:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_sourceFuel
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, 1
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexCharsWith
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSource
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSource:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L559:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_sourceFuel
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, 0
  mov qword ptr [rbp-40], rax
  mov rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, 1
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexChars
.section .note.GNU-stack,"",@progbits
