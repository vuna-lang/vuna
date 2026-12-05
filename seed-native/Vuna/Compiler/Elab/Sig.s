.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 1
  .ascii "_"
.Llit_1:
  .quad 4
  .ascii "Type"
.Llit_2:
  .quad 2
  .ascii "->"
.Llit_3:
  .quad 1
  .ascii "\011"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_arityFun
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_arityFun:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L0:
  mov rax, [rbp-16]
  test rax, rax
  jg .L1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L2
  .L1:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-32], rax
  mov rax, 0
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelZero]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_arityFun
  mov qword ptr [rbp-104], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_maxIntList
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_maxIntList:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L3:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L4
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
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_maxIntList
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L6
  mov rax, [rbp-40]
  jmp .L7
  .L6:
  mov rax, [rbp-48]
  mov qword ptr [rbp-16], rax
  jmp .L3
  .L7:
  jmp .L5
  .L4:
  cmp qword ptr [rbp-32], 0
  jne .L8
  .L4x:
  mov rax, 0
  jmp .L9
  .L8:
  call rt_trap_impossible
  .L9:
  .L5:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_addMaxAppArity
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_addMaxAppArity:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 464
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L10:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 13
  jne .L11
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rax, rbx
  jmp .L12
  .L11:
  cmp r12, 12
  jne .L13
  .L11x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rax, rbx
  jmp .L14
  .L13:
  cmp r12, 11
  jne .L15
  .L13x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rax, rbx
  jmp .L16
  .L15:
  cmp r12, 10
  jne .L17
  .L15x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rax, rbx
  jmp .L18
  .L17:
  cmp r12, 9
  jne .L19
  .L17x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rax, rbx
  jmp .L20
  .L19:
  cmp r12, 8
  jne .L21
  .L19x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rax, rbx
  jmp .L22
  .L21:
  cmp r12, 7
  jne .L23
  .L21x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rax, rbx
  jmp .L24
  .L23:
  cmp r12, 6
  jne .L25
  .L23x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rax, rbx
  jmp .L26
  .L25:
  cmp r12, 5
  jne .L27
  .L25x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov rax, [rdx+40]
  mov rdx, [rbp-40]
  mov rax, [rdx+48]
  mov rax, rbx
  jmp .L28
  .L27:
  cmp r12, 4
  jne .L29
  .L27x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rax, [rbp-296]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-328], rax
  cmp qword ptr [rbp-328], 0
  jne .L31
  mov rdx, [rbp-320]
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rdx, [rbp-320]
  mov rax, [rdx+16]
  mov rdi, [rbp-336]
  mov rsi, [rbp-16]
  call rt_str_eq
  test rax, rax
  je .L33
  mov rdi, [rbp-304]
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-352], rax
  mov rdi, rax
  call rt_nat_from_int
  mov qword ptr [rbp-360], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-368], rax
  cmp rbx, [rbp-368]
  jl .L35
  mov rax, rbx
  jmp .L36
  .L35:
  mov rax, [rbp-368]
  .L36:
  jmp .L34
  .L33:
  mov rax, rbx
  .L34:
  jmp .L32
  .L31:
  mov rax, rbx
  .L32:
  jmp .L30
  .L29:
  cmp r12, 3
  jne .L37
  .L29x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rax, rbx
  jmp .L38
  .L37:
  cmp r12, 14
  jne .L39
  .L37x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rax, rbx
  jmp .L40
  .L39:
  cmp r12, 2
  jne .L41
  .L39x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rax, rbx
  jmp .L42
  .L41:
  cmp r12, 1
  jne .L43
  .L41x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rax, rbx
  jmp .L44
  .L43:
  test r12, r12
  jne .L45
  .L43x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rax, rbx
  jmp .L46
  .L45:
  call rt_trap_impossible
  .L46:
  .L44:
  .L42:
  .L40:
  .L38:
  .L30:
  .L28:
  .L26:
  .L24:
  .L22:
  .L20:
  .L18:
  .L16:
  .L14:
  .L12:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_addMaxAppArity
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_addMaxAppArity:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_addMaxAppArity
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_exprMaxAppArity
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_exprMaxAppArity:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L47:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_walkFuel]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_addMaxAppArity_3]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L48
  mov rsi, [rbp-48]
  mov rdi, [rbp-40]
  mov r11, [rdi]
  call r11
  jmp .L49
  .L48:
  sub rsp, 8
  mov rax, [rbp-48]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L49:
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-88], rdx
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldExprWork
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_methodMaxAppArity_lam51
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_methodMaxAppArity_lam51:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, rsi
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_exprMaxAppArity
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_methodMaxAppArity
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_methodMaxAppArity:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L50:
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_methodMaxAppArity_lam51]
  mov rdx, [rbp-32]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_maxIntList
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_classParamKindOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_classParamKindOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L52:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_methodMaxAppArity
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelZero]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_arityFun
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_exprMaxAppArity
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_exprMaxAppArity:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_exprMaxAppArity
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_exprMaxAppArityIn
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_exprMaxAppArityIn:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L53:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_exprMaxAppArity_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L54
  mov rsi, [rbp-40]
  mov rdi, [rbp-32]
  mov r11, [rdi]
  call r11
  jmp .L55
  .L54:
  sub rsp, 8
  mov rax, [rbp-40]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-32]
  call rt_apply
  add rsp, 16
  .L55:
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_maxIntList
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_methodArgRigsOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_methodArgRigsOf:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L56:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L57
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_methodArgRigsOf
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L58
  .L57:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L58:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_keepOut
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_keepOut:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L59:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L60
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L62
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdi, [rbp-64]
  mov r11, [rdi]
  call r11
  jmp .L63
  .L62:
  sub rsp, 8
  mov rax, [rbp-72]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-64]
  call rt_apply
  add rsp, 16
  .L63:
  test rax, rax
  je .L64
  .L63x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L59
  .L64:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_keepOut
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L65:
  jmp .L61
  .L60:
  cmp qword ptr [rbp-40], 0
  jne .L66
  .L60x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L67
  .L66:
  call rt_trap_impossible
  .L67:
  .L61:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_quantify
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_quantify:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L68:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L69
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-104], rax
  mov rax, 0
  sub rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_quantify
  mov qword ptr [rbp-160], rax
  mov rax, 0
  sub rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  jmp .L70
  .L69:
  cmp qword ptr [rbp-48], 0
  jne .L71
  .L69x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L72
  .L71:
  call rt_trap_impossible
  .L72:
  .L70:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_foldExprList
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_foldExprList:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L73:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L74
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_walkFuel]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-104], rax
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-120], rdx
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldExprWork
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-16], rax
  jmp .L73
  .L74:
  cmp qword ptr [rbp-48], 0
  jne .L76
  .L74x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L77
  .L76:
  call rt_trap_impossible
  .L77:
  .L75:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_emptySigScan
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_emptySigScan:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  call rt_alloc16
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-24], rdx
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-40], rdx
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-56], rdx
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_maxArityTblOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_maxArityTblOf:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L78:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L79
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rbx, [rdx+8]
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_maxArityTblOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, [rbp-64]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L81
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-112], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-128], rax
  cmp rbx, [rbp-104]
  jl .L83
  mov rax, rbx
  jmp .L84
  .L83:
  mov rax, [rbp-104]
  .L84:
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rcx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Container_x46_HashMap_x46_insert
  .L81:
  cmp qword ptr [rbp-96], 0
  jne .L85
  .L81x:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rcx, rbx
  mov r8, [rbp-80]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Container_x46_HashMap_x46_insert
  .L85:
  call rt_trap_impossible
  .L86:
  .L82:
  jmp .L80
  .L79:
  cmp qword ptr [rbp-32], 0
  jne .L87
  .L79x:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-152], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-160], rax
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rsi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Container_x46_HashMap_x46_fromList
  .L87:
  call rt_trap_impossible
  .L88:
  .L80:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_firstKindTblOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_firstKindTblOf:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], rdi
  .L89:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L90
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_firstKindTblOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, [rbp-64]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L92
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L93x
  .L92:
  cmp qword ptr [rbp-96], 0
  jne .L94
  .L92x:
  mov rax, 0
  jmp .L95
  .L94:
  call rt_trap_impossible
  .L95:
  .L93:
  test rax, rax
  je .L96
  .L93x:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  jmp .L97
  .L96:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rcx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov r8, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_insert
  .L97:
  jmp .L91
  .L90:
  cmp qword ptr [rbp-32], 0
  jne .L98
  .L90x:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-112], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-120], rax
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_fromList
  .L98:
  call rt_trap_impossible
  .L99:
  .L91:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_memberDomainOverridesOne
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_memberDomainOverridesOne:
  push rbp
  mov rbp, rsp
  sub rsp, 512
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L100:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L101
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L103
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L105
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L107
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov rdx, [rbp-128]
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 1
  jne .L109
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-160]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 0
  jne .L111
  mov rdi, [rbp-80]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effMemberFamilyName]
  call rt_str_eq
  test rax, rax
  je .L113
  mov rax, [rbp-112]
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 0
  jne .L115
  mov rdx, [rbp-208]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-208]
  mov rax, [rdx+16]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-240], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_strTypeName]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-248]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-272], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-280]
  mov qword ptr [rdx], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-288], rdx
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-304], rdx
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L116
  .L115:
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L116:
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-344], rax
  cmp qword ptr [rbp-344], 0
  jne .L117
  mov rdx, [rbp-336]
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-336]
  mov rax, [rdx+16]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-368], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effRowFamilyName]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-376]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-400], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-408]
  mov qword ptr [rdx], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-416], rdx
  call rt_alloc16
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-432], rdx
  call rt_alloc32
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L118
  .L117:
  call rt_alloc16
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L118:
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-328]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L113:
  call rt_alloc16
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L114:
  jmp .L112
  .L111:
  call rt_alloc16
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L112:
  jmp .L110
  .L109:
  call rt_alloc16
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L110:
  jmp .L108
  .L107:
  call rt_alloc16
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L108:
  jmp .L106
  .L105:
  call rt_alloc16
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L106:
  jmp .L104
  .L103:
  call rt_alloc16
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L104:
  jmp .L102
  .L101:
  call rt_alloc16
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L102:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_memberDomainOverrides
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_memberDomainOverrides:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  .L119:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L120
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_memberDomainOverridesOne
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_memberDomainOverrides
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L120:
  cmp qword ptr [rbp-32], 0
  jne .L122
  .L120x:
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L123
  .L122:
  call rt_trap_impossible
  .L123:
  .L121:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_memberDomainOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_memberDomainOf:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L124:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L125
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
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-24]
  call rt_str_eq
  test rax, rax
  je .L127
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
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L128
  .L127:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L124
  .L128:
  jmp .L126
  .L125:
  cmp qword ptr [rbp-40], 0
  jne .L129
  .L125x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L130
  .L129:
  call rt_trap_impossible
  .L130:
  .L126:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_kindArrowExpr
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_kindArrowExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L131:
  mov rax, 0
  sub rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  test rax, rax
  jg .L132
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L133
  .L132:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-88], rax
  mov rax, 0
  mov qword ptr [rbp-96], rax
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-112], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_kindArrowExpr
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-176], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  .L133:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_quantifyTopKindsWith
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_quantifyTopKindsWith:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L134:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L135
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L137
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov r11, [rdi]
  call r11
  jmp .L138
  .L137:
  sub rsp, 8
  mov rax, [rbp-96]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-88]
  call rt_apply
  add rsp, 16
  .L138:
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L139
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  jmp .L140
  .L139:
  cmp qword ptr [rbp-112], 0
  jne .L141
  .L139x:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-128], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rcx, rax
  mov qword ptr [rbp-160], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L143
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  jmp .L144
  .L143:
  cmp qword ptr [rbp-176], 0
  jne .L145
  .L143x:
  mov rax, 0
  jmp .L146
  .L145:
  call rt_trap_impossible
  .L146:
  .L144:
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rsi, rax
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_kindArrowExpr
  jmp .L142
  .L141:
  call rt_trap_impossible
  .L142:
  .L140:
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-216], rax
  mov rax, 1
  mov qword ptr [rbp-224], rax
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov r8, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_quantifyTopKindsWith
  mov qword ptr [rbp-256], rax
  mov rax, 0
  sub rax, 1
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-280]
  mov qword ptr [rdx], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  jmp .L136
  .L135:
  cmp qword ptr [rbp-64], 0
  jne .L147
  .L135x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L148
  .L147:
  call rt_trap_impossible
  .L148:
  .L136:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_piBoundNames
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_piBoundNames:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  .L149:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 5
  jne .L150
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+48]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_piBoundNames
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L151
  .L150:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L151:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_addLowerName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_addLowerName:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 464
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L152:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 13
  jne .L153
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  jmp .L154
  .L153:
  cmp rbx, 12
  jne .L155
  .L153x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  jmp .L156
  .L155:
  cmp rbx, 11
  jne .L157
  .L155x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  jmp .L158
  .L157:
  cmp rbx, 10
  jne .L159
  .L157x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  jmp .L160
  .L159:
  cmp rbx, 9
  jne .L161
  .L159x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  jmp .L162
  .L161:
  cmp rbx, 8
  jne .L163
  .L161x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rax, [rbp-16]
  jmp .L164
  .L163:
  cmp rbx, 7
  jne .L165
  .L163x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  jmp .L166
  .L165:
  cmp rbx, 6
  jne .L167
  .L165x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rax, [rbp-16]
  jmp .L168
  .L167:
  cmp rbx, 5
  jne .L169
  .L167x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov rdx, [rbp-32]
  mov rax, [rdx+48]
  mov rax, [rbp-16]
  jmp .L170
  .L169:
  cmp rbx, 4
  jne .L171
  .L169x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  jmp .L172
  .L171:
  cmp rbx, 3
  jne .L173
  .L171x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rax, [rbp-16]
  jmp .L174
  .L173:
  cmp rbx, 14
  jne .L175
  .L173x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  jmp .L176
  .L175:
  cmp rbx, 2
  jne .L177
  .L175x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  jmp .L178
  .L177:
  cmp rbx, 1
  jne .L179
  .L177x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  jmp .L180
  .L179:
  test rbx, rbx
  jne .L181
  .L179x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdi, [rbp-384]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Name_x46_isLowerName
  test rax, rax
  je .L183
  mov rax, 46
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-408], rax
  mov rax, 0
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-384]
  mov rax, [rax]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-384]
  mov rax, [rax]
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-400]
  mov rsi, [rbp-408]
  mov rdx, [rbp-416]
  mov rcx, [rbp-424]
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_scanFor
  xor rax, 1
  jmp .L184
  .L183:
  mov rax, 0
  .L184:
  test rax, rax
  je .L185
  .L184x:
  mov rax, [rbp-384]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-440]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L186
  .L185:
  mov rax, [rbp-16]
  .L186:
  jmp .L182
  .L181:
  call rt_trap_impossible
  .L182:
  .L180:
  .L178:
  .L176:
  .L174:
  .L172:
  .L170:
  .L168:
  .L166:
  .L164:
  .L162:
  .L160:
  .L158:
  .L156:
  .L154:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_dropName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_dropName:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L187:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L188
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-16]
  call rt_str_eq
  test rax, rax
  je .L190
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L187
  .L190:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_dropName
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L191:
  jmp .L189
  .L188:
  cmp qword ptr [rbp-40], 0
  jne .L192
  .L188x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L193
  .L192:
  call rt_trap_impossible
  .L193:
  .L189:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_dropPiBound
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_dropPiBound:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L194:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L195
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_dropName
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-24], rax
  jmp .L194
  .L195:
  cmp qword ptr [rbp-40], 0
  jne .L197
  .L195x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  jmp .L198
  .L197:
  call rt_trap_impossible
  .L198:
  .L196:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_addLowerName
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_addLowerName:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_addLowerName
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_quantifyClassSig
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_quantifyClassSig:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L199:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_walkFuel]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_addLowerName_2]
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-72], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-96], rdx
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_AstWalk_x46_foldExprWork
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_nubNames
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_piBoundNames
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_dropPiBound
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_keepOut
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_quantify
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_kindDomains
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_kindDomains:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  .L200:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L201
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L203
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call rt_str_eq
  test rax, rax
  je .L205
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L207
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L209
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+16]
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_kindDomains
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L210
  .L209:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L210:
  jmp .L208
  .L207:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L208:
  jmp .L206
  .L205:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L206:
  jmp .L204
  .L203:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L204:
  jmp .L202
  .L201:
  cmp qword ptr [rbp-32], 5
  jne .L211
  .L201x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+48]
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-264]
  mov qword ptr [rbp-264], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_kindDomains
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  jmp .L212
  .L211:
  call rt_alloc16
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L212:
  .L202:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_dataParamKindTbl
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_dataParamKindTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  .L213:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L214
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
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L216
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
  mov rax, [rdx+40]
  mov rdx, [rbp-56]
  mov rax, [rdx+48]
  mov rdx, [rbp-56]
  mov rax, [rdx+56]
  mov rdx, [rbp-56]
  mov rax, [rdx+64]
  mov rdx, [rbp-56]
  mov rax, [rdx+72]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+80]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_kindDomains
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_dataParamKindTbl
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L217
  .L216:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L213
  .L217:
  jmp .L215
  .L214:
  cmp qword ptr [rbp-32], 0
  jne .L218
  .L214x:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  jmp .L219
  .L218:
  call rt_trap_impossible
  .L219:
  .L215:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_lookupParamKinds
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_lookupParamKinds:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L220:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L221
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
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-24]
  call rt_str_eq
  test rax, rax
  je .L223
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
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L224
  .L223:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L220
  .L224:
  jmp .L222
  .L221:
  cmp qword ptr [rbp-40], 0
  jne .L225
  .L221x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L226
  .L225:
  call rt_trap_impossible
  .L226:
  .L222:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_zipArgKindsGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_zipArgKindsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L227:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L228
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L230
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L232
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_zipArgKindsGo
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  jmp .L233
  .L232:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], rax
  jmp .L227
  .L233:
  jmp .L231
  .L230:
  cmp qword ptr [rbp-72], 0
  jne .L234
  .L230x:
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L235
  .L234:
  call rt_trap_impossible
  .L235:
  .L231:
  jmp .L229
  .L228:
  cmp qword ptr [rbp-40], 0
  jne .L236
  .L228x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  jmp .L237
  .L236:
  call rt_trap_impossible
  .L237:
  .L229:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_scanSigOne
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_scanSigOne:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 720
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L238:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 4
  jne .L239
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L241
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-96]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_lookupParamKinds
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L243
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_zipArgKindsGo
  jmp .L244
  .L243:
  cmp qword ptr [rbp-120], 0
  jne .L245
  .L243x:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L246
  .L245:
  call rt_trap_impossible
  .L246:
  .L244:
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-152]
  mov rax, [rdx]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-96]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-64]
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  call rt_nat_from_int
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-216], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-144]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-256]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-160]
  jmp .L242
  .L241:
  mov rax, [rbp-24]
  .L242:
  jmp .L240
  .L239:
  cmp rbx, 13
  jne .L247
  .L239x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  jmp .L248
  .L247:
  cmp rbx, 12
  jne .L249
  .L247x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  jmp .L250
  .L249:
  cmp rbx, 11
  jne .L251
  .L249x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rax, [rbp-24]
  jmp .L252
  .L251:
  cmp rbx, 10
  jne .L253
  .L251x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rax, [rbp-24]
  jmp .L254
  .L253:
  cmp rbx, 9
  jne .L255
  .L253x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rax, [rbp-24]
  jmp .L256
  .L255:
  cmp rbx, 8
  jne .L257
  .L255x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rax, [rbp-24]
  jmp .L258
  .L257:
  cmp rbx, 7
  jne .L259
  .L257x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rax, [rbp-24]
  jmp .L260
  .L259:
  cmp rbx, 6
  jne .L261
  .L259x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rax, [rbp-24]
  jmp .L262
  .L261:
  cmp rbx, 5
  jne .L263
  .L261x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov rax, [rdx+40]
  mov rdx, [rbp-40]
  mov rax, [rdx+48]
  mov rax, [rbp-24]
  jmp .L264
  .L263:
  cmp rbx, 3
  jne .L265
  .L263x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rax, [rbp-24]
  jmp .L266
  .L265:
  cmp rbx, 14
  jne .L267
  .L265x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  jmp .L268
  .L267:
  cmp rbx, 2
  jne .L269
  .L267x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  jmp .L270
  .L269:
  cmp rbx, 1
  jne .L271
  .L269x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  jmp .L272
  .L271:
  test rbx, rbx
  jne .L273
  .L271x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-600], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdi, [rbp-600]
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Name_x46_isLowerName
  test rax, rax
  je .L275
  mov rax, 46
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-624], rax
  mov rax, 0
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-600]
  mov rax, [rax]
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-600]
  mov rax, [rax]
  mov qword ptr [rbp-648], rax
  mov rdi, [rbp-616]
  mov rsi, [rbp-624]
  mov rdx, [rbp-632]
  mov rcx, [rbp-640]
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_scanFor
  xor rax, 1
  jmp .L276
  .L275:
  mov rax, 0
  .L276:
  test rax, rax
  je .L277
  .L276x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-656], rax
  call rt_alloc32
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-688], rax
  call rt_alloc32
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-672]
  mov rdx, [rbp-696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  mov rdx, [rbp-696]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rdx, [rbp-664]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-656]
  mov rax, [rdx+8]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-656]
  mov rax, [rdx+16]
  mov rdx, [rbp-664]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-664]
  jmp .L278
  .L277:
  mov rax, [rbp-24]
  .L278:
  jmp .L274
  .L273:
  call rt_trap_impossible
  .L274:
  .L272:
  .L270:
  .L268:
  .L266:
  .L264:
  .L262:
  .L260:
  .L258:
  .L256:
  .L254:
  .L252:
  .L250:
  .L248:
  .L240:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_topQuantBanned
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_topQuantBanned:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L279:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Frontend_x46_Name_x46_dtPreludeNames]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_ofNames
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_modulePrefixOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_modulePrefixOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L280:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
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
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_prefixOfNameGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_qualifiedBannedTbl_lam282
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_qualifiedBannedTbl_lam282:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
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
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_prefixOfNameGo
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_3]
  mov rsi, rax
  mov rdi, [rbp-80]
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov rsi, [rbp-16]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rax
  mov rax, 1
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_qualifiedBannedTbl
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_qualifiedBannedTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L281:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_qualifiedBannedTbl_lam282_1]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-56]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_insertAll
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_kindOverrideOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_kindOverrideOf:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L283:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_memberDomainOf
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L284
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L285
  .L284:
  cmp qword ptr [rbp-48], 0
  jne .L286
  .L284x:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-80], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, [rbp-96]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_lookup
  .L286:
  call rt_trap_impossible
  .L287:
  .L285:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_keepOutQualified
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_keepOutQualified:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L288:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L289
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, [rbp-64]
  mov rcx, [rbp-32]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L291
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L292x
  .L291:
  cmp qword ptr [rbp-88], 0
  jne .L293
  .L291x:
  mov rax, 0
  jmp .L294
  .L293:
  call rt_trap_impossible
  .L294:
  .L292:
  test rax, rax
  je .L295
  .L292x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L288
  .L295:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-104], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_3]
  mov rsi, rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  mov rsi, [rbp-64]
  mov rdi, rax
  mov qword ptr [rbp-120], 0
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov rdx, [rbp-128]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L297
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L298x
  .L297:
  cmp qword ptr [rbp-152], 0
  jne .L299
  .L297x:
  mov rax, 0
  jmp .L300
  .L299:
  call rt_trap_impossible
  .L300:
  .L298:
  test rax, rax
  je .L301
  .L298x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], rax
  jmp .L288
  .L301:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_keepOutQualified
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L302:
  .L296:
  jmp .L290
  .L289:
  cmp qword ptr [rbp-56], 0
  jne .L303
  .L289x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L304
  .L303:
  call rt_trap_impossible
  .L304:
  .L290:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_scanSigOne
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_scanSigOne:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_scanSigOne
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_kindOverrideOf
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_kindOverrideOf:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_kindOverrideOf
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_quantifyTopSigCtxCachedKinds
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_quantifyTopSigCtxCachedKinds:
  push rbp
  mov rbp, rsp
  sub rsp, 416
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  mov rax, [rbp+16]
  mov qword ptr [rbp-64], rax
  .L305:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_scanSigOne_3]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L306
  mov rsi, [rbp-80]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L307
  .L306:
  sub rsp, 8
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L307:
  mov qword ptr [rbp-88], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_emptySigScan]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-112], rax
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-128], rdx
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_foldExprList
  mov qword ptr [rbp-160], rax
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_maxArityTblOf
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-232], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_firstKindTblOf
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-248]
  mov qword ptr [rdx], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-256], rax
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_nubNames
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-56]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_piBoundNames
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-312]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_dropPiBound
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-288]
  mov rsi, [rbp-296]
  mov rdx, [rbp-304]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_keepOutQualified
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_memberDomainOverrides
  mov qword ptr [rbp-344], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_kindOverrideOf_3]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-352]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L308
  mov rsi, [rbp-360]
  mov rdx, [rbp-368]
  mov rdi, [rbp-352]
  mov r11, [rdi]
  call r11
  jmp .L309
  .L308:
  mov rax, [rbp-368]
  push rax
  mov rax, [rbp-360]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-352]
  call rt_apply
  add rsp, 16
  .L309:
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-376]
  mov rsi, [rbp-384]
  mov rdx, [rbp-392]
  mov rcx, [rbp-400]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_quantifyTopKindsWith
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_definedNames
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_definedNames:
  push rbp
  mov rbp, rsp
  sub rsp, 480
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  .L310:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L311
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
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 4
  jne .L313
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_definedNames
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  jmp .L314
  .L313:
  cmp qword ptr [rbp-64], 1
  jne .L315
  .L313x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_definedNames
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  jmp .L316
  .L315:
  cmp qword ptr [rbp-64], 2
  jne .L317
  .L315x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_definedNames
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  jmp .L318
  .L317:
  cmp qword ptr [rbp-64], 0
  jne .L319
  .L317x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rdx, [rbp-56]
  mov rax, [rdx+40]
  mov rdx, [rbp-56]
  mov rax, [rdx+48]
  mov rdx, [rbp-56]
  mov rax, [rdx+56]
  mov rdx, [rbp-56]
  mov rax, [rdx+64]
  mov rdx, [rbp-56]
  mov rax, [rdx+72]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+80]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L310
  .L319:
  cmp qword ptr [rbp-64], 3
  jne .L321
  .L319x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L310
  .L321:
  cmp qword ptr [rbp-64], 5
  jne .L323
  .L321x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rdx, [rbp-56]
  mov rax, [rdx+40]
  mov rdx, [rbp-56]
  mov rax, [rdx+48]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+56]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L310
  .L323:
  cmp qword ptr [rbp-64], 6
  jne .L325
  .L323x:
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
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L310
  .L325:
  cmp qword ptr [rbp-64], 7
  jne .L327
  .L325x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+32]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L310
  .L327:
  call rt_trap_impossible
  .L328:
  .L326:
  .L324:
  .L322:
  .L320:
  .L318:
  .L316:
  .L314:
  jmp .L312
  .L311:
  cmp qword ptr [rbp-32], 0
  jne .L329
  .L311x:
  call rt_alloc16
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-472], 0
  jmp .L330
  .L329:
  call rt_trap_impossible
  .L330:
  .L312:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_definedNamesInFile
vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_definedNamesInFile:
  push rbp
  mov rbp, rsp
  sub rsp, 544
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L331:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L332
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
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L334
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 6
  jne .L336
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov rax, [rdx+24]
  mov rdx, [rbp-112]
  mov rax, [rdx+32]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+40]
  mov rax, [rbp-128]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L337
  .L336:
  cmp qword ptr [rbp-120], 5
  jne .L338
  .L336x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov rax, [rdx+24]
  mov rdx, [rbp-112]
  mov rax, [rdx+32]
  mov rdx, [rbp-112]
  mov rax, [rdx+40]
  mov rdx, [rbp-112]
  mov rax, [rdx+48]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+56]
  mov rax, [rbp-184]
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L339
  .L338:
  cmp qword ptr [rbp-120], 0
  jne .L340
  .L338x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov rax, [rdx+24]
  mov rdx, [rbp-112]
  mov rax, [rdx+32]
  mov rdx, [rbp-112]
  mov rax, [rdx+40]
  mov rdx, [rbp-112]
  mov rax, [rdx+48]
  mov rdx, [rbp-112]
  mov rax, [rdx+56]
  mov rdx, [rbp-112]
  mov rax, [rdx+64]
  mov rdx, [rbp-112]
  mov rax, [rdx+72]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+80]
  mov rax, [rbp-256]
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L341
  .L340:
  cmp qword ptr [rbp-120], 2
  jne .L342
  .L340x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov rax, [rdx+24]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+32]
  mov rax, [rbp-352]
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L343
  .L342:
  cmp qword ptr [rbp-120], 1
  jne .L344
  .L342x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+24]
  mov rax, [rbp-400]
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-424]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L345
  .L344:
  cmp qword ptr [rbp-120], 4
  jne .L346
  .L344x:
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov rdx, [rbp-112]
  mov rax, [rdx+24]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+32]
  mov rax, [rbp-440]
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-472]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L347
  .L346:
  call rt_alloc16
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L347:
  .L345:
  .L343:
  .L341:
  .L339:
  .L337:
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-504], rax
  cmp qword ptr [rbp-504], 1
  jne .L348
  mov rdx, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Sig_x46_definedNamesInFile
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-536], 0
  jmp .L349
  .L348:
  cmp qword ptr [rbp-504], 0
  jne .L350
  .L348x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L331
  .L350:
  call rt_trap_impossible
  .L351:
  .L349:
  jmp .L335
  .L334:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  jmp .L331
  .L335:
  jmp .L333
  .L332:
  cmp qword ptr [rbp-40], 0
  jne .L352
  .L332x:
  call rt_alloc16
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-544], 0
  jmp .L353
  .L352:
  call rt_trap_impossible
  .L353:
  .L333:
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
