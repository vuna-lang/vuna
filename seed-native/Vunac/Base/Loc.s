.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 27
  .ascii "Vunac.Base.Loc.showSpanLoc\000"
.Llit_1:
  .quad 1
  .ascii ":"
.Llit_2:
  .quad 0
  .ascii ""
.Llit_3:
  .quad 24
  .ascii "Vunac.Base.Loc.dotsRest\000"
.Llit_4:
  .quad 1
  .ascii "."
.Llit_5:
  .quad 24
  .ascii "Vunac.Base.Loc.joinDots\000"
.Llit_6:
  .quad 25
  .ascii "Vunac.Base.Loc.slashRest\000"
.Llit_7:
  .quad 1
  .ascii "/"
.Llit_8:
  .quad 27
  .ascii "Vunac.Base.Loc.joinSlashes\000"
.Llit_9:
  .quad 26
  .ascii "Vunac.Base.Loc.joinArrows\000"
.Llit_10:
  .quad 4
  .ascii " -> "
.Llit_11:
  .quad 24
  .ascii "Vunac.Base.Loc.baseName\000"
.Llit_12:
  .quad 29
  .ascii "Vunac.Base.Loc.dropPastSlash\000"
.Llit_13:
  .quad 33
  .ascii "Vunac.Base.Loc.normalizeSegments\000"
.Llit_14:
  .quad 2
  .ascii ".."
.Llit_15:
  .quad 29
  .ascii "Vunac.Base.Loc.normalizePath\000"
.Llit_16:
  .quad 30
  .ascii "Vunac.Base.Loc.stripRootsPath\000"
.Llit_17:
  .quad 2
  .ascii "./"
.Llit_18:
  .quad 26
  .ascii "Vunac.Base.Loc.prefixLen2\000"
.Llit_19:
  .quad 23
  .ascii "Vunac.Base.Loc.suggest\000"
.Llit_20:
  .quad 15
  .ascii " (did you mean "
.Llit_21:
  .quad 2
  .ascii "?)"
.Llit_22:
  .quad 23
  .ascii "Vunac.Base.Loc.posLine\000"
.Llit_23:
  .quad 22
  .ascii "Vunac.Base.Loc.posCol\000"
.Llit_24:
  .quad 25
  .ascii "Vunac.Base.Loc.posOffset\000"
.Llit_25:
  .quad 28
  .ascii "Vunac.Base.Loc.posEndOffset\000"
.Llit_26:
  .quad 24
  .ascii "Vunac.Base.Loc.spanFile\000"
.Llit_27:
  .quad 29
  .ascii "Vunac.Base.Loc.spanStartLine\000"
.Llit_28:
  .quad 27
  .ascii "Vunac.Base.Loc.isSpanEmpty\000"
.Llit_29:
  .quad 28
  .ascii "Vunac.Base.Loc.spanStartCol\000"
.Llit_30:
  .quad 27
  .ascii "Vunac.Base.Loc.spanEndLine\000"
.Llit_31:
  .quad 26
  .ascii "Vunac.Base.Loc.spanEndCol\000"
.Llit_32:
  .quad 31
  .ascii "Vunac.Base.Loc.spanStartOffset\000"
.Llit_33:
  .quad 29
  .ascii "Vunac.Base.Loc.spanEndOffset\000"
.Llit_34:
  .quad 26
  .ascii "Vunac.Base.Loc.spanAtName\000"
