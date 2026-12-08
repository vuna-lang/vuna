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
  .quad 4
  .ascii "case"
.Llit_5:
  .quad 2
  .ascii "of"
.Llit_6:
  .quad 3
  .ascii "let"
.Llit_7:
  .quad 2
  .ascii "in"
.Llit_8:
  .quad 2
  .ascii "if"
.Llit_9:
  .quad 4
  .ascii "then"
.Llit_10:
  .quad 4
  .ascii "else"
.Llit_11:
  .quad 5
  .ascii "where"
.Llit_12:
  .quad 6
  .ascii "linear"
.Llit_13:
  .quad 11
  .ascii "transparent"
.Llit_14:
  .quad 6
  .ascii "opaque"
.Llit_15:
  .quad 4
  .ascii "Type"
.Llit_16:
  .quad 6
  .ascii "import"
.Llit_17:
  .quad 6
  .ascii "module"
.Llit_18:
  .quad 9
  .ascii "qualified"
.Llit_19:
  .quad 2
  .ascii "as"
.Llit_20:
  .quad 6
  .ascii "record"
.Llit_21:
  .quad 5
  .ascii "class"
.Llit_22:
  .quad 8
  .ascii "instance"
.Llit_23:
  .quad 8
  .ascii "deriving"
.Llit_24:
  .quad 5
  .ascii "macro"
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
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsStart
vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsStart:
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
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPos
vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPos:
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
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsEmpty
vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsEmpty:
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
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeek
vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeek:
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
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeekAt
vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeekAt:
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
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsStep
vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsStep:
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
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsNext
vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsNext:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L8:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsStep
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsNext2
vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsNext2:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L9:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsNext
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsNext
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_posWithEnd
vuna_Vunac_x46_Frontend_x46_Lexer_x46_posWithEnd:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L10:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_posLine
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_posCol
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_posOffset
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
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexSpanAt
vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexSpanAt:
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
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_advanceChar
vuna_Vunac_x46_Frontend_x46_Lexer_x46_advanceChar:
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
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPos2
vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPos2:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L15:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Lexer_x46_advanceChar
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_isUpperChar
vuna_Vunac_x46_Frontend_x46_Lexer_x46_isUpperChar:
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
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_isLowerChar
vuna_Vunac_x46_Frontend_x46_Lexer_x46_isLowerChar:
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
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_isIdentStart
vuna_Vunac_x46_Frontend_x46_Lexer_x46_isIdentStart:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  .L22:
  mov rdi, rbx
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_isUpperChar
  test rax, rax
  je .L23
  mov rax, 1
  jmp .L24x
  .L23:
  mov rdi, rbx
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_isLowerChar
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
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_isDigit
vuna_Vunac_x46_Frontend_x46_Lexer_x46_isDigit:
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
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_isIdentChar
vuna_Vunac_x46_Frontend_x46_Lexer_x46_isIdentChar:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  .L30:
  mov rdi, rbx
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_isIdentStart
  test rax, rax
  je .L31
  mov rax, 1
  jmp .L32x
  .L31:
  mov rdi, rbx
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_isDigit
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
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_isSpace
vuna_Vunac_x46_Frontend_x46_Lexer_x46_isSpace:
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
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_isOpChar
vuna_Vunac_x46_Frontend_x46_Lexer_x46_isOpChar:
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
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_allOpChars
vuna_Vunac_x46_Frontend_x46_Lexer_x46_allOpChars:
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
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_isOpChar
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
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_isSymbolName
vuna_Vunac_x46_Frontend_x46_Lexer_x46_isSymbolName:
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
  jmp vuna_Vunac_x46_Frontend_x46_Lexer_x46_allOpChars
  .L89:
  mov rax, 0
  .L90:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_isKeyword
vuna_Vunac_x46_Frontend_x46_Lexer_x46_isKeyword:
  push rbp
  mov rbp, rsp
  sub rsp, 496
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
  jmp .L149
  .L148:
  mov rax, [rbp-16]
  mov qword ptr [rbp-488], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-488]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L149:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_classifyIdent
vuna_Vunac_x46_Frontend_x46_Lexer_x46_classifyIdent:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L150:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_isKeyword
  test rax, rax
  je .L151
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
  jmp .L152
  .L151:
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
  .L152:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_isTrailingSpaceByte
vuna_Vunac_x46_Frontend_x46_Lexer_x46_isTrailingSpaceByte:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .L153:
  cmp rdi, 32
  jne .L154
  .L153x:
  mov rax, 1
  jmp .L155x
  .L154:
  xor rax, rax
  cmp rdi, 9
  sete al
  .L155:
  test rax, rax
  je .L156
  .L155x:
  mov rax, 1
  jmp .L157
  .L156:
  xor rax, rax
  cmp rdi, 13
  sete al
  .L157:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_trailingBodyLen
vuna_Vunac_x46_Frontend_x46_Lexer_x46_trailingBodyLen:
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
  .L158:
  test r12, r12
  jg .L159
  .L158x:
  mov rax, rbx
  jmp .L160
  .L159:
  test rbx, rbx
  jg .L161
  .L159x:
  mov rax, 0
  jmp .L162
  .L161:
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
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_isTrailingSpaceByte
  test rax, rax
  je .L163
  sub r12, 1
  sub rbx, 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L158
  .L163:
  mov rax, rbx
  .L164:
  .L162:
  .L160:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_trimTrailingSpace
vuna_Vunac_x46_Frontend_x46_Lexer_x46_trimTrailingSpace:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L165:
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
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_trailingBodyLen
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-64]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_substring
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsSliceAt
vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsSliceAt:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L166:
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
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsNoNewlineTo
vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsNoNewlineTo:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L167:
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
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_lineCommentEnd
vuna_Vunac_x46_Frontend_x46_Lexer_x46_lineCommentEnd:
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
  .L168:
  test r12, r12
  jg .L169
  .L168x:
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L169:
  mov r11, rbx
  mov rax, [rbp-24]
  mov rax, [rax]
  mov qword ptr [rbp-56], rax
  mov rdi, r11
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L171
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
  jmp .L172
  .L171:
  mov rax, [rbp-24]
  mov r11, rbx
  mov r10, [rax]
  test r11, r11
  jl .L173
  cmp r11, r10
  jge .L173
  movzx rax, byte ptr [rax+r11+8]
  jmp .L174
  .L173:
  mov rax, -1
  .L174:
  mov qword ptr [rbp-80], rax
  mov rax, 10
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L175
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
  jmp .L176
  .L175:
  sub r12, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  add rbx, 1
  shl rbx, 1
  sar rbx, 1
  jmp .L168
  .L176:
  .L172:
  .L170:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_skipLineComment
