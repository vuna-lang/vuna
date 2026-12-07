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
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_reprTyIr
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_reprTyIr:
  push rbp
  mov rbp, rsp
  sub rsp, 192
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
  lea rax, [rip + rt_zero_ctor]
  .L12:
  .L10:
  jmp .L8
  .L7:
  lea rax, [rip + rt_zero_ctor]
  .L8:
  .L6:
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderTyIntrinsicWith
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderTyIntrinsicWith:
  push rbp
  mov rbp, rsp
  sub rsp, 816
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
  lea rax, [rip + rt_zero_ctor]
  .L19:
  jmp .L17
  .L16:
  lea rax, [rip + rt_zero_ctor]
  .L17:
  jmp .L15
  .L14:
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_linFunTypeName]
  call rt_str_eq
  test rax, rax
  je .L22
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L24
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-136]
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L26
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-168]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 0
  jne .L28
  mov rax, [rbp-16]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-216]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L30
  mov rsi, [rbp-224]
  mov rdi, [rbp-216]
  mov r11, [rdi]
  call r11
  jmp .L31
  .L30:
  sub rsp, 8
  mov rax, [rbp-224]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-216]
  call rt_apply
  add rsp, 16
  .L31:
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-240]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L32
  mov rsi, [rbp-248]
  mov rdi, [rbp-240]
  mov r11, [rdi]
  call r11
  jmp .L33
  .L32:
  sub rsp, 8
  mov rax, [rbp-248]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-240]
  call rt_apply
  add rsp, 16
  .L33:
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-232]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-272], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L29
  .L28:
  lea rax, [rip + rt_zero_ctor]
  .L29:
  jmp .L27
  .L26:
  lea rax, [rip + rt_zero_ctor]
  .L27:
  jmp .L25
  .L24:
  lea rax, [rip + rt_zero_ctor]
  .L25:
  jmp .L23
  .L22:
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_cellTypeName]
  call rt_str_eq
  test rax, rax
  je .L34
  mov rax, [rbp-32]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  cmp qword ptr [rbp-296], 1
  jne .L36
  mov rdx, [rbp-288]
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-288]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-328], rax
  cmp qword ptr [rbp-328], 0
  jne .L38
  mov rax, [rbp-16]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-336]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L40
  mov rsi, [rbp-344]
  mov rdi, [rbp-336]
  mov r11, [rdi]
  call r11
  jmp .L41
  .L40:
  sub rsp, 8
  mov rax, [rbp-344]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-336]
  call rt_apply
  add rsp, 16
  .L41:
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-352]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-368], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L39
  .L38:
  lea rax, [rip + rt_zero_ctor]
  .L39:
  jmp .L37
  .L36:
  lea rax, [rip + rt_zero_ctor]
  .L37:
  jmp .L35
  .L34:
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_marrayTypeName]
  call rt_str_eq
  test rax, rax
  je .L42
  mov rax, [rbp-32]
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-392], rax
  cmp qword ptr [rbp-392], 1
  jne .L44
  mov rdx, [rbp-384]
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-384]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-424], rax
  cmp qword ptr [rbp-424], 0
  jne .L46
  mov rax, [rbp-16]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-432]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L48
  mov rsi, [rbp-440]
  mov rdi, [rbp-432]
  mov r11, [rdi]
  call r11
  jmp .L49
  .L48:
  sub rsp, 8
  mov rax, [rbp-440]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-432]
  call rt_apply
  add rsp, 16
  .L49:
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-448]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-464], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-464]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L47
  .L46:
  lea rax, [rip + rt_zero_ctor]
  .L47:
  jmp .L45
  .L44:
  lea rax, [rip + rt_zero_ctor]
  .L45:
  jmp .L43
  .L42:
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_mdynArrayTypeName]
  call rt_str_eq
  test rax, rax
  je .L50
  mov rax, [rbp-32]
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-488], rax
  cmp qword ptr [rbp-488], 1
  jne .L52
  mov rdx, [rbp-480]
  mov rax, [rdx+8]
  mov rdx, [rbp-480]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-520], rax
  cmp qword ptr [rbp-520], 0
  jne .L54
  call rt_alloc16
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-536], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-536]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-552], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-552]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L55
  .L54:
  lea rax, [rip + rt_zero_ctor]
  .L55:
  jmp .L53
  .L52:
  lea rax, [rip + rt_zero_ctor]
  .L53:
  jmp .L51
  .L50:
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_mbufferTypeName]
  call rt_str_eq
  test rax, rax
  je .L56
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov qword ptr [rbp-576], rax
  cmp qword ptr [rbp-576], 0
  jne .L58
  call rt_alloc16
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-592], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-592]
  mov rdx, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-608], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-608]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L59
  .L58:
  lea rax, [rip + rt_zero_ctor]
  .L59:
  jmp .L57
  .L56:
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_threadTypeName]
  call rt_str_eq
  test rax, rax
  je .L60
  mov rax, [rbp-32]
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-632], rax
  cmp qword ptr [rbp-632], 1
  jne .L62
  mov rdx, [rbp-624]
  mov rax, [rdx+8]
  mov rdx, [rbp-624]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-664], rax
  cmp qword ptr [rbp-664], 0
  jne .L64
  call rt_alloc16
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-680], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-680]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L65
  .L64:
  lea rax, [rip + rt_zero_ctor]
  .L65:
  jmp .L63
  .L62:
  lea rax, [rip + rt_zero_ctor]
  .L63:
  jmp .L61
  .L60:
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_mutexTypeName]
  call rt_str_eq
  test rax, rax
  je .L66
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov qword ptr [rbp-704], rax
  cmp qword ptr [rbp-704], 0
  jne .L68
  call rt_alloc16
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-720], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-720]
  mov rdx, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L69
  .L68:
  lea rax, [rip + rt_zero_ctor]
  .L69:
  jmp .L67
  .L66:
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_condvarTypeName]
  call rt_str_eq
  test rax, rax
  je .L70
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov qword ptr [rbp-744], rax
  cmp qword ptr [rbp-744], 0
  jne .L72
  call rt_alloc16
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-760], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-760]
  mov rdx, [rbp-768]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L73
  .L72:
  lea rax, [rip + rt_zero_ctor]
  .L73:
  jmp .L71
  .L70:
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_atomicTypeName]
  call rt_str_eq
  test rax, rax
  je .L74
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov qword ptr [rbp-784], rax
  cmp qword ptr [rbp-784], 0
  jne .L76
  call rt_alloc16
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-800], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-800]
  mov rdx, [rbp-808]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L77
  .L76:
  lea rax, [rip + rt_zero_ctor]
  .L77:
  jmp .L75
  .L74:
  lea rax, [rip + rt_zero_ctor]
  .L75:
  .L71:
  .L67:
  .L61:
  .L57:
  .L51:
  .L43:
  .L35:
  .L23:
  .L15:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderTyFuel
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderTyFuel:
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
  .L78:
  mov rax, [rbp-16]
  test rax, rax
  jg .L79
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  jmp .L80
  .L79:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 3
  jne .L81
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L83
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
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_levelSlotIn
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L85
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
  jmp .L86
  .L85:
  cmp qword ptr [rbp-136], 0
  jne .L87
  .L85x:
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  jmp .L88
  .L87:
  call rt_trap_impossible
  .L88:
  .L86:
  jmp .L84
  .L83:
  cmp qword ptr [rbp-96], 1
  jne .L89
  .L83x:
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
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderTyGlobal
  .L89:
  call rt_trap_impossible
  .L90:
  .L84:
  jmp .L82
  .L81:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  .L82:
  .L80:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderTyGlobal_lam92
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderTyGlobal_lam92:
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
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderTyFuel
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderTyGlobal
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderTyGlobal:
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
  .L91:
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderTyGlobal_lam92]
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
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderTyIntrinsicWith
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L93
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  jmp .L94
  .L93:
  cmp qword ptr [rbp-104], 0
  jne .L95
  .L93x:
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_reprTyIr
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L97
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  jmp .L98
  .L97:
  cmp qword ptr [rbp-128], 0
  jne .L99
  .L97x:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rsi, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rdx, [rbp-48]
  mov rcx, [rbp-40]
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L101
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
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_lookupTyParamsIn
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
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderFamilyArgs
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
  jmp .L102
  .L101:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  .L102:
  jmp .L100
  .L99:
  call rt_trap_impossible
  .L100:
  .L98:
  jmp .L96
  .L95:
  call rt_trap_impossible
  .L96:
  .L94:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderFamilyArgs
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderFamilyArgs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L103:
  test rbx, rbx
  jg .L104
  .L103x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L105
  .L104:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L106
  lea rax, [rip + rt_zero_ctor]
  jmp .L107
  .L106:
  cmp qword ptr [rbp-72], 1
  jne .L108
  .L106x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_nthValueIn
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L110
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rcx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov r8, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderTyFuel
  mov qword ptr [rbp-160], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rcx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov r8, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov r9, rax
  mov qword ptr [rbp-208], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderFamilyArgs
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  jmp .L111
  .L110:
  cmp qword ptr [rbp-104], 0
  jne .L112
  .L110x:
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-248]
  mov rsi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rcx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov r8, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov r9, rax
  mov qword ptr [rbp-288], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderFamilyArgs
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  jmp .L113
  .L112:
  call rt_trap_impossible
  .L113:
  .L111:
  jmp .L109
  .L108:
  call rt_trap_impossible
  .L109:
  .L107:
  .L105:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderPiTyFuel
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderPiTyFuel:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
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
  .L114:
  test rbx, rbx
  jg .L115
  .L114x:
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
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderTyFuel
  .L115:
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L117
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
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-144], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-128]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-160], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsErased
  test rax, rax
  je .L119
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  add r12, 1
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-56], rax
  jmp .L114
  .L119:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-216], rax
  mov rax, r12
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rcx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov r8, [rbp-224]
  mov r9, rax
  mov qword ptr [rbp-232], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderPiTyFuel
  mov qword ptr [rbp-240], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-272], rax
  mov rax, r12
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-248]
  mov rsi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rcx, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov r8, [rbp-280]
  mov r9, rax
  mov qword ptr [rbp-288], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderPiTyFuel
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L120:
  jmp .L118
  .L117:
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
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderTyFuel
  .L118:
  .L116:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderPiTy
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderPiTy:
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
  .L121:
  mov rdi, 256
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rcx, [rbp-32]
  mov r8, [rbp-40]
  mov r9, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderPiTyFuel
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderFieldTy_lam133
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderFieldTy_lam133:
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
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderTyFuel
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderFieldTy
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderFieldTy:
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
  .L122:
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 3
  jne .L123
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L125
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov rsi, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_levelSlotIn
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L127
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
  jmp .L128
  .L127:
  cmp qword ptr [rbp-136], 0
  jne .L129
  .L127x:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-208], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L129:
  call rt_trap_impossible
  .L130:
  .L128:
  jmp .L126
  .L125:
  cmp qword ptr [rbp-96], 1
  jne .L131
  .L125x:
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
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderFieldTy_lam133]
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
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderTyIntrinsicWith
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 1
  jne .L134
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
  jmp .L135
  .L134:
  cmp qword ptr [rbp-272], 0
  jne .L136
  .L134x:
  mov rdi, [rbp-216]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_reprTyIr
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  cmp qword ptr [rbp-336], 1
  jne .L138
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
  jmp .L139
  .L138:
  cmp qword ptr [rbp-336], 0
  jne .L140
  .L138x:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rsi, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov rdx, [rbp-216]
  mov rcx, [rbp-32]
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L142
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
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_lookupTyParamsIn
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-440], rax
  mov rdi, [rbp-400]
  mov rsi, [rbp-408]
  mov rdx, [rbp-416]
  mov rcx, [rbp-424]
  mov r8, [rbp-432]
  mov r9, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderFamilyArgs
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
  jmp .L143
  .L142:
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
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L143:
  jmp .L141
  .L140:
  call rt_trap_impossible
  .L141:
  .L139:
  jmp .L137
  .L136:
  call rt_trap_impossible
  .L137:
  .L135:
  jmp .L132
  .L131:
  call rt_trap_impossible
  .L132:
  .L126:
  jmp .L124
  .L123:
  cmp qword ptr [rbp-72], 1
  jne .L144
  .L123x:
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
  je .L146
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
  jmp .L147
  .L146:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderPiTy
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
  .L147:
  jmp .L145
  .L144:
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-664], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L145:
  .L124:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_flagMatchesRigIn
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_flagMatchesRigIn:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L148:
  mov rax, [rbp-16]
  test rax, rax
  je .L149
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsErased
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Core_x46_not
  .L149:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsErased
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_countKeptFlags
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_countKeptFlags:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L151:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L152
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  test rax, rax
  je .L154
  mov rax, 1
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_countKeptFlags
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L154:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L151
  .L152:
  cmp qword ptr [rbp-32], 0
  jne .L156
  .L152x:
  mov rax, 0
  jmp .L157
  .L156:
  call rt_trap_impossible
  .L157:
  .L153:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorArgShapeOf
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorArgShapeOf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L158:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_listLength
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L159
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L160
  .L159:
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_countKeptFlags
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L161
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-88], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L162
  .L161:
  lea rax, [rip + rt_zero_ctor]
  .L162:
  .L160:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorFieldTys_lam178
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorFieldTys_lam178:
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
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorFieldTys_lam180
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorFieldTys_lam180:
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
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorFieldTys_lam179
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorFieldTys_lam179:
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
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorFieldTys
  add rsp, 32
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorFieldTys_lam180]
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
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorFieldTys
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorFieldTys:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 800
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-400], 0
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
  .L163:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L164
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
  jne .L166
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
  jne .L168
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
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_flagMatchesRigIn
  test rax, rax
  je .L170
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 1
  jne .L172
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
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-288], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-272]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-304], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-264]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-104]
  test rax, rax
  je .L174
  mov rax, [rbp-136]
  test rax, rax
  je .L176
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-376], rax
  mov rax, r12
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-392], rax
  mov r11, rbx
  sub rsp, 8
  push r11
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  push rax
  mov rax, [rbp-384]
  push rax
  mov rdi, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rsi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rcx, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov r8, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov r9, [rbp-376]
  mov qword ptr [rbp-376], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorFieldTys
  add rsp, 32
  mov qword ptr [rbp-408], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorFieldTys_lam178_1]
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  .L176:
  mov rax, [rbp-16]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-440], rax
  mov rax, r12
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-456], rax
  mov r11, rbx
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rsi, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rcx, [rbp-448]
  mov r8, rax
  mov qword ptr [rbp-456], 0
  mov r9, r11
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderFieldTy
  mov qword ptr [rbp-472], rax
  mov rdi, 80
  call rt_alloc_fast
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-480], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorFieldTys_lam179]
  mov rdx, [rbp-480]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx+32], rax
  mov rax, r12
  mov rdx, [rbp-480]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-480]
  mov qword ptr [rdx+72], rax
  mov rax, rdx
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  .L174:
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
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-72], rax
  jmp .L163
  .L175:
  jmp .L173
  .L172:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-496], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L173:
  jmp .L171
  .L170:
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-504], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L171:
  jmp .L169
  .L168:
  cmp qword ptr [rbp-160], 0
  jne .L181
  .L168x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-512], rax
  mov qword ptr [rbp-520], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-528]
  mov qword ptr [rdx], rax
  mov rax, rbx
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-536], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-544], 0
  jmp .L182
  .L181:
  call rt_trap_impossible
  .L182:
  .L169:
  jmp .L167
  .L166:
  cmp qword ptr [rbp-128], 0
  jne .L183
  .L166x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-560], rax
  cmp qword ptr [rbp-560], 1
  jne .L185
  mov rdx, [rbp-552]
  mov rax, [rdx+8]
  mov rdx, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rax, [rdx+16]
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-584], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L185:
  cmp qword ptr [rbp-560], 0
  jne .L187
  .L185x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-592], rax
  mov qword ptr [rbp-600], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx], rax
  mov rax, rbx
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-616], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-624], 0
  jmp .L188
  .L187:
  call rt_trap_impossible
  .L188:
  .L186:
  jmp .L184
  .L183:
  call rt_trap_impossible
  .L184:
  .L167:
  jmp .L165
  .L164:
  cmp qword ptr [rbp-96], 0
  jne .L189
  .L164x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-640], rax
  cmp qword ptr [rbp-640], 0
  jne .L191
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-656], rax
  cmp qword ptr [rbp-656], 1
  jne .L193
  mov rdx, [rbp-648]
  mov rax, [rdx+8]
  mov rdx, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rax, [rdx+16]
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-680], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L193:
  cmp qword ptr [rbp-656], 0
  jne .L195
  .L193x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-688], rax
  mov qword ptr [rbp-696], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rdx, [rbp-704]
  mov qword ptr [rdx], rax
  mov rax, rbx
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-712], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-720], 0
  jmp .L196
  .L195:
  call rt_trap_impossible
  .L196:
  .L194:
  jmp .L192
  .L191:
  cmp qword ptr [rbp-640], 1
  jne .L197
  .L191x:
  mov rdx, [rbp-632]
  mov rax, [rdx+8]
  mov rdx, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rax, [rdx+16]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-752], rax
  cmp qword ptr [rbp-752], 0
  jne .L199
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-760], rax
  mov qword ptr [rbp-768], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rdx, [rbp-776]
  mov qword ptr [rdx], rax
  mov rax, rbx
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
  jmp .L200
  .L199:
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-800], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L200:
  jmp .L198
  .L197:
  call rt_trap_impossible
  .L198:
  .L192:
  jmp .L190
  .L189:
  call rt_trap_impossible
  .L190:
  .L165:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorArityNeed_lam202
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorArityNeed_lam202:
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
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_listLength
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
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorArityNeed
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorArityNeed:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L201:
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
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_ctorOpaqueFlagsOf
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorTelescope
  mov qword ptr [rbp-96], rax
  mov rax, 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorType
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_listLength
  mov qword ptr [rbp-136], rax
  sub rsp, 8
  mov rax, [rbp-136]
  push rax
  mov rax, [rbp-128]
  push rax
  mov rax, [rbp-104]
  push rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rcx, [rbp-80]
  mov r8, [rbp-88]
  mov r9, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorFieldTys
  add rsp, 32
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorArityNeed_lam202]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_maxIntListIn
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_maxIntListIn:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L203:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L204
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
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_maxIntListIn
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L206
  mov rax, [rbp-40]
  jmp .L207
  .L206:
  mov rax, [rbp-48]
  mov qword ptr [rbp-16], rax
  jmp .L203
  .L207:
  jmp .L205
  .L204:
  cmp qword ptr [rbp-32], 0
  jne .L208
  .L204x:
  mov rax, 0
  jmp .L209
  .L208:
  call rt_trap_impossible
  .L209:
  .L205:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorArityNeed
vuna_gv_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorArityNeed:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  mov rcx, r8
  mov r8, r9
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorArityNeed
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_dataArityNeed_lam213
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_dataArityNeed_lam213:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_listLength
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_maxIntListIn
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
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_dataArityNeed
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_dataArityNeed:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L210:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorArityNeed_5]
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
  jne .L211
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rcx, [rbp-80]
  mov r8, [rbp-88]
  mov rdi, [rbp-56]
  mov r11, [rdi]
  call r11
  jmp .L212
  .L211:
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
  .L212:
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_traverse
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_dataArityNeed_lam213]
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
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tempAnnotBinderId
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tempAnnotBinderId:
  mov rax, -1
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_binderTyAtIn
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_binderTyAtIn:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L214:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L215
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test rbx, rbx
  jg .L217
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  test rax, rax
  je .L219
  lea rax, [rip + rt_zero_ctor]
  jmp .L220
  .L219:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  .L220:
  jmp .L218
  .L217:
  sub rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L214
  .L218:
  jmp .L216
  .L215:
  cmp qword ptr [rbp-40], 0
  jne .L221
  .L215x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L222
  .L221:
  call rt_trap_impossible
  .L222:
  .L216:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_flattenAnnotAppGo
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_flattenAnnotAppGo:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L223:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 17
  jne .L224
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
  jmp .L225
  .L224:
  cmp qword ptr [rbp-40], 6
  jne .L226
  .L224x:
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
  jmp .L223
  .L226:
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
  .L227:
  .L225:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_flattenAnnotApp
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_flattenAnnotApp:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L228:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_flattenAnnotAppGo
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_binderTyAtRuntime
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_binderTyAtRuntime:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L229:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L230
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
  je .L232
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L229
  .L232:
  test rbx, rbx
  jg .L234
  .L232x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  jmp .L235
  .L234:
  sub rbx, 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L229
  .L235:
  .L233:
  jmp .L231
  .L230:
  cmp qword ptr [rbp-40], 0
  jne .L236
  .L230x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L237
  .L236:
  call rt_trap_impossible
  .L237:
  .L231:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_globalTyTermOf
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_globalTyTermOf:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L238:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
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
  jne .L239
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
  jmp .L240
  .L239:
  cmp qword ptr [rbp-80], 0
  jne .L241
  .L239x:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-112], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx+112]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_lookup
  .L241:
  call rt_trap_impossible
  .L242:
  .L240:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_flattenAnnotAppRigGo
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_flattenAnnotAppRigGo:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L243:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 17
  jne .L244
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
  jmp .L245
  .L244:
  cmp qword ptr [rbp-40], 6
  jne .L246
  .L244x:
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
  jmp .L243
  .L246:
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
  .L247:
  .L245:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_flattenAnnotAppRig
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_flattenAnnotAppRig:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L248:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_flattenAnnotAppRigGo
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_countRuntimeArgs
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_countRuntimeArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  .L249:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L250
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
  je .L252
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L249
  .L252:
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_countRuntimeArgs
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L250:
  cmp qword ptr [rbp-32], 0
  jne .L254
  .L250x:
  mov rax, 0
  jmp .L255
  .L254:
  call rt_trap_impossible
  .L255:
  .L251:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_effArityHeadTy
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_effArityHeadTy:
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
  .L256:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 17
  jne .L257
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
  .L257:
  cmp qword ptr [rbp-32], 6
  jne .L259
  .L257x:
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
  jmp .L256
  .L259:
  cmp qword ptr [rbp-32], 2
  jne .L261
  .L259x:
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
  .L261:
  mov rax, 0
  .L262:
  .L260:
  .L258:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_effArityPeelTy
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_effArityPeelTy:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L263:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 4
  jne .L264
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
  je .L266
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  jmp .L267
  .L266:
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  .L267:
  mov rbx, rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-24], rax
  jmp .L263
  .L264:
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_effArityHeadTy
  test rax, rax
  je .L268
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
  jmp .L269
  .L268:
  lea rax, [rip + rt_zero_ctor]
  .L269:
  .L265:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_effArityOfTy
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_effArityOfTy:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L270:
  mov rdi, 0
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_effArityPeelTy
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_peelIrFuns
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_peelIrFuns:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L271:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L272
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  test rbx, rbx
  jg .L274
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
  jmp .L275
  .L274:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 9
  jne .L276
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
  jmp .L271
  .L276:
  lea rax, [rip + rt_zero_ctor]
  .L277:
  .L275:
  jmp .L273
  .L272:
  cmp qword ptr [rbp-40], 0
  jne .L278
  .L272x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L279
  .L278:
  call rt_trap_impossible
  .L279:
  .L273:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_peelPiArgsTy
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_peelPiArgsTy:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 592
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L280:
  test rbx, rbx
  jg .L281
  .L280x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L282
  .L281:
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L283
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsErased
  test rax, rax
  je .L285
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 0
  jne .L287
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rax, 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rcx, [rbp-160]
  mov r8, rax
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderPiTy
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
  jmp .L288
  .L287:
  cmp qword ptr [rbp-112], 1
  jne .L289
  .L287x:
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  mov rdx, [rbp-208]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsErased
  test rax, rax
  je .L291
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-232], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-40], rax
  jmp .L280
  .L291:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-272], rax
  mov rax, 0
  mov qword ptr [rbp-280], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-288], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-272]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-304], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-264]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  jmp .L280
  .L289:
  call rt_trap_impossible
  .L290:
  .L288:
  jmp .L286
  .L285:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  cmp qword ptr [rbp-336], 0
  jne .L293
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rbp-352], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rbp-368], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  mov rax, 0
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rcx, [rbp-384]
  mov r8, rax
  mov qword ptr [rbp-392], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderPiTy
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-408], 0
  jmp .L294
  .L293:
  cmp qword ptr [rbp-336], 1
  jne .L295
  .L293x:
  mov rdx, [rbp-328]
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-432]
  mov rax, [rdx+8]
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-464], rax
  mov rax, 0
  mov qword ptr [rbp-472], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-480], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-464]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-496], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-456]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applyClosure
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-40], rax
  jmp .L280
  .L295:
  call rt_trap_impossible
  .L296:
  .L294:
  .L286:
  jmp .L284
  .L283:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rbp-528], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rbp-544], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-552], rax
  mov rax, 0
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rsi, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rcx, [rbp-560]
  mov r8, rax
  mov qword ptr [rbp-568], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderPiTy
  mov qword ptr [rbp-576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L284:
  .L282:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_nthTermIn
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_nthTermIn:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  .L297:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L298
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  test rbx, rbx
  jg .L300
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
  jmp .L301
  .L300:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  sub rbx, 1
  jmp .L297
  .L301:
  jmp .L299
  .L298:
  cmp qword ptr [rbp-40], 0
  jne .L302
  .L298x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L303
  .L302:
  call rt_trap_impossible
  .L303:
  .L299:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotTyOfFuel
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotTyOfFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1072
  mov qword ptr [rbp-8], 0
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
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-936], 0
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L304:
  test rbx, rbx
  jg .L305
  .L304x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L306
  .L305:
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L307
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
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_binderTyAtIn
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L309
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
  jmp .L310
  .L309:
  cmp qword ptr [rbp-104], 0
  jne .L311
  .L309x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L312
  .L311:
  call rt_trap_impossible
  .L312:
  .L310:
  jmp .L308
  .L307:
  cmp qword ptr [rbp-64], 2
  jne .L313
  .L307x:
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
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-184], rax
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
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotHeadTy
  .L313:
  cmp qword ptr [rbp-64], 6
  jne .L315
  .L313x:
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
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_flattenAnnotApp
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 2
  jne .L317
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-272]
  mov rsi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rcx, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov r8, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotHeadTy
  .L317:
  mov rax, [rbp-24]
  .L318:
  jmp .L316
  .L315:
  cmp qword ptr [rbp-64], 17
  jne .L319
  .L315x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-328], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-368], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rsi, rax
  mov qword ptr [rbp-384], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-336]
  mov rsi, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rcx, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov r8, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotHeadTy
  .L319:
  cmp qword ptr [rbp-64], 7
  jne .L321
  .L319x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-408], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-416]
  mov rsi, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rcx, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotConTy
  .L321:
  cmp qword ptr [rbp-64], 8
  jne .L323
  .L321x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-464], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-472]
  mov rsi, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rcx, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotConTy
  .L323:
  cmp qword ptr [rbp-64], 12
  jne .L325
  .L323x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-536], 0
  jmp .L326
  .L325:
  cmp qword ptr [rbp-64], 18
  jne .L327
  .L325x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-560], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rdx, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-568], 0
  jmp .L328
  .L327:
  cmp qword ptr [rbp-64], 13
  jne .L329
  .L327x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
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
  jmp .L330
  .L329:
  cmp qword ptr [rbp-64], 14
  jne .L331
  .L329x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  mov qword ptr [rbp-616], 0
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
  jmp .L332
  .L331:
  cmp qword ptr [rbp-64], 16
  jne .L333
  .L331x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-656], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rdx, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-664], 0
  jmp .L334
  .L333:
  cmp qword ptr [rbp-64], 15
  jne .L335
  .L333x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-680], rax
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
  mov rax, [rbp-680]
  mov qword ptr [rbp-48], rax
  jmp .L304
  .L335:
  cmp qword ptr [rbp-64], 4
  jne .L337
  .L335x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-696], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov qword ptr [rbp-712], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov qword ptr [rbp-720], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-728], rax
  mov rdi, [rbp-712]
  mov qword ptr [rbp-712], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsErased
  test rax, rax
  je .L339
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L340
  .L339:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-768], rax
  mov rdi, [rbp-736]
  mov rsi, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rdx, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rcx, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov r8, rax
  mov qword ptr [rbp-768], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotTyOfFuel
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-784], rax
  cmp qword ptr [rbp-784], 0
  jne .L341
  lea rax, [rip + rt_zero_ctor]
  jmp .L342
  .L341:
  cmp qword ptr [rbp-784], 1
  jne .L343
  .L341x:
  mov rdx, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-792], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-816], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tempAnnotBinderId]
  mov rsi, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rdx, [rbp-792]
  call vuna_Vuna_x46_Ir_x46_Model_x46_mkIrBinderTyped
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-832], rax
  call rt_alloc32
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rdx, [rbp-840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rdx, [rbp-840]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-856], rax
  mov rdi, [rbp-800]
  mov rsi, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov rdx, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rcx, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov r8, rax
  mov qword ptr [rbp-856], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotTyOfFuel
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-872], rax
  cmp qword ptr [rbp-872], 0
  jne .L345
  lea rax, [rip + rt_zero_ctor]
  jmp .L346
  .L345:
  cmp qword ptr [rbp-872], 1
  jne .L347
  .L345x:
  mov rdx, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-896], rax
  call rt_alloc32
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov rdx, [rbp-904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rdx, [rbp-904]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-912], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov rdx, [rbp-920]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-920], 0
  jmp .L348
  .L347:
  call rt_trap_impossible
  .L348:
  .L346:
  jmp .L344
  .L343:
  call rt_trap_impossible
  .L344:
  .L342:
  .L340:
  jmp .L338
  .L337:
  cmp qword ptr [rbp-64], 1
  jne .L349
  .L337x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L350
  .L349:
  cmp qword ptr [rbp-64], 3
  jne .L351
  .L349x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L352
  .L351:
  cmp qword ptr [rbp-64], 5
  jne .L353
  .L351x:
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
  jmp .L354
  .L353:
  cmp qword ptr [rbp-64], 9
  jne .L355
  .L353x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L356
  .L355:
  cmp qword ptr [rbp-64], 10
  jne .L357
  .L355x:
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
  jmp .L358
  .L357:
  cmp qword ptr [rbp-64], 11
  jne .L359
  .L357x:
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
  jmp .L360
  .L359:
  call rt_trap_impossible
  .L360:
  .L358:
  .L356:
  .L354:
  .L352:
  .L350:
  .L338:
  .L336:
  .L334:
  .L332:
  .L330:
  .L328:
  .L326:
  .L324:
  .L322:
  .L320:
  .L316:
  .L314:
  .L308:
  .L306:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotConTy
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotConTy:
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
  .L361:
  mov rax, [rbp-16]
  test rax, rax
  jg .L362
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L363
  .L362:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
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
  jne .L364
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
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_reprTyIr
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L366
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
  jmp .L367
  .L366:
  cmp qword ptr [rbp-160], 0
  jne .L368
  .L366x:
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorTypeArgsOf
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L370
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
  jmp .L371
  .L370:
  cmp qword ptr [rbp-200], 0
  jne .L372
  .L370x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L373
  .L372:
  call rt_trap_impossible
  .L373:
  .L371:
  jmp .L369
  .L368:
  call rt_trap_impossible
  .L369:
  .L367:
  jmp .L365
  .L364:
  cmp qword ptr [rbp-112], 0
  jne .L374
  .L364x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L375
  .L374:
  call rt_trap_impossible
  .L375:
  .L365:
  .L363:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotHeadTy
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotHeadTy:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1216
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L376:
  test rbx, rbx
  jg .L377
  .L376x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L378
  .L377:
  mov rdi, [rbp-48]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_arrayTypeName]
  call rt_str_eq
  test rax, rax
  je .L379
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L381
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L383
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
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotTyOfFuel
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 0
  jne .L385
  lea rax, [rip + rt_zero_ctor]
  jmp .L386
  .L385:
  cmp qword ptr [rbp-160], 1
  jne .L387
  .L385x:
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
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
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  jmp .L388
  .L387:
  call rt_trap_impossible
  .L388:
  .L386:
  jmp .L384
  .L383:
  mov rax, [rbp-24]
  .L384:
  jmp .L382
  .L381:
  mov rax, [rbp-24]
  .L382:
  jmp .L380
  .L379:
  mov rdi, [rbp-48]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_linFunTypeName]
  call rt_str_eq
  test rax, rax
  je .L389
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 1
  jne .L391
  mov rdx, [rbp-208]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  cmp qword ptr [rbp-248], 1
  jne .L393
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  cmp qword ptr [rbp-280], 0
  jne .L395
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-288]
  mov rsi, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rcx, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov r8, rax
  mov qword ptr [rbp-320], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotTyOfFuel
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  cmp qword ptr [rbp-336], 0
  jne .L397
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L398
  .L397:
  cmp qword ptr [rbp-336], 1
  jne .L399
  .L397x:
  mov rdx, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-352]
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rcx, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov r8, rax
  mov qword ptr [rbp-384], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotTyOfFuel
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-400], rax
  cmp qword ptr [rbp-400], 0
  jne .L401
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L402
  .L401:
  cmp qword ptr [rbp-400], 1
  jne .L403
  .L401x:
  mov rdx, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-432], 0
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
  jmp .L404
  .L403:
  call rt_trap_impossible
  .L404:
  .L402:
  jmp .L400
  .L399:
  call rt_trap_impossible
  .L400:
  .L398:
  jmp .L396
  .L395:
  mov rax, [rbp-24]
  .L396:
  jmp .L394
  .L393:
  mov rax, [rbp-24]
  .L394:
  jmp .L392
  .L391:
  mov rax, [rbp-24]
  .L392:
  jmp .L390
  .L389:
  mov rdi, [rbp-48]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_cellTypeName]
  call rt_str_eq
  test rax, rax
  je .L405
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-464], rax
  cmp qword ptr [rbp-464], 1
  jne .L407
  mov rdx, [rbp-456]
  mov rax, [rdx+8]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-496], rax
  cmp qword ptr [rbp-496], 0
  jne .L409
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-504]
  mov rsi, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rcx, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov r8, rax
  mov qword ptr [rbp-536], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotTyOfFuel
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-552], rax
  cmp qword ptr [rbp-552], 0
  jne .L411
  lea rax, [rip + rt_zero_ctor]
  jmp .L412
  .L411:
  cmp qword ptr [rbp-552], 1
  jne .L413
  .L411x:
  mov rdx, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-584], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-592], 0
  jmp .L414
  .L413:
  call rt_trap_impossible
  .L414:
  .L412:
  jmp .L410
  .L409:
  mov rax, [rbp-24]
  .L410:
  jmp .L408
  .L407:
  mov rax, [rbp-24]
  .L408:
  jmp .L406
  .L405:
  mov rdi, [rbp-48]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_marrayTypeName]
  call rt_str_eq
  test rax, rax
  je .L415
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-608], rax
  cmp qword ptr [rbp-608], 1
  jne .L417
  mov rdx, [rbp-600]
  mov rax, [rdx+8]
  mov qword ptr [rbp-616], rax
  mov rdx, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-640], rax
  cmp qword ptr [rbp-640], 0
  jne .L419
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-680], rax
  mov rdi, [rbp-648]
  mov rsi, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rdx, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rcx, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov r8, rax
  mov qword ptr [rbp-680], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotTyOfFuel
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-696], rax
  cmp qword ptr [rbp-696], 0
  jne .L421
  lea rax, [rip + rt_zero_ctor]
  jmp .L422
  .L421:
  cmp qword ptr [rbp-696], 1
  jne .L423
  .L421x:
  mov rdx, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-712], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-728], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rdx, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-736], 0
  jmp .L424
  .L423:
  call rt_trap_impossible
  .L424:
  .L422:
  jmp .L420
  .L419:
  mov rax, [rbp-24]
  .L420:
  jmp .L418
  .L417:
  mov rax, [rbp-24]
  .L418:
  jmp .L416
  .L415:
  mov rdi, [rbp-48]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_mdynArrayTypeName]
  call rt_str_eq
  test rax, rax
  je .L425
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-752], rax
  cmp qword ptr [rbp-752], 1
  jne .L427
  mov rdx, [rbp-744]
  mov rax, [rdx+8]
  mov rdx, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-784], rax
  cmp qword ptr [rbp-784], 0
  jne .L429
  call rt_alloc16
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-800], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rdx, [rbp-808]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-816], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rdx, [rbp-824]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-824], 0
  jmp .L430
  .L429:
  mov rax, [rbp-24]
  .L430:
  jmp .L428
  .L427:
  mov rax, [rbp-24]
  .L428:
  jmp .L426
  .L425:
  mov rdi, [rbp-48]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_mbufferTypeName]
  call rt_str_eq
  test rax, rax
  je .L431
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-840], rax
  cmp qword ptr [rbp-840], 0
  jne .L433
  call rt_alloc16
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-856], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rdx, [rbp-864]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-864], 0
  mov qword ptr [rbp-872], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rdx, [rbp-880]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-880], 0
  jmp .L434
  .L433:
  mov rax, [rbp-24]
  .L434:
  jmp .L432
  .L431:
  mov rdi, [rbp-48]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_threadTypeName]
  call rt_str_eq
  test rax, rax
  je .L435
  call rt_alloc16
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-896], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rdx, [rbp-904]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-904], 0
  jmp .L436
  .L435:
  mov rdi, [rbp-48]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_mutexTypeName]
  call rt_str_eq
  test rax, rax
  je .L437
  call rt_alloc16
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-920], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rdx, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-928], 0
  jmp .L438
  .L437:
  mov rdi, [rbp-48]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_condvarTypeName]
  call rt_str_eq
  test rax, rax
  je .L439
  call rt_alloc16
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-936], 0
  mov qword ptr [rbp-944], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rdx, [rbp-952]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-952], 0
  jmp .L440
  .L439:
  mov rdi, [rbp-48]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_atomicTypeName]
  call rt_str_eq
  test rax, rax
  je .L441
  call rt_alloc16
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-960], 0
  mov qword ptr [rbp-968], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rdx, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-976], 0
  jmp .L442
  .L441:
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_reprTyIr
  mov qword ptr [rbp-984], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-992], rax
  cmp qword ptr [rbp-992], 1
  jne .L443
  mov rdx, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1016], rax
  cmp qword ptr [rbp-1016], 0
  jne .L445
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rbp-1024], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov rdx, [rbp-1032]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1032], 0
  jmp .L446
  .L445:
  mov rax, [rbp-24]
  .L446:
  jmp .L444
  .L443:
  cmp qword ptr [rbp-992], 0
  jne .L447
  .L443x:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-1040], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov qword ptr [rbp-1064], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1072], rax
  mov rdi, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov rsi, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov rcx, rax
  mov qword ptr [rbp-1072], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L449
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-1080], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov qword ptr [rbp-1112], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1120], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-1128], rax
  mov rdi, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov rsi, rax
  mov qword ptr [rbp-1128], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_lookupTyParamsIn
  mov qword ptr [rbp-1136], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-1144], rax
  mov rdi, [rbp-1080]
  mov rsi, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov rdx, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov rcx, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov r8, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov r9, rax
  mov qword ptr [rbp-1144], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotFamilyArgs
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1160], rax
  cmp qword ptr [rbp-1160], 0
  jne .L451
  lea rax, [rip + rt_zero_ctor]
  jmp .L452
  .L451:
  cmp qword ptr [rbp-1160], 1
  jne .L453
  .L451x:
  mov rdx, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1168], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-1176], rax
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rbp-1184], rax
  call rt_alloc32
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov rdx, [rbp-1192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov rdx, [rbp-1192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1192], 0
  mov qword ptr [rbp-1200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov rdx, [rbp-1208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1208], 0
  jmp .L454
  .L453:
  call rt_trap_impossible
  .L454:
  .L452:
  jmp .L450
  .L449:
  mov rax, [rbp-24]
  .L450:
  jmp .L448
  .L447:
  call rt_trap_impossible
  .L448:
  .L444:
  .L442:
  .L440:
  .L438:
  .L436:
  .L432:
  .L426:
  .L416:
  .L406:
  .L390:
  .L380:
  .L378:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotFamilyArgs
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotFamilyArgs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L455:
  test rbx, rbx
  jg .L456
  .L455x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L457
  .L456:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L458
  lea rax, [rip + rt_zero_ctor]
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
  jmp .L459
  .L458:
  cmp qword ptr [rbp-72], 1
  jne .L460
  .L458x:
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_nthTermIn
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L462
  lea rax, [rip + rt_zero_ctor]
  jmp .L463
  .L462:
  cmp qword ptr [rbp-120], 1
  jne .L464
  .L462x:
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
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotTyOfFuel
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 0
  jne .L466
  lea rax, [rip + rt_zero_ctor]
  jmp .L467
  .L466:
  cmp qword ptr [rbp-184], 1
  jne .L468
  .L466x:
  mov rdx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rcx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov r8, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov r9, rax
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotFamilyArgs
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 0
  jne .L470
  lea rax, [rip + rt_zero_ctor]
  jmp .L471
  .L470:
  cmp qword ptr [rbp-256], 1
  jne .L472
  .L470x:
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  jmp .L473
  .L472:
  call rt_trap_impossible
  .L473:
  .L471:
  jmp .L469
  .L468:
  call rt_trap_impossible
  .L469:
  .L467:
  jmp .L465
  .L464:
  call rt_trap_impossible
  .L465:
  .L463:
  jmp .L461
  .L460:
  call rt_trap_impossible
  .L461:
  .L459:
  .L457:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorTypeArgsOf
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorTypeArgsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L474:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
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
  jne .L475
  lea rax, [rip + rt_zero_ctor]
  jmp .L476
  .L475:
  cmp qword ptr [rbp-96], 1
  jne .L477
  .L475x:
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-136], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rcx, rax
  mov qword ptr [rbp-168], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  test rax, rax
  je .L479
  mov rax, 256
  mov qword ptr [rbp-176], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-192], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, rax
  mov qword ptr [rbp-224], 0
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_lookupTyParamsIn
  mov qword ptr [rbp-232], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rsi, rax
  mov qword ptr [rbp-248], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rcx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov r8, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov r9, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotFamilyArgs
  .L479:
  lea rax, [rip + rt_zero_ctor]
  .L480:
  jmp .L478
  .L477:
  call rt_trap_impossible
  .L478:
  .L476:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotTyOf
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotTyOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L481:
  mov rax, 256
  mov qword ptr [rbp-40], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, [rbp-64]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotTyOfFuel
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotTyOfTotal
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotTyOfTotal:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L482:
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
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotTyOfFuel
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L483
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  jmp .L484
  .L483:
  cmp qword ptr [rbp-112], 0
  jne .L485
  .L483x:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L486
  .L485:
  call rt_trap_impossible
  .L486:
  .L484:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotRunTyOf
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotRunTyOf:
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
  .L487:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 15
  jne .L488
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
  jmp .L487
  .L488:
  cmp qword ptr [rbp-48], 0
  jne .L490
  .L488x:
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
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_binderTyAtRuntime
  .L490:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotTyOf
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotRunTyOfTotal
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotRunTyOfTotal:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L492:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotRunTyOf
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L493
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  jmp .L494
  .L493:
  cmp qword ptr [rbp-48], 0
  jne .L495
  .L493x:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L496
  .L495:
  call rt_trap_impossible
  .L496:
  .L494:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotGlobalTy
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotGlobalTy:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L497:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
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
  je .L498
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
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotTyOf
  .L498:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_globalTyTermOf
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 1
  jne .L500
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rax, 0
  mov qword ptr [rbp-184], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-160]
  mov rdx, [rbp-176]
  mov rcx, [rbp-184]
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_renderPiTy
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L501
  .L500:
  cmp qword ptr [rbp-128], 0
  jne .L502
  .L500x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-232]
  mov rsi, [rbp-240]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotTyOf
  .L502:
  call rt_trap_impossible
  .L503:
  .L501:
  .L499:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotCalleeTy
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotCalleeTy:
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L504:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 6
  jne .L505
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_flattenAnnotAppRig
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
  jne .L507
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-144], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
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
  je .L509
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotTyOf
  .L509:
  mov rdi, [rbp-16]
  mov rsi, [rbp-136]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_globalTyTermOf
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 1
  jne .L511
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rax, 256
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-216], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-216]
  mov rdx, [rbp-240]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_peelPiArgsTy
  .L511:
  cmp qword ptr [rbp-192], 0
  jne .L513
  .L511x:
  mov rdi, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_countRuntimeArgs
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-264]
  mov rsi, [rbp-272]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotTyOf
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-256]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_peelIrFuns
  .L513:
  call rt_trap_impossible
  .L514:
  .L512:
  .L510:
  jmp .L508
  .L507:
  mov rdi, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_countRuntimeArgs
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotTyOfTotal
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-312]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_peelIrFuns
  .L508:
  jmp .L506
  .L505:
  cmp qword ptr [rbp-48], 2
  jne .L515
  .L505x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotGlobalTy
  .L515:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotTyOf
  .L506:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotRunCalleeTy
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotRunCalleeTy:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L517:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 6
  jne .L518
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_flattenAnnotAppRig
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
  jne .L520
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotCalleeTy
  .L520:
  mov rdi, [rbp-112]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_countRuntimeArgs
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotRunTyOfTotal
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
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_peelIrFuns
  .L518:
  cmp qword ptr [rbp-48], 2
  jne .L522
  .L518x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotGlobalTy
  .L522:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_annotRunTyOf
  .L519:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_findCtorInLocal
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_findCtorInLocal:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L524:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L525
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
  je .L527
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
  jmp .L528
  .L527:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L524
  .L528:
  jmp .L526
  .L525:
  cmp qword ptr [rbp-40], 0
  jne .L529
  .L525x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L530
  .L529:
  call rt_trap_impossible
  .L530:
  .L526:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorKeptFieldTys_lam542
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorKeptFieldTys_lam542:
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
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorKeptFieldTys
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorKeptFieldTys:
  push rbp
  mov rbp, rsp
  sub rsp, 448
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L531:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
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
  jne .L532
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Vuna_x36_46_x36_Core_x36_46_x36_String]
  mov qword ptr [rbp-128], rax
  mov rax, [rip + rt_caf_Eq_3c6ddbeb1f03c880_Vuna_x36_46_x36_Core_x36_46_x36_String]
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
  jne .L534
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L535
  .L534:
  cmp qword ptr [rbp-176], 1
  jne .L536
  .L534x:
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataCtors
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_findCtorInLocal
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 0
  jne .L538
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L539
  .L538:
  cmp qword ptr [rbp-232], 1
  jne .L540
  .L538x:
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_lookupTyParamsIn
  mov qword ptr [rbp-288], rax
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-352]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_ctorOpaqueFlagsOf
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-256]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorTelescope
  mov qword ptr [rbp-376], rax
  mov rax, 0
  mov qword ptr [rbp-384], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-256]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorType
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-392]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-288]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_listLength
  mov qword ptr [rbp-416], rax
  sub rsp, 8
  mov rax, [rbp-416]
  push rax
  mov rax, [rbp-408]
  push rax
  mov rax, [rbp-384]
  push rax
  mov rdi, [rbp-296]
  mov rsi, [rbp-312]
  mov rdx, [rbp-328]
  mov rcx, [rbp-336]
  mov r8, [rbp-368]
  mov r9, [rbp-376]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorFieldTys
  add rsp, 32
  mov qword ptr [rbp-424], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorKeptFieldTys_lam542_1]
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-424]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  .L540:
  call rt_trap_impossible
  .L541:
  .L539:
  jmp .L537
  .L536:
  call rt_trap_impossible
  .L537:
  .L535:
  jmp .L533
  .L532:
  cmp qword ptr [rbp-88], 0
  jne .L543
  .L532x:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-440]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L544
  .L543:
  call rt_trap_impossible
  .L544:
  .L533:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclOf_lam554
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclOf_lam554:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_recordRtFields
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_listLength
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_listLength
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L555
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
  jmp .L556
  .L555:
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
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_listLength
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
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_listLength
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
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L556:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclOf_lam559
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclOf_lam559:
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
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclOf_lam558
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclOf_lam558:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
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
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_ctorOpaqueFlagsOf
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorTelescope
  mov qword ptr [rbp-96], rax
  mov rax, 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorType
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_listLength
  mov qword ptr [rbp-136], rax
  sub rsp, 8
  mov rax, [rbp-136]
  push rax
  mov rax, [rbp-128]
  push rax
  mov rax, [rbp-104]
  push rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rcx, [rbp-80]
  mov r8, [rbp-88]
  mov r9, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorFieldTys
  add rsp, 32
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclOf_lam559]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclOf_lam560
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclOf_lam560:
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
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclOf_lam557
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclOf_lam557:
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
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclOf_lam558]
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
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_traverse
  mov qword ptr [rbp-88], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclOf_lam560]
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
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclOf_lam563
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclOf_lam563:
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
  jne .L564
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L566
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
  jmp .L567
  .L566:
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
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L567:
  jmp .L565
  .L564:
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
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L565:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclOf
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclOf:
  push rbp
  mov rbp, rsp
  sub rsp, 544
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L545:
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataName
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_lookupTyParamsIn
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_listLength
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
  jne .L546
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_hasRecordRepr
  test rax, rax
  je .L548
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataCtors
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 1
  jne .L550
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-136]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 0
  jne .L552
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
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_ctorOpaqueFlagsOf
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-152]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorTelescope
  mov qword ptr [rbp-224], rax
  mov rax, 0
  mov qword ptr [rbp-232], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-152]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorType
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-264], rax
  sub rsp, 8
  mov rax, [rbp-264]
  push rax
  mov rax, [rbp-256]
  push rax
  mov rax, [rbp-232]
  push rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-192]
  mov rdx, [rbp-200]
  mov rcx, [rbp-208]
  mov r8, [rbp-216]
  mov r9, [rbp-224]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorFieldTys
  add rsp, 32
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclOf_lam554]
  mov rdx, [rbp-280]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-272]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  .L552:
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataName
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-312], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L550:
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataName
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-320]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-336], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L551:
  jmp .L549
  .L548:
  mov rax, [rbp-16]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataCtors
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-344]
  mov rsi, [rbp-352]
  mov rdx, [rbp-360]
  mov rcx, [rbp-368]
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_dataArityNeed
  mov qword ptr [rbp-384], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-392], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclOf_lam557]
  mov rdx, [rbp-392]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-384]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  .L549:
  jmp .L547
  .L546:
  cmp qword ptr [rbp-120], 1
  jne .L561
  .L546x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-416]
  mov rax, [rdx+8]
  mov rax, [rbp-72]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-424]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_ctorKeepFlags
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-424]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_ctorOpaqueFlagsOf
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-424]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorTelescope
  mov qword ptr [rbp-480], rax
  mov rax, 0
  mov qword ptr [rbp-488], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-424]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorType
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-496]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-520], rax
  sub rsp, 8
  mov rax, [rbp-520]
  push rax
  mov rax, [rbp-512]
  push rax
  mov rax, [rbp-488]
  push rax
  mov rdi, [rbp-440]
  mov rsi, [rbp-448]
  mov rdx, [rbp-456]
  mov rcx, [rbp-464]
  mov r8, [rbp-472]
  mov r9, [rbp-480]
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_ctorFieldTys
  add rsp, 32
  mov qword ptr [rbp-528], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-536], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclOf_lam563]
  mov rdx, [rbp-536]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-528]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  .L561:
  call rt_trap_impossible
  .L562:
  .L547:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclsGo_lam572
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclsGo_lam572:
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
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclsGo_lam571
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclsGo_lam571:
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
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclsGo
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclsGo_lam572]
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
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclsGo
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L568:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L569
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
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclOf
  mov qword ptr [rbp-88], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclsGo_lam571]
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
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Check_x46_bind
  .L569:
  cmp qword ptr [rbp-64], 0
  jne .L573
  .L569x:
  lea rax, [rip + rt_zero_ctor]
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
  jmp .L574
  .L573:
  call rt_trap_impossible
  .L574:
  .L570:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclsOf
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclsOf:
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
  .L575:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-40]
  mov rcx, [rbp-32]
  mov r8, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclsGo
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclTys
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclTys:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L576:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 2
  jne .L577
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L578
  .L577:
  cmp rbx, 1
  jne .L579
  .L577x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  jmp .L580
  .L579:
  test rbx, rbx
  jne .L581
  .L579x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf_1]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_concatMap
  .L581:
  call rt_trap_impossible
  .L582:
  .L580:
  .L578:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_foldlTyNames
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_foldlTyNames:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L583:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L584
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
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyNamesInto
  mov qword ptr [rbp-24], rax
  jmp .L583
  .L584:
  cmp qword ptr [rbp-40], 0
  jne .L586
  .L584x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L587
  .L586:
  call rt_trap_impossible
  .L587:
  .L585:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyNamesInto
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyNamesInto:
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
  .L588:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 8
  jne .L589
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
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_Context_x46_pushDep
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_foldlTyNames
  .L589:
  cmp qword ptr [rbp-40], 9
  jne .L591
  .L589x:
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
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyNamesInto
  mov qword ptr [rbp-24], rax
  jmp .L588
  .L591:
  cmp qword ptr [rbp-40], 7
  jne .L593
  .L591x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L588
  .L593:
  cmp qword ptr [rbp-40], 6
  jne .L595
  .L593x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L588
  .L595:
  cmp qword ptr [rbp-40], 5
  jne .L597
  .L595x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L598
  .L597:
  cmp qword ptr [rbp-40], 4
  jne .L599
  .L597x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L600
  .L599:
  cmp qword ptr [rbp-40], 3
  jne .L601
  .L599x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L602
  .L601:
  cmp qword ptr [rbp-40], 2
  jne .L603
  .L601x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L604
  .L603:
  cmp qword ptr [rbp-40], 1
  jne .L605
  .L603x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L606
  .L605:
  cmp qword ptr [rbp-40], 0
  jne .L607
  .L605x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L608
  .L607:
  call rt_trap_impossible
  .L608:
  .L606:
  .L604:
  .L602:
  .L600:
  .L598:
  .L596:
  .L594:
  .L592:
  .L590:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclRefsGo
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclRefsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L609:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L610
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
  call vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_foldlTyNames
  mov qword ptr [rbp-24], rax
  jmp .L609
  .L610:
  cmp qword ptr [rbp-40], 0
  jne .L612
  .L610x:
  mov rdi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_reverse
  .L612:
  call rt_trap_impossible
  .L613:
  .L611:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclTys
vuna_gv_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclTys:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclTys
.globl vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclRefs
vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclRefs:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L614:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclTys_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-40], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Lowering_x46_TypeRender_x46_tyDeclRefsGo
.section .note.GNU-stack,"",@progbits