.section .text
.globl vuna_Vunac_x46_Base_x46_Loc_x46_showSpanLoc
vuna_Vunac_x46_Base_x46_Loc_x46_showSpanLoc:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_1]
  mov rsi, rax
  mov rdi, [rbp-88]
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-40]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-88]
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_1]
  mov rsi, rax
  mov rdi, [rbp-88]
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-88]
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46_spanEmpty
vuna_Vunac_x46_Base_x46_Loc_x46_spanEmpty:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-16], rax
  mov rax, 0
  mov qword ptr [rbp-24], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
  mov rax, 0
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46_scanFor
vuna_Vunac_x46_Base_x46_Loc_x46_scanFor:
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov r14, rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov r13, rcx
  mov r12, r8
  .L1:
  test r12, r12
  jg .L2
  .L1x:
  mov rax, 0
  jmp .L3
  .L2:
  cmp rbx, r13
  jl .L4
  .L2x:
  mov rax, 0
  jmp .L5
  .L4:
  mov rax, [rbp-24]
  mov r11, rbx
  mov r10, [rax]
  test r11, r11
  jl .L6
  cmp r11, r10
  jge .L6
  movzx rax, byte ptr [rax+r11+8]
  jmp .L7
  .L6:
  mov rax, -1
  .L7:
  mov qword ptr [rbp-56], rax
  mov r11, r14
  mov rdi, rax
  mov rsi, r11
  call rt_eq_int
  test rax, rax
  je .L8
  mov rax, 1
  jmp .L9
  .L8:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  add rbx, 1
  sub r12, 1
  jmp .L1
  .L9:
  .L5:
  .L3:
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46_containsDot
vuna_Vunac_x46_Base_x46_Loc_x46_containsDot:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L10:
  mov rax, 46
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Loc_x46_scanFor
.globl vuna_Vunac_x46_Base_x46_Loc_x46_splitOnCharGo
vuna_Vunac_x46_Base_x46_Loc_x46_splitOnCharGo:
  push rbx
  push r12
  push r13
  push r14
  push r15
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov r15, rdi
  mov qword ptr [rbp-24], rsi
  mov r12, rdx
  mov rbx, rcx
  mov r13, r8
  mov r14, r9
  mov rax, [rbp+64]
  mov qword ptr [rbp-64], rax
  .L11:
  test r14, r14
  jg .L12
  .L11x:
  mov r11, r12
  mov rax, r13
  sub rax, r12
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  mov rdi, r11
  mov rsi, [rbp-80]
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  call rt_str_substring
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_reverse
  .L12:
  cmp rbx, r13
  jl .L14
  .L12x:
  mov r11, r12
  mov rax, rbx
  sub rax, r12
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-144], rax
  mov rdi, r11
  mov rsi, [rbp-136]
  mov rdx, rax
  mov qword ptr [rbp-144], 0
  call rt_str_substring
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_reverse
  .L14:
  mov rax, [rbp-24]
  mov r11, rbx
  mov r10, [rax]
  test r11, r11
  jl .L16
  cmp r11, r10
  jge .L16
  movzx rax, byte ptr [rax+r11+8]
  jmp .L17
  .L16:
  mov rax, -1
  .L17:
  mov qword ptr [rbp-184], rax
  mov r11, r15
  mov rdi, rax
  mov rsi, r11
  call rt_eq_int
  test rax, rax
  je .L18
  mov rax, [rbp-24]
  mov qword ptr [rbp-200], rax
  mov rax, rbx
  add rax, 1
  mov qword ptr [rbp-208], rax
  mov rax, rbx
  add rax, 1
  mov qword ptr [rbp-216], rax
  sub r14, 1
  mov r11, r12
  mov rax, rbx
  sub rax, r12
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-240], rax
  mov rdi, r11
  mov rsi, [rbp-232]
  mov rdx, rax
  call rt_str_substring
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-64], rdx
  mov rax, [rbp-200]
  mov qword ptr [rbp-24], rax
  mov r12, [rbp-208]
  mov rax, [rbp-216]
  mov rbx, rax
  jmp .L11
  .L18:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  add rbx, 1
  sub r14, 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], rax
  jmp .L11
