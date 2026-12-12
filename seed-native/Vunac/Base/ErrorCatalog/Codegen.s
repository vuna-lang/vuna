.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 38
  .ascii "Vunac.Base.ErrorCatalog.Codegen.cgAll\000"
.Llit_1:
  .quad 18
  .ascii "CG_DependencyCycle"
.Llit_2:
  .quad 29
  .ascii "CG_InterpCannotExecuteEffects"
.Llit_3:
  .quad 9
  .ascii "CG_NoMain"
.Llit_4:
  .quad 20
  .ascii "CG_TypeUsedAtRuntime"
.Llit_5:
  .quad 17
  .ascii "CG_AxiomAtRuntime"
.Llit_6:
  .quad 21
  .ascii "CG_ListBridgeRequired"
.Llit_7:
  .quad 15
  .ascii "CG_MainNotValue"
.Llit_8:
  .quad 27
  .ascii "CG_RecursiveValueDefinition"
.Llit_9:
  .quad 26
  .ascii "CG_TypeLevelBindingRuntime"
.Llit_10:
  .quad 23
  .ascii "CG_TypeLevelNameRuntime"
.Llit_11:
  .quad 25
  .ascii "CG_UnsolvedMetavarRuntime"
.Llit_12:
  .quad 18
  .ascii "CG_BackendRejected"
.Llit_13:
  .quad 27
  .ascii "CG_RuntimeSymbolUnsupported"
.Llit_14:
  .quad 56
  .ascii "runtime symbol <1> is not supported by this target (<0>)"
.Llit_15:
  .quad 3
  .ascii "<0>"
.Llit_16:
  .quad 40
  .ascii "unsolved metavariable in runtime code<0>"
.Llit_17:
  .quad 38
  .ascii "type-level name <0> is used at runtime"
.Llit_18:
  .quad 41
  .ascii "type-level binding <0> is used at runtime"
.Llit_19:
  .quad 93
  .ascii "top-level value definition <0> cannot be recursive, so make it a function or remove the cycle"
.Llit_20:
  .quad 118
  .ascii "builtin <0> requires the canonical Base.Data.List.List declaration from vuna-base (no base dependency in this package)"
.Llit_21:
  .quad 66
  .ascii "axiom <0> cannot be used at runtime (it has no runtime definition)"
.Llit_22:
  .quad 25
  .ascii "a type is used at runtime"
.Llit_23:
  .quad 18
  .ascii "no main definition"
.Llit_24:
  .quad 46
  .ascii "main does not reduce to a value (stuck at <0>)"
.Llit_25:
  .quad 87
  .ascii "interp cannot execute effects (main : Eff [] a), so compile and run the program instead"
.Llit_26:
  .quad 44
  .ascii "dependency cycle between runtime definitions"
.Llit_27:
  .quad 39
  .ascii "\350\277\220\350\241\214\346\227\266\347\254\246\345\217\267\345\234\250\350\257\245\347\233\256\346\240\207\344\270\212\344\270\215\345\217\257\347\224\250"
.Llit_28:
  .quad 63
  .ascii "\345\220\216\347\253\257\346\213\222\347\273\235\347\224\237\346\210\220\350\257\245\347\250\213\345\272\217\357\274\210\347\233\256\346\240\207\350\203\275\345\212\233\346\210\226\345\220\216\347\253\257\344\270\215\345\217\230\345\274\217\357\274\211"
.Llit_29:
  .quad 39
  .ascii "\350\277\220\350\241\214\346\227\266\344\273\243\347\240\201\344\270\255\345\255\230\345\234\250\346\234\252\350\247\243\345\205\203\345\217\230\351\207\217"
.Llit_30:
  .quad 33
  .ascii "\347\261\273\345\236\213\347\272\247\345\220\215\345\255\227\345\207\272\347\216\260\345\234\250\350\277\220\350\241\214\346\227\266"
.Llit_31:
  .quad 33
  .ascii "\347\261\273\345\236\213\347\272\247\347\273\221\345\256\232\345\207\272\347\216\260\345\234\250\350\277\220\350\241\214\346\227\266"
.Llit_32:
  .quad 48
  .ascii "\351\200\222\345\275\222\347\273\204\344\270\255\347\232\204\351\233\266\345\217\202\345\200\274\345\256\232\344\271\211\346\227\240\346\263\225\345\256\211\345\205\250\347\224\237\346\210\220"
