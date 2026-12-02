.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 52
  .ascii "module <0> (layer <2>) cannot import <1> (layer <3>)"
.Llit_1:
  .quad 41
  .ascii "module <0> is not exported by package <1>"
.Llit_2:
  .quad 35
  .ascii "cannot find module <0> (roots: <1>)"
.Llit_3:
  .quad 49
  .ascii "module name <0> is reserved for the package entry"
.Llit_4:
  .quad 56
  .ascii "module header is not supported in the entry source (<0>)"
.Llit_5:
  .quad 54
  .ascii "module header is not supported in the entry file (<0>)"
.Llit_6:
  .quad 24
  .ascii "invalid module name: <0>"
.Llit_7:
  .quad 17
  .ascii "import cycle: <0>"
.Llit_8:
  .quad 25
  .ascii "entry file not found: <0>"
.Llit_9:
  .quad 12
  .ascii "\350\267\250\345\261\202\345\257\274\345\205\245"
.Llit_10:
  .quad 21
  .ascii "\346\250\241\345\235\227\346\234\252\350\242\253\345\214\205\345\257\274\345\207\272"
.Llit_11:
  .quad 15
  .ascii "\346\250\241\345\235\227\346\234\252\346\211\276\345\210\260"
.Llit_12:
  .quad 30
  .ascii "\345\205\245\345\217\243\346\250\241\345\235\227\345\220\215\344\277\235\347\225\231\347\273\231\345\205\245\345\217\243"
.Llit_13:
  .quad 30
  .ascii "\345\205\245\345\217\243\346\272\220\347\240\201\344\270\215\345\205\201\350\256\270\346\250\241\345\235\227\345\244\264"
.Llit_14:
  .quad 36
  .ascii "\345\205\245\345\217\243\346\226\207\344\273\266\344\270\215\345\205\201\350\256\270\350\277\231\347\247\215\346\250\241\345\235\227\345\244\264"
.Llit_15:
  .quad 15
  .ascii "\351\235\236\346\263\225\346\250\241\345\235\227\345\220\215"
.Llit_16:
  .quad 12
  .ascii "\345\257\274\345\205\245\345\276\252\347\216\257"