.globl vuna_Vunac_x46_Base_x46_Loc_x46_splitOnChar
vuna_Vunac_x46_Base_x46_Loc_x46_splitOnChar:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L20:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov rax, [rax]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov rax, [rax]
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-88], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-96], rax
  sub rsp, 8
  push rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, [rbp-56]
  mov r8, [rbp-64]
  mov r9, [rbp-88]
  call vuna_Vunac_x46_Base_x46_Loc_x46_splitOnCharGo
  add rsp, 16
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46_splitOnDot
vuna_Vunac_x46_Base_x46_Loc_x46_splitOnDot:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L21:
  mov rdi, 46
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Loc_x46_splitOnChar
.globl vuna_Vunac_x46_Base_x46_Loc_x46_dotsRest
vuna_Vunac_x46_Base_x46_Loc_x46_dotsRest:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L22:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L23
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Base_x46_Loc_x46_dotsRest
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L24
  .L23:
  test rbx, rbx
  jne .L25
  .L23x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L26
  .L25:
  lea rdi, [rip + .Llit_3]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L26:
  .L24:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46_joinDots
vuna_Vunac_x46_Base_x46_Loc_x46_joinDots:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L27:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L28
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Base_x46_Loc_x46_dotsRest
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L29
  .L28:
  test rbx, rbx
  jne .L30
  .L28x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L31
  .L30:
  lea rdi, [rip + .Llit_5]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L31:
  .L29:
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_strConcatMany
.globl vuna_Vunac_x46_Base_x46_Loc_x46_lastSegGo
vuna_Vunac_x46_Base_x46_Loc_x46_lastSegGo:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov r12, rdx
  .L32:
  test r12, r12
  jg .L33
  .L32x:
  mov rax, rbx
  add rax, 1
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-48], rax
  mov r11, rbx
  mov rdi, rax
  mov rsi, r11
  call rt_sub
  mov qword ptr [rbp-64], rax
  mov rax, 1
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-80]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_str_substring
  .L33:
  test rbx, rbx
  jge .L35
  .L33x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  jmp .L36
  .L35:
  mov rax, [rbp-16]
  mov r11, rbx
  mov r10, [rax]
  test r11, r11
  jl .L37
  cmp r11, r10
  jge .L37
  movzx rax, byte ptr [rax+r11+8]
  jmp .L38
  .L37:
  mov rax, -1
  .L38:
  mov qword ptr [rbp-96], rax
  mov rax, 46
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L39
  mov rax, rbx
  add rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-120], rax
  mov r11, rbx
  mov rdi, rax
  mov rsi, r11
  call rt_sub
  mov qword ptr [rbp-136], rax
  mov rax, 1
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-152]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_str_substring
  .L39:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  sub rbx, 1
  sub r12, 1
  jmp .L32
  .L36:
  .L34:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46_lastSeg
vuna_Vunac_x46_Base_x46_Loc_x46_lastSeg:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L41:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rax, [rax]
  mov qword ptr [rbp-32], rax
  mov rax, 1
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-56], rax
  mov rax, 1
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Loc_x46_lastSegGo
.globl vuna_Vunac_x46_Base_x46_Loc_x46_prefixOfNameGo
vuna_Vunac_x46_Base_x46_Loc_x46_prefixOfNameGo:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov r12, rdx
  .L42:
  test r12, r12
  jg .L43
  .L42x:
  lea rax, [rip + .Llit_2]
  jmp .L44
  .L43:
  test rbx, rbx
  jge .L45
  .L43x:
  lea rax, [rip + .Llit_2]
  jmp .L46
  .L45:
  mov rax, [rbp-16]
  mov r11, rbx
  mov r10, [rax]
  test r11, r11
  jl .L47
  cmp r11, r10
  jge .L47
  movzx rax, byte ptr [rax+r11+8]
  jmp .L48
  .L47:
  mov rax, -1
  .L48:
  mov qword ptr [rbp-40], rax
  mov rax, 46
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L49
  mov rdi, 0
  mov rsi, rbx
  mov rdx, [rbp-16]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_str_substring
  .L49:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  sub rbx, 1
  sub r12, 1
  jmp .L42
  .L46:
  .L44:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46_prefixOfName