vuna_Vunac_x46_Frontend_x46_Lexer_x46_skipLineComment:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L177:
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
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_lineCommentEnd
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L178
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
  jmp .L179
  .L178:
  cmp qword ptr [rbp-80], 0
  jne .L180
  .L178x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsNoNewlineTo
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
  jmp .L181
  .L180:
  call rt_trap_impossible
  .L181:
  .L179:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_skipBlockComment
vuna_Vunac_x46_Frontend_x46_Lexer_x46_skipBlockComment:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L182:
  test r12, r12
  jg .L183
  .L182x:
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L183:
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L185
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexSpanAt
  mov qword ptr [rbp-56], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At
  .L185:
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-72], rax
  mov rdi, 1
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-80], rax
  test rax, rax
  jge .L187
  sub r12, 1
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-32], rax
  jmp .L182
  .L187:
  mov rax, [rbp-72]
  cmp rax, 123
  jne .L189
  xor rax, rax
  mov r11, [rbp-80]
  cmp r11, 45
  sete al
  jmp .L190
  .L189:
  mov rax, 0
  .L190:
  test rax, rax
  je .L191
  .L190x:
  sub r12, 1
  add rbx, 1
  shl rbx, 1
  sar rbx, 1
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-32], rax
  jmp .L182
  .L191:
  mov rax, [rbp-72]
  cmp rax, 45
  jne .L193
  xor rax, rax
  mov r11, [rbp-80]
  mov qword ptr [rbp-80], 0
  cmp r11, 125
  sete al
  jmp .L194
  .L193:
  mov rax, 0
  .L194:
  test rax, rax
  je .L195
  .L194x:
  cmp rbx, 1
  jne .L197
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L198
  .L197:
  sub r12, 1
  sub rbx, 1
  shl rbx, 1
  sar rbx, 1
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-32], rax
  jmp .L182
  .L198:
  jmp .L196
  .L195:
  sub r12, 1
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-32], rax
  jmp .L182
  .L196:
  .L192:
  .L188:
  .L186:
  .L184:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_commentSpanOf
vuna_Vunac_x46_Frontend_x46_Lexer_x46_commentSpanOf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L199:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_posLine
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_posCol
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Loc_x46_posLine
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Loc_x46_posCol
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_posOffset
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Loc_x46_posOffset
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
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_skipTrivia
vuna_Vunac_x46_Frontend_x46_Lexer_x46_skipTrivia:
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
  .L200:
  test rbx, rbx
  jg .L201
  .L200x:
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L201:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L203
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
  jmp .L204
  .L203:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-56], rax
  mov rdi, 1
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_isSpace
  test rax, rax
  je .L205
  sub rbx, 1
  mov rdi, [rbp-56]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-24], rax
  jmp .L200
  .L205:
  mov rax, [rbp-64]
  test rax, rax
  jge .L207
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
  jmp .L208
  .L207:
  mov rax, [rbp-56]
  cmp rax, 45
  jne .L209
  xor rax, rax
  mov r11, [rbp-64]
  cmp r11, 45
  sete al
  jmp .L210
  .L209:
  mov rax, 0
  .L210:
  test rax, rax
  je .L211
  .L210x:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_skipLineComment
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L213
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
  jmp .L214
  .L213:
  cmp qword ptr [rbp-112], 0
  jne .L215
  .L213x:
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  sub rbx, 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-24], rax
  jmp .L200
  .L215:
  call rt_trap_impossible
  .L216:
  .L214:
  jmp .L212
  .L211:
  mov rax, [rbp-56]
  cmp rax, 123
  jne .L217
  xor rax, rax
  mov r11, [rbp-64]
  mov qword ptr [rbp-64], 0
  cmp r11, 45
  sete al
  jmp .L218
  .L217:
  mov rax, 0
  .L218:
  test rax, rax
  je .L219
  .L218x:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, 1
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov rdx, rax
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_skipBlockComment
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 1
  jne .L221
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
  jmp .L222
  .L221:
  cmp qword ptr [rbp-184], 0
  jne .L223
  .L221x:
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  sub rbx, 1
  mov rax, [rbp-216]
  mov qword ptr [rbp-24], rax
  jmp .L200
  .L223:
  call rt_trap_impossible
  .L224:
  .L222:
  jmp .L220
  .L219:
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
  .L220:
  .L212:
  .L208:
  .L206:
  .L204:
  .L202:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_startsWithVunaAt
vuna_Vunac_x46_Frontend_x46_Lexer_x46_startsWithVunaAt:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L225:
  mov rdi, 0
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-24], rax
  mov rax, 118
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L226
  mov rdi, 1
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-40], rax
  mov rax, 117
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_eq_int
  jmp .L227
  .L226:
  mov rax, 0
  .L227:
  test rax, rax
  je .L228
  .L227x:
  mov rdi, 2
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-56], rax
  mov rax, 110
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_eq_int
  jmp .L229
  .L228:
  mov rax, 0
  .L229:
  test rax, rax
  je .L230
  .L229x:
  mov rdi, 3
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-72], rax
  mov rax, 97
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_eq_int
  jmp .L231
  .L230:
  mov rax, 0
  .L231:
  test rax, rax
  je .L232
  .L231x:
  mov rdi, 4
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-88], rax
  mov rax, 64
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_eq_int
  .L232:
  mov rax, 0
  .L233:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_internalIdentEnd
vuna_Vunac_x46_Frontend_x46_Lexer_x46_internalIdentEnd:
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
  .L234:
  test r12, r12
  jg .L235
  .L234x:
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L235:
  mov r11, rbx
  mov rax, [rbp-24]
  mov rax, [rax]
  mov qword ptr [rbp-56], rax
  mov rdi, r11
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L237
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
  jmp .L238
  .L237:
  mov rax, [rbp-24]
  mov r11, rbx
  mov r10, [rax]
  test r11, r11
  jl .L239
  cmp r11, r10
  jge .L239
  movzx rax, byte ptr [rax+r11+8]
  jmp .L240
  .L239:
  mov rax, -1
  .L240:
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_isIdentChar
  test rax, rax
  je .L241
  mov rax, 1
  jmp .L242x
  .L241:
  xor rax, rax
  mov r11, [rbp-80]
  cmp r11, 64
  sete al
  .L242:
  test rax, rax
  je .L243
  .L242x:
  sub r12, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  add rbx, 1
  shl rbx, 1
  sar rbx, 1
  jmp .L234
  .L243:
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
  .L244:
  .L238:
  .L236:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_collectInternalIdent