.Llit_33:
  .quad 20
  .ascii "main \346\234\252\345\275\222\347\272\246\344\270\272\345\200\274"
.Llit_34:
  .quad 95
  .ascii "\345\206\205\345\273\272\351\234\200\350\246\201 vuna-base \347\232\204 Base.Data.List.List \345\243\260\346\230\216\346\211\215\350\203\275\346\241\245\346\216\245\357\274\214\344\275\206\345\214\205\345\206\205\346\262\241\346\234\211 base \344\276\235\350\265\226"
.Llit_35:
  .quad 54
  .ascii "axiom \345\207\272\347\216\260\345\234\250\350\277\220\350\241\214\346\227\266\357\274\210\345\256\203\346\262\241\346\234\211\350\277\220\350\241\214\346\227\266\345\256\232\344\271\211\357\274\211"
.Llit_36:
  .quad 24
  .ascii "\347\261\273\345\236\213\345\207\272\347\216\260\345\234\250\350\277\220\350\241\214\346\227\266"
.Llit_37:
  .quad 24
  .ascii "\345\205\245\345\217\243\347\274\272\345\260\221 main \345\256\232\344\271\211"
.Llit_38:
  .quad 25
  .ascii "interp \344\270\215\350\203\275\346\211\247\350\241\214\346\225\210\345\272\224"
.Llit_39:
  .quad 30
  .ascii "\350\277\220\350\241\214\346\227\266\345\256\232\344\271\211\351\227\264\344\276\235\350\265\226\346\210\220\347\216\257"
.Llit_40:
  .quad 38
  .ascii "Vunac.Base.ErrorCatalog.Codegen.cgMsg\000"