vuna_Vunac_x46_Base_x46_Loc_x46_prefixOfName:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L51:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rax, [rax]
  mov qword ptr [rbp-32], rax
  mov rax, 1
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-56], rax
  mov rax, 1
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Loc_x46_prefixOfNameGo
.globl vuna_Vunac_x46_Base_x46_Loc_x46_slashRest
vuna_Vunac_x46_Base_x46_Loc_x46_slashRest:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L52:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L53
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Base_x46_Loc_x46_slashRest
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L54
  .L53:
  test rbx, rbx
  jne .L55
  .L53x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L56
  .L55:
  lea rdi, [rip + .Llit_6]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L56:
  .L54:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46_joinSlashes
vuna_Vunac_x46_Base_x46_Loc_x46_joinSlashes:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L57:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L58
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Base_x46_Loc_x46_slashRest
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L59
  .L58:
  test rbx, rbx
  jne .L60
  .L58x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L61
  .L60:
  lea rdi, [rip + .Llit_8]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L61:
  .L59:
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_strConcatMany
.globl vuna_Vunac_x46_Base_x46_Loc_x46_joinArrows
vuna_Vunac_x46_Base_x46_Loc_x46_joinArrows:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L62:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L63
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L65
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L66
  .L65:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_10]
  mov rsi, rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Base_x46_Loc_x46_joinArrows
  mov rsi, rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call rt_str_concat
  mov qword ptr [rbp-72], rax
  .L66:
  jmp .L64
  .L63:
  test rbx, rbx
  jne .L67
  .L63x:
  lea rax, [rip + .Llit_2]
  jmp .L68
  .L67:
  lea rdi, [rip + .Llit_9]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L68:
  .L64:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46_splitPathAt
vuna_Vunac_x46_Base_x46_Loc_x46_splitPathAt:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov r12, rdx
  .L69:
  cmp rbx, r12
  jl .L70
  .L69x:
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  jmp .L71
  .L70:
  mov rax, [rbp-16]
  mov r11, rbx
  mov r10, [rax]
  test r11, r11
  jl .L72
  cmp r11, r10
  jge .L72
  movzx rax, byte ptr [rax+r11+8]
  jmp .L73
  .L72:
  mov rax, -1
  .L73:
  mov qword ptr [rbp-64], rax
  mov rax, 47
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L74
  mov rdi, 0
  mov rsi, rbx
  mov rdx, [rbp-16]
  call rt_str_substring
  mov qword ptr [rbp-80], rax
  mov rax, rbx
  add rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, r12
  sub rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, rax
  mov qword ptr [rbp-104], 0
  call rt_str_substring
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L75
  .L74:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  add rbx, 1
  jmp .L69
  .L75:
  .L71:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46_baseName