vuna_Vunac_x46_Frontend_x46_Lexer_x46_collectInternalIdent:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L245:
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
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_internalIdentEnd
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L246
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
  jmp .L247
  .L246:
  cmp qword ptr [rbp-88], 0
  jne .L248
  .L246x:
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
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsSliceAt
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsNoNewlineTo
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
  jmp .L249
  .L248:
  call rt_trap_impossible
  .L249:
  .L247:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_identEnd
vuna_Vunac_x46_Frontend_x46_Lexer_x46_identEnd:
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
  .L250:
  test r12, r12
  jg .L251
  .L250x:
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L251:
  mov r11, rbx
  mov rax, [rbp-24]
  mov rax, [rax]
  mov qword ptr [rbp-56], rax
  mov rdi, r11
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L253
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
  jmp .L254
  .L253:
  mov rax, [rbp-24]
  mov r11, rbx
  mov r10, [rax]
  test r11, r11
  jl .L255
  cmp r11, r10
  jge .L255
  movzx rax, byte ptr [rax+r11+8]
  jmp .L256
  .L255:
  mov rax, -1
  .L256:
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_isIdentChar
  test rax, rax
  je .L257
  sub r12, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  add rbx, 1
  shl rbx, 1
  sar rbx, 1
  jmp .L250
  .L257:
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
  .L258:
  .L254:
  .L252:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_collectIdent
vuna_Vunac_x46_Frontend_x46_Lexer_x46_collectIdent:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L259:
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
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_identEnd
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L260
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
  jmp .L261
  .L260:
  cmp qword ptr [rbp-88], 0
  jne .L262
  .L260x:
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
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsSliceAt
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsNoNewlineTo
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
  jmp .L263
  .L262:
  call rt_trap_impossible
  .L263:
  .L261:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_maxIntLiteral
vuna_Vunac_x46_Frontend_x46_Lexer_x46_maxIntLiteral:
  mov rax, 4611686018427387903
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_intLiteralEnd
vuna_Vunac_x46_Frontend_x46_Lexer_x46_intLiteralEnd:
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
  .L264:
  test r15, r15
  jg .L265
  .L264x:
  lea rax, [rip + .Llit_31]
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
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L265:
  mov r11, rbx
  mov rax, [rbp-24]
  mov rax, [rax]
  mov qword ptr [rbp-80], rax
  mov rdi, r11
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L267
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
  jmp .L268
  .L267:
  mov rax, [rbp-24]
  mov r11, rbx
  mov r10, [rax]
  test r11, r11
  jl .L269
  cmp r11, r10
  jge .L269
  movzx rax, byte ptr [rax+r11+8]
  jmp .L270
  .L269:
  mov rax, -1
  .L270:
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_isDigit
  test rax, rax
  je .L271
  mov rax, [rbp-128]
  sub rax, 48
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-136], rax
  mov qword ptr [rbp-144], r12
  mov rdi, [rip + rt_caf_Vunac_x46_Frontend_x46_Lexer_x46_maxIntLiteral]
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
  je .L273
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
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-216], rax
  mov rdi, rax
  mov qword ptr [rbp-216], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexSpanAt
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
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At
  .L273:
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
  jmp .L264
  .L271:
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
  .L272:
  .L268:
  .L266:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_collectInt
vuna_Vunac_x46_Frontend_x46_Lexer_x46_collectInt:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L275:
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
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_intLiteralEnd
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L276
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
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsNoNewlineTo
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
  jmp .L277
  .L276:
  cmp qword ptr [rbp-136], 1
  jne .L278
  .L276x:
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
  jmp .L279
  .L278:
  call rt_trap_impossible
  .L279:
  .L277:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_digitRunIsFloatAt
vuna_Vunac_x46_Frontend_x46_Lexer_x46_digitRunIsFloatAt:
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
  .L280:
  test r12, r12
  jg .L281
  .L280x:
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L281:
  mov r11, rbx
  mov rax, [rbp-24]
  mov rax, [rax]
  mov qword ptr [rbp-56], rax
  mov rdi, r11
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L283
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
  jmp .L284
  .L283:
  mov rax, [rbp-24]
  mov r11, rbx
  mov r10, [rax]
  test r11, r11
  jl .L285
  cmp r11, r10
  jge .L285
  movzx rax, byte ptr [rax+r11+8]
  jmp .L286
  .L285:
  mov rax, -1
  .L286:
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_isDigit
  test rax, rax
  je .L287
  sub r12, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  add rbx, 1
  shl rbx, 1
  sar rbx, 1
  jmp .L280
  .L287:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  cmp rax, 46
  jne .L289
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
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_isDigit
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
  jmp .L290
  .L289:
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
  .L290:
  .L288:
  .L284:
  .L282:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_digitRunIsFloat
vuna_Vunac_x46_Frontend_x46_Lexer_x46_digitRunIsFloat:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L291:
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
  jmp vuna_Vunac_x46_Frontend_x46_Lexer_x46_digitRunIsFloatAt
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_fracEnd
vuna_Vunac_x46_Frontend_x46_Lexer_x46_fracEnd:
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
  .L292:
  test r12, r12
  jg .L293
  .L292x:
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L293:
  mov r11, rbx
  mov rax, [rbp-24]
  mov rax, [rax]
  mov qword ptr [rbp-56], rax
  mov rdi, r11
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L295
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
  jmp .L296
  .L295:
  mov rax, [rbp-24]
  mov r11, rbx
  mov r10, [rax]
  test r11, r11
  jl .L297
  cmp r11, r10
  jge .L297
  movzx rax, byte ptr [rax+r11+8]
  jmp .L298
  .L297:
  mov rax, -1
  .L298:
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_isDigit
  test rax, rax
  je .L299
  sub r12, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  add rbx, 1
  shl rbx, 1
  sar rbx, 1
  jmp .L292
  .L299:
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
  .L300:
  .L296:
  .L294:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_floatBodyEnd
vuna_Vunac_x46_Frontend_x46_Lexer_x46_floatBodyEnd:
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
  .L301:
  test r12, r12
  jg .L302
  .L301x:
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L302:
  mov r11, rbx
  mov rax, [rbp-24]
  mov rax, [rax]
  mov qword ptr [rbp-56], rax
  mov rdi, r11
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L304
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
  jmp .L305
  .L304:
  mov rax, [rbp-24]
  mov r11, rbx
  mov r10, [rax]
  test r11, r11
  jl .L306
  cmp r11, r10
  jge .L306
  movzx rax, byte ptr [rax+r11+8]
  jmp .L307
  .L306:
  mov rax, -1
  .L307:
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_isDigit
  test rax, rax
  je .L308
  sub r12, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  add rbx, 1
  shl rbx, 1
  sar rbx, 1
  jmp .L301
  .L308:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  cmp rax, 46
  jne .L310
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
  jmp vuna_Vunac_x46_Frontend_x46_Lexer_x46_fracEnd
  .L310:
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
  .L311:
  .L309:
  .L305:
  .L303:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_collectFloat
