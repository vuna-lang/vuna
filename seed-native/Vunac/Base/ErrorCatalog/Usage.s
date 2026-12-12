.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 41
  .ascii "Vunac.Base.ErrorCatalog.Usage.warnCodeOf\000"
.Llit_1:
  .quad 43
  .ascii "Vunac.Base.ErrorCatalog.Usage.warnTemplate\000"
.Llit_2:
  .quad 50
  .ascii "catch-all hides missing constructor(s) of <0>: <1>"
.Llit_3:
  .quad 86
  .ascii "target <0> does not fully implement effect <1>: unsupported operations trap at runtime"
.Llit_4:
  .quad 34
  .ascii "binder <0> shadows an outer binder"
.Llit_5:
  .quad 37
  .ascii "module <0> is imported but never used"
.Llit_6:
  .quad 28
  .ascii "definition <0> is never used"
.Llit_7:
  .quad 24
  .ascii "binder <0> is never used"
.Llit_8:
  .quad 69
  .ascii "redundant literal branch: <0> is already covered by an earlier branch"
.Llit_9:
  .quad 73
  .ascii "redundant constructor branch: <0> is already covered by an earlier branch"
.Llit_10:
  .quad 43
  .ascii "unreachable branch: a catch-all precedes it"
.Llit_11:
  .quad 39
  .ascii "Vunac.Base.ErrorCatalog.Usage.warnDesc\000"
.Llit_12:
  .quad 45
  .ascii "\345\205\234\345\272\225\345\210\206\346\224\257\346\216\251\347\233\226\344\272\206\346\227\217\351\207\214\346\234\252\345\206\231\347\232\204\346\236\204\351\200\240\345\255\220"
.Llit_13:
  .quad 45
  .ascii "\347\233\256\346\240\207\344\270\215\345\256\236\347\216\260\345\205\245\345\217\243\350\241\214\345\243\260\346\230\216\347\232\204\345\206\205\345\273\272\346\225\210\345\272\224"
.Llit_14:
  .quad 25
  .ascii "\351\201\256\350\224\275\345\244\226\345\261\202\345\220\214\345\220\215 binder"
.Llit_15:
  .quad 18
  .ascii "\346\234\252\344\275\277\347\224\250\347\232\204\345\257\274\345\205\245"
.Llit_16:
  .quad 18
  .ascii "\346\234\252\344\275\277\347\224\250\347\232\204\345\256\232\344\271\211"
.Llit_17:
  .quad 19
  .ascii "\346\234\252\344\275\277\347\224\250\347\232\204 binder"
.Llit_18:
  .quad 21
  .ascii "\345\206\227\344\275\231\345\255\227\351\235\242\351\207\217\345\210\206\346\224\257"
.Llit_19:
  .quad 21
  .ascii "\345\206\227\344\275\231\346\236\204\351\200\240\345\255\220\345\210\206\346\224\257"
.Llit_20:
  .quad 36
  .ascii "\345\205\234\345\272\225\345\210\206\346\224\257\344\271\213\345\220\216\347\232\204\345\210\206\346\224\257\344\270\215\345\217\257\350\276\276"
.Llit_21:
  .quad 0
  .ascii ""