vuna_Vunac_x46_Base_x46_Loc_x46_baseName:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L76:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  call vuna_Vunac_x46_Base_x46_Loc_x46_splitPathAt
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46_dropPastSlash
vuna_Vunac_x46_Base_x46_Loc_x46_dropPastSlash:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L77:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L78
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  cmp rax, 47
  jne .L80
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L81
  .L80:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L77
  .L81:
  jmp .L79
  .L78:
  cmp qword ptr [rbp-32], 0
  jne .L82
  .L78x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L83
  .L82:
  lea rdi, [rip + .Llit_12]
  add rdi, 8
  mov rsi, [rbp-32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L83:
  .L79:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46_parentOfPath
vuna_Vunac_x46_Base_x46_Loc_x46_parentOfPath:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L84:
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_reverseOnto
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_Loc_x46_dropPastSlash
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call rt_nat_from_int
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call rt_nat_from_int
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L85
  lea rax, [rip + .Llit_4]
  jmp .L86
  .L85:
  mov rax, [rbp-56]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_reverseOnto
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  call rt_strPack
  mov qword ptr [rbp-136], rax
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L87
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L89
  lea rax, [rip + .Llit_7]
  jmp .L90
  .L89:
  lea rax, [rip + .Llit_4]
  .L90:
  jmp .L88
  .L87:
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L91
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  xor rax, 1
  jmp .L92
  .L91:
  mov rax, 0
  .L92:
  test rax, rax
  je .L93
  .L92x:
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_concat
  .L93:
  mov rax, [rbp-136]
  .L94:
  .L88:
  .L86:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46_normalizeSegments
vuna_Vunac_x46_Base_x46_Loc_x46_normalizeSegments:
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
  .L95:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L96
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L98
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L95
  .L98:
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L100
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  jmp .L95
  .L100:
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L102
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L104
  test rbx, rbx
  je .L106
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  jmp .L95
  .L106:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-32], rdx
  jmp .L95
  .L104:
  cmp qword ptr [rbp-128], 1
  jne .L108
  .L104x:
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-176], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L110
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-32], rdx
  jmp .L95
  .L110:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-32], rax
  jmp .L95
  .L108:
  lea rdi, [rip + .Llit_13]
  add rdi, 8
  mov rsi, [rbp-128]
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  call rt_trap_case
  .L109:
  .L105:
  jmp .L103
  .L102:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-32], rdx
  jmp .L95
  .L103:
  .L101:
  .L99:
  jmp .L97
  .L96:
  cmp qword ptr [rbp-48], 0
  jne .L112
  .L96x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L113
  .L112:
  lea rdi, [rip + .Llit_13]
  add rdi, 8
  mov rsi, [rbp-48]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  call rt_trap_case
  .L113:
  .L97:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46_normalizePath
vuna_Vunac_x46_Base_x46_Loc_x46_normalizePath:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L114:
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L115
  mov rax, 1
  mov qword ptr [rbp-40], rax
  mov rdi, 47
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_splitOnChar
  mov qword ptr [rbp-48], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, rax
  call vuna_Vunac_x46_Base_x46_Loc_x46_normalizeSegments
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L117
  lea rax, [rip + .Llit_7]
  jmp .L118
  .L117:
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_reverseOnto
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L119
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  call vuna_Vunac_x46_Base_x46_Loc_x46_slashRest
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L120
  .L119:
  test r12, r12
  jne .L121
  .L119x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L122
  .L121:
  lea rdi, [rip + .Llit_15]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-112]
  call rt_trap_case
  .L122:
  .L120:
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  call rt_strConcatMany
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_str_concat
  .L118:
  jmp .L116
  .L115:
  mov rax, 0
  mov qword ptr [rbp-184], rax
  mov rdi, 47
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_splitOnChar
  mov qword ptr [rbp-192], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-192]
  mov rdx, rax
  call vuna_Vunac_x46_Base_x46_Loc_x46_normalizeSegments
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 0
  jne .L123
  lea rax, [rip + .Llit_4]
  jmp .L124
  .L123:
  mov rax, [rbp-208]
  mov qword ptr [rbp-232], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_reverseOnto
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L125
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  call vuna_Vunac_x46_Base_x46_Loc_x46_slashRest
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L126
  .L125:
  test rbx, rbx
  jne .L127
  .L125x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L128
  .L127:
  lea rdi, [rip + .Llit_15]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-248]
  call rt_trap_case
  .L128:
  .L126:
  mov qword ptr [rbp-304], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_strConcatMany
  .L124:
  .L116:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46_joinPath
vuna_Vunac_x46_Base_x46_Loc_x46_joinPath:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L129:
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L130
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Loc_x46_normalizePath
  .L130:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_7]
  mov rsi, rax
  mov rdi, [rbp-48]
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov rsi, [rbp-24]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Loc_x46_normalizePath
.globl vuna_Vunac_x46_Base_x46_Loc_x46_stripPathPrefix
vuna_Vunac_x46_Base_x46_Loc_x46_stripPathPrefix:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L132:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L133
  mov rax, [rbp-24]
  jmp .L134
  .L133:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L135
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call rt_str_length
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov rax, [rax]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  call rt_str_length
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-152]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_substring
  .L135:
  mov rax, [rbp-24]
  .L136:
  .L134:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46_stripRootsPath