vuna_Vunac_x46_Frontend_x46_Lexer_x46_collectFloat:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L312:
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
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_floatBodyEnd
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L313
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
  jmp .L314
  .L313:
  cmp qword ptr [rbp-88], 0
  jne .L315
  .L313x:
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
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsSliceAt
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsNoNewlineTo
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
  jmp .L316
  .L315:
  call rt_trap_impossible
  .L316:
  .L314:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_opEnd
vuna_Vunac_x46_Frontend_x46_Lexer_x46_opEnd:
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
  .L317:
  test r12, r12
  jg .L318
  .L317x:
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L318:
  mov r11, rbx
  mov rax, [rbp-24]
  mov rax, [rax]
  mov qword ptr [rbp-56], rax
  mov rdi, r11
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L320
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
  jmp .L321
  .L320:
  mov rax, [rbp-24]
  mov r11, rbx
  mov r10, [rax]
  test r11, r11
  jl .L322
  cmp r11, r10
  jge .L322
  movzx rax, byte ptr [rax+r11+8]
  jmp .L323
  .L322:
  mov rax, -1
  .L323:
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_isOpChar
  test rax, rax
  je .L324
  sub r12, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  add rbx, 1
  shl rbx, 1
  sar rbx, 1
  jmp .L317
  .L324:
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
  .L325:
  .L321:
  .L319:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_collectOp
vuna_Vunac_x46_Frontend_x46_Lexer_x46_collectOp:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L326:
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
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_opEnd
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L327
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
  jmp .L328
  .L327:
  cmp qword ptr [rbp-88], 0
  jne .L329
  .L327x:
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
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsSliceAt
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsNoNewlineTo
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
  jmp .L330
  .L329:
  call rt_trap_impossible
  .L330:
  .L328:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_decodeEscape
vuna_Vunac_x46_Frontend_x46_Lexer_x46_decodeEscape:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  .L331:
  cmp rbx, 110
  jne .L332
  .L331x:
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
  jmp .L333
  .L332:
  cmp rbx, 116
  jne .L334
  .L332x:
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
  jmp .L335
  .L334:
  cmp rbx, 114
  jne .L336
  .L334x:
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
  jmp .L337
  .L336:
  cmp rbx, 34
  jne .L338
  .L336x:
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
  jmp .L339
  .L338:
  cmp rbx, 92
  jne .L340
  .L338x:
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
  jmp .L341
  .L340:
  cmp rbx, 39
  jne .L342
  .L340x:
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
  jmp .L343
  .L342:
  cmp rbx, 36
  jne .L344
  .L342x:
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
  jmp .L345
  .L344:
  lea rax, [rip + rt_zero_ctor]
  .L345:
  .L343:
  .L341:
  .L339:
  .L337:
  .L335:
  .L333:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_dropOpeningNewline
vuna_Vunac_x46_Frontend_x46_Lexer_x46_dropOpeningNewline:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L346:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L347
  mov rax, [rbp-16]
  jmp .L348
  .L347:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-24], rax
  cmp rax, 10
  jne .L349
  mov rdi, rax
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsStep
  .L349:
  mov rax, [rbp-16]
  .L350:
  .L348:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_joinSegments
vuna_Vunac_x46_Frontend_x46_Lexer_x46_joinSegments:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L351:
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
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_depthAfter
vuna_Vunac_x46_Frontend_x46_Lexer_x46_depthAfter:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L352:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 5
  jne .L353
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
  je .L355
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  jmp .L356
  .L355:
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L357
  test rbx, rbx
  jle .L359
  mov rax, rbx
  sub rax, 1
  jmp .L360
  .L359:
  mov rax, 0
  .L360:
  jmp .L358
  .L357:
  mov rax, rbx
  .L358:
  .L356:
  jmp .L354
  .L353:
  mov rax, rbx
  .L354:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexerFuelPerChar
vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexerFuelPerChar:
  mov rax, 2
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexerFuelSlack
vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexerFuelSlack:
  mov rax, 4
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_sourceFuel
vuna_Vunac_x46_Frontend_x46_Lexer_x46_sourceFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L361:
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Lexer_x46_lexerFuelPerChar]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Lexer_x46_lexerFuelSlack]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Budget_x46_linearFuel
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsOffset
vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsOffset:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L362:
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
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_setTokEnd
vuna_Vunac_x46_Frontend_x46_Lexer_x46_setTokEnd:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L363:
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
  call vuna_Vunac_x46_Base_x46_Loc_x46_posLine
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Base_x46_Loc_x46_posCol
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Base_x46_Loc_x46_posOffset
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsOffset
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
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsSlice
vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsSlice:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L364:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsOffset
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
  jmp vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsSliceAt
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_collectLineBodyGo
vuna_Vunac_x46_Frontend_x46_Lexer_x46_collectLineBodyGo:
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
  .L365:
  test r12, r12
  jg .L366
  .L365x:
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L366:
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L368
  mov rdi, rbx
  mov rsi, [rbp-48]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsSlice
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-80], rax
  mov r11, rbx
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  mov rsi, r11
  call rt_eq_int
  test rax, rax
  je .L370
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L371
  .L370:
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPos
  .L371:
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
  jmp .L369
  .L368:
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-128], rax
  cmp rax, 10
  jne .L372
  mov rdi, rbx
  mov rsi, [rbp-48]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsSlice
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-152], rax
  mov r11, rbx
  mov rdi, rax
  mov qword ptr [rbp-152], 0
  mov rsi, r11
  call rt_eq_int
  test rax, rax
  je .L374
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L375
  .L374:
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPos
  .L375:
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
  jmp .L373
  .L372:
  sub r12, 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-48], rax
  jmp .L365
  .L373:
  .L369:
  .L367:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_collectLineBody
