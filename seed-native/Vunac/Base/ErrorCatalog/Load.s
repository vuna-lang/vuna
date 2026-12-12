.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 35
  .ascii "Vunac.Base.ErrorCatalog.Load.ldAll\000"
.Llit_1:
  .quad 20
  .ascii "LD_EntryFileNotFound"
.Llit_2:
  .quad 14
  .ascii "LD_ImportCycle"
.Llit_3:
  .quad 20
  .ascii "LD_InvalidModuleName"
.Llit_4:
  .quad 26
  .ascii "LD_ModuleHeaderInEntryFile"
.Llit_5:
  .quad 28
  .ascii "LD_ModuleHeaderInEntrySource"
.Llit_6:
  .quad 22
  .ascii "LD_ReservedEntryModule"
.Llit_7:
  .quad 17
  .ascii "LD_ModuleNotFound"
.Llit_8:
  .quad 20
  .ascii "LD_ModuleNotExported"
.Llit_9:
  .quad 17
  .ascii "LD_LayerViolation"
.Llit_10:
  .quad 52
  .ascii "module <0> (layer <2>) cannot import <1> (layer <3>)"
.Llit_11:
  .quad 41
  .ascii "module <0> is not exported by package <1>"
.Llit_12:
  .quad 35
  .ascii "cannot find module <0> (roots: <1>)"
.Llit_13:
  .quad 49
  .ascii "module name <0> is reserved for the package entry"
.Llit_14:
  .quad 56
  .ascii "module header is not supported in the entry source (<0>)"
.Llit_15:
  .quad 54
  .ascii "module header is not supported in the entry file (<0>)"
.Llit_16:
  .quad 24
  .ascii "invalid module name: <0>"
.Llit_17:
  .quad 17
  .ascii "import cycle: <0>"
.Llit_18:
  .quad 25
  .ascii "entry file not found: <0>"
.Llit_19:
  .quad 12
  .ascii "\350\267\250\345\261\202\345\257\274\345\205\245"
.Llit_20:
  .quad 21
  .ascii "\346\250\241\345\235\227\346\234\252\350\242\253\345\214\205\345\257\274\345\207\272"
.Llit_21:
  .quad 15
  .ascii "\346\250\241\345\235\227\346\234\252\346\211\276\345\210\260"
.Llit_22:
  .quad 30
  .ascii "\345\205\245\345\217\243\346\250\241\345\235\227\345\220\215\344\277\235\347\225\231\347\273\231\345\205\245\345\217\243"
.Llit_23:
  .quad 30
  .ascii "\345\205\245\345\217\243\346\272\220\347\240\201\344\270\215\345\205\201\350\256\270\346\250\241\345\235\227\345\244\264"
.Llit_24:
  .quad 36
  .ascii "\345\205\245\345\217\243\346\226\207\344\273\266\344\270\215\345\205\201\350\256\270\350\277\231\347\247\215\346\250\241\345\235\227\345\244\264"
.Llit_25:
  .quad 15
  .ascii "\351\235\236\346\263\225\346\250\241\345\235\227\345\220\215"
.Llit_26:
  .quad 12
  .ascii "\345\257\274\345\205\245\345\276\252\347\216\257"
.Llit_27:
  .quad 21
  .ascii "\345\205\245\345\217\243\346\226\207\344\273\266\344\270\215\345\255\230\345\234\250"
.Llit_28:
  .quad 35
  .ascii "Vunac.Base.ErrorCatalog.Load.ldMsg\000"
