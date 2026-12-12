.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 38
  .ascii "Vunac.Base.ErrorCatalog.Load.ldCodeOf\000"
.Llit_1:
  .quad 40
  .ascii "Vunac.Base.ErrorCatalog.Load.ldTemplate\000"
.Llit_2:
  .quad 52
  .ascii "module <0> (layer <2>) cannot import <1> (layer <3>)"
.Llit_3:
  .quad 41
  .ascii "module <0> is not exported by package <1>"
.Llit_4:
  .quad 35
  .ascii "cannot find module <0> (roots: <1>)"
.Llit_5:
  .quad 49
  .ascii "module name <0> is reserved for the package entry"
.Llit_6:
  .quad 56
  .ascii "module header is not supported in the entry source (<0>)"
.Llit_7:
  .quad 54
  .ascii "module header is not supported in the entry file (<0>)"
.Llit_8:
  .quad 24
  .ascii "invalid module name: <0>"
.Llit_9:
  .quad 17
  .ascii "import cycle: <0>"
.Llit_10:
  .quad 25
  .ascii "entry file not found: <0>"
.Llit_11:
  .quad 36
  .ascii "Vunac.Base.ErrorCatalog.Load.ldDesc\000"
.Llit_12:
  .quad 12
  .ascii "\350\267\250\345\261\202\345\257\274\345\205\245"
.Llit_13:
  .quad 21
  .ascii "\346\250\241\345\235\227\346\234\252\350\242\253\345\214\205\345\257\274\345\207\272"
.Llit_14:
  .quad 15
  .ascii "\346\250\241\345\235\227\346\234\252\346\211\276\345\210\260"
.Llit_15:
  .quad 30
  .ascii "\345\205\245\345\217\243\346\250\241\345\235\227\345\220\215\344\277\235\347\225\231\347\273\231\345\205\245\345\217\243"
.Llit_16:
  .quad 30
  .ascii "\345\205\245\345\217\243\346\272\220\347\240\201\344\270\215\345\205\201\350\256\270\346\250\241\345\235\227\345\244\264"
.Llit_17:
  .quad 36
  .ascii "\345\205\245\345\217\243\346\226\207\344\273\266\344\270\215\345\205\201\350\256\270\350\277\231\347\247\215\346\250\241\345\235\227\345\244\264"
.Llit_18:
  .quad 15
  .ascii "\351\235\236\346\263\225\346\250\241\345\235\227\345\220\215"
.Llit_19:
  .quad 12
  .ascii "\345\257\274\345\205\245\345\276\252\347\216\257"
.Llit_20:
  .quad 21
  .ascii "\345\205\245\345\217\243\346\226\207\344\273\266\344\270\215\345\255\230\345\234\250"
.section .text
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldCodeText
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldCodeText:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  mov rdi, [rip + rt_caf_Show_3e145ddacaf73fcb_Vunac_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Load_x36_46_x36_LdCode]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46_show
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldCodeOf
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldCodeOf:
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
  mov rbx, [rdx]
  cmp rbx, 8
  jne .L2
  call rt_alloc16
  mov qword ptr [rbp-40], rax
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
  mov qword ptr [rbp-64], rax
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
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-88], rax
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
  mov qword ptr [rbp-104], rax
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
  mov qword ptr [rbp-120], rax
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
  mov qword ptr [rbp-136], rax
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
  mov qword ptr [rbp-152], rax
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
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L17
  .L16:
  test rbx, rbx
  jne .L18
  .L16x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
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
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldTemplate
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldTemplate:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L20:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 8
  jne .L21
  lea rax, [rip + .Llit_2]
  jmp .L22
  .L21:
  cmp rbx, 7
  jne .L23
  .L21x:
  lea rax, [rip + .Llit_3]
  jmp .L24
  .L23:
  cmp rbx, 6
  jne .L25
  .L23x:
  lea rax, [rip + .Llit_4]
  jmp .L26
  .L25:
  cmp rbx, 5
  jne .L27
  .L25x:
  lea rax, [rip + .Llit_5]
  jmp .L28
  .L27:
  cmp rbx, 4
  jne .L29
  .L27x:
  lea rax, [rip + .Llit_6]
  jmp .L30
  .L29:
  cmp rbx, 3
  jne .L31
  .L29x:
  lea rax, [rip + .Llit_7]
  jmp .L32
  .L31:
  cmp rbx, 2
  jne .L33
  .L31x:
  lea rax, [rip + .Llit_8]
  jmp .L34
  .L33:
  cmp rbx, 1
  jne .L35
  .L33x:
  lea rax, [rip + .Llit_9]
  jmp .L36
  .L35:
  test rbx, rbx
  jne .L37
  .L35x:
  lea rax, [rip + .Llit_10]
  jmp .L38
  .L37:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L38:
  .L36:
  .L34:
  .L32:
  .L30:
  .L28:
  .L26:
  .L24:
  .L22:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldDesc
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldDesc:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L39:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 8
  jne .L40
  lea rax, [rip + .Llit_12]
  jmp .L41
  .L40:
  cmp rbx, 7
  jne .L42
  .L40x:
  lea rax, [rip + .Llit_13]
  jmp .L43
  .L42:
  cmp rbx, 6
  jne .L44
  .L42x:
  lea rax, [rip + .Llit_14]
  jmp .L45
  .L44:
  cmp rbx, 5
  jne .L46
  .L44x:
  lea rax, [rip + .Llit_15]
  jmp .L47
  .L46:
  cmp rbx, 4
  jne .L48
  .L46x:
  lea rax, [rip + .Llit_16]
  jmp .L49
  .L48:
  cmp rbx, 3
  jne .L50
  .L48x:
  lea rax, [rip + .Llit_17]
  jmp .L51
  .L50:
  cmp rbx, 2
  jne .L52
  .L50x:
  lea rax, [rip + .Llit_18]
  jmp .L53
  .L52:
  cmp rbx, 1
  jne .L54
  .L52x:
  lea rax, [rip + .Llit_19]
  jmp .L55
  .L54:
  test rbx, rbx
  jne .L56
  .L54x:
  lea rax, [rip + .Llit_20]
  jmp .L57
  .L56:
  lea rdi, [rip + .Llit_11]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L57:
  .L55:
  .L53:
  .L51:
  .L49:
  .L47:
  .L45:
  .L43:
  .L41:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_allLdCodes
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_allLdCodes:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rdi, [rip + rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Load_x36_46_x36_LdCode]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Enumerate_x46_allValues
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldAll_lam58
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldAll_lam58:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldCodeText
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldTemplate
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldDesc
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
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldAll
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldAll:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldAll_lam58_1]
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
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L59:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldCodeOf
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-56], rdx
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov qword ptr [rbp-72], rdx
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldCodeText
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldTemplate
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_CatalogSupport_x46_diagBody
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rcx, [rbp-80]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_CatalogSupport_x46_mkDiag
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldErr
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldErr:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L60:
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
  .L61:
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
  .L62:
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
  .L63:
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
