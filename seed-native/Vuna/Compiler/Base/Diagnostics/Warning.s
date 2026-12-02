.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 86
  .ascii "target <0> does not fully implement effect <1>: unsupported operations trap at runtime"
.Llit_1:
  .quad 34
  .ascii "binder <0> shadows an outer binder"
.Llit_2:
  .quad 37
  .ascii "module <0> is imported but never used"
.Llit_3:
  .quad 28
  .ascii "definition <0> is never used"
.Llit_4:
  .quad 24
  .ascii "binder <0> is never used"
.Llit_5:
  .quad 69
  .ascii "redundant literal branch: <0> is already covered by an earlier branch"
.Llit_6:
  .quad 73
  .ascii "redundant constructor branch: <0> is already covered by an earlier branch"
.Llit_7:
  .quad 43
  .ascii "unreachable branch: a catch-all precedes it"
.Llit_8:
  .quad 0
  .ascii ""
.Llit_9:
  .quad 45
  .ascii "\347\233\256\346\240\207\344\270\215\345\256\236\347\216\260\345\205\245\345\217\243\350\241\214\345\243\260\346\230\216\347\232\204\345\206\205\345\273\272\346\225\210\345\272\224"
.Llit_10:
  .quad 25
  .ascii "\351\201\256\350\224\275\345\244\226\345\261\202\345\220\214\345\220\215 binder"
.Llit_11:
  .quad 18
  .ascii "\346\234\252\344\275\277\347\224\250\347\232\204\345\257\274\345\205\245"
.Llit_12:
  .quad 18
  .ascii "\346\234\252\344\275\277\347\224\250\347\232\204\345\256\232\344\271\211"
.Llit_13:
  .quad 19
  .ascii "\346\234\252\344\275\277\347\224\250\347\232\204 binder"
.Llit_14:
  .quad 21
  .ascii "\345\206\227\344\275\231\345\255\227\351\235\242\351\207\217\345\210\206\346\224\257"
.Llit_15:
  .quad 21
  .ascii "\345\206\227\344\275\231\346\236\204\351\200\240\345\255\220\345\210\206\346\224\257"