.Llit_17:
  .quad 21
  .ascii "\345\205\245\345\217\243\346\226\207\344\273\266\344\270\215\345\255\230\345\234\250"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Loader_x46_allLdCodes
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Loader_x46_allLdCodes:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Enumerate_6f4d383ea39441f9_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostics_x36_46_x36_Loader_x36_46_x36_LdCode]
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-24], rax
  cmp qword ptr [rbp-24], 0
  jne .L0
  mov rdx, [rbp-16]
  mov rax, [rdx+8]
  jmp .L1
  .L0:
  call rt_trap_impossible
  .L1:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Loader_x46_ldAll_lam2
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Loader_x46_ldAll_lam2:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rsi
  mov rax, [rip + rt_caf_Show_5d50346ebccee41e_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostics_x36_46_x36_Loader_x36_46_x36_LdCode]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L3
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L5
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L6
  .L5:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L6:
  jmp .L4
  .L3:
  call rt_trap_impossible
  .L4:
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 8
  jne .L7
  lea rax, [rip + .Llit_0]
  jmp .L8
  .L7:
  cmp qword ptr [rbp-80], 7
  jne .L9
  lea rax, [rip + .Llit_1]
  jmp .L10
  .L9:
  cmp qword ptr [rbp-80], 6
  jne .L11
  lea rax, [rip + .Llit_2]
  jmp .L12
  .L11:
  cmp qword ptr [rbp-80], 5
  jne .L13
  lea rax, [rip + .Llit_3]
  jmp .L14
  .L13:
  cmp qword ptr [rbp-80], 4
  jne .L15
  lea rax, [rip + .Llit_4]
  jmp .L16
  .L15:
  cmp qword ptr [rbp-80], 3
  jne .L17
  lea rax, [rip + .Llit_5]
  jmp .L18
  .L17:
  cmp qword ptr [rbp-80], 2
  jne .L19
  lea rax, [rip + .Llit_6]
  jmp .L20
  .L19:
  cmp qword ptr [rbp-80], 1
  jne .L21
  lea rax, [rip + .Llit_7]
  jmp .L22
  .L21:
  cmp qword ptr [rbp-80], 0
  jne .L23
  lea rax, [rip + .Llit_8]
  jmp .L24
  .L23:
  call rt_trap_impossible
  .L24:
  .L22:
  .L20:
  .L18:
  .L16:
  .L14:
  .L12:
  .L10:
  .L8:
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 8
  jne .L25
  lea rax, [rip + .Llit_9]
  jmp .L26
  .L25:
  cmp qword ptr [rbp-104], 7
  jne .L27
  lea rax, [rip + .Llit_10]
  jmp .L28
  .L27:
  cmp qword ptr [rbp-104], 6
  jne .L29
  lea rax, [rip + .Llit_11]
  jmp .L30
  .L29:
  cmp qword ptr [rbp-104], 5
  jne .L31
  lea rax, [rip + .Llit_12]
  jmp .L32
  .L31:
  cmp qword ptr [rbp-104], 4
  jne .L33
  lea rax, [rip + .Llit_13]
  jmp .L34
  .L33:
  cmp qword ptr [rbp-104], 3
  jne .L35
  lea rax, [rip + .Llit_14]
  jmp .L36
  .L35:
  cmp qword ptr [rbp-104], 2
  jne .L37
  lea rax, [rip + .Llit_15]
  jmp .L38
  .L37:
  cmp qword ptr [rbp-104], 1
  jne .L39
  lea rax, [rip + .Llit_16]
  jmp .L40
  .L39:
  cmp qword ptr [rbp-104], 0
  jne .L41
  lea rax, [rip + .Llit_17]
  jmp .L42
  .L41:
  call rt_trap_impossible
  .L42:
  .L40:
  .L38:
  .L36:
  .L34:
  .L32:
  .L30:
  .L28:
  .L26:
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
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Loader_x46_ldAll
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Loader_x46_ldAll:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Loader_x46_ldAll_lam2_1]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Loader_x46_allLdCodes]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Loader_x46_ldMsg
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Loader_x46_ldMsg:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L43:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 8
  jne .L44
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 8
  mov rax, [rbp-48]
  jmp .L45
  .L44:
  cmp qword ptr [rbp-40], 7
  jne .L46
  .L44x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx], 7
  mov rax, [rbp-72]
  jmp .L47
  .L46:
  cmp qword ptr [rbp-40], 6
  jne .L48
  .L46x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 6
  mov rax, [rbp-96]
  jmp .L49
  .L48:
  cmp qword ptr [rbp-40], 5
  jne .L50
  .L48x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 5
  mov rax, [rbp-112]
  jmp .L51
  .L50:
  cmp qword ptr [rbp-40], 4
  jne .L52
  .L50x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 4
  mov rax, [rbp-128]
  jmp .L53
  .L52:
  cmp qword ptr [rbp-40], 3
  jne .L54
  .L52x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 3
  mov rax, [rbp-144]
  jmp .L55
  .L54:
  cmp qword ptr [rbp-40], 2
  jne .L56
  .L54x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 2
  mov rax, [rbp-160]
  jmp .L57
  .L56:
  cmp qword ptr [rbp-40], 1
  jne .L58
  .L56x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  jmp .L59
  .L58:
  cmp qword ptr [rbp-40], 0
  jne .L60
  .L58x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  jmp .L61
  .L60:
  call rt_trap_impossible
  .L61:
  .L59:
  .L57:
  .L55:
  .L53:
  .L51:
  .L49:
  .L47:
  .L45:
  mov qword ptr [rbp-200], rax
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
  mov qword ptr [rbp-216], rax
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 3
  mov rax, [rbp-224]
  mov qword ptr [rbp-232], rax
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov qword ptr [rdx], 11
  mov rax, [rbp-240]
  mov qword ptr [rbp-248], rax
  mov rax, [rip + rt_caf_Show_5d50346ebccee41e_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostics_x36_46_x36_Loader_x36_46_x36_LdCode]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 0
  jne .L62
  mov rdx, [rbp-256]
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-280]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L64
  mov rsi, [rbp-288]
  mov rdi, [rbp-280]
  mov r11, [rdi]
  call r11
  jmp .L65
  .L64:
  sub rsp, 8
  mov rax, [rbp-288]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-280]
  call rt_apply
  add rsp, 16
  .L65:
  jmp .L63
  .L62:
  call rt_trap_impossible
  .L63:
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-200]
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  cmp qword ptr [rbp-312], 8
  jne .L66
  lea rax, [rip + .Llit_0]
  jmp .L67
  .L66:
  cmp qword ptr [rbp-312], 7
  jne .L68
  .L66x:
  lea rax, [rip + .Llit_1]
  jmp .L69
  .L68:
  cmp qword ptr [rbp-312], 6
  jne .L70
  .L68x:
  lea rax, [rip + .Llit_2]
  jmp .L71
  .L70:
  cmp qword ptr [rbp-312], 5
  jne .L72
  .L70x:
  lea rax, [rip + .Llit_3]
  jmp .L73
  .L72:
  cmp qword ptr [rbp-312], 4
  jne .L74
  .L72x:
  lea rax, [rip + .Llit_4]
  jmp .L75
  .L74:
  cmp qword ptr [rbp-312], 3
  jne .L76
  .L74x:
  lea rax, [rip + .Llit_5]
  jmp .L77
  .L76:
  cmp qword ptr [rbp-312], 2
  jne .L78
  .L76x:
  lea rax, [rip + .Llit_6]
  jmp .L79
  .L78:
  cmp qword ptr [rbp-312], 1
  jne .L80
  .L78x:
  lea rax, [rip + .Llit_7]
  jmp .L81
  .L80:
  cmp qword ptr [rbp-312], 0
  jne .L82
  .L80x:
  lea rax, [rip + .Llit_8]
  jmp .L83
  .L82:
  call rt_trap_impossible
  .L83:
  .L81:
  .L79:
  .L77:
  .L75:
  .L73:
  .L71:
  .L69:
  .L67:
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Vec_x46_vecToList
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-320]
  mov rsi, [rbp-328]
  call rt_strSubstTemplate
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-232]
  mov rdx, [rbp-248]
  mov rcx, [rbp-296]
  mov r8, [rbp-336]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Common_x46_mkDiag
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Loader_x46_ldErr
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Loader_x46_ldErr:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L84:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Loader_x46_ldMsg
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Loader_x46_ldErr1
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Loader_x46_ldErr1:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L85:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Loader_x46_ldErr
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Loader_x46_ldErr4
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Loader_x46_ldErr4:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L86:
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
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-168]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Loader_x46_ldErr
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Loader_x46_ldErr2
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Loader_x46_ldErr2:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L87:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Loader_x46_ldErr
.section .note.GNU-stack,"",@progbits
