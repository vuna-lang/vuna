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
  .quad 5
  .ascii "macro"
.Llit_26:
  .quad 2
  .ascii "do"
.Llit_27:
  .quad 7
  .ascii "perform"
.Llit_28:
  .quad 6
  .ascii "handle"
.Llit_29:
  .quad 6
  .ascii "infixl"
.Llit_30:
  .quad 6
  .ascii "infixr"
.Llit_31:
  .quad 5
  .ascii "infix"
.Llit_32:
  .quad 5
  .ascii "lexer"
.Llit_33:
  .quad 1
  .ascii "{"
.Llit_34:
  .quad 1
  .ascii "}"
.Llit_35:
  .quad 26
  .ascii "lexOneToken on empty input"
.Llit_36:
  .quad 1
  .ascii "`"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStart
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStart:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
  mov rax, 4294967297
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-32], rax
  mov rax, 32
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_shr
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, 4294967295
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_band
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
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
  .L2:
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
  .L3:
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
  .L4:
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
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L5:
  mov rax, [rbp-16]
  cmp rax, 10
  jne .L6
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-40], rax
  mov rax, 32
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_shr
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
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, 1
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  mov rsi, 32
  call vuna_Base_x46_Data_x46_Bits_x46_shl
  mov qword ptr [rbp-128], rax
  mov rax, 1
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_Bits_x46_bor
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L7
  .L6:
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rax, 1
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-216], rax
  mov rax, 1
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-240]
  mov qword ptr [rdx], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L7:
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
  .L8:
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
  .L9:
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
  .L10:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_posLine
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_posCol
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_posOffset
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
  .L11:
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
  .L12:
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
  jne .L13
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
  jmp .L14
  .L13:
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
  .L14:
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
  .L15:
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
  .L16:
  mov rax, rdi
  cmp rax, 65
  jl .L17
  xor rax, rax
  cmp rdi, 90
  setle al
  jmp .L18
  .L17:
  mov rax, 0
  .L18:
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
  .L19:
  mov rax, rdi
  cmp rax, 97
  jl .L20
  xor rax, rax
  cmp rdi, 122
  setle al
  jmp .L21
  .L20:
  mov rax, 0
  .L21:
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
  .L22:
  mov rdi, rbx
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isUpperChar
  test rax, rax
  je .L23
  mov rax, 1
  jmp .L24x
  .L23:
  mov rdi, rbx
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isLowerChar
  .L24:
  test rax, rax
  je .L25
  .L24x:
  mov rax, 1
  jmp .L26
  .L25:
  xor rax, rax
  cmp rbx, 95
  sete al
  .L26:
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
  .L27:
  mov rax, rdi
  cmp rax, 48
  jl .L28
  xor rax, rax
  cmp rdi, 57
  setle al
  jmp .L29
  .L28:
  mov rax, 0
  .L29:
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
  .L30:
  mov rdi, rbx
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isIdentStart
  test rax, rax
  je .L31
  mov rax, 1
  jmp .L32x
  .L31:
  mov rdi, rbx
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isDigit
  .L32:
  test rax, rax
  je .L33
  .L32x:
  mov rax, 1
  jmp .L34
  .L33:
  xor rax, rax
  cmp rbx, 39
  sete al
  .L34:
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
  .L35:
  cmp rdi, 32
  jne .L36
  .L35x:
  mov rax, 1
  jmp .L37x
  .L36:
  xor rax, rax
  cmp rdi, 9
  sete al
  .L37:
  test rax, rax
  je .L38
  .L37x:
  mov rax, 1
  jmp .L39x
  .L38:
  xor rax, rax
  cmp rdi, 10
  sete al
  .L39:
  test rax, rax
  je .L40
  .L39x:
  mov rax, 1
  jmp .L41
  .L40:
  xor rax, rax
  cmp rdi, 13
  sete al
  .L41:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isOpChar
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isOpChar:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .L42:
  cmp rdi, 33
  jne .L43
  .L42x:
  mov rax, 1
  jmp .L44x
  .L43:
  xor rax, rax
  cmp rdi, 36
  sete al
  .L44:
  test rax, rax
  je .L45
  .L44x:
  mov rax, 1
  jmp .L46x
  .L45:
  xor rax, rax
  cmp rdi, 37
  sete al
  .L46:
  test rax, rax
  je .L47
  .L46x:
  mov rax, 1
  jmp .L48x
  .L47:
  xor rax, rax
  cmp rdi, 38
  sete al
  .L48:
  test rax, rax
  je .L49
  .L48x:
  mov rax, 1
  jmp .L50x
  .L49:
  xor rax, rax
  cmp rdi, 42
  sete al
  .L50:
  test rax, rax
  je .L51
  .L50x:
  mov rax, 1
  jmp .L52x
  .L51:
  xor rax, rax
  cmp rdi, 43
  sete al
  .L52:
  test rax, rax
  je .L53
  .L52x:
  mov rax, 1
  jmp .L54x
  .L53:
  xor rax, rax
  cmp rdi, 45
  sete al
  .L54:
  test rax, rax
  je .L55
  .L54x:
  mov rax, 1
  jmp .L56x
  .L55:
  xor rax, rax
  cmp rdi, 46
  sete al
  .L56:
  test rax, rax
  je .L57
  .L56x:
  mov rax, 1
  jmp .L58x
  .L57:
  xor rax, rax
  cmp rdi, 47
  sete al
  .L58:
  test rax, rax
  je .L59
  .L58x:
  mov rax, 1
  jmp .L60x
  .L59:
  xor rax, rax
  cmp rdi, 60
  sete al
  .L60:
  test rax, rax
  je .L61
  .L60x:
  mov rax, 1
  jmp .L62x
  .L61:
  xor rax, rax
  cmp rdi, 61
  sete al
  .L62:
  test rax, rax
  je .L63
  .L62x:
  mov rax, 1
  jmp .L64x
  .L63:
  xor rax, rax
  cmp rdi, 62
  sete al
  .L64:
  test rax, rax
  je .L65
  .L64x:
  mov rax, 1
  jmp .L66x
  .L65:
  xor rax, rax
  cmp rdi, 63
  sete al
  .L66:
  test rax, rax
  je .L67
  .L66x:
  mov rax, 1
  jmp .L68x
  .L67:
  xor rax, rax
  cmp rdi, 64
  sete al
  .L68:
  test rax, rax
  je .L69
  .L68x:
  mov rax, 1
  jmp .L70x
  .L69:
  xor rax, rax
  cmp rdi, 92
  sete al
  .L70:
  test rax, rax
  je .L71
  .L70x:
  mov rax, 1
  jmp .L72x
  .L71:
  xor rax, rax
  cmp rdi, 94
  sete al
  .L72:
  test rax, rax
  je .L73
  .L72x:
  mov rax, 1
  jmp .L74x
  .L73:
  xor rax, rax
  cmp rdi, 124
  sete al
  .L74:
  test rax, rax
  je .L75
  .L74x:
  mov rax, 1
  jmp .L76x
  .L75:
  xor rax, rax
  cmp rdi, 126
  sete al
  .L76:
  test rax, rax
  je .L77
  .L76x:
  mov rax, 1
  jmp .L78
  .L77:
  xor rax, rax
  cmp rdi, 58
  sete al
  .L78:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_allOpChars
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_allOpChars:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov r12, rcx
  .L79:
  cmp rbx, r12
  jl .L80
  .L79x:
  mov rax, 1
  jmp .L81
  .L80:
  test r13, r13
  jg .L82
  .L80x:
  mov rax, 0
  jmp .L83
  .L82:
  mov rax, [rbp-24]
  mov r11, rbx
  mov r10, [rax]
  test r11, r11
  jl .L84
  cmp r11, r10
  jge .L84
  movzx rax, byte ptr [rax+r11+8]
  jmp .L85
  .L84:
  mov rax, -1
  .L85:
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isOpChar
  test rax, rax
  je .L86
  sub r13, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  add rbx, 1
  shl rbx, 1
  sar rbx, 1
  jmp .L79
  .L86:
  mov rax, 0
  .L87:
  .L83:
  .L81:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isSymbolName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isSymbolName:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L88:
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-24], rax
  test rax, rax
  jle .L89
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_allOpChars
  .L89:
  mov rax, 0
  .L90:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isKeyword
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isKeyword:
  push rbp
  mov rbp, rsp
  sub rsp, 512
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L91:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L92
  mov rax, 1
  jmp .L93x
  .L92:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  .L93:
  test rax, rax
  je .L94
  .L93x:
  mov rax, 1
  jmp .L95x
  .L94:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  .L95:
  test rax, rax
  je .L96
  .L95x:
  mov rax, 1
  jmp .L97x
  .L96:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  .L97:
  test rax, rax
  je .L98
  .L97x:
  mov rax, 1
  jmp .L99x
  .L98:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  .L99:
  test rax, rax
  je .L100
  .L99x:
  mov rax, 1
  jmp .L101x
  .L100:
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_str_eq
  .L101:
  test rax, rax
  je .L102
  .L101x:
  mov rax, 1
  jmp .L103x
  .L102:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_str_eq
  .L103:
  test rax, rax
  je .L104
  .L103x:
  mov rax, 1
  jmp .L105x
  .L104:
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call rt_str_eq
  .L105:
  test rax, rax
  je .L106
  .L105x:
  mov rax, 1
  jmp .L107x
  .L106:
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_str_eq
  .L107:
  test rax, rax
  je .L108
  .L107x:
  mov rax, 1
  jmp .L109x
  .L108:
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call rt_str_eq
  .L109:
  test rax, rax
  je .L110
  .L109x:
  mov rax, 1
  jmp .L111x
  .L110:
  mov rax, [rbp-16]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call rt_str_eq
  .L111:
  test rax, rax
  je .L112
  .L111x:
  mov rax, 1
  jmp .L113x
  .L112:
  mov rax, [rbp-16]
  mov qword ptr [rbp-200], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call rt_str_eq
  .L113:
  test rax, rax
  je .L114
  .L113x:
  mov rax, 1
  jmp .L115x
  .L114:
  mov rax, [rbp-16]
  mov qword ptr [rbp-216], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  call rt_str_eq
  .L115:
  test rax, rax
  je .L116
  .L115x:
  mov rax, 1
  jmp .L117x
  .L116:
  mov rax, [rbp-16]
  mov qword ptr [rbp-232], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  call rt_str_eq
  .L117:
  test rax, rax
  je .L118
  .L117x:
  mov rax, 1
  jmp .L119x
  .L118:
  mov rax, [rbp-16]
  mov qword ptr [rbp-248], rax
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  call rt_str_eq
  .L119:
  test rax, rax
  je .L120
  .L119x:
  mov rax, 1
  jmp .L121x
  .L120:
  mov rax, [rbp-16]
  mov qword ptr [rbp-264], rax
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov rsi, rax
  call rt_str_eq
  .L121:
  test rax, rax
  je .L122
  .L121x:
  mov rax, 1
  jmp .L123x
  .L122:
  mov rax, [rbp-16]
  mov qword ptr [rbp-280], rax
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-280]
  mov rsi, rax
  call rt_str_eq
  .L123:
  test rax, rax
  je .L124
  .L123x:
  mov rax, 1
  jmp .L125x
  .L124:
  mov rax, [rbp-16]
  mov qword ptr [rbp-296], rax
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  mov rsi, rax
  call rt_str_eq
  .L125:
  test rax, rax
  je .L126
  .L125x:
  mov rax, 1
  jmp .L127x
  .L126:
  mov rax, [rbp-16]
  mov qword ptr [rbp-312], rax
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-312]
  mov rsi, rax
  call rt_str_eq
  .L127:
  test rax, rax
  je .L128
  .L127x:
  mov rax, 1
  jmp .L129x
  .L128:
  mov rax, [rbp-16]
  mov qword ptr [rbp-328], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-328]
  mov rsi, rax
  call rt_str_eq
  .L129:
  test rax, rax
  je .L130
  .L129x:
  mov rax, 1
  jmp .L131x
  .L130:
  mov rax, [rbp-16]
  mov qword ptr [rbp-344], rax
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-344]
  mov rsi, rax
  call rt_str_eq
  .L131:
  test rax, rax
  je .L132
  .L131x:
  mov rax, 1
  jmp .L133x
  .L132:
  mov rax, [rbp-16]
  mov qword ptr [rbp-360], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-360]
  mov rsi, rax
  call rt_str_eq
  .L133:
  test rax, rax
  je .L134
  .L133x:
  mov rax, 1
  jmp .L135x
  .L134:
  mov rax, [rbp-16]
  mov qword ptr [rbp-376], rax
  lea rax, [rip + .Llit_23]
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov rsi, rax
  call rt_str_eq
  .L135:
  test rax, rax
  je .L136
  .L135x:
  mov rax, 1
  jmp .L137x
  .L136:
  mov rax, [rbp-16]
  mov qword ptr [rbp-392], rax
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-392]
  mov rsi, rax
  call rt_str_eq
  .L137:
  test rax, rax
  je .L138
  .L137x:
  mov rax, 1
  jmp .L139x
  .L138:
  mov rax, [rbp-16]
  mov qword ptr [rbp-408], rax
  lea rax, [rip + .Llit_25]
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  mov rsi, rax
  call rt_str_eq
  .L139:
  test rax, rax
  je .L140
  .L139x:
  mov rax, 1
  jmp .L141x
  .L140:
  mov rax, [rbp-16]
  mov qword ptr [rbp-424], rax
  lea rax, [rip + .Llit_26]
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-424]
  mov rsi, rax
  call rt_str_eq
  .L141:
  test rax, rax
  je .L142
  .L141x:
  mov rax, 1
  jmp .L143x
  .L142:
  mov rax, [rbp-16]
  mov qword ptr [rbp-440], rax
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-440]
  mov rsi, rax
  call rt_str_eq
  .L143:
  test rax, rax
  je .L144
  .L143x:
  mov rax, 1
  jmp .L145x
  .L144:
  mov rax, [rbp-16]
  mov qword ptr [rbp-456], rax
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-456]
  mov rsi, rax
  call rt_str_eq
  .L145:
  test rax, rax
  je .L146
  .L145x:
  mov rax, 1
  jmp .L147x
  .L146:
  mov rax, [rbp-16]
  mov qword ptr [rbp-472], rax
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-472]
  mov rsi, rax
  call rt_str_eq
  .L147:
  test rax, rax
  je .L148
  .L147x:
  mov rax, 1
  jmp .L149x
  .L148:
  mov rax, [rbp-16]
  mov qword ptr [rbp-488], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-488]
  mov rsi, rax
  call rt_str_eq
  .L149:
  test rax, rax
  je .L150
  .L149x:
  mov rax, 1
  jmp .L151
  .L150:
  mov rax, [rbp-16]
  mov qword ptr [rbp-504], rax
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-504]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L151:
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
  .L152:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isKeyword
  test rax, rax
  je .L153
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
  jmp .L154
  .L153:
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
  .L154:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isTrailingSpaceByte
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isTrailingSpaceByte:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .L155:
  cmp rdi, 32
  jne .L156
  .L155x:
  mov rax, 1
  jmp .L157x
  .L156:
  xor rax, rax
  cmp rdi, 9
  sete al
  .L157:
  test rax, rax
  je .L158
  .L157x:
  mov rax, 1
  jmp .L159
  .L158:
  xor rax, rax
  cmp rdi, 13
  sete al
  .L159:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_trailingBodyLen
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_trailingBodyLen:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L160:
  test r12, r12
  jg .L161
  .L160x:
  mov rax, rbx
  jmp .L162
  .L161:
  test rbx, rbx
  jg .L163
  .L161x:
  mov rax, 0
  jmp .L164
  .L163:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_at
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isTrailingSpaceByte
  test rax, rax
  je .L165
  sub r12, 1
  sub rbx, 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L160
  .L165:
  mov rax, rbx
  .L166:
  .L164:
  .L162:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_trimTrailingSpace
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_trimTrailingSpace:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L167:
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-24], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_trailingBodyLen
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-64]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_substring
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsSliceAt
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsSliceAt:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L168:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov r11, [rbp-16]
  sub rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_substring
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNoNewlineTo
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNoNewlineTo:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L169:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lineCommentEnd
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lineCommentEnd:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  .L170:
  test r12, r12
  jg .L171
  .L170x:
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L171:
  mov r11, rbx
  mov rax, [rbp-24]
  mov rax, [rax]
  mov qword ptr [rbp-56], rax
  mov rdi, r11
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L173
  mov qword ptr [rbp-64], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rbx
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L174
  .L173:
  mov rax, [rbp-24]
  mov r11, rbx
  mov r10, [rax]
  test r11, r11
  jl .L175
  cmp r11, r10
  jge .L175
  movzx rax, byte ptr [rax+r11+8]
  jmp .L176
  .L175:
  mov rax, -1
  .L176:
  mov qword ptr [rbp-80], rax
  mov rax, 10
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L177
  mov qword ptr [rbp-96], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rbx
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L178
  .L177:
  sub r12, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  add rbx, 1
  shl rbx, 1
  sar rbx, 1
  jmp .L170
  .L178:
  .L174:
  .L172:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_skipLineComment
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_skipLineComment:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L179:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-48]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lineCommentEnd
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L180
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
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
  jmp .L181
  .L180:
  cmp qword ptr [rbp-80], 0
  jne .L182
  .L180x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNoNewlineTo
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L183
  .L182:
  call rt_trap_impossible
  .L183:
  .L181:
  mov rsp, rbp
  pop rbp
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
  .L184:
  test r12, r12
  jg .L185
  .L184x:
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L185:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L187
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
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At
  .L187:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-80], rax
  mov rdi, 1
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-88], rax
  test rax, rax
  jge .L189
  sub r12, 1
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-32], rax
  jmp .L184
  .L189:
  mov rax, [rbp-80]
  cmp rax, 123
  jne .L191
  xor rax, rax
  mov r11, [rbp-88]
  cmp r11, 45
  sete al
  jmp .L192
  .L191:
  mov rax, 0
  .L192:
  test rax, rax
  je .L193
  .L192x:
  sub r12, 1
  add rbx, 1
  shl rbx, 1
  sar rbx, 1
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-32], rax
  jmp .L184
  .L193:
  mov rax, [rbp-80]
  cmp rax, 45
  jne .L195
  xor rax, rax
  mov r11, [rbp-88]
  mov qword ptr [rbp-88], 0
  cmp r11, 125
  sete al
  jmp .L196
  .L195:
  mov rax, 0
  .L196:
  test rax, rax
  je .L197
  .L196x:
  cmp rbx, 1
  jne .L199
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
  jmp .L200
  .L199:
  sub r12, 1
  sub rbx, 1
  shl rbx, 1
  sar rbx, 1
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-32], rax
  jmp .L184
  .L200:
  jmp .L198
  .L197:
  sub r12, 1
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-32], rax
  jmp .L184
  .L198:
  .L194:
  .L190:
  .L188:
  .L186:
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
  .L201:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_posLine
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_posCol
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_posLine
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_posCol
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_posOffset
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_posOffset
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
  .L202:
  test rbx, rbx
  jg .L203
  .L202x:
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L203:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L205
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
  jmp .L206
  .L205:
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
  je .L207
  sub rbx, 1
  mov rdi, [rbp-56]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-24], rax
  jmp .L202
  .L207:
  mov rax, [rbp-64]
  test rax, rax
  jge .L209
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
  jmp .L210
  .L209:
  mov rax, [rbp-56]
  cmp rax, 45
  jne .L211
  xor rax, rax
  mov r11, [rbp-64]
  cmp r11, 45
  sete al
  jmp .L212
  .L211:
  mov rax, 0
  .L212:
  test rax, rax
  je .L213
  .L212x:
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
  jne .L215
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
  jmp .L216
  .L215:
  cmp qword ptr [rbp-112], 0
  jne .L217
  .L215x:
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  sub rbx, 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-24], rax
  jmp .L202
  .L217:
  call rt_trap_impossible
  .L218:
  .L216:
  jmp .L214
  .L213:
  mov rax, [rbp-56]
  cmp rax, 123
  jne .L219
  xor rax, rax
  mov r11, [rbp-64]
  mov qword ptr [rbp-64], 0
  cmp r11, 45
  sete al
  jmp .L220
  .L219:
  mov rax, 0
  .L220:
  test rax, rax
  je .L221
  .L220x:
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
  jne .L223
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
  jmp .L224
  .L223:
  cmp qword ptr [rbp-184], 0
  jne .L225
  .L223x:
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  sub rbx, 1
  mov rax, [rbp-216]
  mov qword ptr [rbp-24], rax
  jmp .L202
  .L225:
  call rt_trap_impossible
  .L226:
  .L224:
  jmp .L222
  .L221:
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
  .L222:
  .L214:
  .L210:
  .L208:
  .L206:
  .L204:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_startsWithVunaAt
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_startsWithVunaAt:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L227:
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
  je .L228
  mov rdi, 1
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-40], rax
  mov rax, 117
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_eq_int
  jmp .L229
  .L228:
  mov rax, 0
  .L229:
  test rax, rax
  je .L230
  .L229x:
  mov rdi, 2
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-56], rax
  mov rax, 110
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_eq_int
  jmp .L231
  .L230:
  mov rax, 0
  .L231:
  test rax, rax
  je .L232
  .L231x:
  mov rdi, 3
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-72], rax
  mov rax, 97
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_eq_int
  jmp .L233
  .L232:
  mov rax, 0
  .L233:
  test rax, rax
  je .L234
  .L233x:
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
  .L234:
  mov rax, 0
  .L235:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_internalIdentEnd
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_internalIdentEnd:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  .L236:
  test r12, r12
  jg .L237
  .L236x:
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L237:
  mov r11, rbx
  mov rax, [rbp-24]
  mov rax, [rax]
  mov qword ptr [rbp-56], rax
  mov rdi, r11
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L239
  mov qword ptr [rbp-64], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rbx
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L240
  .L239:
  mov rax, [rbp-24]
  mov r11, rbx
  mov r10, [rax]
  test r11, r11
  jl .L241
  cmp r11, r10
  jge .L241
  movzx rax, byte ptr [rax+r11+8]
  jmp .L242
  .L241:
  mov rax, -1
  .L242:
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isIdentChar
  test rax, rax
  je .L243
  mov rax, 1
  jmp .L244x
  .L243:
  xor rax, rax
  mov r11, [rbp-80]
  cmp r11, 64
  sete al
  .L244:
  test rax, rax
  je .L245
  .L244x:
  sub r12, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  add rbx, 1
  shl rbx, 1
  sar rbx, 1
  jmp .L236
  .L245:
  mov qword ptr [rbp-88], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rbx
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L246:
  .L240:
  .L238:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectInternalIdent
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectInternalIdent:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L247:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-56]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_internalIdentEnd
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L248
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
  jmp .L249
  .L248:
  cmp qword ptr [rbp-88], 0
  jne .L250
  .L248x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsSliceAt
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNoNewlineTo
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L251
  .L250:
  call rt_trap_impossible
  .L251:
  .L249:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_identEnd
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_identEnd:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  .L252:
  test r12, r12
  jg .L253
  .L252x:
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L253:
  mov r11, rbx
  mov rax, [rbp-24]
  mov rax, [rax]
  mov qword ptr [rbp-56], rax
  mov rdi, r11
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L255
  mov qword ptr [rbp-64], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rbx
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L256
  .L255:
  mov rax, [rbp-24]
  mov r11, rbx
  mov r10, [rax]
  test r11, r11
  jl .L257
  cmp r11, r10
  jge .L257
  movzx rax, byte ptr [rax+r11+8]
  jmp .L258
  .L257:
  mov rax, -1
  .L258:
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isIdentChar
  test rax, rax
  je .L259
  sub r12, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  add rbx, 1
  shl rbx, 1
  sar rbx, 1
  jmp .L252
  .L259:
  mov qword ptr [rbp-88], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rbx
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L260:
  .L256:
  .L254:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectIdent
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectIdent:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L261:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-56]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_identEnd
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L262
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
  jmp .L263
  .L262:
  cmp qword ptr [rbp-88], 0
  jne .L264
  .L262x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsSliceAt
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNoNewlineTo
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L265
  .L264:
  call rt_trap_impossible
  .L265:
  .L263:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_maxIntLiteral
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_maxIntLiteral:
  mov rax, 4611686018427387903
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_intLiteralEnd
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_intLiteralEnd:
  push rbx
  push r12
  push r13
  push r14
  push r15
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov r15, rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov r14, rcx
  mov r13, r8
  mov r12, r9
  .L266:
  test r15, r15
  jg .L267
  .L266x:
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L267:
  mov r11, rbx
  mov rax, [rbp-24]
  mov rax, [rax]
  mov qword ptr [rbp-80], rax
  mov rdi, r11
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L269
  mov qword ptr [rbp-88], r12
  mov qword ptr [rbp-96], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, r12
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, rbx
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
  jmp .L270
  .L269:
  mov rax, [rbp-24]
  mov r11, rbx
  mov r10, [rax]
  test r11, r11
  jl .L271
  cmp r11, r10
  jge .L271
  movzx rax, byte ptr [rax+r11+8]
  jmp .L272
  .L271:
  mov rax, -1
  .L272:
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isDigit
  test rax, rax
  je .L273
  mov rax, [rbp-128]
  sub rax, 48
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-136], rax
  mov qword ptr [rbp-144], r12
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_maxIntLiteral]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-152], rax
  mov rax, 10
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_div
  mov qword ptr [rbp-168], rax
  mov rdi, r12
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L275
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-176], rax
  mov qword ptr [rbp-184], rbx
  mov rax, r14
  mov r11, rbx
  sub r11, r13
  add rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rax, rbx
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-208], rax
  mov rdi, rax
  mov qword ptr [rbp-208], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-216], rax
  mov rdi, rax
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSpanAt
  mov qword ptr [rbp-224], rax
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At
  .L275:
  sub r15, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  add rbx, 1
  shl rbx, 1
  sar rbx, 1
  imul r12, 10
  mov r11, [rbp-136]
  add r12, r11
  shl r12, 1
  sar r12, 1
  jmp .L266
  .L273:
  mov qword ptr [rbp-248], r12
  mov qword ptr [rbp-256], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rax, r12
  mov rdx, [rbp-264]
  mov qword ptr [rdx], rax
  mov rax, rbx
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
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
  .L274:
  .L270:
  .L268:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectInt
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectInt:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L277:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rcx, [rbp-88]
  mov r8, [rbp-104]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_intLiteralEnd
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L278
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNoNewlineTo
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
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L279
  .L278:
  cmp qword ptr [rbp-136], 1
  jne .L280
  .L278x:
  mov rdx, [rbp-128]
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
  jmp .L281
  .L280:
  call rt_trap_impossible
  .L281:
  .L279:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_digitRunIsFloatAt
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_digitRunIsFloatAt:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  .L282:
  test r12, r12
  jg .L283
  .L282x:
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L283:
  mov r11, rbx
  mov rax, [rbp-24]
  mov rax, [rax]
  mov qword ptr [rbp-56], rax
  mov rdi, r11
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L285
  mov rax, 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L286
  .L285:
  mov rax, [rbp-24]
  mov r11, rbx
  mov r10, [rax]
  test r11, r11
  jl .L287
  cmp r11, r10
  jge .L287
  movzx rax, byte ptr [rax+r11+8]
  jmp .L288
  .L287:
  mov rax, -1
  .L288:
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isDigit
  test rax, rax
  je .L289
  sub r12, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  add rbx, 1
  shl rbx, 1
  sar rbx, 1
  jmp .L282
  .L289:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  cmp rax, 46
  jne .L291
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  call rt_str_at
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isDigit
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
  jmp .L292
  .L291:
  mov rax, 0
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L292:
  .L290:
  .L286:
  .L284:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_digitRunIsFloat
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_digitRunIsFloat:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L293:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_digitRunIsFloatAt
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_fracEnd
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_fracEnd:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  .L294:
  test r12, r12
  jg .L295
  .L294x:
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L295:
  mov r11, rbx
  mov rax, [rbp-24]
  mov rax, [rax]
  mov qword ptr [rbp-56], rax
  mov rdi, r11
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L297
  mov qword ptr [rbp-64], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rbx
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L298
  .L297:
  mov rax, [rbp-24]
  mov r11, rbx
  mov r10, [rax]
  test r11, r11
  jl .L299
  cmp r11, r10
  jge .L299
  movzx rax, byte ptr [rax+r11+8]
  jmp .L300
  .L299:
  mov rax, -1
  .L300:
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isDigit
  test rax, rax
  je .L301
  sub r12, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  add rbx, 1
  shl rbx, 1
  sar rbx, 1
  jmp .L294
  .L301:
  mov qword ptr [rbp-88], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rbx
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L302:
  .L298:
  .L296:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_floatBodyEnd
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_floatBodyEnd:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  .L303:
  test r12, r12
  jg .L304
  .L303x:
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L304:
  mov r11, rbx
  mov rax, [rbp-24]
  mov rax, [rax]
  mov qword ptr [rbp-56], rax
  mov rdi, r11
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L306
  mov qword ptr [rbp-64], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rbx
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L307
  .L306:
  mov rax, [rbp-24]
  mov r11, rbx
  mov r10, [rax]
  test r11, r11
  jl .L308
  cmp r11, r10
  jge .L308
  movzx rax, byte ptr [rax+r11+8]
  jmp .L309
  .L308:
  mov rax, -1
  .L309:
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isDigit
  test rax, rax
  je .L310
  sub r12, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  add rbx, 1
  shl rbx, 1
  sar rbx, 1
  jmp .L303
  .L310:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  cmp rax, 46
  jne .L312
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-96], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_fracEnd
  .L312:
  mov qword ptr [rbp-112], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rbx
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L313:
  .L311:
  .L307:
  .L305:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectFloat
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectFloat:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L314:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-56]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_floatBodyEnd
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L315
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
  jmp .L316
  .L315:
  cmp qword ptr [rbp-88], 0
  jne .L317
  .L315x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsSliceAt
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNoNewlineTo
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L318
  .L317:
  call rt_trap_impossible
  .L318:
  .L316:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_opEnd
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_opEnd:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  .L319:
  test r12, r12
  jg .L320
  .L319x:
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L320:
  mov r11, rbx
  mov rax, [rbp-24]
  mov rax, [rax]
  mov qword ptr [rbp-56], rax
  mov rdi, r11
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L322
  mov qword ptr [rbp-64], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rbx
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L323
  .L322:
  mov rax, [rbp-24]
  mov r11, rbx
  mov r10, [rax]
  test r11, r11
  jl .L324
  cmp r11, r10
  jge .L324
  movzx rax, byte ptr [rax+r11+8]
  jmp .L325
  .L324:
  mov rax, -1
  .L325:
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isOpChar
  test rax, rax
  je .L326
  sub r12, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  add rbx, 1
  shl rbx, 1
  sar rbx, 1
  jmp .L319
  .L326:
  mov qword ptr [rbp-88], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rbx
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L327:
  .L323:
  .L321:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectOp
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectOp:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L328:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-56]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_opEnd
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L329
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
  jmp .L330
  .L329:
  cmp qword ptr [rbp-88], 0
  jne .L331
  .L329x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsSliceAt
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNoNewlineTo
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L332
  .L331:
  call rt_trap_impossible
  .L332:
  .L330:
  mov rsp, rbp
  pop rbp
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
  .L333:
  cmp rbx, 110
  jne .L334
  .L333x:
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
  jmp .L335
  .L334:
  cmp rbx, 116
  jne .L336
  .L334x:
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
  jmp .L337
  .L336:
  cmp rbx, 114
  jne .L338
  .L336x:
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
  jmp .L339
  .L338:
  cmp rbx, 34
  jne .L340
  .L338x:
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
  jmp .L341
  .L340:
  cmp rbx, 92
  jne .L342
  .L340x:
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
  jmp .L343
  .L342:
  cmp rbx, 39
  jne .L344
  .L342x:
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
  jmp .L345
  .L344:
  cmp rbx, 36
  jne .L346
  .L344x:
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
  jmp .L347
  .L346:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L347:
  .L345:
  .L343:
  .L341:
  .L339:
  .L337:
  .L335:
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
  .L348:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L349
  mov rax, [rbp-16]
  jmp .L350
  .L349:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-24], rax
  cmp rax, 10
  jne .L351
  mov rdi, rax
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  .L351:
  mov rax, [rbp-16]
  .L352:
  .L350:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_joinSegments
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_joinSegments:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L353:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_join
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
  .L354:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 5
  jne .L355
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L357
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  jmp .L358
  .L357:
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_34]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L359
  test rbx, rbx
  jle .L361
  mov rax, rbx
  sub rax, 1
  jmp .L362
  .L361:
  mov rax, 0
  .L362:
  jmp .L360
  .L359:
  mov rax, rbx
  .L360:
  .L358:
  jmp .L356
  .L355:
  mov rax, rbx
  .L356:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexerFuelPerChar
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexerFuelPerChar:
  mov rax, 2
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexerFuelSlack
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexerFuelSlack:
  mov rax, 4
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_sourceFuel
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_sourceFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L363:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexerFuelPerChar]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexerFuelSlack]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Budget_x46_linearFuel
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsOffset
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsOffset:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L364:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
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
  .L365:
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
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_posLine
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_posCol
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_posOffset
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsSlice
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsSlice:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L366:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsSliceAt
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectLineBodyGo
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectLineBodyGo:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L367:
  test r12, r12
  jg .L368
  .L367x:
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L368:
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L370
  mov rdi, rbx
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsSlice
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-80], rax
  mov r11, rbx
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  mov rsi, r11
  call rt_eq_int
  test rax, rax
  je .L372
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L373
  .L372:
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos
  .L373:
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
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
  jmp .L371
  .L370:
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-128], rax
  cmp rax, 10
  jne .L374
  mov rdi, rbx
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsSlice
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-152], rax
  mov r11, rbx
  mov rdi, rax
  mov qword ptr [rbp-152], 0
  mov rsi, r11
  call rt_eq_int
  test rax, rax
  je .L376
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L377
  .L376:
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos
  .L377:
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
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
  jmp .L375
  .L374:
  sub r12, 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-48], rax
  jmp .L367
  .L375:
  .L371:
  .L369:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectLineBody
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectLineBody:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .p2align 4
  .L378:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, rcx
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectLineBodyGo
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectBlockBody
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectBlockBody:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov r12, rsi
  mov qword ptr [rbp-32], rdx
  mov rbx, rcx
  .L379:
  test r13, r13
  jg .L380
  .L379x:
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L380:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L382
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSpanAt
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
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At
  .L382:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-88], rax
  mov rdi, 1
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-96], rax
  test rax, rax
  jge .L384
  sub r13, 1
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-32], rax
  jmp .L379
  .L384:
  mov rax, [rbp-88]
  cmp rax, 123
  jne .L386
  xor rax, rax
  mov r11, [rbp-96]
  cmp r11, 45
  sete al
  jmp .L387
  .L386:
  mov rax, 0
  .L387:
  test rax, rax
  je .L388
  .L387x:
  sub r13, 1
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-32], rax
  add rbx, 1
  shl rbx, 1
  sar rbx, 1
  jmp .L379
  .L388:
  mov rax, [rbp-88]
  cmp rax, 45
  jne .L390
  xor rax, rax
  mov r11, [rbp-96]
  mov qword ptr [rbp-96], 0
  cmp r11, 125
  sete al
  jmp .L391
  .L390:
  mov rax, 0
  .L391:
  test rax, rax
  je .L392
  .L391x:
  cmp rbx, 1
  jne .L394
  mov rdi, r12
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsSlice
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos2
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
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
  jmp .L395
  .L394:
  sub r13, 1
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-32], rax
  sub rbx, 1
  shl rbx, 1
  sar rbx, 1
  jmp .L379
  .L395:
  jmp .L393
  .L392:
  sub r13, 1
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-32], rax
  jmp .L379
  .L393:
  .L389:
  .L385:
  .L383:
  .L381:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_skipTriviaCommentsGo
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_skipTriviaCommentsGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 576
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L396:
  test rbx, rbx
  jg .L397
  .L396x:
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L397:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L399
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
  jmp .L400
  .L399:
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
  je .L401
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-32], rax
  jmp .L396
  .L401:
  mov rax, [rbp-96]
  test rax, rax
  jge .L403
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
  jmp .L404
  .L403:
  mov rax, [rbp-88]
  cmp rax, 45
  jne .L405
  xor rax, rax
  mov r11, [rbp-96]
  cmp r11, 45
  sete al
  jmp .L406
  .L405:
  mov rax, 0
  .L406:
  test rax, rax
  je .L407
  .L406x:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-152], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos2
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov rdx, [rbp-176]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectLineBody
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 0
  jne .L409
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-224]
  mov rax, [rdx+16]
  mov qword ptr [rbp-248], rax
  sub rbx, 1
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-264], rdx
  mov rdi, [rbp-232]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_trimTrailingSpace
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-248]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_commentSpanOf
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-296], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  mov qword ptr [rbp-24], rdx
  mov rax, [rbp-240]
  mov qword ptr [rbp-32], rax
  jmp .L396
  .L409:
  cmp qword ptr [rbp-208], 1
  jne .L411
  .L409x:
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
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
  jmp .L412
  .L411:
  call rt_trap_impossible
  .L412:
  .L410:
  jmp .L408
  .L407:
  mov rax, [rbp-88]
  cmp rax, 123
  jne .L413
  xor rax, rax
  mov r11, [rbp-96]
  mov qword ptr [rbp-96], 0
  cmp r11, 45
  sete al
  jmp .L414
  .L413:
  mov rax, 0
  .L414:
  test rax, rax
  je .L415
  .L414x:
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-344], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-344]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-368], rax
  mov rax, 1
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-352]
  mov rsi, [rbp-360]
  mov rdx, [rbp-368]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectBlockBody
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-400], rax
  cmp qword ptr [rbp-400], 0
  jne .L417
  mov rdx, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-416]
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-416]
  mov rax, [rdx+16]
  mov qword ptr [rbp-440], rax
  sub rbx, 1
  call rt_alloc16
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-456], rdx
  mov rax, [rbp-424]
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-440]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_commentSpanOf
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-480]
  mov qword ptr [rdx], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-488], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-488]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  mov rax, [rbp-432]
  mov qword ptr [rbp-32], rax
  jmp .L396
  .L417:
  cmp qword ptr [rbp-400], 1
  jne .L419
  .L417x:
  mov rdx, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rax, [rdx+8]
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
  jmp .L420
  .L419:
  call rt_trap_impossible
  .L420:
  .L418:
  jmp .L416
  .L415:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-544], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-560], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L416:
  .L408:
  .L404:
  .L402:
  .L400:
  .L398:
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
  .L421:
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
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_scanTextEscapedGo
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_scanTextEscapedGo:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 576
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov r12, rsi
  mov qword ptr [rbp-32], rdx
  mov rbx, rcx
  mov qword ptr [rbp-48], r8
  .L422:
  test r13, r13
  jg .L423
  .L422x:
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L423:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L425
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
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At
  .L425:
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
  jne .L427
  xor rax, rax
  mov r11, [rbp-104]
  cmp r11, 123
  sete al
  jmp .L428
  .L427:
  mov rax, 0
  .L428:
  test rax, rax
  je .L429
  .L428x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-128], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsSlice
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_joinSegments
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  jmp .L430
  .L429:
  mov rax, [rbp-96]
  cmp rax, 92
  jne .L431
  mov rax, [rbp-104]
  test rax, rax
  jge .L433
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSpanAt
  mov qword ptr [rbp-200], rax
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At
  .L433:
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_decodeEscape
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 0
  jne .L435
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSpanAt
  mov qword ptr [rbp-240], rax
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At
  .L435:
  cmp qword ptr [rbp-232], 1
  jne .L437
  .L435x:
  mov rdx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  sub r13, 1
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-288], rax
  mov rax, 2
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-304], rax
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-320], rdx
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-336], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-344], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-352]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsSlice
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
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
  mov rax, [rbp-344]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-392]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-272]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-280]
  mov rbx, rax
  jmp .L422
  .L437:
  call rt_trap_impossible
  .L438:
  .L436:
  .L434:
  jmp .L432
  .L431:
  mov rax, [rbp-96]
  cmp rax, 34
  jne .L439
  test r12, r12
  je .L441
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  cmp rax, 34
  jne .L443
  xor rax, rax
  mov r11, [rbp-112]
  mov qword ptr [rbp-112], 0
  cmp r11, 34
  sete al
  jmp .L444
  .L443:
  mov rax, 0
  .L444:
  test rax, rax
  je .L445
  .L444x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-408], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-416]
  mov rsi, rax
  mov qword ptr [rbp-424], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsSlice
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rsi, rax
  mov qword ptr [rbp-432], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_joinSegments
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-472], 0
  jmp .L446
  .L445:
  sub r13, 1
  mov rdi, [rbp-96]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L422
  .L446:
  jmp .L442
  .L441:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-480], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-488]
  mov rsi, rax
  mov qword ptr [rbp-496], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsSlice
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rsi, rax
  mov qword ptr [rbp-504], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_joinSegments
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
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
  .L442:
  jmp .L440
  .L439:
  mov rdi, r12
  call vuna_Base_x46_Data_x46_Bool_x46_not
  test rax, rax
  je .L447
  xor rax, rax
  mov r11, [rbp-96]
  cmp r11, 10
  sete al
  jmp .L448
  .L447:
  mov rax, 0
  .L448:
  test rax, rax
  je .L449
  .L448x:
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSpanAt
  mov qword ptr [rbp-552], rax
  call rt_alloc16
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At
  .L449:
  sub r13, 1
  mov rdi, [rbp-96]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L422
  .L440:
  .L432:
  .L430:
  .L426:
  .L424:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_scanTextEscaped
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_scanTextEscaped:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L451:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-88], rax
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rcx, [rbp-80]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_scanTextEscapedGo
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_scanTextRun
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_scanTextRun:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov r12, rsi
  mov qword ptr [rbp-32], rdx
  mov rbx, rcx
  .L452:
  test r13, r13
  jg .L453
  .L452x:
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L453:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L455
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSpanAt
  mov qword ptr [rbp-64], rax
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At
  .L455:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-88], rax
  mov rdi, 1
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-96], rax
  mov rdi, 2
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-88]
  cmp rax, 36
  jne .L457
  xor rax, rax
  mov r11, [rbp-96]
  cmp r11, 123
  sete al
  jmp .L458
  .L457:
  mov rax, 0
  .L458:
  test rax, rax
  je .L459
  .L458x:
  mov rdi, rbx
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsSlice
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  jmp .L460
  .L459:
  mov rax, [rbp-88]
  cmp rax, 92
  jne .L461
  mov rax, [rbp-96]
  test rax, rax
  jge .L463
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSpanAt
  mov qword ptr [rbp-160], rax
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At
  .L463:
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_decodeEscape
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 0
  jne .L465
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSpanAt
  mov qword ptr [rbp-200], rax
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At
  .L465:
  cmp qword ptr [rbp-192], 1
  jne .L467
  .L465x:
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+8]
  mov rax, r13
  sub rax, 1
  mov qword ptr [rbp-232], rax
  mov qword ptr [rbp-240], r12
  mov rax, [rbp-32]
  mov qword ptr [rbp-248], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-256], rax
  mov rdi, rbx
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsSlice
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-232]
  mov rsi, r12
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rcx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_scanTextEscaped
  .L467:
  call rt_trap_impossible
  .L468:
  .L466:
  .L464:
  jmp .L462
  .L461:
  mov rax, [rbp-88]
  cmp rax, 34
  jne .L469
  test r12, r12
  je .L471
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  cmp rax, 34
  jne .L473
  xor rax, rax
  mov r11, [rbp-104]
  mov qword ptr [rbp-104], 0
  cmp r11, 34
  sete al
  jmp .L474
  .L473:
  mov rax, 0
  .L474:
  test rax, rax
  je .L475
  .L474x:
  mov rdi, rbx
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsSlice
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  jmp .L476
  .L475:
  sub r13, 1
  mov rdi, [rbp-88]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-32], rax
  jmp .L452
  .L476:
  jmp .L472
  .L471:
  mov rdi, rbx
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsSlice
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L472:
  jmp .L470
  .L469:
  mov rdi, r12
  call vuna_Base_x46_Data_x46_Bool_x46_not
  test rax, rax
  je .L477
  xor rax, rax
  mov r11, [rbp-88]
  cmp r11, 10
  sete al
  jmp .L478
  .L477:
  mov rax, 0
  .L478:
  test rax, rax
  je .L479
  .L478x:
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSpanAt
  mov qword ptr [rbp-352], rax
  call rt_alloc16
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At
  .L479:
  sub r13, 1
  mov rdi, [rbp-88]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-32], rax
  jmp .L452
  .L470:
  .L462:
  .L460:
  .L456:
  .L454:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_scanTemplateText
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_scanTemplateText:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 560
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov r12, rsi
  mov qword ptr [rbp-32], rdx
  mov r13, rcx
  mov qword ptr [rbp-48], r8
  .L481:
  test rbx, rbx
  jg .L482
  .L481x:
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L482:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov r11, r12
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov r10, r13
  mov rdi, [rbp-64]
  mov rsi, r11
  mov rdx, rax
  mov rcx, r10
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_scanTextRun
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L484
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L486
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L487
  .L486:
  mov rax, [rbp-136]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-184], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L487:
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-144]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L488
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-216], rax
  mov rdi, rax
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSpanAt
  mov qword ptr [rbp-224], rax
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At
  .L488:
  mov rdi, [rbp-144]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-248], rax
  mov rax, 36
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L490
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-264], rax
  mov rax, 0
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-144]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-280], rax
  call rt_alloc16
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-264]
  mov rsi, [rbp-272]
  mov rdx, [rbp-280]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexHoleTokens
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  cmp qword ptr [rbp-320], 0
  jne .L492
  mov rdx, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-336]
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-360], rax
  mov rax, 125
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-360]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L494
  mov rdi, [rbp-352]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext
  mov qword ptr [rbp-376], rax
  sub rbx, 1
  mov rax, [rbp-376]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsOffset
  mov r13, rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-400], rdx
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-408], rax
  call rt_alloc32
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-408]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-48], rdx
  jmp .L481
  .L494:
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-424], rax
  mov rdi, rax
  mov qword ptr [rbp-424], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSpanAt
  mov qword ptr [rbp-432], rax
  call rt_alloc16
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At
  .L492:
  cmp qword ptr [rbp-320], 1
  jne .L496
  .L492x:
  mov rdx, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rax, [rdx+8]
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
  jmp .L497
  .L496:
  call rt_trap_impossible
  .L497:
  .L493:
  jmp .L491
  .L490:
  test r12, r12
  je .L498
  .L490x:
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext
  mov qword ptr [rbp-480], rax
  mov rdi, rax
  mov qword ptr [rbp-480], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext2
  jmp .L499
  .L498:
  mov rdi, 34
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  .L499:
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-504], rax
  mov rdi, rax
  mov qword ptr [rbp-488], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx], rax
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
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L491:
  .L489:
  jmp .L485
  .L484:
  cmp qword ptr [rbp-112], 1
  jne .L500
  .L484x:
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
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
  jmp .L501
  .L500:
  call rt_trap_impossible
  .L501:
  .L485:
  .L483:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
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
  .L502:
  test rbx, rbx
  jg .L503
  .L502x:
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L503:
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
  jne .L505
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
  jmp .L506
  .L505:
  cmp qword ptr [rbp-80], 0
  jne .L507
  .L505x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L509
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
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At
  .L509:
  mov rdi, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-152], rax
  mov rax, 125
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L511
  xor rax, rax
  test r12, r12
  sete al
  jmp .L512
  .L511:
  mov rax, 0
  .L512:
  test rax, rax
  je .L513
  .L512x:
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
  jmp .L514
  .L513:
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
  jne .L515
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
  jmp .L502
  .L515:
  cmp qword ptr [rbp-240], 1
  jne .L517
  .L515x:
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
  jmp .L518
  .L517:
  call rt_trap_impossible
  .L518:
  .L516:
  .L514:
  .L510:
  jmp .L508
  .L507:
  call rt_trap_impossible
  .L508:
  .L506:
  .L504:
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
  sub rsp, 1280
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1280], 0
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rbp-1120], 0
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-800], 0
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L519:
  test rbx, rbx
  jg .L520
  .L519x:
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L520:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L522
  lea rax, [rip + .Llit_35]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L522:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  cmp rax, 64
  jne .L524
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_startsWithVunaAt
  jmp .L525
  .L524:
  mov rax, 0
  .L525:
  test rax, rax
  je .L526
  .L525x:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectInternalIdent
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L528
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_classifyIdent
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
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
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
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
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  jmp .L529
  .L528:
  cmp qword ptr [rbp-112], 1
  jne .L530
  .L528x:
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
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
  jmp .L531
  .L530:
  call rt_trap_impossible
  .L531:
  .L529:
  jmp .L527
  .L526:
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isIdentStart
  test rax, rax
  je .L532
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, rax
  mov qword ptr [rbp-256], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectIdent
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  cmp qword ptr [rbp-280], 0
  jne .L534
  mov rdx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_classifyIdent
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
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
  mov rax, rdx
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  jmp .L535
  .L534:
  cmp qword ptr [rbp-280], 1
  jne .L536
  .L534x:
  mov rdx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-400], 0
  jmp .L537
  .L536:
  call rt_trap_impossible
  .L537:
  .L535:
  jmp .L533
  .L532:
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isDigit
  test rax, rax
  je .L538
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  mov rsi, rax
  mov qword ptr [rbp-416], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_digitRunIsFloat
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-440], rax
  cmp qword ptr [rbp-440], 0
  jne .L540
  mov rdx, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rax, [rdx+8]
  test rax, rax
  je .L542
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-456]
  mov rsi, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, rax
  mov qword ptr [rbp-472], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectFloat
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-496], rax
  cmp qword ptr [rbp-496], 0
  jne .L544
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-536], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-560], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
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
  mov qword ptr [rbp-608], 0
  jmp .L545
  .L544:
  cmp qword ptr [rbp-496], 1
  jne .L546
  .L544x:
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-624], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rdx, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-632], 0
  jmp .L547
  .L546:
  call rt_trap_impossible
  .L547:
  .L545:
  jmp .L543
  .L542:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  sub rax, 48
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-656], rax
  mov rdi, [rbp-640]
  mov rsi, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectInt
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-680], rax
  cmp qword ptr [rbp-680], 0
  jne .L548
  mov rdx, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-704], rax
  mov rdx, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-720], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdx, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-744], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov rdx, [rbp-752]
  mov qword ptr [rdx], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rdx, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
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
  mov qword ptr [rbp-784], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rdx, [rbp-792]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-792], 0
  jmp .L549
  .L548:
  cmp qword ptr [rbp-680], 1
  jne .L550
  .L548x:
  mov rdx, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-808], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov rdx, [rbp-816]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-816], 0
  jmp .L551
  .L550:
  call rt_trap_impossible
  .L551:
  .L549:
  .L543:
  jmp .L541
  .L540:
  cmp qword ptr [rbp-440], 1
  jne .L552
  .L540x:
  mov rdx, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-832], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rdx, [rbp-840]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-840], 0
  jmp .L553
  .L552:
  call rt_trap_impossible
  .L553:
  .L541:
  jmp .L539
  .L538:
  mov rax, [rbp-48]
  cmp rax, 34
  jne .L554
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-864], rax
  mov rdi, [rbp-848]
  mov rsi, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexStringToken
  .L554:
  mov rax, [rbp-48]
  cmp rax, 40
  jne .L556
  mov rax, 1
  jmp .L557x
  .L556:
  xor rax, rax
  mov r11, [rbp-48]
  cmp r11, 41
  sete al
  .L557:
  test rax, rax
  je .L558
  .L557x:
  mov rax, 1
  jmp .L559x
  .L558:
  xor rax, rax
  mov r11, [rbp-48]
  cmp r11, 91
  sete al
  .L559:
  test rax, rax
  je .L560
  .L559x:
  mov rax, 1
  jmp .L561x
  .L560:
  xor rax, rax
  mov r11, [rbp-48]
  cmp r11, 93
  sete al
  .L561:
  test rax, rax
  je .L562
  .L561x:
  mov rax, 1
  jmp .L563x
  .L562:
  xor rax, rax
  mov r11, [rbp-48]
  cmp r11, 44
  sete al
  .L563:
  test rax, rax
  je .L564
  .L563x:
  mov rax, 1
  jmp .L565x
  .L564:
  xor rax, rax
  mov r11, [rbp-48]
  cmp r11, 123
  sete al
  .L565:
  test rax, rax
  je .L566
  .L565x:
  mov rax, 1
  jmp .L567x
  .L566:
  xor rax, rax
  mov r11, [rbp-48]
  cmp r11, 125
  sete al
  .L567:
  test rax, rax
  je .L568
  .L567x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-872], rax
  call rt_alloc16
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-888], rax
  call rt_alloc32
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rdx, [rbp-896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov rdx, [rbp-896]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-904], rax
  mov rdi, rax
  mov qword ptr [rbp-904], 0
  call rt_strPack
  mov qword ptr [rbp-912], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov rdx, [rbp-920]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-936], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rdx, [rbp-944]
  mov qword ptr [rdx], rax
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rdx, [rbp-944]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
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
  mov qword ptr [rbp-976], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-984], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rdx, [rbp-984]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-984], 0
  jmp .L569
  .L568:
  mov rax, [rbp-48]
  cmp rax, 96
  jne .L570
  lea rax, [rip + .Llit_36]
  mov qword ptr [rbp-992], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rbp-1008], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1016], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov rdx, [rbp-1024]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-1040], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov rdx, [rbp-1048]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rbp-1056], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov rdx, [rbp-1064]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1064], 0
  jmp .L571
  .L570:
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_isOpChar
  test rax, rax
  je .L572
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1072], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-1088], rax
  mov rdi, [rbp-1072]
  mov rsi, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov rdx, rax
  mov qword ptr [rbp-1088], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_collectOp
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1112], rax
  cmp qword ptr [rbp-1112], 0
  jne .L574
  mov rdx, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1136], rax
  mov rdx, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1144], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rbp-1152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rdx, [rbp-1160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1160], 0
  mov qword ptr [rbp-1168], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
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
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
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
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov rdx, [rbp-1224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1224], 0
  jmp .L575
  .L574:
  cmp qword ptr [rbp-1112], 1
  jne .L576
  .L574x:
  mov rdx, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov rdx, [rbp-1248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1248], 0
  jmp .L577
  .L576:
  call rt_trap_impossible
  .L577:
  .L575:
  jmp .L573
  .L572:
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSpanAt
  mov qword ptr [rbp-1256], rax
  call rt_alloc16
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rbp-1272], rax
  mov rdi, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At
  .L573:
  .L571:
  .L569:
  .L555:
  .L539:
  .L533:
  .L527:
  .L523:
  .L521:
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
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L578:
  test rbx, rbx
  jg .L579
  .L578x:
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L579:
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
  je .L581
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
  jmp .L582
  .L581:
  mov rax, 0
  .L582:
  test rax, rax
  je .L583
  .L582x:
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_dropOpeningNewline
  mov qword ptr [rbp-88], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-120], rax
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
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
  jne .L585
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rax, 1
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-224], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-208]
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
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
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
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  jmp .L586
  .L585:
  cmp qword ptr [rbp-160], 1
  jne .L587
  .L585x:
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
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
  jmp .L588
  .L587:
  call rt_trap_impossible
  .L588:
  .L586:
  jmp .L584
  .L583:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-328]
  mov rsi, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSingleStringToken
  .L584:
  .L580:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSingleStringToken
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexSingleStringToken:
  push rbp
  mov rbp, rsp
  sub rsp, 624
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L589:
  mov rax, [rbp-16]
  test rax, rax
  jg .L590
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L590:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rcx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov r8, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_scanTemplateText
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L592
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 1
  jne .L594
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 0
  jne .L596
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 0
  jne .L598
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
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
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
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
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  jmp .L599
  .L598:
  mov rax, 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-328], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-312]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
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
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L599:
  jmp .L597
  .L596:
  mov rax, 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-424], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-408]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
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
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L597:
  jmp .L595
  .L594:
  mov rax, 0
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-520], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-504]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-528]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-528]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-544], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rdx, [rbp-576]
  mov qword ptr [rdx], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-584], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L595:
  jmp .L593
  .L592:
  cmp qword ptr [rbp-112], 1
  jne .L600
  .L592x:
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-608], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rdx, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-616], 0
  jmp .L601
  .L600:
  call rt_trap_impossible
  .L601:
  .L593:
  .L591:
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
  .L602:
  test rbx, rbx
  jg .L603
  .L602x:
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L603:
  mov rdi, rbx
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_skipTriviaComments
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L605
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
  je .L607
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
  jmp .L608
  .L607:
  mov rdi, rbx
  mov rsi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexOneToken
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 0
  jne .L609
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
  jmp .L602
  .L609:
  cmp qword ptr [rbp-264], 1
  jne .L611
  .L609x:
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
  jmp .L612
  .L611:
  call rt_trap_impossible
  .L612:
  .L610:
  .L608:
  jmp .L606
  .L605:
  cmp qword ptr [rbp-72], 1
  jne .L613
  .L605x:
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
  jmp .L614
  .L613:
  call rt_trap_impossible
  .L614:
  .L606:
  .L604:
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
  .L615:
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
  jne .L616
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
  jmp .L617
  .L616:
  cmp qword ptr [rbp-96], 1
  jne .L618
  .L616x:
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
  jmp .L619
  .L618:
  call rt_trap_impossible
  .L619:
  .L617:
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
  .L620:
  test rbx, rbx
  jg .L621
  .L620x:
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L621:
  mov rdi, rbx
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_skipTrivia
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L623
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
  jmp .L624
  .L623:
  cmp qword ptr [rbp-56], 0
  jne .L625
  .L623x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L627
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
  jmp .L628
  .L627:
  mov rdi, rbx
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexOneToken
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 0
  jne .L629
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
  jmp .L620
  .L629:
  cmp qword ptr [rbp-200], 1
  jne .L631
  .L629x:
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
  jmp .L632
  .L631:
  call rt_trap_impossible
  .L632:
  .L630:
  .L628:
  jmp .L626
  .L625:
  call rt_trap_impossible
  .L626:
  .L624:
  .L622:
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
  .L633:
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
  jne .L634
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
  jmp .L635
  .L634:
  cmp qword ptr [rbp-72], 0
  jne .L636
  .L634x:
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
  jmp .L637
  .L636:
  call rt_trap_impossible
  .L637:
  .L635:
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
  .L638:
  test rbx, rbx
  jg .L639
  .L638x:
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icFuel
  .L639:
  mov rdi, rbx
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_skipTrivia
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L641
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
  jmp .L642
  .L641:
  cmp qword ptr [rbp-64], 0
  jne .L643
  .L641x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L645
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
  jmp .L646
  .L645:
  mov rdi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-144], rax
  mov r11, r12
  mov rdi, rax
  mov rsi, r11
  call rt_ge_int
  test rax, rax
  je .L647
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
  jmp .L648
  .L647:
  mov rdi, rbx
  mov rsi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexOneToken
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 0
  jne .L649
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
  jmp .L638
  .L649:
  cmp qword ptr [rbp-216], 1
  jne .L651
  .L649x:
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
  jmp .L652
  .L651:
  call rt_trap_impossible
  .L652:
  .L650:
  .L648:
  .L646:
  jmp .L644
  .L643:
  call rt_trap_impossible
  .L644:
  .L642:
  .L640:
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
  .L653:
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
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L654:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_sourceFuel
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-40], rdx
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStart
  mov qword ptr [rbp-48], rax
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
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L655:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_sourceFuel
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_charsStart
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Lexer_x46_lexChars
.section .note.GNU-stack,"",@progbits