vuna_Vunac_x46_Frontend_x46_Lexer_x46_collectLineBody:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .p2align 4
  .L376:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, rcx
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Lexer_x46_collectLineBodyGo
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_collectBlockBody
vuna_Vunac_x46_Frontend_x46_Lexer_x46_collectBlockBody:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov r12, rsi
  mov qword ptr [rbp-32], rdx
  mov rbx, rcx
  .L377:
  test r13, r13
  jg .L378
  .L377x:
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L378:
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L380
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexSpanAt
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At
  .L380:
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-80], rax
  mov rdi, 1
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-88], rax
  test rax, rax
  jge .L382
  sub r13, 1
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-32], rax
  jmp .L377
  .L382:
  mov rax, [rbp-80]
  cmp rax, 123
  jne .L384
  xor rax, rax
  mov r11, [rbp-88]
  cmp r11, 45
  sete al
  jmp .L385
  .L384:
  mov rax, 0
  .L385:
  test rax, rax
  je .L386
  .L385x:
  sub r13, 1
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-32], rax
  add rbx, 1
  shl rbx, 1
  sar rbx, 1
  jmp .L377
  .L386:
  mov rax, [rbp-80]
  cmp rax, 45
  jne .L388
  xor rax, rax
  mov r11, [rbp-88]
  mov qword ptr [rbp-88], 0
  cmp r11, 125
  sete al
  jmp .L389
  .L388:
  mov rax, 0
  .L389:
  test rax, rax
  je .L390
  .L389x:
  cmp rbx, 1
  jne .L392
  mov rdi, r12
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsSlice
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPos2
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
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
  jmp .L393
  .L392:
  sub r13, 1
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-32], rax
  sub rbx, 1
  shl rbx, 1
  sar rbx, 1
  jmp .L377
  .L393:
  jmp .L391
  .L390:
  sub r13, 1
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-32], rax
  jmp .L377
  .L391:
  .L387:
  .L383:
  .L381:
  .L379:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_skipTriviaCommentsGo
vuna_Vunac_x46_Frontend_x46_Lexer_x46_skipTriviaCommentsGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 560
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L394:
  test rbx, rbx
  jg .L395
  .L394x:
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L395:
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L397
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
  jmp .L398
  .L397:
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-88], rax
  mov rdi, 1
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_isSpace
  test rax, rax
  je .L399
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-32], rax
  jmp .L394
  .L399:
  mov rax, [rbp-96]
  test rax, rax
  jge .L401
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
  jmp .L402
  .L401:
  mov rax, [rbp-88]
  cmp rax, 45
  jne .L403
  xor rax, rax
  mov r11, [rbp-96]
  cmp r11, 45
  sete al
  jmp .L404
  .L403:
  mov rax, 0
  .L404:
  test rax, rax
  je .L405
  .L404x:
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-152], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPos2
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov rdx, [rbp-176]
  mov rcx, rax
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_collectLineBody
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 0
  jne .L407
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
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-232]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_trimTrailingSpace
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-248]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_commentSpanOf
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-280]
  mov qword ptr [rdx], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-288], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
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
  mov qword ptr [rbp-24], rdx
  mov rax, [rbp-240]
  mov qword ptr [rbp-32], rax
  jmp .L394
  .L407:
  cmp qword ptr [rbp-208], 1
  jne .L409
  .L407x:
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-328], 0
  jmp .L410
  .L409:
  call rt_trap_impossible
  .L410:
  .L408:
  jmp .L406
  .L405:
  mov rax, [rbp-88]
  cmp rax, 123
  jne .L411
  xor rax, rax
  mov r11, [rbp-96]
  mov qword ptr [rbp-96], 0
  cmp r11, 45
  sete al
  jmp .L412
  .L411:
  mov rax, 0
  .L412:
  test rax, rax
  je .L413
  .L412x:
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-336], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-336]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-360], rax
  mov rax, 1
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-344]
  mov rsi, [rbp-352]
  mov rdx, [rbp-360]
  mov rcx, rax
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_collectBlockBody
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-392], rax
  cmp qword ptr [rbp-392], 0
  jne .L415
  mov rdx, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-408]
  mov rax, [rdx+8]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-408]
  mov rax, [rdx+16]
  mov qword ptr [rbp-432], rax
  sub rbx, 1
  call rt_alloc16
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-448], rdx
  mov rax, [rbp-416]
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, [rbp-432]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_commentSpanOf
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-472]
  mov qword ptr [rdx], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-480], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-488], rax
  call rt_alloc32
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-480]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-488]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  mov rax, [rbp-424]
  mov qword ptr [rbp-32], rax
  jmp .L394
  .L415:
  cmp qword ptr [rbp-392], 1
  jne .L417
  .L415x:
  mov rdx, [rbp-384]
  mov qword ptr [rbp-384], 0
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
  jmp .L418
  .L417:
  call rt_trap_impossible
  .L418:
  .L416:
  jmp .L414
  .L413:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-536], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-544]
  mov qword ptr [rdx], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L414:
  .L406:
  .L402:
  .L400:
  .L398:
  .L396:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_skipTriviaComments
vuna_Vunac_x46_Frontend_x46_Lexer_x46_skipTriviaComments:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L419:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Lexer_x46_skipTriviaCommentsGo
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_scanTextEscapedGo
vuna_Vunac_x46_Frontend_x46_Lexer_x46_scanTextEscapedGo:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 560
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov r12, rsi
  mov qword ptr [rbp-32], rdx
  mov rbx, rcx
  mov qword ptr [rbp-48], r8
  .L420:
  test r13, r13
  jg .L421
  .L420x:
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L421:
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L423
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexSpanAt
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
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At
  .L423:
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-96], rax
  mov rdi, 1
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-104], rax
  mov rdi, 2
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-96]
  cmp rax, 36
  jne .L425
  xor rax, rax
  mov r11, [rbp-104]
  cmp r11, 123
  sete al
  jmp .L426
  .L425:
  mov rax, 0
  .L426:
  test rax, rax
  je .L427
  .L426x:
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
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsSlice
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_joinSegments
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
  jmp .L428
  .L427:
  mov rax, [rbp-96]
  cmp rax, 92
  jne .L429
  mov rax, [rbp-104]
  test rax, rax
  jge .L431
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexSpanAt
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
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At
  .L431:
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_decodeEscape
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 0
  jne .L433
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexSpanAt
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
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At
  .L433:
  cmp qword ptr [rbp-232], 1
  jne .L435
  .L433x:
  mov rdx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  sub r13, 1
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-288], rax
  mov rax, 2
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-304], rax
  lea rax, [rip + rt_zero_ctor]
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
  mov rax, rdx
  mov qword ptr [rbp-328], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-336], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-344]
  mov rsi, rax
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsSlice
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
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
  mov rax, [rbp-336]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-272]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-280]
  mov rbx, rax
  jmp .L420
  .L435:
  call rt_trap_impossible
  .L436:
  .L434:
  .L432:
  jmp .L430
  .L429:
  mov rax, [rbp-96]
  cmp rax, 34
  jne .L437
  test r12, r12
  je .L439
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  cmp rax, 34
  jne .L441
  xor rax, rax
  mov r11, [rbp-112]
  mov qword ptr [rbp-112], 0
  cmp r11, 34
  sete al
  jmp .L442
  .L441:
  mov rax, 0
  .L442:
  test rax, rax
  je .L443
  .L442x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-400], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  mov rsi, rax
  mov qword ptr [rbp-416], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsSlice
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rsi, rax
  mov qword ptr [rbp-424], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_joinSegments
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-464], 0
  jmp .L444
  .L443:
  sub r13, 1
  mov rdi, [rbp-96]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L420
  .L444:
  jmp .L440
  .L439:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-472], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-480]
  mov rsi, rax
  mov qword ptr [rbp-488], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsSlice
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rsi, rax
  mov qword ptr [rbp-496], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_joinSegments
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  .L440:
  jmp .L438
  .L437:
  mov rdi, r12
  call vuna_Core_x46_not
  test rax, rax
  je .L445
  xor rax, rax
  mov r11, [rbp-96]
  cmp r11, 10
  sete al
  jmp .L446
  .L445:
  mov rax, 0
  .L446:
  test rax, rax
  je .L447
  .L446x:
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexSpanAt
  mov qword ptr [rbp-544], rax
  call rt_alloc16
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At
  .L447:
  sub r13, 1
  mov rdi, [rbp-96]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L420
  .L438:
  .L430:
  .L428:
  .L424:
  .L422:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_scanTextEscaped
