.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 35
  .ascii "Vunac.Base.ErrorCatalog.codeDomain\000"
.Llit_1:
  .quad 1
  .ascii "_"
.Llit_2:
  .quad 2
  .ascii "LX"
.Llit_3:
  .quad 3
  .ascii "lex"
.Llit_4:
  .quad 2
  .ascii "PS"
.Llit_5:
  .quad 5
  .ascii "parse"
.Llit_6:
  .quad 2
  .ascii "RN"
.Llit_7:
  .quad 7
  .ascii "resolve"
.Llit_8:
  .quad 2
  .ascii "LD"
.Llit_9:
  .quad 4
  .ascii "load"
.Llit_10:
  .quad 3
  .ascii "PKG"
.Llit_11:
  .quad 7
  .ascii "package"
.Llit_12:
  .quad 2
  .ascii "TC"
.Llit_13:
  .quad 4
  .ascii "elab"
.Llit_14:
  .quad 2
  .ascii "CG"
.Llit_15:
  .quad 7
  .ascii "codegen"
.Llit_16:
  .quad 2
  .ascii "IC"
.Llit_17:
  .quad 8
  .ascii "internal"
.Llit_18:
  .quad 2
  .ascii "UN"
.Llit_19:
  .quad 5
  .ascii "usage"
.Llit_20:
  .quad 2
  .ascii "LN"
.Llit_21:
  .quad 4
  .ascii "lint"
.Llit_22:
  .quad 2
  .ascii "FX"
.Llit_23:
  .quad 6
  .ascii "effect"
.Llit_24:
  .quad 4
  .ascii "tool"
.Llit_25:
  .quad 6
  .ascii "syntax"
.Llit_26:
  .quad 5
  .ascii "types"
.Llit_27:
  .quad 8
  .ascii "quantity"
.Llit_28:
  .quad 5
  .ascii "style"
.Llit_29:
  .quad 7
  .ascii "effects"
.Llit_30:
  .quad 7
  .ascii "warning"
.Llit_31:
  .quad 5
  .ascii "error"
.Llit_32:
  .quad 36
  .ascii "Vunac.Base.ErrorCatalog.tcDescPairs\000"
.Llit_33:
  .quad 36
  .ascii "Vunac.Base.ErrorCatalog.cgDescPairs\000"
.Llit_34:
  .quad 36
  .ascii "Vunac.Base.ErrorCatalog.icDescPairs\000"
.Llit_35:
  .quad 37
  .ascii "Vunac.Base.ErrorCatalog.lexDescPairs\000"
.Llit_36:
  .quad 36
  .ascii "Vunac.Base.ErrorCatalog.psDescPairs\000"
.Llit_37:
  .quad 36
  .ascii "Vunac.Base.ErrorCatalog.rnDescPairs\000"
.Llit_38:
  .quad 37
  .ascii "Vunac.Base.ErrorCatalog.pkgDescPairs\000"
.Llit_39:
  .quad 38
  .ascii "Vunac.Base.ErrorCatalog.warnDescPairs\000"
.Llit_40:
  .quad 36
  .ascii "Vunac.Base.ErrorCatalog.ldDescPairs\000"
.Llit_41:
  .quad 35
  .ascii "Vunac.Base.ErrorCatalog.lookupDesc\000"
