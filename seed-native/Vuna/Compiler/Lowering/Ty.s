.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 92
  .ascii "constructor field type mentions a type variable outside the family's runtime parameter slots"
.Llit_1:
  .quad 51
  .ascii "constructor field type head is not a known family: "
.Llit_2:
  .quad 47
  .ascii "constructor field type has no runtime rendering"
.Llit_3:
  .quad 45
  .ascii "constructor telescope does not match its type"
.Llit_4:
  .quad 50
  .ascii "constructor keep flag disagrees with telescope rig"
.Llit_5:
  .quad 47
  .ascii "constructor opaque flags shorter than its shape"
.Llit_6:
  .quad 53
  .ascii "constructor shape has more binders than its telescope"
.Llit_7:
  .quad 46
  .ascii "constructor opaque flags longer than its shape"
.Llit_8:
  .quad 8
  .ascii "record `"
.Llit_9:
  .quad 6
  .ascii "` has "
.Llit_10:
  .quad 20
  .ascii " runtime fields but "
.Llit_11:
  .quad 12
  .ascii " field types"
.Llit_12:
  .quad 49
  .ascii "record family must have exactly one constructor: "
.Llit_13:
  .quad 58
  .ascii "unboxed constructor does not have exactly one kept field: "
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_reprTyIr
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_reprTyIr:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_intTypeName]
  call rt_str_eq
  test rax, rax
  je .L1
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-32], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L2
  .L1:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_strTypeName]
  call rt_str_eq
  test rax, rax
  je .L3
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-56], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L4
  .L3:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_floatTypeName]
  call rt_str_eq
  test rax, rax
  je .L5
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L6
  .L5:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_canonicalReprOf
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L7
  mov rdx, [rbp-104]
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L9
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-152], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L10
  .L9:
  cmp qword ptr [rbp-136], 1
  jne .L11
  .L9x:
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-176], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L12
  .L11:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L12:
  .L10:
  jmp .L8
  .L7:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L8:
  .L6:
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderTyIntrinsicWith
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderTyIntrinsicWith:
  push rbp
  mov rbp, rsp
  sub rsp, 784
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L13:
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_arrayTypeName]
  call rt_str_eq
  test rax, rax
  je .L14
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L16
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L18
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L20
  mov rsi, [rbp-96]
  mov rdi, [rbp-88]
  mov r11, [rdi]
  call r11
  jmp .L21
  .L20:
  sub rsp, 8
  mov rax, [rbp-96]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-88]
  call rt_apply
  add rsp, 16
  .L21:
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-120], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L19
  .L18:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L19:
  jmp .L17
  .L16:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L17:
  jmp .L15
  .L14:
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_cellTypeName]
  call rt_str_eq
  test rax, rax
  je .L22
  mov rax, [rbp-32]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L24
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-152]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 0
  jne .L26
  mov rax, [rbp-16]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-200]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L28
  mov rsi, [rbp-208]
  mov rdi, [rbp-200]
  mov r11, [rdi]
  call r11
  jmp .L29
  .L28:
  sub rsp, 8
  mov rax, [rbp-208]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-200]
  call rt_apply
  add rsp, 16
  .L29:
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-232], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L27
  .L26:
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L27:
  jmp .L25
  .L24:
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L25:
  jmp .L23
  .L22:
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_marrayTypeName]
  call rt_str_eq
  test rax, rax
  je .L30
  mov rax, [rbp-32]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 1
  jne .L32
  mov rdx, [rbp-264]
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-264]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  cmp qword ptr [rbp-304], 0
  jne .L34
  mov rax, [rbp-16]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-312]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L36
  mov rsi, [rbp-320]
  mov rdi, [rbp-312]
  mov r11, [rdi]
  call r11
  jmp .L37
  .L36:
  sub rsp, 8
  mov rax, [rbp-320]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-312]
  call rt_apply
  add rsp, 16
  .L37:
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-344], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L35
  .L34:
  call rt_alloc16
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L35:
  jmp .L33
  .L32:
  call rt_alloc16
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L33:
  jmp .L31
  .L30:
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_mdynArrayTypeName]
  call rt_str_eq
  test rax, rax
  je .L38
  mov rax, [rbp-32]
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-384], rax
  cmp qword ptr [rbp-384], 1
  jne .L40
  mov rdx, [rbp-376]
  mov rax, [rdx+8]
  mov rdx, [rbp-376]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-416], rax
  cmp qword ptr [rbp-416], 0
  jne .L42
  call rt_alloc16
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-432], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-432]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-448], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-448]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L43
  .L42:
  call rt_alloc16
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L43:
  jmp .L41
  .L40:
  call rt_alloc16
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L41:
  jmp .L39
  .L38:
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_mbufferTypeName]
  call rt_str_eq
  test rax, rax
  je .L44
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov qword ptr [rbp-488], rax
  cmp qword ptr [rbp-488], 0
  jne .L46
  call rt_alloc16
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-504], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-504]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-520], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-520]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L47
  .L46:
  call rt_alloc16
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L47:
  jmp .L45
  .L44:
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_threadTypeName]
  call rt_str_eq
  test rax, rax
  je .L48
  mov rax, [rbp-32]
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-552], rax
  cmp qword ptr [rbp-552], 1
  jne .L50
  mov rdx, [rbp-544]
  mov rax, [rdx+8]
  mov rdx, [rbp-544]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-584], rax
  cmp qword ptr [rbp-584], 0
  jne .L52
  call rt_alloc16
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-600], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-600]
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L53
  .L52:
  call rt_alloc16
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L53:
  jmp .L51
  .L50:
  call rt_alloc16
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L51:
  jmp .L49
  .L48:
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_mutexTypeName]
  call rt_str_eq
  test rax, rax
  je .L54
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov qword ptr [rbp-640], rax
  cmp qword ptr [rbp-640], 0
  jne .L56
  call rt_alloc16
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-656], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-656]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L57
  .L56:
  call rt_alloc16
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L57:
  jmp .L55
  .L54:
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_condvarTypeName]
  call rt_str_eq
  test rax, rax
  je .L58
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov qword ptr [rbp-688], rax
  cmp qword ptr [rbp-688], 0
  jne .L60
  call rt_alloc16
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-704], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-704]
  mov rdx, [rbp-712]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L61
  .L60:
  call rt_alloc16
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L61:
  jmp .L59
  .L58:
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_atomicTypeName]
  call rt_str_eq
  test rax, rax
  je .L62
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov qword ptr [rbp-736], rax
  cmp qword ptr [rbp-736], 0
  jne .L64
  call rt_alloc16
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-752], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-752]
  mov rdx, [rbp-760]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L65
  .L64:
  call rt_alloc16
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L65:
  jmp .L63
  .L62:
  call rt_alloc16
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L63:
  .L59:
  .L55:
  .L49:
  .L45:
  .L39:
  .L31:
  .L23:
  .L15:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderTyFuel
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderTyFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L66:
  mov rax, [rbp-16]
  test rax, rax
  jg .L67
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  jmp .L68
  .L67:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 3
  jne .L69
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L71
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Env_x46_levelSlotIn
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L73
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L74
  .L73:
  cmp qword ptr [rbp-136], 0
  jne .L75
  .L73x:
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  jmp .L76
  .L75:
  call rt_trap_impossible
  .L76:
  .L74:
  jmp .L72
  .L71:
  cmp qword ptr [rbp-96], 1
  jne .L77
  .L71x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov r8, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderTyGlobal
  .L77:
  call rt_trap_impossible
  .L78:
  .L72:
  jmp .L70
  .L69:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  .L70:
  .L68:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderTyGlobal_lam80
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderTyGlobal_lam80:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rsi
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-80], rax
  mov rax, rsi
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rcx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderTyFuel
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderTyGlobal
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderTyGlobal:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L79:
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderTyGlobal_lam80]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderTyIntrinsicWith
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L81
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  jmp .L82
  .L81:
  cmp qword ptr [rbp-104], 0
  jne .L83
  .L81x:
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_reprTyIr
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L85
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  jmp .L86
  .L85:
  cmp qword ptr [rbp-128], 0
  jne .L87
  .L85x:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, [rbp-48]
  mov rcx, [rbp-40]
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L89
  mov rax, [rbp-48]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Env_x46_lookupTyParamsIn
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rcx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov r8, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov r9, rax
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderFamilyArgs
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  jmp .L90
  .L89:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  .L90:
  jmp .L88
  .L87:
  call rt_trap_impossible
  .L88:
  .L86:
  jmp .L84
  .L83:
  call rt_trap_impossible
  .L84:
  .L82:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderFamilyArgs
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderFamilyArgs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L91:
  test rbx, rbx
  jg .L92
  .L91x:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  jmp .L93
  .L92:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L94
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L95
  .L94:
  cmp qword ptr [rbp-80], 1
  jne .L96
  .L94x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Env_x46_nthValueIn
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L98
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rcx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov r8, rax
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderTyFuel
  mov qword ptr [rbp-176], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rcx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov r8, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov r9, rax
  mov qword ptr [rbp-224], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderFamilyArgs
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  jmp .L99
  .L98:
  cmp qword ptr [rbp-120], 0
  jne .L100
  .L98x:
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-256], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-264]
  mov rsi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rcx, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov r8, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov r9, rax
  mov qword ptr [rbp-304], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderFamilyArgs
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  jmp .L101
  .L100:
  call rt_trap_impossible
  .L101:
  .L99:
  jmp .L97
  .L96:
  call rt_trap_impossible
  .L97:
  .L95:
  .L93:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderPiTyFuel
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderPiTyFuel:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov r12, r8
  mov qword ptr [rbp-56], r9
  .L102:
  test rbx, rbx
  jg .L103
  .L102x:
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov r8, [rbp-56]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderTyFuel
  .L103:
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L105
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-128], rax
  mov rax, r12
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-136], rax
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-152], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsErased
  test rax, rax
  je .L107
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  add r12, 1
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-56], rax
  jmp .L102
  .L107:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-224], rax
  mov rax, r12
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rcx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov r8, [rbp-232]
  mov r9, rax
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderPiTyFuel
  mov qword ptr [rbp-248], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-280], rax
  mov rax, r12
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-256]
  mov rsi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rcx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov r8, [rbp-288]
  mov r9, rax
  mov qword ptr [rbp-296], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderPiTyFuel
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L108:
  jmp .L106
  .L105:
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov r8, [rbp-56]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderTyFuel
  .L106:
  .L104:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderPiTy
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderPiTy:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .p2align 4
  .L109:
  mov rdi, 256
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rcx, [rbp-32]
  mov r8, [rbp-40]
  mov r9, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderPiTyFuel
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderFieldTy_lam121
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderFieldTy_lam121:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov rdi, 256
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rcx, rax
  mov r8, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderTyFuel
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderFieldTy
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderFieldTy:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 672
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov rbx, r9
  .L110:
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 3
  jne .L111
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L113
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov rsi, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Env_x46_levelSlotIn
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L115
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-168], rdx
  mov qword ptr [rbp-176], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, rbx
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-192], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L116
  .L115:
  cmp qword ptr [rbp-136], 0
  jne .L117
  .L115x:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-208], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L117:
  call rt_trap_impossible
  .L118:
  .L116:
  jmp .L114
  .L113:
  cmp qword ptr [rbp-96], 1
  jne .L119
  .L113x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-232], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderFieldTy_lam121]
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-240], rdx
  mov rax, [rbp-216]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-240]
  mov rsi, [rbp-248]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderTyIntrinsicWith
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 1
  jne .L122
  mov rdx, [rbp-264]
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov qword ptr [rbp-296], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-304]
  mov qword ptr [rdx], rax
  mov rax, rbx
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-312], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L123
  .L122:
  cmp qword ptr [rbp-272], 0
  jne .L124
  .L122x:
  mov rdi, [rbp-216]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_reprTyIr
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  cmp qword ptr [rbp-336], 1
  jne .L126
  mov rdx, [rbp-328]
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov qword ptr [rbp-360], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-368]
  mov qword ptr [rdx], rax
  mov rax, rbx
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-376], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-376]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L127
  .L126:
  cmp qword ptr [rbp-336], 0
  jne .L128
  .L126x:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, [rbp-216]
  mov rcx, [rbp-32]
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L130
  mov rax, [rbp-216]
  mov qword ptr [rbp-392], rax
  mov rax, 256
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-216]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Env_x46_lookupTyParamsIn
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-400]
  mov rsi, [rbp-408]
  mov rdx, [rbp-416]
  mov rcx, [rbp-424]
  mov r8, [rbp-432]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderFamilyArgs
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-392]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-464], rdx
  mov qword ptr [rbp-472], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-480]
  mov qword ptr [rdx], rax
  mov rax, rbx
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-488], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-488]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L131
  .L130:
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-504]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-520], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L131:
  jmp .L129
  .L128:
  call rt_trap_impossible
  .L129:
  .L127:
  jmp .L125
  .L124:
  call rt_trap_impossible
  .L125:
  .L123:
  jmp .L120
  .L119:
  call rt_trap_impossible
  .L120:
  .L114:
  jmp .L112
  .L111:
  cmp qword ptr [rbp-72], 1
  jne .L132
  .L111x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov rdx, [rbp-64]
  mov rax, [rdx+40]
  mov rax, [rbp-536]
  test rax, rax
  je .L134
  mov qword ptr [rbp-568], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rbx
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-584], rdx
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-592], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-584]
  mov rdx, [rbp-600]
  mov qword ptr [rdx], rax
  mov rax, [rbp-592]
  mov rdx, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-608], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-608]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L135
  .L134:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderPiTy
  mov qword ptr [rbp-624], rax
  mov qword ptr [rbp-632], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-624]
  mov rdx, [rbp-640]
  mov qword ptr [rdx], rax
  mov rax, rbx
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-648], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-648]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L135:
  jmp .L133
  .L132:
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-664], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L133:
  .L112:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_flagMatchesRigIn
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_flagMatchesRigIn:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L136:
  mov rax, [rbp-16]
  test rax, rax
  je .L137
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsErased
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Bool_x46_not
  .L137:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsErased
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_countKeptFlags
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_countKeptFlags:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L139:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L140
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  test rax, rax
  je .L142
  mov rax, 1
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_countKeptFlags
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L142:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L139
  .L140:
  cmp qword ptr [rbp-32], 0
  jne .L144
  .L140x:
  mov rax, 0
  jmp .L145
  .L144:
  call rt_trap_impossible
  .L145:
  .L141:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorArgShapeOf
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorArgShapeOf:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L146:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Env_x46_listLength
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L147
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-56], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L148
  .L147:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_countKeptFlags
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L149
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L150
  .L149:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L150:
  .L148:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorFieldTys_lam166
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorFieldTys_lam166:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorFieldTys_lam168
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorFieldTys_lam168:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorFieldTys_lam167
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorFieldTys_lam167:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov rax, [rdi+56]
  mov qword ptr [rbp-56], rax
  mov rax, [rdi+64]
  mov qword ptr [rbp-64], rax
  mov rax, [rdi+72]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-88], rsi
  mov rdx, rsi
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-40]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-176], rax
  sub rsp, 8
  mov rax, [rbp-176]
  push rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  push rax
  mov rax, [rbp-160]
  push rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rcx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r8, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov r9, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorFieldTys
  add rsp, 32
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorFieldTys_lam168]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, rax
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorFieldTys
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorFieldTys:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 848
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov r12, [rbp+32]
  mov rax, [rbp+40]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp+48]
  mov rbx, rax
  .L151:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L152
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L154
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L156
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_flagMatchesRigIn
  test rax, rax
  je .L158
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 1
  jne .L160
  mov rdx, [rbp-208]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-208]
  mov rax, [rdx+16]
  mov rdx, [rbp-208]
  mov rax, [rdx+24]
  mov rdx, [rbp-208]
  mov rax, [rdx+32]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-272], rax
  mov rax, r12
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-280], rax
  call rt_alloc16
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-296], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-272]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-312], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-264]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-104]
  test rax, rax
  je .L162
  mov rax, [rbp-136]
  test rax, rax
  je .L164
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-384], rax
  mov rax, r12
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-400], rax
  mov r11, rbx
  sub rsp, 8
  push r11
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  push rax
  mov rax, [rbp-392]
  push rax
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rsi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rcx, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov r8, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov r9, [rbp-384]
  mov qword ptr [rbp-384], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorFieldTys
  add rsp, 32
  mov qword ptr [rbp-416], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorFieldTys_lam166_1]
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L164:
  mov rax, [rbp-16]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-448], rax
  mov rax, r12
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-464], rax
  mov r11, rbx
  mov rdi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rsi, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rcx, [rbp-456]
  mov r8, rax
  mov qword ptr [rbp-464], 0
  mov r9, r11
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderFieldTy
  mov qword ptr [rbp-480], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-488], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorFieldTys_lam167]
  mov rdx, [rbp-488]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+32], rax
  mov rax, r12
  mov rdx, [rbp-488]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L162:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-56], rax
  add r12, 1
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-72], rax
  jmp .L151
  .L163:
  jmp .L161
  .L160:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-504], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L161:
  jmp .L159
  .L158:
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-512], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L159:
  jmp .L157
  .L156:
  cmp qword ptr [rbp-160], 0
  jne .L169
  .L156x:
  call rt_alloc16
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-528], rax
  mov qword ptr [rbp-536], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-544]
  mov qword ptr [rdx], rax
  mov rax, rbx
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
  mov qword ptr [rbp-560], 0
  jmp .L170
  .L169:
  call rt_trap_impossible
  .L170:
  .L157:
  jmp .L155
  .L154:
  cmp qword ptr [rbp-128], 0
  jne .L171
  .L154x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-576], rax
  cmp qword ptr [rbp-576], 1
  jne .L173
  mov rdx, [rbp-568]
  mov rax, [rdx+8]
  mov rdx, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rax, [rdx+16]
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-600], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L173:
  cmp qword ptr [rbp-576], 0
  jne .L175
  .L173x:
  call rt_alloc16
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-616], rax
  mov qword ptr [rbp-624], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-632]
  mov qword ptr [rdx], rax
  mov rax, rbx
  mov rdx, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-640], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rdx, [rbp-648]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-648], 0
  jmp .L176
  .L175:
  call rt_trap_impossible
  .L176:
  .L174:
  jmp .L172
  .L171:
  call rt_trap_impossible
  .L172:
  .L155:
  jmp .L153
  .L152:
  cmp qword ptr [rbp-96], 0
  jne .L177
  .L152x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-664], rax
  cmp qword ptr [rbp-664], 0
  jne .L179
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-680], rax
  cmp qword ptr [rbp-680], 1
  jne .L181
  mov rdx, [rbp-672]
  mov rax, [rdx+8]
  mov rdx, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rax, [rdx+16]
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-704], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L181:
  cmp qword ptr [rbp-680], 0
  jne .L183
  .L181x:
  call rt_alloc16
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-720], rax
  mov qword ptr [rbp-728], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdx, [rbp-736]
  mov qword ptr [rdx], rax
  mov rax, rbx
  mov rdx, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-744], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rdx, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-752], 0
  jmp .L184
  .L183:
  call rt_trap_impossible
  .L184:
  .L182:
  jmp .L180
  .L179:
  cmp qword ptr [rbp-664], 1
  jne .L185
  .L179x:
  mov rdx, [rbp-656]
  mov rax, [rdx+8]
  mov rdx, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rax, [rdx+16]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-784], rax
  cmp qword ptr [rbp-784], 0
  jne .L187
  call rt_alloc16
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-800], rax
  mov qword ptr [rbp-808], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rdx, [rbp-816]
  mov qword ptr [rdx], rax
  mov rax, rbx
  mov rdx, [rbp-816]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-816], 0
  mov qword ptr [rbp-824], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-832], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rdx, [rbp-832]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-832], 0
  jmp .L188
  .L187:
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-840], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L188:
  jmp .L186
  .L185:
  call rt_trap_impossible
  .L186:
  .L180:
  jmp .L178
  .L177:
  call rt_trap_impossible
  .L178:
  .L153:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorArityNeed_lam190
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorArityNeed_lam190:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Env_x46_listLength
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorArityNeed
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorArityNeed:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L189:
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_ctorKeepFlags
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Env_x46_ctorOpaqueFlagsOf
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorTelescope
  mov qword ptr [rbp-96], rax
  mov rax, 0
  mov qword ptr [rbp-104], rax
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-120], rdx
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorType
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Env_x46_listLength
  mov qword ptr [rbp-144], rax
  sub rsp, 8
  mov rax, [rbp-144]
  push rax
  mov rax, [rbp-136]
  push rax
  mov rax, [rbp-104]
  push rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rcx, [rbp-80]
  mov r8, [rbp-88]
  mov r9, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorFieldTys
  add rsp, 32
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorArityNeed_lam190]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_maxIntListIn
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_maxIntListIn:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L191:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L192
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_maxIntListIn
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L194
  mov rax, [rbp-40]
  jmp .L195
  .L194:
  mov rax, [rbp-48]
  mov qword ptr [rbp-16], rax
  jmp .L191
  .L195:
  jmp .L193
  .L192:
  cmp qword ptr [rbp-32], 0
  jne .L196
  .L192x:
  mov rax, 0
  jmp .L197
  .L196:
  call rt_trap_impossible
  .L197:
  .L193:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorArityNeed
vuna_gv_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorArityNeed:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  mov rcx, r8
  mov r8, r9
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorArityNeed
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_dataArityNeed_lam201
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_dataArityNeed_lam201:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Env_x46_listLength
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_maxIntListIn
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_dataArityNeed
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_dataArityNeed:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L198:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorArityNeed_5]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 4
  jne .L199
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rcx, [rbp-80]
  mov r8, [rbp-88]
  mov rdi, [rbp-56]
  mov r11, [rdi]
  call r11
  jmp .L200
  .L199:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-64]
  push rax
  mov rdx, rsp
  mov rsi, 4
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 32
  .L200:
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_traverse
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_dataArityNeed_lam201]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tempAnnotBinderId
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tempAnnotBinderId:
  mov rax, -1
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_binderTyAtIn
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_binderTyAtIn:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L202:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L203
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test rbx, rbx
  jg .L205
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  test rax, rax
  je .L207
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L208
  .L207:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+24]
  .L208:
  jmp .L206
  .L205:
  sub rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L202
  .L206:
  jmp .L204
  .L203:
  cmp qword ptr [rbp-40], 0
  jne .L209
  .L203x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L210
  .L209:
  call rt_trap_impossible
  .L210:
  .L204:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_flattenAnnotAppGo
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_flattenAnnotAppGo:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L211:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 17
  jne .L212
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L213
  .L212:
  cmp qword ptr [rbp-40], 6
  jne .L214
  .L212x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, [rbp-136]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  jmp .L211
  .L214:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L215:
  .L213:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_flattenAnnotApp
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_flattenAnnotApp:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L216:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_flattenAnnotAppGo
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_binderTyAtRuntime
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_binderTyAtRuntime:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L217:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L218
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+16]
  test rax, rax
  je .L220
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L217
  .L220:
  test rbx, rbx
  jg .L222
  .L220x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  jmp .L223
  .L222:
  sub rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L217
  .L223:
  .L221:
  jmp .L219
  .L218:
  cmp qword ptr [rbp-40], 0
  jne .L224
  .L218x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L225
  .L224:
  call rt_trap_impossible
  .L225:
  .L219:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_globalTyTermOf
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_globalTyTermOf:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L226:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+96]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L227
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefType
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
  jmp .L228
  .L227:
  cmp qword ptr [rbp-80], 0
  jne .L229
  .L227x:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-112], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx+104]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_lookup
  .L229:
  call rt_trap_impossible
  .L230:
  .L228:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_flattenAnnotAppRigGo
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_flattenAnnotAppRigGo:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L231:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 17
  jne .L232
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L233
  .L232:
  cmp qword ptr [rbp-40], 6
  jne .L234
  .L232x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, [rbp-104]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-120]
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
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-24], rdx
  jmp .L231
  .L234:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L235:
  .L233:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_flattenAnnotAppRig
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_flattenAnnotAppRig:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L236:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_flattenAnnotAppRigGo
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_countRuntimeArgs
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_countRuntimeArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  .L237:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L238
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsErased
  test rax, rax
  je .L240
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L237
  .L240:
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_countRuntimeArgs
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L238:
  cmp qword ptr [rbp-32], 0
  jne .L242
  .L238x:
  mov rax, 0
  jmp .L243
  .L242:
  call rt_trap_impossible
  .L243:
  .L239:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_effArityHeadTy
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_effArityHeadTy:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  .L244:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 17
  jne .L245
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffTypeName]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L245:
  cmp qword ptr [rbp-32], 6
  jne .L247
  .L245x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov rax, [rbp-56]
  mov qword ptr [rbp-16], rax
  jmp .L244
  .L247:
  cmp qword ptr [rbp-32], 2
  jne .L249
  .L247x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  mov qword ptr [rbp-88], 0
  mov rsi, [rip + rt_caf_Vuna_x46_Ir_x46_Model_x46_irEffTypeName]
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L249:
  mov rax, 0
  .L250:
  .L248:
  .L246:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_effArityPeelTy
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_effArityPeelTy:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L251:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 4
  jne .L252
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsErased
  test rax, rax
  je .L254
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  jmp .L255
  .L254:
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  .L255:
  mov rbx, rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-24], rax
  jmp .L251
  .L252:
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_effArityHeadTy
  test rax, rax
  je .L256
  mov rax, rbx
  shl rax, 1
  sar rax, 1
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
  mov qword ptr [rbp-96], 0
  jmp .L257
  .L256:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L257:
  .L253:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_effArityOfTy
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_effArityOfTy:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L258:
  mov rdi, 0
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_effArityPeelTy
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_peelIrFuns
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_peelIrFuns:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L259:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L260
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  test rbx, rbx
  jg .L262
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  jmp .L263
  .L262:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 9
  jne .L264
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  sub rbx, 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-24], rdx
  jmp .L259
  .L264:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L265:
  .L263:
  jmp .L261
  .L260:
  cmp qword ptr [rbp-40], 0
  jne .L266
  .L260x:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L267
  .L266:
  call rt_trap_impossible
  .L267:
  .L261:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_peelPiArgsTy
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_peelPiArgsTy:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 640
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L268:
  test rbx, rbx
  jg .L269
  .L268x:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  jmp .L270
  .L269:
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L271
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsErased
  test rax, rax
  je .L273
  mov rax, [rbp-40]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L275
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rax, 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rcx, [rbp-176]
  mov r8, rax
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderPiTy
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  jmp .L276
  .L275:
  cmp qword ptr [rbp-120], 1
  jne .L277
  .L275x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsErased
  test rax, rax
  je .L279
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-248], rax
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-264], rdx
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-40], rax
  jmp .L268
  .L279:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-296], rax
  mov rax, 0
  mov qword ptr [rbp-304], rax
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-320], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-296]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-336], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-288]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L268
  .L277:
  call rt_trap_impossible
  .L278:
  .L276:
  jmp .L274
  .L273:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-368], rax
  cmp qword ptr [rbp-368], 0
  jne .L281
  call rt_alloc16
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rbp-392], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rbp-408], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-416], rax
  mov rax, 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rsi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rcx, [rbp-424]
  mov r8, rax
  mov qword ptr [rbp-432], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderPiTy
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-448], 0
  jmp .L282
  .L281:
  cmp qword ptr [rbp-368], 1
  jne .L283
  .L281x:
  mov rdx, [rbp-360]
  mov rax, [rdx+8]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-472]
  mov rax, [rdx+8]
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-504], rax
  mov rax, 0
  mov qword ptr [rbp-512], rax
  call rt_alloc16
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-528], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-504]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-528]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-544], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-544]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-496]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-40], rax
  jmp .L268
  .L283:
  call rt_trap_impossible
  .L284:
  .L282:
  .L274:
  jmp .L272
  .L271:
  call rt_alloc16
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rbp-584], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rbp-600], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-608], rax
  mov rax, 0
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rsi, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rcx, [rbp-616]
  mov r8, rax
  mov qword ptr [rbp-624], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderPiTy
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L272:
  .L270:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_nthTermIn
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_nthTermIn:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  .L285:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L286
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test rbx, rbx
  jg .L288
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L289
  .L288:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  sub rbx, 1
  jmp .L285
  .L289:
  jmp .L287
  .L286:
  cmp qword ptr [rbp-40], 0
  jne .L290
  .L286x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L291
  .L290:
  call rt_trap_impossible
  .L291:
  .L287:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotTyOfFuel
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotTyOfFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1104
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-984], 0
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-952], 0
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L292:
  test rbx, rbx
  jg .L293
  .L292x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L294
  .L293:
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L295
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-80]
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_binderTyAtIn
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L297
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L298
  .L297:
  cmp qword ptr [rbp-104], 0
  jne .L299
  .L297x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L300
  .L299:
  call rt_trap_impossible
  .L300:
  .L298:
  jmp .L296
  .L295:
  cmp qword ptr [rbp-64], 2
  jne .L301
  .L295x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-176], rax
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rcx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov r8, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotHeadTy
  .L301:
  cmp qword ptr [rbp-64], 6
  jne .L303
  .L301x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_flattenAnnotApp
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 2
  jne .L305
  mov rdx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-280]
  mov rsi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rcx, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov r8, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotHeadTy
  .L305:
  mov rax, [rbp-24]
  .L306:
  jmp .L304
  .L303:
  cmp qword ptr [rbp-64], 17
  jne .L307
  .L303x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-336], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-376], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rsi, rax
  mov qword ptr [rbp-392], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-344]
  mov rsi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rcx, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov r8, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotHeadTy
  .L307:
  cmp qword ptr [rbp-64], 7
  jne .L309
  .L307x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-416], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-424]
  mov rsi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rcx, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotConTy
  .L309:
  cmp qword ptr [rbp-64], 8
  jne .L311
  .L309x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-472], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-480]
  mov rsi, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rcx, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotConTy
  .L311:
  cmp qword ptr [rbp-64], 12
  jne .L313
  .L311x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-536], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-544], 0
  jmp .L314
  .L313:
  cmp qword ptr [rbp-64], 18
  jne .L315
  .L313x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-576], 0
  jmp .L316
  .L315:
  cmp qword ptr [rbp-64], 13
  jne .L317
  .L315x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov qword ptr [rbp-592], 0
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
  jmp .L318
  .L317:
  cmp qword ptr [rbp-64], 14
  jne .L319
  .L317x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-640], 0
  jmp .L320
  .L319:
  cmp qword ptr [rbp-64], 16
  jne .L321
  .L319x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-664], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-672], 0
  jmp .L322
  .L321:
  cmp qword ptr [rbp-64], 15
  jne .L323
  .L321x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-688], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-48], rax
  jmp .L292
  .L323:
  cmp qword ptr [rbp-64], 4
  jne .L325
  .L323x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-704], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov qword ptr [rbp-720], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov qword ptr [rbp-728], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-720]
  mov qword ptr [rbp-720], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsErased
  test rax, rax
  je .L327
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L328
  .L327:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-776], rax
  mov rdi, [rbp-744]
  mov rsi, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rdx, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rcx, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov r8, rax
  mov qword ptr [rbp-776], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotTyOfFuel
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-792], rax
  cmp qword ptr [rbp-792], 0
  jne .L329
  call rt_alloc16
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-800], 0
  jmp .L330
  .L329:
  cmp qword ptr [rbp-792], 1
  jne .L331
  .L329x:
  mov rdx, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-808], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-832], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tempAnnotBinderId]
  mov rsi, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rdx, [rbp-808]
  call vuna_Vuna_x46_Ir_x46_Model_x46_mkIrBinderTyped
  mov qword ptr [rbp-840], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-848], rax
  call rt_alloc32
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rdx, [rbp-856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov rdx, [rbp-856]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-856], 0
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-872], rax
  mov rdi, [rbp-816]
  mov rsi, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rdx, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rcx, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov r8, rax
  mov qword ptr [rbp-872], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotTyOfFuel
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-888], rax
  cmp qword ptr [rbp-888], 0
  jne .L333
  call rt_alloc16
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-896], 0
  jmp .L334
  .L333:
  cmp qword ptr [rbp-888], 1
  jne .L335
  .L333x:
  mov rdx, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-920], rax
  call rt_alloc32
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov rdx, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rdx, [rbp-928]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-936], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rdx, [rbp-944]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-944], 0
  jmp .L336
  .L335:
  call rt_trap_impossible
  .L336:
  .L334:
  jmp .L332
  .L331:
  call rt_trap_impossible
  .L332:
  .L330:
  .L328:
  jmp .L326
  .L325:
  cmp qword ptr [rbp-64], 1
  jne .L337
  .L325x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L338
  .L337:
  cmp qword ptr [rbp-64], 3
  jne .L339
  .L337x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L340
  .L339:
  cmp qword ptr [rbp-64], 5
  jne .L341
  .L339x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L342
  .L341:
  cmp qword ptr [rbp-64], 9
  jne .L343
  .L341x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L344
  .L343:
  cmp qword ptr [rbp-64], 10
  jne .L345
  .L343x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L346
  .L345:
  cmp qword ptr [rbp-64], 11
  jne .L347
  .L345x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L348
  .L347:
  call rt_trap_impossible
  .L348:
  .L346:
  .L344:
  .L342:
  .L340:
  .L338:
  .L326:
  .L324:
  .L322:
  .L320:
  .L318:
  .L316:
  .L314:
  .L312:
  .L310:
  .L308:
  .L304:
  .L302:
  .L296:
  .L294:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotConTy
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotConTy:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L349:
  mov rax, [rbp-16]
  test rax, rax
  jg .L350
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L351
  .L350:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rcx, rax
  mov qword ptr [rbp-88], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L352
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
  mov rdi, [rbp-136]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_reprTyIr
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L354
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  jmp .L355
  .L354:
  cmp qword ptr [rbp-160], 0
  jne .L356
  .L354x:
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorTypeArgsOf
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L358
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  jmp .L359
  .L358:
  cmp qword ptr [rbp-200], 0
  jne .L360
  .L358x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L361
  .L360:
  call rt_trap_impossible
  .L361:
  .L359:
  jmp .L357
  .L356:
  call rt_trap_impossible
  .L357:
  .L355:
  jmp .L353
  .L352:
  cmp qword ptr [rbp-112], 0
  jne .L362
  .L352x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L363
  .L362:
  call rt_trap_impossible
  .L363:
  .L353:
  .L351:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotHeadTy
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotHeadTy:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 992
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L364:
  test rbx, rbx
  jg .L365
  .L364x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L366
  .L365:
  mov rdi, [rbp-48]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_arrayTypeName]
  call rt_str_eq
  test rax, rax
  je .L367
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L369
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L371
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rcx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r8, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotTyOfFuel
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 0
  jne .L373
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  jmp .L374
  .L373:
  cmp qword ptr [rbp-160], 1
  jne .L375
  .L373x:
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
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
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  jmp .L376
  .L375:
  call rt_trap_impossible
  .L376:
  .L374:
  jmp .L372
  .L371:
  mov rax, [rbp-24]
  .L372:
  jmp .L370
  .L369:
  mov rax, [rbp-24]
  .L370:
  jmp .L368
  .L367:
  mov rdi, [rbp-48]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_cellTypeName]
  call rt_str_eq
  test rax, rax
  je .L377
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 1
  jne .L379
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 0
  jne .L381
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-264]
  mov rsi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rcx, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov r8, rax
  mov qword ptr [rbp-296], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotTyOfFuel
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  cmp qword ptr [rbp-312], 0
  jne .L383
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  jmp .L384
  .L383:
  cmp qword ptr [rbp-312], 1
  jne .L385
  .L383x:
  mov rdx, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-344], 0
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
  jmp .L386
  .L385:
  call rt_trap_impossible
  .L386:
  .L384:
  jmp .L382
  .L381:
  mov rax, [rbp-24]
  .L382:
  jmp .L380
  .L379:
  mov rax, [rbp-24]
  .L380:
  jmp .L378
  .L377:
  mov rdi, [rbp-48]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_marrayTypeName]
  call rt_str_eq
  test rax, rax
  je .L387
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-376], rax
  cmp qword ptr [rbp-376], 1
  jne .L389
  mov rdx, [rbp-368]
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-408], rax
  cmp qword ptr [rbp-408], 0
  jne .L391
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-416]
  mov rsi, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rcx, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov r8, rax
  mov qword ptr [rbp-448], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotTyOfFuel
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-464], rax
  cmp qword ptr [rbp-464], 0
  jne .L393
  call rt_alloc16
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-472], 0
  jmp .L394
  .L393:
  cmp qword ptr [rbp-464], 1
  jne .L395
  .L393x:
  mov rdx, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-488], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-512], 0
  jmp .L396
  .L395:
  call rt_trap_impossible
  .L396:
  .L394:
  jmp .L392
  .L391:
  mov rax, [rbp-24]
  .L392:
  jmp .L390
  .L389:
  mov rax, [rbp-24]
  .L390:
  jmp .L388
  .L387:
  mov rdi, [rbp-48]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_mdynArrayTypeName]
  call rt_str_eq
  test rax, rax
  je .L397
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-528], rax
  cmp qword ptr [rbp-528], 1
  jne .L399
  mov rdx, [rbp-520]
  mov rax, [rdx+8]
  mov rdx, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-560], rax
  cmp qword ptr [rbp-560], 0
  jne .L401
  call rt_alloc16
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-592], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-600], 0
  jmp .L402
  .L401:
  mov rax, [rbp-24]
  .L402:
  jmp .L400
  .L399:
  mov rax, [rbp-24]
  .L400:
  jmp .L398
  .L397:
  mov rdi, [rbp-48]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_mbufferTypeName]
  call rt_str_eq
  test rax, rax
  je .L403
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-616], rax
  cmp qword ptr [rbp-616], 0
  jne .L405
  call rt_alloc16
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-648], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-656], 0
  jmp .L406
  .L405:
  mov rax, [rbp-24]
  .L406:
  jmp .L404
  .L403:
  mov rdi, [rbp-48]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_threadTypeName]
  call rt_str_eq
  test rax, rax
  je .L407
  call rt_alloc16
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-672], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-680], 0
  jmp .L408
  .L407:
  mov rdi, [rbp-48]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_mutexTypeName]
  call rt_str_eq
  test rax, rax
  je .L409
  call rt_alloc16
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-696], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-704], 0
  jmp .L410
  .L409:
  mov rdi, [rbp-48]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_condvarTypeName]
  call rt_str_eq
  test rax, rax
  je .L411
  call rt_alloc16
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-720], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdx, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-728], 0
  jmp .L412
  .L411:
  mov rdi, [rbp-48]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_atomicTypeName]
  call rt_str_eq
  test rax, rax
  je .L413
  call rt_alloc16
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-744], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rdx, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-752], 0
  jmp .L414
  .L413:
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_reprTyIr
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-768], rax
  cmp qword ptr [rbp-768], 1
  jne .L415
  mov rdx, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-792], rax
  cmp qword ptr [rbp-792], 0
  jne .L417
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-800], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rdx, [rbp-808]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-808], 0
  jmp .L418
  .L417:
  mov rax, [rbp-24]
  .L418:
  jmp .L416
  .L415:
  cmp qword ptr [rbp-768], 0
  jne .L419
  .L415x:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-816], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-832], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rbp-840], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-848], rax
  mov rdi, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rsi, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rdx, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rcx, rax
  mov qword ptr [rbp-848], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L421
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rbp-888], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-904], rax
  mov rdi, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rsi, rax
  mov qword ptr [rbp-904], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Env_x46_lookupTyParamsIn
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-920], rax
  mov rdi, [rbp-856]
  mov rsi, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rdx, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rcx, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov r8, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov r9, rax
  mov qword ptr [rbp-920], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotFamilyArgs
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-936], rax
  cmp qword ptr [rbp-936], 0
  jne .L423
  call rt_alloc16
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-944], 0
  jmp .L424
  .L423:
  cmp qword ptr [rbp-936], 1
  jne .L425
  .L423x:
  mov rdx, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-960], rax
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov qword ptr [rbp-968], rax
  call rt_alloc32
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov rdx, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rdx, [rbp-976]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-984], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rdx, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-992], 0
  jmp .L426
  .L425:
  call rt_trap_impossible
  .L426:
  .L424:
  jmp .L422
  .L421:
  mov rax, [rbp-24]
  .L422:
  jmp .L420
  .L419:
  call rt_trap_impossible
  .L420:
  .L416:
  .L414:
  .L412:
  .L410:
  .L408:
  .L404:
  .L398:
  .L388:
  .L378:
  .L368:
  .L366:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotFamilyArgs
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotFamilyArgs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L427:
  test rbx, rbx
  jg .L428
  .L427x:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  jmp .L429
  .L428:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L430
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-88], 0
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
  jmp .L431
  .L430:
  cmp qword ptr [rbp-80], 1
  jne .L432
  .L430x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_nthTermIn
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L434
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L435
  .L434:
  cmp qword ptr [rbp-136], 1
  jne .L436
  .L434x:
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rcx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov r8, rax
  mov qword ptr [rbp-192], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotTyOfFuel
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 0
  jne .L438
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  jmp .L439
  .L438:
  cmp qword ptr [rbp-208], 1
  jne .L440
  .L438x:
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-232]
  mov rsi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rcx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov r8, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov r9, rax
  mov qword ptr [rbp-272], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotFamilyArgs
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 0
  jne .L442
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  jmp .L443
  .L442:
  cmp qword ptr [rbp-288], 1
  jne .L444
  .L442x:
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-328], 0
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
  jmp .L445
  .L444:
  call rt_trap_impossible
  .L445:
  .L443:
  jmp .L441
  .L440:
  call rt_trap_impossible
  .L441:
  .L439:
  jmp .L437
  .L436:
  call rt_trap_impossible
  .L437:
  .L435:
  jmp .L433
  .L432:
  call rt_trap_impossible
  .L433:
  .L431:
  .L429:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorTypeArgsOf
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorTypeArgsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L446:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+48]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rcx, rax
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L447
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L448
  .L447:
  cmp qword ptr [rbp-96], 1
  jne .L449
  .L447x:
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-144], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rcx, rax
  mov qword ptr [rbp-176], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L451
  mov rax, 256
  mov qword ptr [rbp-184], rax
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-208], rax
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rbp-232], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rsi, rax
  mov qword ptr [rbp-248], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Env_x46_lookupTyParamsIn
  mov qword ptr [rbp-256], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rsi, rax
  mov qword ptr [rbp-272], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rcx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov r8, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotFamilyArgs
  .L451:
  call rt_alloc16
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L452:
  jmp .L450
  .L449:
  call rt_trap_impossible
  .L450:
  .L448:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotTyOf
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotTyOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L453:
  mov rax, 256
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-56], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, [rbp-72]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotTyOfFuel
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotTyOfTotal
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotTyOfTotal:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L454:
  mov rax, 256
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-56], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-72], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, [rbp-88]
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotTyOfFuel
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L455
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  jmp .L456
  .L455:
  cmp qword ptr [rbp-112], 0
  jne .L457
  .L455x:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L458
  .L457:
  call rt_trap_impossible
  .L458:
  .L456:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotRunTyOf
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotRunTyOf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L459:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 15
  jne .L460
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-32], rax
  jmp .L459
  .L460:
  cmp qword ptr [rbp-48], 0
  jne .L462
  .L460x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rdi, [rbp-88]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_binderTyAtRuntime
  .L462:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotTyOf
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotRunTyOfTotal
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotRunTyOfTotal:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L464:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotRunTyOf
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L465
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  jmp .L466
  .L465:
  cmp qword ptr [rbp-48], 0
  jne .L467
  .L465x:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L468
  .L467:
  call rt_trap_impossible
  .L468:
  .L466:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotGlobalTy
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotGlobalTy:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L469:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L470
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotTyOf
  .L470:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_globalTyTermOf
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L472
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-152], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rax, 0
  mov qword ptr [rbp-192], rax
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-208], rdx
  mov rax, [rbp-136]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-168]
  mov rdx, [rbp-184]
  mov rcx, [rbp-192]
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_renderPiTy
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L473
  .L472:
  cmp qword ptr [rbp-128], 0
  jne .L474
  .L472x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-248]
  mov rsi, [rbp-256]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotTyOf
  .L474:
  call rt_trap_impossible
  .L475:
  .L473:
  .L471:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotCalleeTy
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotCalleeTy:
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L476:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 6
  jne .L477
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_flattenAnnotAppRig
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 2
  jne .L479
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-144], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov rdx, [rbp-160]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L481
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotTyOf
  .L481:
  mov rdi, [rbp-16]
  mov rsi, [rbp-136]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_globalTyTermOf
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 1
  jne .L483
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rax, 256
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-216], rax
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-232], rdx
  mov rax, [rbp-200]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-216]
  mov rdx, [rbp-248]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_peelPiArgsTy
  .L483:
  cmp qword ptr [rbp-192], 0
  jne .L485
  .L483x:
  mov rdi, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_countRuntimeArgs
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-272]
  mov rsi, [rbp-280]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotTyOf
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-264]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_peelIrFuns
  .L485:
  call rt_trap_impossible
  .L486:
  .L484:
  .L482:
  jmp .L480
  .L479:
  mov rdi, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_countRuntimeArgs
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotTyOfTotal
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-320]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_peelIrFuns
  .L480:
  jmp .L478
  .L477:
  cmp qword ptr [rbp-48], 2
  jne .L487
  .L477x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotGlobalTy
  .L487:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotTyOf
  .L478:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotRunCalleeTy
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotRunCalleeTy:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L489:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 6
  jne .L490
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_flattenAnnotAppRig
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 2
  jne .L492
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotCalleeTy
  .L492:
  mov rdi, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_countRuntimeArgs
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotRunTyOfTotal
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_peelIrFuns
  .L490:
  cmp qword ptr [rbp-48], 2
  jne .L494
  .L490x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotGlobalTy
  .L494:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_annotRunTyOf
  .L491:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_findCtorInLocal
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_findCtorInLocal:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L496:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L497
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorName
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L499
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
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
  jmp .L500
  .L499:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L496
  .L500:
  jmp .L498
  .L497:
  cmp qword ptr [rbp-40], 0
  jne .L501
  .L497x:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L502
  .L501:
  call rt_trap_impossible
  .L502:
  .L498:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorKeptFieldTys_lam514
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorKeptFieldTys_lam514:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorKeptFieldTys
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorKeptFieldTys:
  push rbp
  mov rbp, rsp
  sub rsp, 480
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L503:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L504
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-128], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov rdx, [rbp-144]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 0
  jne .L506
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-192], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L507
  .L506:
  cmp qword ptr [rbp-176], 1
  jne .L508
  .L506x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataCtors
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_findCtorInLocal
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 0
  jne .L510
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-256], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L511
  .L510:
  cmp qword ptr [rbp-240], 1
  jne .L512
  .L510x:
  mov rdx, [rbp-232]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Env_x46_lookupTyParamsIn
  mov qword ptr [rbp-304], rax
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-368]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Env_x46_ctorOpaqueFlagsOf
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-272]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorTelescope
  mov qword ptr [rbp-392], rax
  mov rax, 0
  mov qword ptr [rbp-400], rax
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-416], rdx
  mov rdi, [rbp-272]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorType
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-416]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-304]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Env_x46_listLength
  mov qword ptr [rbp-440], rax
  sub rsp, 8
  mov rax, [rbp-440]
  push rax
  mov rax, [rbp-432]
  push rax
  mov rax, [rbp-400]
  push rax
  mov rdi, [rbp-312]
  mov rsi, [rbp-328]
  mov rdx, [rbp-344]
  mov rcx, [rbp-352]
  mov r8, [rbp-384]
  mov r9, [rbp-392]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorFieldTys
  add rsp, 32
  mov qword ptr [rbp-448], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorKeptFieldTys_lam514_1]
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-448]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L512:
  call rt_trap_impossible
  .L513:
  .L511:
  jmp .L509
  .L508:
  call rt_trap_impossible
  .L509:
  .L507:
  jmp .L505
  .L504:
  cmp qword ptr [rbp-88], 0
  jne .L515
  .L504x:
  call rt_alloc16
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-472], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-472]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L516
  .L515:
  call rt_trap_impossible
  .L516:
  .L505:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclOf_lam526
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclOf_lam526:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Env_x46_recordRtFields
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Env_x46_listLength
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Env_x46_listLength
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L527
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataName
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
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
  jmp .L528
  .L527:
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataName
  mov rsi, rax
  mov rdi, [rbp-120]
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_9]
  mov rsi, rax
  mov rdi, [rbp-120]
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Env_x46_listLength
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-120]
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_10]
  mov rsi, rax
  mov rdi, [rbp-120]
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Env_x46_listLength
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-120]
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_11]
  mov rsi, rax
  mov rdi, [rbp-120]
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L528:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclOf_lam531
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclOf_lam531:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorName
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclOf_lam530
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclOf_lam530:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rsi
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, rsi
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_ctorKeepFlags
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Env_x46_ctorOpaqueFlagsOf
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorTelescope
  mov qword ptr [rbp-96], rax
  mov rax, 0
  mov qword ptr [rbp-104], rax
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorType
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Env_x46_listLength
  mov qword ptr [rbp-144], rax
  sub rsp, 8
  mov rax, [rbp-144]
  push rax
  mov rax, [rbp-136]
  push rax
  mov rax, [rbp-104]
  push rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rcx, [rbp-80]
  mov r8, [rbp-88]
  mov r9, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorFieldTys
  add rsp, 32
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclOf_lam531]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclOf_lam532
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclOf_lam532:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataName
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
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
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclOf_lam529
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclOf_lam529:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rsi
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclOf_lam530]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataCtors
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_traverse
  mov qword ptr [rbp-88], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclOf_lam532]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclOf_lam535
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclOf_lam535:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L536
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L538
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataName
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-112], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-96]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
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
  jmp .L539
  .L538:
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorName
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-160], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L539:
  jmp .L537
  .L536:
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorName
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L537:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclOf
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclOf:
  push rbp
  mov rbp, rsp
  sub rsp, 560
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L517:
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataName
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Env_x46_lookupTyParamsIn
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Env_x46_listLength
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataName
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_lookupUnboxedInfo
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L518
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Env_x46_hasRecordRepr
  test rax, rax
  je .L520
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataCtors
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L522
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-136]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 0
  jne .L524
  mov rax, [rbp-72]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-152]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_ctorKeepFlags
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-152]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Env_x46_ctorOpaqueFlagsOf
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-152]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorTelescope
  mov qword ptr [rbp-224], rax
  mov rax, 0
  mov qword ptr [rbp-232], rax
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-248], rdx
  mov rdi, [rbp-152]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorType
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-272], rax
  sub rsp, 8
  mov rax, [rbp-272]
  push rax
  mov rax, [rbp-264]
  push rax
  mov rax, [rbp-232]
  push rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-192]
  mov rdx, [rbp-200]
  mov rcx, [rbp-208]
  mov r8, [rbp-216]
  mov r9, [rbp-224]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorFieldTys
  add rsp, 32
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclOf_lam526]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-280]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L524:
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataName
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-320], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L522:
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataName
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-328]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-344], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_icInternal
  .L523:
  jmp .L521
  .L520:
  mov rax, [rbp-16]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataCtors
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-352]
  mov rsi, [rbp-360]
  mov rdx, [rbp-368]
  mov rcx, [rbp-376]
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_dataArityNeed
  mov qword ptr [rbp-392], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-400], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclOf_lam529]
  mov rdx, [rbp-400]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-392]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L521:
  jmp .L519
  .L518:
  cmp qword ptr [rbp-120], 1
  jne .L533
  .L518x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-424]
  mov rax, [rdx+8]
  mov rax, [rbp-72]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-432]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_ctorKeepFlags
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-432]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Env_x46_ctorOpaqueFlagsOf
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-432]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorTelescope
  mov qword ptr [rbp-488], rax
  mov rax, 0
  mov qword ptr [rbp-496], rax
  call rt_alloc16
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-512], rdx
  mov rdi, [rbp-432]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorType
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-512]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-536], rax
  sub rsp, 8
  mov rax, [rbp-536]
  push rax
  mov rax, [rbp-528]
  push rax
  mov rax, [rbp-496]
  push rax
  mov rdi, [rbp-448]
  mov rsi, [rbp-456]
  mov rdx, [rbp-464]
  mov rcx, [rbp-472]
  mov r8, [rbp-480]
  mov r9, [rbp-488]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_ctorFieldTys
  add rsp, 32
  mov qword ptr [rbp-544], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-552], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclOf_lam535]
  mov rdx, [rbp-552]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-432]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-544]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L533:
  call rt_trap_impossible
  .L534:
  .L519:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclsGo_lam544
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclsGo_lam544:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclsGo_lam543
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclsGo_lam543:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rsi
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov r8, rax
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclsGo
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclsGo_lam544]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclsGo
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L540:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L541
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclOf
  mov qword ptr [rbp-88], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclsGo_lam543]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L541:
  cmp qword ptr [rbp-64], 0
  jne .L545
  .L541x:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L546
  .L545:
  call rt_trap_impossible
  .L546:
  .L542:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclsOf
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .p2align 4
  .L547:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-40]
  mov rcx, [rbp-32]
  mov r8, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclsGo
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclTys
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclTys:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L548:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 2
  jne .L549
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L550
  .L549:
  cmp rbx, 1
  jne .L551
  .L549x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  jmp .L552
  .L551:
  test rbx, rbx
  jne .L553
  .L551x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf_1]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_concatMap
  .L553:
  call rt_trap_impossible
  .L554:
  .L552:
  .L550:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_foldlTyNames
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_foldlTyNames:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L555:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L556
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-16], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyNamesInto
  mov qword ptr [rbp-24], rax
  jmp .L555
  .L556:
  cmp qword ptr [rbp-40], 0
  jne .L558
  .L556x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L559
  .L558:
  call rt_trap_impossible
  .L559:
  .L557:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyNamesInto
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyNamesInto:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L560:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 8
  jne .L561
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Env_x46_pushDep
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_foldlTyNames
  .L561:
  cmp qword ptr [rbp-40], 9
  jne .L563
  .L561x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-16], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyNamesInto
  mov qword ptr [rbp-24], rax
  jmp .L560
  .L563:
  cmp qword ptr [rbp-40], 7
  jne .L565
  .L563x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L560
  .L565:
  cmp qword ptr [rbp-40], 6
  jne .L567
  .L565x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L560
  .L567:
  cmp qword ptr [rbp-40], 5
  jne .L569
  .L567x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L570
  .L569:
  cmp qword ptr [rbp-40], 4
  jne .L571
  .L569x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L572
  .L571:
  cmp qword ptr [rbp-40], 3
  jne .L573
  .L571x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L574
  .L573:
  cmp qword ptr [rbp-40], 2
  jne .L575
  .L573x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L576
  .L575:
  cmp qword ptr [rbp-40], 1
  jne .L577
  .L575x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L578
  .L577:
  cmp qword ptr [rbp-40], 0
  jne .L579
  .L577x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L580
  .L579:
  call rt_trap_impossible
  .L580:
  .L578:
  .L576:
  .L574:
  .L572:
  .L570:
  .L568:
  .L566:
  .L564:
  .L562:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclRefsGo
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclRefsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L581:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L582
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-16], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_foldlTyNames
  mov qword ptr [rbp-24], rax
  jmp .L581
  .L582:
  cmp qword ptr [rbp-40], 0
  jne .L584
  .L582x:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_reverse
  .L584:
  call rt_trap_impossible
  .L585:
  .L583:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclTys
vuna_gv_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclTys:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclTys
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclRefs
vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclRefs:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L586:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclTys_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_Ty_x46_tyDeclRefsGo
.section .note.GNU-stack,"",@progbits