vuna_Vunac_x46_Frontend_x46_Lexer_x46_scanTextEscaped:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L449:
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
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rcx, [rbp-80]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Lexer_x46_scanTextEscapedGo
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_scanTextRun
vuna_Vunac_x46_Frontend_x46_Lexer_x46_scanTextRun:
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
  .L450:
  test r13, r13
  jg .L451
  .L450x:
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L451:
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L453
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexSpanAt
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
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At
  .L453:
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-88], rax
  mov rdi, 1
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-96], rax
  mov rdi, 2
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-88]
  cmp rax, 36
  jne .L455
  xor rax, rax
  mov r11, [rbp-96]
  cmp r11, 123
  sete al
  jmp .L456
  .L455:
  mov rax, 0
  .L456:
  test rax, rax
  je .L457
  .L456x:
  mov rdi, rbx
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsSlice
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
  jmp .L458
  .L457:
  mov rax, [rbp-88]
  cmp rax, 92
  jne .L459
  mov rax, [rbp-96]
  test rax, rax
  jge .L461
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexSpanAt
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
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At
  .L461:
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_decodeEscape
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 0
  jne .L463
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexSpanAt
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
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At
  .L463:
  cmp qword ptr [rbp-192], 1
  jne .L465
  .L463x:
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
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-256], rax
  mov rdi, rbx
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsSlice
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
  jmp vuna_Vunac_x46_Frontend_x46_Lexer_x46_scanTextEscaped
  .L465:
  call rt_trap_impossible
  .L466:
  .L464:
  .L462:
  jmp .L460
  .L459:
  mov rax, [rbp-88]
  cmp rax, 34
  jne .L467
  test r12, r12
  je .L469
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  cmp rax, 34
  jne .L471
  xor rax, rax
  mov r11, [rbp-104]
  mov qword ptr [rbp-104], 0
  cmp r11, 34
  sete al
  jmp .L472
  .L471:
  mov rax, 0
  .L472:
  test rax, rax
  je .L473
  .L472x:
  mov rdi, rbx
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsSlice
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
  jmp .L474
  .L473:
  sub r13, 1
  mov rdi, [rbp-88]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-32], rax
  jmp .L450
  .L474:
  jmp .L470
  .L469:
  mov rdi, rbx
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsSlice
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
  .L470:
  jmp .L468
  .L467:
  mov rdi, r12
  call vuna_Core_x46_not
  test rax, rax
  je .L475
  xor rax, rax
  mov r11, [rbp-88]
  cmp r11, 10
  sete al
  jmp .L476
  .L475:
  mov rax, 0
  .L476:
  test rax, rax
  je .L477
  .L476x:
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexSpanAt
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
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At
  .L477:
  sub r13, 1
  mov rdi, [rbp-88]
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-32], rax
  jmp .L450
  .L468:
  .L460:
  .L458:
  .L454:
  .L452:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_scanTemplateText
vuna_Vunac_x46_Frontend_x46_Lexer_x46_scanTemplateText:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 560
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-296], 0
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
  .L479:
  test rbx, rbx
  jg .L480
  .L479x:
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L480:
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
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_scanTextRun
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L482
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
  je .L484
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L485
  .L484:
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
  .L485:
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-144]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L486
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-216], rax
  mov rdi, rax
  mov qword ptr [rbp-216], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexSpanAt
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
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At
  .L486:
  mov rdi, [rbp-144]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-248], rax
  mov rax, 36
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L488
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-264], rax
  mov rax, 0
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-144]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-280], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-264]
  mov rsi, [rbp-272]
  mov rdx, [rbp-280]
  mov rcx, rax
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexHoleTokens
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  cmp qword ptr [rbp-312], 0
  jne .L490
  mov rdx, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-328]
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-352], rax
  mov rax, 125
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-352]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L492
  mov rdi, [rbp-344]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsNext
  mov qword ptr [rbp-368], rax
  sub rbx, 1
  mov rax, [rbp-368]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsOffset
  mov r13, rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-376]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-392], rdx
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-48], rdx
  jmp .L479
  .L492:
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-416], rax
  mov rdi, rax
  mov qword ptr [rbp-416], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexSpanAt
  mov qword ptr [rbp-424], rax
  call rt_alloc16
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At
  .L490:
  cmp qword ptr [rbp-312], 1
  jne .L494
  .L490x:
  mov rdx, [rbp-304]
  mov qword ptr [rbp-304], 0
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
  jmp .L495
  .L494:
  call rt_trap_impossible
  .L495:
  .L491:
  jmp .L489
  .L488:
  test r12, r12
  je .L496
  .L488x:
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsNext
  mov qword ptr [rbp-472], rax
  mov rdi, rax
  mov qword ptr [rbp-472], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsNext2
  jmp .L497
  .L496:
  mov rdi, 34
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsStep
  .L497:
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-208]
  mov qword ptr [rbp-208], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-496], rax
  mov rdi, rax
  mov qword ptr [rbp-480], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx], rax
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
  .L489:
  .L487:
  jmp .L483
  .L482:
  cmp qword ptr [rbp-112], 1
  jne .L498
  .L482x:
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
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
  jmp .L499
  .L498:
  call rt_trap_impossible
  .L499:
  .L483:
  .L481:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexHoleTokens
vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexHoleTokens:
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
  .L500:
  test rbx, rbx
  jg .L501
  .L500x:
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L501:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_skipTrivia
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L503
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
  jmp .L504
  .L503:
  cmp qword ptr [rbp-80], 0
  jne .L505
  .L503x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L507
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexSpanAt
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
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At
  .L507:
  mov rdi, [rbp-112]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-152], rax
  mov rax, 125
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L509
  xor rax, rax
  test r12, r12
  sete al
  jmp .L510
  .L509:
  mov rax, 0
  .L510:
  test rax, rax
  je .L511
  .L510x:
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
  jmp .L512
  .L511:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexOneToken
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 0
  jne .L513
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
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_depthAfter
  mov r12, rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsi, [rbp-264]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_setTokEnd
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
  jmp .L500
  .L513:
  cmp qword ptr [rbp-240], 1
  jne .L515
  .L513x:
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
  jmp .L516
  .L515:
  call rt_trap_impossible
  .L516:
  .L514:
  .L512:
  .L508:
  jmp .L506
  .L505:
  call rt_trap_impossible
  .L506:
  .L504:
  .L502:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexOneToken
vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexOneToken:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1264
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1112], 0
  mov qword ptr [rbp-1088], 0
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
  .L517:
  test rbx, rbx
  jg .L518
  .L517x:
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L518:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L520
  lea rax, [rip + .Llit_34]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icInternal
  .L520:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsStep
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  cmp rax, 64
  jne .L522
  mov rdi, [rbp-64]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_startsWithVunaAt
  jmp .L523
  .L522:
  mov rax, 0
  .L523:
  test rax, rax
  je .L524
  .L523x:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_collectInternalIdent
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L526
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
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_classifyIdent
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
  jmp .L527
  .L526:
  cmp qword ptr [rbp-112], 1
  jne .L528
  .L526x:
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
  jmp .L529
  .L528:
  call rt_trap_impossible
  .L529:
  .L527:
  jmp .L525
  .L524:
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_isIdentStart
  test rax, rax
  je .L530
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, rax
  mov qword ptr [rbp-256], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_collectIdent
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  cmp qword ptr [rbp-280], 0
  jne .L532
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
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_classifyIdent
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
  jmp .L533
  .L532:
  cmp qword ptr [rbp-280], 1
  jne .L534
  .L532x:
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
  jmp .L535
  .L534:
  call rt_trap_impossible
  .L535:
  .L533:
  jmp .L531
  .L530:
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_isDigit
  test rax, rax
  je .L536
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  mov rsi, rax
  mov qword ptr [rbp-416], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_digitRunIsFloat
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-440], rax
  cmp qword ptr [rbp-440], 0
  jne .L538
  mov rdx, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rax, [rdx+8]
  test rax, rax
  je .L540
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-456]
  mov rsi, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, rax
  mov qword ptr [rbp-472], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_collectFloat
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-496], rax
  cmp qword ptr [rbp-496], 0
  jne .L542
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
  jmp .L543
  .L542:
  cmp qword ptr [rbp-496], 1
  jne .L544
  .L542x:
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
  jmp .L545
  .L544:
  call rt_trap_impossible
  .L545:
  .L543:
  jmp .L541
  .L540:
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
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_collectInt
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-680], rax
  cmp qword ptr [rbp-680], 0
  jne .L546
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
  jmp .L547
  .L546:
  cmp qword ptr [rbp-680], 1
  jne .L548
  .L546x:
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
  jmp .L549
  .L548:
  call rt_trap_impossible
  .L549:
  .L547:
  .L541:
  jmp .L539
  .L538:
  cmp qword ptr [rbp-440], 1
  jne .L550
  .L538x:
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
  jmp .L551
  .L550:
  call rt_trap_impossible
  .L551:
  .L539:
  jmp .L537
  .L536:
  mov rax, [rbp-48]
  cmp rax, 34
  jne .L552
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
  jmp vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexStringToken
  .L552:
  mov rax, [rbp-48]
  cmp rax, 40
  jne .L554
  mov rax, 1
  jmp .L555x
  .L554:
  xor rax, rax
  mov r11, [rbp-48]
  cmp r11, 41
  sete al
  .L555:
  test rax, rax
  je .L556
  .L555x:
  mov rax, 1
  jmp .L557x
  .L556:
  xor rax, rax
  mov r11, [rbp-48]
  cmp r11, 91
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
  cmp r11, 93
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
  cmp r11, 44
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
  cmp r11, 123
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
  cmp r11, 125
  sete al
  .L565:
  test rax, rax
  je .L566
  .L565x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-872], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-880], rax
  call rt_alloc32
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-896], rax
  mov rdi, rax
  mov qword ptr [rbp-896], 0
  call rt_strPack
  mov qword ptr [rbp-904], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov rdx, [rbp-912]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-928], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rdx, [rbp-936]
  mov qword ptr [rdx], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rdx, [rbp-936]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-936], 0
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-952], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-960], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rdx, [rbp-960]
  mov qword ptr [rdx], rax
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rdx, [rbp-960]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-968], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rdx, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-976], 0
  jmp .L567
  .L566:
  mov rax, [rbp-48]
  cmp rax, 96
  jne .L568
  lea rax, [rip + .Llit_35]
  mov qword ptr [rbp-984], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rdx, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1008], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1016], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rdx, [rbp-1016]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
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
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1056], 0
  jmp .L569
  .L568:
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_isOpChar
  test rax, rax
  je .L570
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1064], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-1072], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-1080], rax
  mov rdi, [rbp-1064]
  mov rsi, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  mov rdx, rax
  mov qword ptr [rbp-1080], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_collectOp
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1104], rax
  cmp qword ptr [rbp-1104], 0
  jne .L572
  mov rdx, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1128], rax
  mov rdx, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1136], rax
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov qword ptr [rbp-1144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1176], rax
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov rdx, [rbp-1176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rbp-1184], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rbp-1192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1200], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov rdx, [rbp-1200]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1216], 0
  jmp .L573
  .L572:
  cmp qword ptr [rbp-1104], 1
  jne .L574
  .L572x:
  mov rdx, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rdx, [rbp-1240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1240], 0
  jmp .L575
  .L574:
  call rt_trap_impossible
  .L575:
  .L573:
  jmp .L571
  .L570:
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexSpanAt
  mov qword ptr [rbp-1248], rax
  call rt_alloc16
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  mov qword ptr [rbp-1256], 0
  mov qword ptr [rbp-1264], rax
  mov rdi, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexErr0At
  .L571:
  .L569:
  .L567:
  .L553:
  .L537:
  .L531:
  .L525:
  .L521:
  .L519:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexStringToken
vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexStringToken:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L576:
  test rbx, rbx
  jg .L577
  .L576x:
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L577:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeek
  mov qword ptr [rbp-48], rax
  mov rax, 34
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L579
  mov rdi, 1
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPeekAt
  mov qword ptr [rbp-64], rax
  mov rax, 34
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  call rt_eq_int
  jmp .L580
  .L579:
  mov rax, 0
  .L580:
  test rax, rax
  je .L581
  .L580x:
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsNext2
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_dropOpeningNewline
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
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-120], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rcx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov r8, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_scanTemplateText
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 0
  jne .L583
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rax, 1
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-216], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-200]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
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
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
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
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  jmp .L584
  .L583:
  cmp qword ptr [rbp-152], 1
  jne .L585
  .L583x:
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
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
  jmp .L586
  .L585:
  call rt_trap_impossible
  .L586:
  .L584:
  jmp .L582
  .L581:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-320]
  mov rsi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexSingleStringToken
  .L582:
  .L578:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexSingleStringToken
vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexSingleStringToken:
  push rbp
  mov rbp, rsp
  sub rsp, 608
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L587:
  mov rax, [rbp-16]
  test rax, rax
  jg .L588
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L588:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov qword ptr [rbp-24], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-72], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rcx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov r8, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_scanTemplateText
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L590
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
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
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L592
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 0
  jne .L594
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 0
  jne .L596
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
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
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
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
  jmp .L597
  .L596:
  mov rax, 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-320], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-304]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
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
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L597:
  jmp .L595
  .L594:
  mov rax, 0
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-416], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-400]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-424]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-472]
  mov qword ptr [rdx], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L595:
  jmp .L593
  .L592:
  mov rax, 0
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-512], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-496]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-536], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-544]
  mov qword ptr [rdx], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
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
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L593:
  jmp .L591
  .L590:
  cmp qword ptr [rbp-104], 1
  jne .L598
  .L590x:
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-600], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-608], 0
  jmp .L599
  .L598:
  call rt_trap_impossible
  .L599:
  .L591:
  .L589:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexCharsWithRev
vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexCharsWithRev:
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
  .L600:
  test rbx, rbx
  jg .L601
  .L600x:
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L601:
  mov rdi, rbx
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_skipTriviaComments
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L603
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
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L605
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-96]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_posWithEnd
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
  jmp .L606
  .L605:
  mov rdi, rbx
  mov rsi, [rbp-96]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexOneToken
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 0
  jne .L607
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
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_setTokEnd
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
  jmp .L600
  .L607:
  cmp qword ptr [rbp-264], 1
  jne .L609
  .L607x:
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
  jmp .L610
  .L609:
  call rt_trap_impossible
  .L610:
  .L608:
  .L606:
  jmp .L604
  .L603:
  cmp qword ptr [rbp-72], 1
  jne .L611
  .L603x:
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
  jmp .L612
  .L611:
  call rt_trap_impossible
  .L612:
  .L604:
  .L602:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexCharsWith
vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexCharsWith:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L613:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, rax
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexCharsWithRev
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L614
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-152], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L615
  .L614:
  cmp qword ptr [rbp-88], 1
  jne .L616
  .L614x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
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
  jmp .L617
  .L616:
  call rt_trap_impossible
  .L617:
  .L615:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexCharsRev
vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexCharsRev:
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
  .L618:
  test rbx, rbx
  jg .L619
  .L618x:
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L619:
  mov rdi, rbx
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_skipTrivia
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L621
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
  jmp .L622
  .L621:
  cmp qword ptr [rbp-56], 0
  jne .L623
  .L621x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L625
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsPos
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_posWithEnd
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
  jmp .L626
  .L625:
  mov rdi, rbx
  mov rsi, [rbp-88]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexOneToken
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 0
  jne .L627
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
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_setTokEnd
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
  jmp .L618
  .L627:
  cmp qword ptr [rbp-200], 1
  jne .L629
  .L627x:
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
  jmp .L630
  .L629:
  call rt_trap_impossible
  .L630:
  .L628:
  .L626:
  jmp .L624
  .L623:
  call rt_trap_impossible
  .L624:
  .L622:
  .L620:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexChars
vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexChars:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L631:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexCharsRev
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L632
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
  jmp .L633
  .L632:
  cmp qword ptr [rbp-64], 0
  jne .L634
  .L632x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L635
  .L634:
  call rt_trap_impossible
  .L635:
  .L633:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexCharsUpToRev
vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexCharsUpToRev:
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
  .L636:
  test rbx, rbx
  jg .L637
  .L636x:
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_icFuel
  .L637:
  mov rdi, rbx
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_skipTrivia
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L639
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
  jmp .L640
  .L639:
  cmp qword ptr [rbp-64], 0
  jne .L641
  .L639x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsEmpty
  test rax, rax
  je .L643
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
  jmp .L644
  .L643:
  mov rdi, [rbp-96]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsOffset
  mov qword ptr [rbp-144], rax
  mov r11, r12
  mov rdi, rax
  mov rsi, r11
  call rt_ge_int
  test rax, rax
  je .L645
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
  jmp .L646
  .L645:
  mov rdi, rbx
  mov rsi, [rbp-96]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexOneToken
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 0
  jne .L647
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
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_setTokEnd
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
  jmp .L636
  .L647:
  cmp qword ptr [rbp-216], 1
  jne .L649
  .L647x:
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
  jmp .L650
  .L649:
  call rt_trap_impossible
  .L650:
  .L648:
  .L646:
  .L644:
  jmp .L642
  .L641:
  call rt_trap_impossible
  .L642:
  .L640:
  .L638:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexCharsUpTo
vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexCharsUpTo:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L651:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexCharsUpToRev
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexSourceWithComments
vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexSourceWithComments:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L652:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_sourceFuel
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsStart
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexCharsWith
.globl vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexSource
vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexSource:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L653:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_sourceFuel
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Lexer_x46_charsStart
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Lexer_x46_lexChars
.section .note.GNU-stack,"",@progbits