.section .text
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnCodeText
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnCodeText:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  mov rdi, [rip + rt_caf_Show_3e145ddacaf73fcb_Vunac_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Usage_x36_46_x36_WarnCode]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46_show
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnCodeOf
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnCodeOf:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 8
  jne .L2
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, rdx
  jmp .L3
  .L2:
  cmp rbx, 7
  jne .L4
  .L2x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, rdx
  jmp .L5
  .L4:
  cmp rbx, 6
  jne .L6
  .L4x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L7
  .L6:
  cmp rbx, 5
  jne .L8
  .L6x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L9
  .L8:
  cmp rbx, 4
  jne .L10
  .L8x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L11
  .L10:
  cmp rbx, 3
  jne .L12
  .L10x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L13
  .L12:
  cmp rbx, 2
  jne .L14
  .L12x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L15
  .L14:
  cmp rbx, 1
  jne .L16
  .L14x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L17
  .L16:
  test rbx, rbx
  jne .L18
  .L16x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L19
  .L18:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L19:
  .L17:
  .L15:
  .L13:
  .L11:
  .L9:
  .L7:
  .L5:
  .L3:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnCode
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnCode:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L20:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnCodeOf
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnCodeText
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnTemplate
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnTemplate:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L21:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 8
  jne .L22
  lea rax, [rip + .Llit_2]
  jmp .L23
  .L22:
  cmp rbx, 7
  jne .L24
  .L22x:
  lea rax, [rip + .Llit_3]
  jmp .L25
  .L24:
  cmp rbx, 6
  jne .L26
  .L24x:
  lea rax, [rip + .Llit_4]
  jmp .L27
  .L26:
  cmp rbx, 5
  jne .L28
  .L26x:
  lea rax, [rip + .Llit_5]
  jmp .L29
  .L28:
  cmp rbx, 4
  jne .L30
  .L28x:
  lea rax, [rip + .Llit_6]
  jmp .L31
  .L30:
  cmp rbx, 3
  jne .L32
  .L30x:
  lea rax, [rip + .Llit_7]
  jmp .L33
  .L32:
  cmp rbx, 2
  jne .L34
  .L32x:
  lea rax, [rip + .Llit_8]
  jmp .L35
  .L34:
  cmp rbx, 1
  jne .L36
  .L34x:
  lea rax, [rip + .Llit_9]
  jmp .L37
  .L36:
  test rbx, rbx
  jne .L38
  .L36x:
  lea rax, [rip + .Llit_10]
  jmp .L39
  .L38:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L39:
  .L37:
  .L35:
  .L33:
  .L31:
  .L29:
  .L27:
  .L25:
  .L23:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnDesc
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnDesc:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L40:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 8
  jne .L41
  lea rax, [rip + .Llit_12]
  jmp .L42
  .L41:
  cmp rbx, 7
  jne .L43
  .L41x:
  lea rax, [rip + .Llit_13]
  jmp .L44
  .L43:
  cmp rbx, 6
  jne .L45
  .L43x:
  lea rax, [rip + .Llit_14]
  jmp .L46
  .L45:
  cmp rbx, 5
  jne .L47
  .L45x:
  lea rax, [rip + .Llit_15]
  jmp .L48
  .L47:
  cmp rbx, 4
  jne .L49
  .L47x:
  lea rax, [rip + .Llit_16]
  jmp .L50
  .L49:
  cmp rbx, 3
  jne .L51
  .L49x:
  lea rax, [rip + .Llit_17]
  jmp .L52
  .L51:
  cmp rbx, 2
  jne .L53
  .L51x:
  lea rax, [rip + .Llit_18]
  jmp .L54
  .L53:
  cmp rbx, 1
  jne .L55
  .L53x:
  lea rax, [rip + .Llit_19]
  jmp .L56
  .L55:
  test rbx, rbx
  jne .L57
  .L55x:
  lea rax, [rip + .Llit_20]
  jmp .L58
  .L57:
  lea rdi, [rip + .Llit_11]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L58:
  .L56:
  .L54:
  .L52:
  .L50:
  .L48:
  .L46:
  .L44:
  .L42:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnMsg
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnMsg:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L59:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnCodeOf
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-64], rdx
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov qword ptr [rbp-80], rdx
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnCodeText
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnTemplate
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_CatalogSupport_x46_diagBody
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-64]
  mov rdx, [rbp-80]
  mov rcx, [rbp-88]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_diagNoLoc
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnDiagAt
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnDiagAt:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L60:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-56], rdx
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-96], rdx
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnMsg
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_withLabel
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnDiagAtMod
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnDiagAtMod:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L61:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnDiagAt
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L62
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L62:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L63:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_targetEffectWarn
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_targetEffectWarn:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L64:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-40], rdx
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-56], rdx
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-72], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnCode
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnCodeOf
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnTemplate
  mov qword ptr [rbp-160], rax
  call rt_array_empty
  mov qword ptr [rbp-168], rax
  mov rax, 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-192], rax
  mov rax, 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-200]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_CatalogSupport_x46_diagBody
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rcx, [rbp-112]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_diagNoLoc
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_allWarnCodes
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_allWarnCodes:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rdi, [rip + rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Usage_x36_46_x36_WarnCode]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Enumerate_x46_allValues
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnAll_lam65
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnAll_lam65:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnCodeText
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnTemplate
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnDesc
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnAll
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnAll:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnAll_lam65_1]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_allWarnCodes]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.section .note.GNU-stack,"",@progbits