.section .text
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_allCgCodes
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_allCgCodes:
  push rbp
  mov rbp, rsp
  sub rsp, 416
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
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-160], rdx
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-176], rdx
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov qword ptr [rbp-192], rdx
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov qword ptr [rbp-208], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-232], rdx
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-248], rdx
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-264], rdx
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-280], rdx
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-296], rdx
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-312], rdx
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-328], rdx
  call rt_alloc32
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-344], rdx
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-360], rdx
  call rt_alloc32
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-376], rdx
  call rt_alloc32
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-392], rdx
  call rt_alloc32
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-408], rdx
  call rt_alloc32
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-408]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgAll_lam0
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgAll_lam0:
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
  cmp r13, 9
  jne .L19
  lea rax, [rip + .Llit_10]
  jmp .L20
  .L19:
  cmp r13, 10
  jne .L21
  lea rax, [rip + .Llit_11]
  jmp .L22
  .L21:
  cmp r13, 11
  jne .L23
  lea rax, [rip + .Llit_12]
  jmp .L24
  .L23:
  cmp r13, 12
  jne .L25
  lea rax, [rip + .Llit_13]
  jmp .L26
  .L25:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, r13
  mov rdx, [rbp-24]
  call rt_trap_case
  .L26:
  .L24:
  .L22:
  .L20:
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
  cmp r12, 12
  jne .L27
  lea rax, [rip + .Llit_14]
  jmp .L28
  .L27:
  cmp r12, 11
  jne .L29
  lea rax, [rip + .Llit_15]
  jmp .L30
  .L29:
  cmp r12, 10
  jne .L31
  lea rax, [rip + .Llit_16]
  jmp .L32
  .L31:
  cmp r12, 9
  jne .L33
  lea rax, [rip + .Llit_17]
  jmp .L34
  .L33:
  cmp r12, 8
  jne .L35
  lea rax, [rip + .Llit_18]
  jmp .L36
  .L35:
  cmp r12, 7
  jne .L37
  lea rax, [rip + .Llit_19]
  jmp .L38
  .L37:
  cmp r12, 5
  jne .L39
  lea rax, [rip + .Llit_20]
  jmp .L40
  .L39:
  cmp r12, 4
  jne .L41
  lea rax, [rip + .Llit_21]
  jmp .L42
  .L41:
  cmp r12, 3
  jne .L43
  lea rax, [rip + .Llit_22]
  jmp .L44
  .L43:
  cmp r12, 2
  jne .L45
  lea rax, [rip + .Llit_23]
  jmp .L46
  .L45:
  cmp r12, 6
  jne .L47
  lea rax, [rip + .Llit_24]
  jmp .L48
  .L47:
  cmp r12, 1
  jne .L49
  lea rax, [rip + .Llit_25]
  jmp .L50
  .L49:
  test r12, r12
  jne .L51
  lea rax, [rip + .Llit_26]
  jmp .L52
  .L51:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-48]
  call rt_trap_case
  .L52:
  .L50:
  .L48:
  .L46:
  .L44:
  .L42:
  .L40:
  .L38:
  .L36:
  .L34:
  .L32:
  .L30:
  .L28:
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 12
  jne .L53
  lea rax, [rip + .Llit_27]
  jmp .L54
  .L53:
  cmp rbx, 11
  jne .L55
  lea rax, [rip + .Llit_28]
  jmp .L56
  .L55:
  cmp rbx, 10
  jne .L57
  lea rax, [rip + .Llit_29]
  jmp .L58
  .L57:
  cmp rbx, 9
  jne .L59
  lea rax, [rip + .Llit_30]
  jmp .L60
  .L59:
  cmp rbx, 8
  jne .L61
  lea rax, [rip + .Llit_31]
  jmp .L62
  .L61:
  cmp rbx, 7
  jne .L63
  lea rax, [rip + .Llit_32]
  jmp .L64
  .L63:
  cmp rbx, 6
  jne .L65
  lea rax, [rip + .Llit_33]
  jmp .L66
  .L65:
  cmp rbx, 5
  jne .L67
  lea rax, [rip + .Llit_34]
  jmp .L68
  .L67:
  cmp rbx, 4
  jne .L69
  lea rax, [rip + .Llit_35]
  jmp .L70
  .L69:
  cmp rbx, 3
  jne .L71
  lea rax, [rip + .Llit_36]
  jmp .L72
  .L71:
  cmp rbx, 2
  jne .L73
  lea rax, [rip + .Llit_37]
  jmp .L74
  .L73:
  cmp rbx, 1
  jne .L75
  lea rax, [rip + .Llit_38]
  jmp .L76
  .L75:
  test rbx, rbx
  jne .L77
  lea rax, [rip + .Llit_39]
  jmp .L78
  .L77:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-72]
  call rt_trap_case
  .L78:
  .L76:
  .L74:
  .L72:
  .L70:
  .L68:
  .L66:
  .L64:
  .L62:
  .L60:
  .L58:
  .L56:
  .L54:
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
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgAll
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgAll:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgAll_lam0_1]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_allCgCodes]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgMsg
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgMsg:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L79:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r13, rax
  cmp r13, 12
  jne .L80
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, rdx
  jmp .L81
  .L80:
  cmp r13, 11
  jne .L82
  .L80x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, rdx
  jmp .L83
  .L82:
  cmp r13, 10
  jne .L84
  .L82x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, rdx
  jmp .L85
  .L84:
  cmp r13, 9
  jne .L86
  .L84x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, rdx
  jmp .L87
  .L86:
  cmp r13, 8
  jne .L88
  .L86x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, rdx
  jmp .L89
  .L88:
  cmp r13, 7
  jne .L90
  .L88x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, rdx
  jmp .L91
  .L90:
  cmp r13, 6
  jne .L92
  .L90x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L93
  .L92:
  cmp r13, 5
  jne .L94
  .L92x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L95
  .L94:
  cmp r13, 4
  jne .L96
  .L94x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L97
  .L96:
  cmp r13, 3
  jne .L98
  .L96x:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L99
  .L98:
  cmp r13, 2
  jne .L100
  .L98x:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L101
  .L100:
  cmp r13, 1
  jne .L102
  .L100x:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L103
  .L102:
  test r13, r13
  jne .L104
  .L102x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L105
  .L104:
  lea rdi, [rip + .Llit_40]
  add rdi, 8
  mov rsi, r13
  mov rdx, [rbp-32]
  call rt_trap_case
  .L105:
  .L103:
  .L101:
  .L99:
  .L97:
  .L95:
  .L93:
  .L91:
  .L89:
  .L87:
  .L85:
  .L83:
  .L81:
  mov qword ptr [rbp-224], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-232], rax
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-248], rdx
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-264], rdx
  mov rax, [rbp-224]
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov r12, [rdx]
  test r12, r12
  jne .L106
  lea rax, [rip + .Llit_1]
  jmp .L107
  .L106:
  cmp r12, 1
  jne .L108
  .L106x:
  lea rax, [rip + .Llit_2]
  jmp .L109
  .L108:
  cmp r12, 2
  jne .L110
  .L108x:
  lea rax, [rip + .Llit_3]
  jmp .L111
  .L110:
  cmp r12, 3
  jne .L112
  .L110x:
  lea rax, [rip + .Llit_4]
  jmp .L113
  .L112:
  cmp r12, 4
  jne .L114
  .L112x:
  lea rax, [rip + .Llit_5]
  jmp .L115
  .L114:
  cmp r12, 5
  jne .L116
  .L114x:
  lea rax, [rip + .Llit_6]
  jmp .L117
  .L116:
  cmp r12, 6
  jne .L118
  .L116x:
  lea rax, [rip + .Llit_7]
  jmp .L119
  .L118:
  cmp r12, 7
  jne .L120
  .L118x:
  lea rax, [rip + .Llit_8]
  jmp .L121
  .L120:
  cmp r12, 8
  jne .L122
  .L120x:
  lea rax, [rip + .Llit_9]
  jmp .L123
  .L122:
  cmp r12, 9
  jne .L124
  .L122x:
  lea rax, [rip + .Llit_10]
  jmp .L125
  .L124:
  cmp r12, 10
  jne .L126
  .L124x:
  lea rax, [rip + .Llit_11]
  jmp .L127
  .L126:
  cmp r12, 11
  jne .L128
  .L126x:
  lea rax, [rip + .Llit_12]
  jmp .L129
  .L128:
  cmp r12, 12
  jne .L130
  .L128x:
  lea rax, [rip + .Llit_13]
  jmp .L131
  .L130:
  lea rdi, [rip + .Llit_40]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-272]
  call rt_trap_case
  .L131:
  .L129:
  .L127:
  .L125:
  .L123:
  .L121:
  .L119:
  .L117:
  .L115:
  .L113:
  .L111:
  .L109:
  .L107:
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 12
  jne .L132
  lea rax, [rip + .Llit_14]
  jmp .L133
  .L132:
  cmp rbx, 11
  jne .L134
  .L132x:
  lea rax, [rip + .Llit_15]
  jmp .L135
  .L134:
  cmp rbx, 10
  jne .L136
  .L134x:
  lea rax, [rip + .Llit_16]
  jmp .L137
  .L136:
  cmp rbx, 9
  jne .L138
  .L136x:
  lea rax, [rip + .Llit_17]
  jmp .L139
  .L138:
  cmp rbx, 8
  jne .L140
  .L138x:
  lea rax, [rip + .Llit_18]
  jmp .L141
  .L140:
  cmp rbx, 7
  jne .L142
  .L140x:
  lea rax, [rip + .Llit_19]
  jmp .L143
  .L142:
  cmp rbx, 5
  jne .L144
  .L142x:
  lea rax, [rip + .Llit_20]
  jmp .L145
  .L144:
  cmp rbx, 4
  jne .L146
  .L144x:
  lea rax, [rip + .Llit_21]
  jmp .L147
  .L146:
  cmp rbx, 3
  jne .L148
  .L146x:
  lea rax, [rip + .Llit_22]
  jmp .L149
  .L148:
  cmp rbx, 2
  jne .L150
  .L148x:
  lea rax, [rip + .Llit_23]
  jmp .L151
  .L150:
  cmp rbx, 6
  jne .L152
  .L150x:
  lea rax, [rip + .Llit_24]
  jmp .L153
  .L152:
  cmp rbx, 1
  jne .L154
  .L152x:
  lea rax, [rip + .Llit_25]
  jmp .L155
  .L154:
  test rbx, rbx
  jne .L156
  .L154x:
  lea rax, [rip + .Llit_26]
  jmp .L157
  .L156:
  lea rdi, [rip + .Llit_40]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-296]
  call rt_trap_case
  .L157:
  .L155:
  .L153:
  .L151:
  .L149:
  .L147:
  .L145:
  .L143:
  .L141:
  .L139:
  .L137:
  .L135:
  .L133:
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-24]
  call vuna_Core_x46_vecToList
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-312]
  mov rsi, rax
  call rt_strSubstTemplate
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-232]
  mov rsi, [rbp-248]
  mov rdx, [rbp-264]
  mov rcx, [rbp-288]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_diagNoLoc
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErr
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErr:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L158:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgMsg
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
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErr0
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErr0:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L159:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  call rt_array_empty
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgMsg
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErr1
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErr1:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L160:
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
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErr
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErr2
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErr2:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L161:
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
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErr
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErrDefAt
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErrDefAt:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L162:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgMsg
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_withContext
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