.section .text
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_codeDomain
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_codeDomain:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_split
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L1
  mov rax, [rbp-16]
  jmp .L2
  .L1:
  cmp rbx, 1
  jne .L3
  .L1x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+16]
  mov rax, [rbp-56]
  jmp .L4
  .L3:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-40]
  call rt_trap_case
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_diagPhaseOf
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_diagPhaseOf:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L5:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L6
  lea rax, [rip + .Llit_3]
  jmp .L7
  .L6:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L8
  lea rax, [rip + .Llit_5]
  jmp .L9
  .L8:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L10
  lea rax, [rip + .Llit_7]
  jmp .L11
  .L10:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L12
  lea rax, [rip + .Llit_9]
  jmp .L13
  .L12:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L14
  lea rax, [rip + .Llit_11]
  jmp .L15
  .L14:
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L16
  lea rax, [rip + .Llit_13]
  jmp .L17
  .L16:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L18
  lea rax, [rip + .Llit_15]
  jmp .L19
  .L18:
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L20
  lea rax, [rip + .Llit_17]
  jmp .L21
  .L20:
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L22
  lea rax, [rip + .Llit_19]
  jmp .L23
  .L22:
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L24
  lea rax, [rip + .Llit_21]
  jmp .L25
  .L24:
  mov rax, [rbp-16]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L26
  lea rax, [rip + .Llit_23]
  jmp .L27
  .L26:
  lea rax, [rip + .Llit_24]
  .L27:
  .L25:
  .L23:
  .L21:
  .L19:
  .L17:
  .L15:
  .L13:
  .L11:
  .L9:
  .L7:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_diagCategoryOf
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_diagCategoryOf:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L28:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L29
  lea rax, [rip + .Llit_25]
  jmp .L30
  .L29:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L31
  lea rax, [rip + .Llit_25]
  jmp .L32
  .L31:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L33
  lea rax, [rip + .Llit_7]
  jmp .L34
  .L33:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L35
  lea rax, [rip + .Llit_11]
  jmp .L36
  .L35:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L37
  lea rax, [rip + .Llit_11]
  jmp .L38
  .L37:
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L39
  lea rax, [rip + .Llit_26]
  jmp .L40
  .L39:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L41
  lea rax, [rip + .Llit_15]
  jmp .L42
  .L41:
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L43
  lea rax, [rip + .Llit_17]
  jmp .L44
  .L43:
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L45
  lea rax, [rip + .Llit_27]
  jmp .L46
  .L45:
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L47
  lea rax, [rip + .Llit_28]
  jmp .L48
  .L47:
  mov rax, [rbp-16]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L49
  lea rax, [rip + .Llit_29]
  jmp .L50
  .L49:
  lea rax, [rip + .Llit_24]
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_diagSeverityOf
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_diagSeverityOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L51:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L52
  lea rax, [rip + .Llit_30]
  jmp .L53
  .L52:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L54
  lea rax, [rip + .Llit_30]
  jmp .L55
  .L54:
  lea rax, [rip + .Llit_31]
  .L55:
  .L53:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_tcDescPairs
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_tcDescPairs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L56:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L57
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_tcDescPairs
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
  jmp .L58
  .L57:
  test rbx, rbx
  jne .L59
  .L57x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L60
  .L59:
  lea rdi, [rip + .Llit_32]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L60:
  .L58:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_cgDescPairs
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_cgDescPairs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L61:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L62
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_cgDescPairs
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
  jmp .L63
  .L62:
  test rbx, rbx
  jne .L64
  .L62x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L65
  .L64:
  lea rdi, [rip + .Llit_33]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L65:
  .L63:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_icDescPairs
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_icDescPairs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L66:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L67
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_icDescPairs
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
  jmp .L68
  .L67:
  test rbx, rbx
  jne .L69
  .L67x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L70
  .L69:
  lea rdi, [rip + .Llit_34]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L70:
  .L68:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_lexDescPairs
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_lexDescPairs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L71:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L72
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_lexDescPairs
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
  jmp .L73
  .L72:
  test rbx, rbx
  jne .L74
  .L72x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L75
  .L74:
  lea rdi, [rip + .Llit_35]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L75:
  .L73:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_psDescPairs
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_psDescPairs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L76:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L77
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_psDescPairs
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
  jmp .L78
  .L77:
  test rbx, rbx
  jne .L79
  .L77x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L80
  .L79:
  lea rdi, [rip + .Llit_36]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L80:
  .L78:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_rnDescPairs
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_rnDescPairs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L81:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L82
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_rnDescPairs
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
  jmp .L83
  .L82:
  test rbx, rbx
  jne .L84
  .L82x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L85
  .L84:
  lea rdi, [rip + .Llit_37]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L85:
  .L83:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_pkgDescPairs
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_pkgDescPairs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L86:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L87
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_pkgDescPairs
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
  jmp .L88
  .L87:
  test rbx, rbx
  jne .L89
  .L87x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L90
  .L89:
  lea rdi, [rip + .Llit_38]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L90:
  .L88:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_warnDescPairs
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_warnDescPairs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L91:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L92
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_warnDescPairs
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
  jmp .L93
  .L92:
  test rbx, rbx
  jne .L94
  .L92x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L95
  .L94:
  lea rdi, [rip + .Llit_39]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L95:
  .L93:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_ldDescPairs
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_ldDescPairs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L96:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L97
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_ldDescPairs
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
  jmp .L98
  .L97:
  test rbx, rbx
  jne .L99
  .L97x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L100
  .L99:
  lea rdi, [rip + .Llit_40]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  call rt_trap_case
  .L100:
  .L98:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_allDescPairs
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_allDescPairs:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov rdi, [rip + rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcAll]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_tcDescPairs
  mov qword ptr [rbp-16], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgAll]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_cgDescPairs
  mov qword ptr [rbp-24], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Internal_x46_icAll]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_icDescPairs
  mov qword ptr [rbp-32], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_lexAll]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_lexDescPairs
  mov qword ptr [rbp-40], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_LexParse_x46_psAll]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_psDescPairs
  mov qword ptr [rbp-48], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAll]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_rnDescPairs
  mov qword ptr [rbp-56], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAll]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_pkgDescPairs
  mov qword ptr [rbp-64], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnAll]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_warnDescPairs
  mov qword ptr [rbp-72], rax
  mov rdi, [rip + rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Load_x46_ldAll]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_ldDescPairs
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_lookupDesc
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_lookupDesc:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L101:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L102
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-16]
  call rt_str_eq
  test rax, rax
  je .L104
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L105
  .L104:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L101
  .L105:
  jmp .L103
  .L102:
  cmp qword ptr [rbp-40], 0
  jne .L106
  .L102x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L107
  .L106:
  lea rdi, [rip + .Llit_41]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L107:
  .L103:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_diagDescOf
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_diagDescOf:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L108:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_allDescPairs]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_lookupDesc
.section .note.GNU-stack,"",@progbits