.section .text
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_allLdCodes
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_allLdCodes:
  push rbp
  mov rbp, rsp
  sub rsp, 288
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
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-128], rdx
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-144], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-200], rdx
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-216], rdx
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-232], rdx
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-248], rdx
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-264], rdx
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-280], rdx
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldAll_lam0
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldAll_lam0:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-32], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov r13, [rdx]
  test r13, r13
  jne .L1
  lea rax, [rip + .Llit_1]
  jmp .L2
  .L1:
  cmp r13, 1
  jne .L3
  lea rax, [rip + .Llit_2]
  jmp .L4
  .L3:
  cmp r13, 2
  jne .L5
  lea rax, [rip + .Llit_3]
  jmp .L6
  .L5:
  cmp r13, 3
  jne .L7
  lea rax, [rip + .Llit_4]
  jmp .L8
  .L7:
  cmp r13, 4
  jne .L9
  lea rax, [rip + .Llit_5]
  jmp .L10
  .L9:
  cmp r13, 5
  jne .L11
  lea rax, [rip + .Llit_6]
  jmp .L12
  .L11:
  cmp r13, 6
  jne .L13
  lea rax, [rip + .Llit_7]
  jmp .L14
  .L13:
  cmp r13, 7
  jne .L15
  lea rax, [rip + .Llit_8]
  jmp .L16
  .L15:
  cmp r13, 8
  jne .L17
  lea rax, [rip + .Llit_9]
  jmp .L18
  .L17:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, r13
  mov rdx, [rbp-24]
  call rt_trap_case
  .L18:
  .L16:
  .L14:
  .L12:
  .L10:
  .L8:
  .L6:
  .L4:
  .L2:
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov r12, [rdx]
  cmp r12, 8
  jne .L19
  lea rax, [rip + .Llit_10]
  jmp .L20
  .L19:
  cmp r12, 7
  jne .L21
  lea rax, [rip + .Llit_11]
  jmp .L22
  .L21:
  cmp r12, 6
  jne .L23
  lea rax, [rip + .Llit_12]
  jmp .L24
  .L23:
  cmp r12, 5
  jne .L25
  lea rax, [rip + .Llit_13]
  jmp .L26
  .L25:
  cmp r12, 4
  jne .L27
  lea rax, [rip + .Llit_14]
  jmp .L28
  .L27:
  cmp r12, 3
  jne .L29
  lea rax, [rip + .Llit_15]
  jmp .L30
  .L29:
  cmp r12, 2
  jne .L31
  lea rax, [rip + .Llit_16]
  jmp .L32
  .L31:
  cmp r12, 1
  jne .L33
  lea rax, [rip + .Llit_17]
  jmp .L34
  .L33:
  test r12, r12
  jne .L35
  lea rax, [rip + .Llit_18]
  jmp .L36
  .L35:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-48]
  call rt_trap_case
  .L36:
  .L34:
  .L32:
  .L30:
  .L28:
  .L26:
  .L24:
  .L22:
  .L20:
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 8
  jne .L37
  lea rax, [rip + .Llit_19]
  jmp .L38
  .L37:
  cmp rbx, 7
  jne .L39
  lea rax, [rip + .Llit_20]
  jmp .L40
  .L39:
  cmp rbx, 6
  jne .L41
  lea rax, [rip + .Llit_21]
  jmp .L42
  .L41:
  cmp rbx, 5
  jne .L43
  lea rax, [rip + .Llit_22]
  jmp .L44
  .L43:
  cmp rbx, 4
  jne .L45
  lea rax, [rip + .Llit_23]
  jmp .L46
  .L45:
  cmp rbx, 3
  jne .L47
  lea rax, [rip + .Llit_24]
  jmp .L48
  .L47:
  cmp rbx, 2
  jne .L49
  lea rax, [rip + .Llit_25]
  jmp .L50
  .L49:
  cmp rbx, 1
  jne .L51
  lea rax, [rip + .Llit_26]
  jmp .L52
  .L51:
  test rbx, rbx
  jne .L53
  lea rax, [rip + .Llit_27]
  jmp .L54
  .L53:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-72]
  call rt_trap_case
  .L54:
  .L52:
  .L50:
  .L48:
  .L46:
  .L44:
  .L42:
  .L40:
  .L38:
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldAll
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldAll:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldAll_lam0_1]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_allLdCodes]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldMsg
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldMsg:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L55:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov r13, [rdx]
  cmp r13, 8
  jne .L56
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, rdx
  jmp .L57
  .L56:
  cmp r13, 7
  jne .L58
  .L56x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, rdx
  jmp .L59
  .L58:
  cmp r13, 6
  jne .L60
  .L58x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L61
  .L60:
  cmp r13, 5
  jne .L62
  .L60x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L63
  .L62:
  cmp r13, 4
  jne .L64
  .L62x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L65
  .L64:
  cmp r13, 3
  jne .L66
  .L64x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L67
  .L66:
  cmp r13, 2
  jne .L68
  .L66x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L69
  .L68:
  cmp r13, 1
  jne .L70
  .L68x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L71
  .L70:
  test r13, r13
  jne .L72
  .L70x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L73
  .L72:
  lea rdi, [rip + .Llit_28]
  add rdi, 8
  mov rsi, r13
  mov rdx, [rbp-32]
  call rt_trap_case
  .L73:
  .L71:
  .L69:
  .L67:
  .L65:
  .L63:
  .L61:
  .L59:
  .L57:
  mov qword ptr [rbp-192], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-200], rax
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-216], rdx
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov qword ptr [rbp-232], rdx
  mov rax, [rbp-192]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov r12, [rdx]
  test r12, r12
  jne .L74
  lea rax, [rip + .Llit_1]
  jmp .L75
  .L74:
  cmp r12, 1
  jne .L76
  .L74x:
  lea rax, [rip + .Llit_2]
  jmp .L77
  .L76:
  cmp r12, 2
  jne .L78
  .L76x:
  lea rax, [rip + .Llit_3]
  jmp .L79
  .L78:
  cmp r12, 3
  jne .L80
  .L78x:
  lea rax, [rip + .Llit_4]
  jmp .L81
  .L80:
  cmp r12, 4
  jne .L82
  .L80x:
  lea rax, [rip + .Llit_5]
  jmp .L83
  .L82:
  cmp r12, 5
  jne .L84
  .L82x:
  lea rax, [rip + .Llit_6]
  jmp .L85
  .L84:
  cmp r12, 6
  jne .L86
  .L84x:
  lea rax, [rip + .Llit_7]
  jmp .L87
  .L86:
  cmp r12, 7
  jne .L88
  .L86x:
  lea rax, [rip + .Llit_8]
  jmp .L89
  .L88:
  cmp r12, 8
  jne .L90
  .L88x:
  lea rax, [rip + .Llit_9]
  jmp .L91
  .L90:
  lea rdi, [rip + .Llit_28]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-240]
  call rt_trap_case
  .L91:
  .L89:
  .L87:
  .L85:
  .L83:
  .L81:
  .L79:
  .L77:
  .L75:
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 8
  jne .L92
  lea rax, [rip + .Llit_10]
  jmp .L93
  .L92:
  cmp rbx, 7
  jne .L94
  .L92x:
  lea rax, [rip + .Llit_11]
  jmp .L95
  .L94:
  cmp rbx, 6
  jne .L96
  .L94x:
  lea rax, [rip + .Llit_12]
  jmp .L97
  .L96:
  cmp rbx, 5
  jne .L98
  .L96x:
  lea rax, [rip + .Llit_13]
  jmp .L99
  .L98:
  cmp rbx, 4
  jne .L100
  .L98x:
  lea rax, [rip + .Llit_14]
  jmp .L101
  .L100:
  cmp rbx, 3
  jne .L102
  .L100x:
  lea rax, [rip + .Llit_15]
  jmp .L103
  .L102:
  cmp rbx, 2
  jne .L104
  .L102x:
  lea rax, [rip + .Llit_16]
  jmp .L105
  .L104:
  cmp rbx, 1
  jne .L106
  .L104x:
  lea rax, [rip + .Llit_17]
  jmp .L107
  .L106:
  test rbx, rbx
  jne .L108
  .L106x:
  lea rax, [rip + .Llit_18]
  jmp .L109
  .L108:
  lea rdi, [rip + .Llit_28]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-264]
  call rt_trap_case
  .L109:
  .L107:
  .L105:
  .L103:
  .L101:
  .L99:
  .L97:
  .L95:
  .L93:
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-24]
  call vuna_Core_x46_vecToList
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-280]
  mov rsi, rax
  call rt_strSubstTemplate
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-216]
  mov rdx, [rbp-232]
  mov rcx, [rbp-256]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_diagNoLoc
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldErr
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldErr:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L110:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldMsg
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldErr1
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldErr1:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L111:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  call rt_array_empty
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldErr
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldErr4
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldErr4:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L112:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  call rt_array_empty
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-88], rax
  mov rax, 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-112], rax
  mov rax, 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-136], rax
  mov rax, 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldErr
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldErr2
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldErr2:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L113:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  call rt_array_empty
  mov qword ptr [rbp-48], rax
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldErr
.section .note.GNU-stack,"",@progbits