.Llit_16:
  .quad 36
  .ascii "\345\205\234\345\272\225\345\210\206\346\224\257\344\271\213\345\220\216\347\232\204\345\210\206\346\224\257\344\270\215\345\217\257\350\276\276"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Warning_x46_warnCode
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Warning_x46_warnCode:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rax, [rip + rt_caf_Show_5d50346ebccee41e_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostics_x36_46_x36_Warning_x36_46_x36_WarnCode]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L1
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 7
  jne .L3
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 7
  mov rax, [rbp-88]
  jmp .L4
  .L3:
  cmp qword ptr [rbp-64], 6
  jne .L5
  .L3x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 6
  mov rax, [rbp-104]
  jmp .L6
  .L5:
  cmp qword ptr [rbp-64], 5
  jne .L7
  .L5x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx], 5
  mov rax, [rbp-120]
  jmp .L8
  .L7:
  cmp qword ptr [rbp-64], 4
  jne .L9
  .L7x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx], 4
  mov rax, [rbp-136]
  jmp .L10
  .L9:
  cmp qword ptr [rbp-64], 3
  jne .L11
  .L9x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx], 3
  mov rax, [rbp-152]
  jmp .L12
  .L11:
  cmp qword ptr [rbp-64], 2
  jne .L13
  .L11x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 2
  mov rax, [rbp-168]
  jmp .L14
  .L13:
  cmp qword ptr [rbp-64], 1
  jne .L15
  .L13x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  jmp .L16
  .L15:
  cmp qword ptr [rbp-64], 0
  jne .L17
  .L15x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  jmp .L18
  .L17:
  call rt_trap_impossible
  .L18:
  .L16:
  .L14:
  .L12:
  .L10:
  .L8:
  .L6:
  .L4:
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L19
  mov rsi, [rbp-200]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L19:
  sub rsp, 8
  mov rax, [rbp-200]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L20:
  jmp .L2
  .L1:
  call rt_trap_impossible
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Warning_x46_warnMsg
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Warning_x46_warnMsg:
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L21:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 7
  jne .L22
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 7
  mov rax, [rbp-64]
  jmp .L23
  .L22:
  cmp qword ptr [rbp-40], 6
  jne .L24
  .L22x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 6
  mov rax, [rbp-80]
  jmp .L25
  .L24:
  cmp qword ptr [rbp-40], 5
  jne .L26
  .L24x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 5
  mov rax, [rbp-96]
  jmp .L27
  .L26:
  cmp qword ptr [rbp-40], 4
  jne .L28
  .L26x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 4
  mov rax, [rbp-112]
  jmp .L29
  .L28:
  cmp qword ptr [rbp-40], 3
  jne .L30
  .L28x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 3
  mov rax, [rbp-128]
  jmp .L31
  .L30:
  cmp qword ptr [rbp-40], 2
  jne .L32
  .L30x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 2
  mov rax, [rbp-144]
  jmp .L33
  .L32:
  cmp qword ptr [rbp-40], 1
  jne .L34
  .L32x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  jmp .L35
  .L34:
  cmp qword ptr [rbp-40], 0
  jne .L36
  .L34x:
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  jmp .L37
  .L36:
  call rt_trap_impossible
  .L37:
  .L35:
  .L33:
  .L31:
  .L29:
  .L27:
  .L25:
  .L23:
  mov qword ptr [rbp-176], rax
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rbp-192], rax
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 8
  mov rax, [rbp-200]
  mov qword ptr [rbp-208], rax
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-216]
  mov qword ptr [rdx], 6
  mov rax, [rbp-216]
  mov qword ptr [rbp-224], rax
  mov rax, [rip + rt_caf_Show_5d50346ebccee41e_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostics_x36_46_x36_Warning_x36_46_x36_WarnCode]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 0
  jne .L38
  mov rdx, [rbp-232]
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-256]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L40
  mov rsi, [rbp-264]
  mov rdi, [rbp-256]
  mov r11, [rdi]
  call r11
  jmp .L41
  .L40:
  sub rsp, 8
  mov rax, [rbp-264]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-256]
  call rt_apply
  add rsp, 16
  .L41:
  jmp .L39
  .L38:
  call rt_trap_impossible
  .L39:
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-176]
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 7
  jne .L42
  lea rax, [rip + .Llit_0]
  jmp .L43
  .L42:
  cmp qword ptr [rbp-288], 6
  jne .L44
  .L42x:
  lea rax, [rip + .Llit_1]
  jmp .L45
  .L44:
  cmp qword ptr [rbp-288], 5
  jne .L46
  .L44x:
  lea rax, [rip + .Llit_2]
  jmp .L47
  .L46:
  cmp qword ptr [rbp-288], 4
  jne .L48
  .L46x:
  lea rax, [rip + .Llit_3]
  jmp .L49
  .L48:
  cmp qword ptr [rbp-288], 3
  jne .L50
  .L48x:
  lea rax, [rip + .Llit_4]
  jmp .L51
  .L50:
  cmp qword ptr [rbp-288], 2
  jne .L52
  .L50x:
  lea rax, [rip + .Llit_5]
  jmp .L53
  .L52:
  cmp qword ptr [rbp-288], 1
  jne .L54
  .L52x:
  lea rax, [rip + .Llit_6]
  jmp .L55
  .L54:
  cmp qword ptr [rbp-288], 0
  jne .L56
  .L54x:
  lea rax, [rip + .Llit_7]
  jmp .L57
  .L56:
  call rt_trap_impossible
  .L57:
  .L55:
  .L53:
  .L51:
  .L49:
  .L47:
  .L45:
  .L43:
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Vec_x46_vecToList
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  mov rsi, [rbp-304]
  call rt_strSubstTemplate
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-208]
  mov rdx, [rbp-224]
  mov rcx, [rbp-272]
  mov r8, [rbp-312]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_diagNoLoc
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Warning_x46_warnDiagAt
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Warning_x46_warnDiagAt:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L58:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-64], rax
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov qword ptr [rbp-80], rax
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-96], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Warning_x46_warnMsg
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_withLabel
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Warning_x46_warnDiagAtMod
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Warning_x46_warnDiagAtMod:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L59:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-80], rax
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-88]
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-96], rax
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-112], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-72]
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
  mov rax, [rbp-120]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Warning_x46_warnMsg
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_withLabel
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L60
  mov rsi, [rbp-144]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L60:
  sub rsp, 8
  mov rax, [rbp-144]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L61:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Warning_x46_allWarnCodes
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Warning_x46_allWarnCodes:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Enumerate_6f4d383ea39441f9_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostics_x36_46_x36_Warning_x36_46_x36_WarnCode]
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-24], rax
  cmp qword ptr [rbp-24], 0
  jne .L62
  mov rdx, [rbp-16]
  mov rax, [rdx+8]
  jmp .L63
  .L62:
  call rt_trap_impossible
  .L63:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Warning_x46_warnAll_lam64
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Warning_x46_warnAll_lam64:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rsi
  mov rax, [rip + rt_caf_Show_5d50346ebccee41e_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostics_x36_46_x36_Warning_x36_46_x36_WarnCode]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L65
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L67
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L68
  .L67:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L68:
  jmp .L66
  .L65:
  call rt_trap_impossible
  .L66:
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 7
  jne .L69
  lea rax, [rip + .Llit_0]
  jmp .L70
  .L69:
  cmp qword ptr [rbp-80], 6
  jne .L71
  lea rax, [rip + .Llit_1]
  jmp .L72
  .L71:
  cmp qword ptr [rbp-80], 5
  jne .L73
  lea rax, [rip + .Llit_2]
  jmp .L74
  .L73:
  cmp qword ptr [rbp-80], 4
  jne .L75
  lea rax, [rip + .Llit_3]
  jmp .L76
  .L75:
  cmp qword ptr [rbp-80], 3
  jne .L77
  lea rax, [rip + .Llit_4]
  jmp .L78
  .L77:
  cmp qword ptr [rbp-80], 2
  jne .L79
  lea rax, [rip + .Llit_5]
  jmp .L80
  .L79:
  cmp qword ptr [rbp-80], 1
  jne .L81
  lea rax, [rip + .Llit_6]
  jmp .L82
  .L81:
  cmp qword ptr [rbp-80], 0
  jne .L83
  lea rax, [rip + .Llit_7]
  jmp .L84
  .L83:
  call rt_trap_impossible
  .L84:
  .L82:
  .L80:
  .L78:
  .L76:
  .L74:
  .L72:
  .L70:
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 7
  jne .L85
  lea rax, [rip + .Llit_9]
  jmp .L86
  .L85:
  cmp qword ptr [rbp-104], 6
  jne .L87
  lea rax, [rip + .Llit_10]
  jmp .L88
  .L87:
  cmp qword ptr [rbp-104], 5
  jne .L89
  lea rax, [rip + .Llit_11]
  jmp .L90
  .L89:
  cmp qword ptr [rbp-104], 4
  jne .L91
  lea rax, [rip + .Llit_12]
  jmp .L92
  .L91:
  cmp qword ptr [rbp-104], 3
  jne .L93
  lea rax, [rip + .Llit_13]
  jmp .L94
  .L93:
  cmp qword ptr [rbp-104], 2
  jne .L95
  lea rax, [rip + .Llit_14]
  jmp .L96
  .L95:
  cmp qword ptr [rbp-104], 1
  jne .L97
  lea rax, [rip + .Llit_15]
  jmp .L98
  .L97:
  cmp qword ptr [rbp-104], 0
  jne .L99
  lea rax, [rip + .Llit_16]
  jmp .L100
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
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Warning_x46_warnAll
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Warning_x46_warnAll:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Warning_x46_warnAll_lam64_1]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Warning_x46_allWarnCodes]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.section .note.GNU-stack,"",@progbits