vuna_Vunac_x46_Base_x46_Loc_x46_stripRootsPath:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L137:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L138
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L140
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Loc_x46_stripPathPrefix
  .L140:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L137
  .L138:
  cmp qword ptr [rbp-40], 0
  jne .L142
  .L138x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L143
  .L142:
  lea rdi, [rip + .Llit_16]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L143:
  .L139:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46_stripDotSlashPath
vuna_Vunac_x46_Base_x46_Loc_x46_stripDotSlashPath:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L144:
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L145
  mov rax, 2
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-48], rax
  mov rax, 2
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-64]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_substring
  .L145:
  mov rax, [rbp-16]
  .L146:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46_locationPathUnder
vuna_Vunac_x46_Base_x46_Loc_x46_locationPathUnder:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L147:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Base_x46_Loc_x46_stripRootsPath
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Loc_x46_stripPathPrefix
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Loc_x46_stripDotSlashPath
.globl vuna_Vunac_x46_Base_x46_Loc_x46_prefixLen2
vuna_Vunac_x46_Base_x46_Loc_x46_prefixLen2:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L148:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L149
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
  mov rbx, rax
  cmp rbx, 1
  jne .L151
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  cmp rax, [rbp-80]
  jne .L153
  mov rax, 1
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vunac_x46_Base_x46_Loc_x46_prefixLen2
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_add
  .L153:
  mov rax, 0
  .L154:
  jmp .L152
  .L151:
  test rbx, rbx
  jne .L155
  .L151x:
  mov rax, 0
  jmp .L156
  .L155:
  lea rdi, [rip + .Llit_18]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_trap_case
  .L156:
  .L152:
  jmp .L150
  .L149:
  test r12, r12
  jne .L157
  .L149x:
  mov rax, 0
  jmp .L158
  .L157:
  lea rdi, [rip + .Llit_18]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L158:
  .L150:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46__similarName
vuna_Vunac_x46_Base_x46_Loc_x46__similarName:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L159:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call rt_str_eq
  test rax, rax
  je .L160
  mov rax, 0
  jmp .L161
  .L160:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L162
  mov rax, 1
  jmp .L163
  .L162:
  mov rdi, [rbp-24]
  mov rsi, [rbp-16]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L164
  mov rax, 1
  jmp .L165
  .L164:
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call rt_strUnpack
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call rt_nat_from_int
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call rt_nat_to_int
  mov r12, rax
  mov rdi, [rbp-40]
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call rt_nat_from_int
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call rt_nat_to_int
  mov rbx, rax
  mov rax, r12
  cmp rax, rbx
  jl .L166
  mov r11, r12
  sub r11, rbx
  mov r10, 2
  xor rax, rax
  cmp r11, r10
  setle al
  jmp .L167
  .L166:
  mov r11, rbx
  sub r11, r12
  mov r10, 2
  xor rax, rax
  cmp r11, r10
  setle al
  .L167:
  test rax, rax
  je .L168
  .L167x:
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Vunac_x46_Base_x46_Loc_x46_prefixLen2
  mov qword ptr [rbp-96], rax
  mov rax, 2
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp rt_ge_int
  .L168:
  mov rax, 0
  .L169:
  .L165:
  .L163:
  .L161:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46_suggest
vuna_Vunac_x46_Base_x46_Loc_x46_suggest:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L170:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L171
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vunac_x46_Base_x46_Loc_x46__similarName
  test rax, rax
  je .L173
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_21]
  mov rsi, rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  jmp .L174
  .L173:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L170
  .L174:
  jmp .L172
  .L171:
  cmp qword ptr [rbp-40], 0
  jne .L175
  .L171x:
  lea rax, [rip + .Llit_2]
  jmp .L176
  .L175:
  lea rdi, [rip + .Llit_19]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L176:
  .L172:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46_posLine
vuna_Vunac_x46_Base_x46_Loc_x46_posLine:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L177:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46_posCol
vuna_Vunac_x46_Base_x46_Loc_x46_posCol:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L178:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46_posOffset
vuna_Vunac_x46_Base_x46_Loc_x46_posOffset:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L179:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46_posEndOffset
vuna_Vunac_x46_Base_x46_Loc_x46_posEndOffset:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L180:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46_spanFile
vuna_Vunac_x46_Base_x46_Loc_x46_spanFile:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L181:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46_spanStartLine
vuna_Vunac_x46_Base_x46_Loc_x46_spanStartLine:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L182:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46_isSpanEmpty
vuna_Vunac_x46_Base_x46_Loc_x46_isSpanEmpty:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L183:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rax, 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_eq_int
.globl vuna_Vunac_x46_Base_x46_Loc_x46_spanStartCol
vuna_Vunac_x46_Base_x46_Loc_x46_spanStartCol:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L184:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rbp-48]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46_spanEndLine
vuna_Vunac_x46_Base_x46_Loc_x46_spanEndLine:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L185:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rbp-56]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46_spanEndCol
vuna_Vunac_x46_Base_x46_Loc_x46_spanEndCol:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L186:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rbp-64]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46_spanStartOffset
vuna_Vunac_x46_Base_x46_Loc_x46_spanStartOffset:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L187:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+48]
  mov rax, [rbp-72]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46_spanEndOffset
vuna_Vunac_x46_Base_x46_Loc_x46_spanEndOffset:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L188:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_Loc_x46_spanAtName
vuna_Vunac_x46_Base_x46_Loc_x46_spanAtName:
  push rbp
  mov rbp, rsp
  sub rsp, 960
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L189:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rbp-48]
  mov qword ptr [rbp-96], rax
  mov rax, 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L190
  mov rax, [rbp-24]
  jmp .L191
  .L190:
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov qword ptr [rbp-160], rax
  mov rax, [rdx+48]
  mov rax, [rbp-160]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L192
  mov rax, [rbp-24]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rbp-264]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rbp-344]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-424], rax
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rbp-424]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-488], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rbp-488]
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-568], rax
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov rax, [rbp-568]
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-608]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov qword ptr [rbp-680], rax
  mov rax, [rdx+48]
  mov rax, [rbp-680]
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov qword ptr [rbp-752], rax
  mov rax, [rdx+48]
  mov rax, [rbp-752]
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-776], rax
  mov rdi, [rbp-768]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-784], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-792]
  mov qword ptr [rdx], rax
  mov rax, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-536]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-624]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-696]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-784]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  jmp .L193
  .L192:
  mov rax, [rbp-24]
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov rax, [rdx+48]
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  mov qword ptr [rbp-920], rax
  mov rax, [rdx+48]
  mov rax, [rbp-920]
  mov qword ptr [rbp-936], rax
  mov rdi, [rbp-864]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-952], rax
  mov rdi, [rbp-944]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L194
  mov rax, [rbp-24]
  jmp .L195
  .L194:
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Loc_x46_spanEmpty]
  .L195:
  .L193:
  .L191:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Base_x46_Loc_x46_normalizePath
vuna_gv_Vunac_x46_Base_x46_Loc_x46_normalizePath:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Base_x46_Loc_x46_normalizePath
.globl vuna_gv_Vunac_x46_Base_x46_Loc_x46_parentOfPath
vuna_gv_Vunac_x46_Base_x46_Loc_x46_parentOfPath:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Base_x46_Loc_x46_parentOfPath
.globl vuna_gv_Vunac_x46_Base_x46_Loc_x46_locationPathUnder
vuna_gv_Vunac_x46_Base_x46_Loc_x46_locationPathUnder:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vunac_x46_Base_x46_Loc_x46_locationPathUnder
.section .note.GNU-stack,"",@progbits
