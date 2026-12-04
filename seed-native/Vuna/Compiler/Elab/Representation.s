.intel_syntax noprefix
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_ctorKeepFlags_lam1
vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_ctorKeepFlags_lam1:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsErased
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Bool_x46_not
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_ctorKeepFlags
vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_ctorKeepFlags:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_ctorKeepFlags_lam1_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rax, [rbp-56]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_keptIndicesGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_keptIndicesGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  .L2:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L3
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  test rax, rax
  je .L5
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_keptIndicesGo
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L6
  .L5:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  add rbx, 1
  jmp .L2
  .L6:
  jmp .L4
  .L3:
  cmp qword ptr [rbp-40], 0
  jne .L7
  .L3x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L8
  .L7:
  call rt_trap_impossible
  .L8:
  .L4:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_findDtData
vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_findDtData:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L9:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L10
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
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov rdx, [rbp-64]
  mov rax, [rdx+40]
  mov rdx, [rbp-64]
  mov rax, [rdx+48]
  mov rdx, [rbp-64]
  mov rax, [rdx+56]
  mov rdx, [rbp-64]
  mov rax, [rdx+64]
  mov rax, [rbp-72]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L12
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  jmp .L13
  .L12:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L9
  .L13:
  jmp .L11
  .L10:
  cmp qword ptr [rbp-40], 0
  jne .L14
  .L10x:
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L15
  .L14:
  call rt_trap_impossible
  .L15:
  .L11:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_knownTypeHead
vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_knownTypeHead:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L16:
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_intTypeName]
  call rt_str_eq
  test rax, rax
  je .L17
  mov rax, 1
  jmp .L18x
  .L17:
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_strTypeName]
  call rt_str_eq
  .L18:
  test rax, rax
  je .L19
  .L18x:
  mov rax, 1
  jmp .L20x
  .L19:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_isUnboxedCanonical
  .L20:
  test rax, rax
  je .L21
  .L20x:
  mov rax, 1
  jmp .L22x
  .L21:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_isTypeConstructorName
  .L22:
  test rax, rax
  je .L23
  .L22x:
  mov rax, 1
  jmp .L24
  .L23:
  mov rdi, [rbp-24]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_findDtData
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L25
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L26
  .L25:
  cmp qword ptr [rbp-40], 0
  jne .L27
  .L25x:
  mov rax, 0
  jmp .L28
  .L27:
  call rt_trap_impossible
  .L28:
  .L26:
  .L24:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_termAppHeadRepresentable
vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_termAppHeadRepresentable:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L29:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 6
  jne .L30
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-24], rax
  jmp .L29
  .L30:
  cmp qword ptr [rbp-40], 2
  jne .L32
  .L30x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_knownTypeHead
  .L32:
  mov rax, 0
  .L33:
  .L31:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_termRepresentable
vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_termRepresentable:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L34:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L35
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 1
  jmp .L36
  .L35:
  cmp qword ptr [rbp-40], 17
  jne .L37
  .L35x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_knownTypeHead
  .L37:
  cmp qword ptr [rbp-40], 2
  jne .L39
  .L37x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_knownTypeHead
  .L39:
  cmp qword ptr [rbp-40], 6
  jne .L41
  .L39x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_termAppHeadRepresentable
  .L41:
  cmp qword ptr [rbp-40], 4
  jne .L43
  .L41x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-152]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_termRepresentable
  test rax, rax
  je .L45
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-24], rax
  jmp .L34
  .L45:
  mov rax, 0
  .L46:
  jmp .L44
  .L43:
  mov rax, 0
  .L44:
  .L42:
  .L40:
  .L38:
  .L36:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_ctorFieldDomainTermGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_ctorFieldDomainTermGo:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L47:
  test r12, r12
  jg .L48
  .L47x:
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  jmp .L49
  .L48:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 4
  jne .L50
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-96], rax
  test rbx, rbx
  jg .L52
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L53
  .L52:
  sub r12, 1
  sub rbx, 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-32], rax
  jmp .L47
  .L53:
  jmp .L51
  .L50:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L51:
  .L49:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_substFamArgsGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_substFamArgsGo:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L54:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L55
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], r12
  mov rax, rbx
  add rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-32], rax
  mov rax, r12
  sub rax, 1
  sub rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-120], rdx
  mov rax, 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-40], rax
  mov r12, [rbp-80]
  mov rax, [rbp-88]
  mov rbx, rax
  jmp .L54
  .L55:
  cmp qword ptr [rbp-56], 0
  jne .L57
  .L55x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L58
  .L57:
  call rt_trap_impossible
  .L58:
  .L56:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_termIsFunctionFuel
vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_termIsFunctionFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L59:
  mov rax, [rbp-16]
  test rax, rax
  jg .L60
  mov rax, 1
  jmp .L61
  .L60:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 4
  jne .L62
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov rax, 1
  jmp .L63
  .L62:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_flattenTermAppGo
  mov qword ptr [rbp-128], rax
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+8]
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 2
  jne .L64
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-208], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, rax
  mov qword ptr [rbp-248], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rcx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_termIsFunctionHead
  .L64:
  mov rax, 0
  .L65:
  .L63:
  .L61:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_termIsFunctionHead
vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_termIsFunctionHead:
  push rbp
  mov rbp, rsp
  sub rsp, 528
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L66:
  mov rdi, [rbp-40]
  mov rsi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L67
  mov rax, 0
  jmp .L68
  .L67:
  mov rdi, [rbp-40]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_findDtData
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L69
  mov rax, 0
  jmp .L70
  .L69:
  cmp qword ptr [rbp-64], 1
  jne .L71
  .L69x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+24]
  mov rdx, [rbp-80]
  mov rax, [rdx+32]
  mov rdx, [rbp-80]
  mov rax, [rdx+40]
  mov rdx, [rbp-80]
  mov rax, [rdx+48]
  mov rdx, [rbp-80]
  mov rax, [rdx+56]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+64]
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L73
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 0
  jne .L75
  mov rdi, [rbp-184]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_ctorKeepFlags
  mov qword ptr [rbp-216], rax
  mov rax, 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_keptIndicesGo
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  cmp qword ptr [rbp-248], 1
  jne .L77
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  cmp qword ptr [rbp-280], 0
  jne .L79
  mov rax, [rbp-256]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rbp-296], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rdi, rax
  mov qword ptr [rbp-304], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-312], rax
  mov rdi, rax
  mov qword ptr [rbp-312], 0
  call rt_nat_to_int
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rsi, rax
  call rt_lt_int
  test rax, rax
  je .L81
  mov rax, 0
  jmp .L82
  .L81:
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-328], rax
  mov rdi, rax
  mov qword ptr [rbp-328], 0
  call rt_nat_from_int
  mov qword ptr [rbp-336], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rbp-352], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  mov rdi, rax
  mov qword ptr [rbp-360], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-368], rax
  mov rdi, rax
  mov qword ptr [rbp-368], 0
  call rt_nat_to_int
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-344]
  mov rsi, rax
  call rt_neq_int
  test rax, rax
  je .L83
  mov rax, 1
  jmp .L84
  .L83:
  mov rax, 512
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-400]
  mov rax, [rdx+8]
  mov rdx, [rbp-400]
  mov rax, [rdx+16]
  mov rdx, [rbp-400]
  mov rax, [rdx+24]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rax, [rdx+32]
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-384]
  mov rsi, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, rax
  mov qword ptr [rbp-448], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_ctorFieldDomainTermGo
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-464], rax
  cmp qword ptr [rbp-464], 0
  jne .L85
  mov rax, 1
  jmp .L86
  .L85:
  cmp qword ptr [rbp-464], 1
  jne .L87
  .L85x:
  mov rdx, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rsi, 0
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rcx, [rbp-472]
  mov qword ptr [rbp-472], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_substFamArgsGo
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-480]
  mov rsi, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_termIsFunctionFuel
  .L87:
  call rt_trap_impossible
  .L88:
  .L86:
  .L84:
  .L82:
  jmp .L80
  .L79:
  mov rax, 0
  .L80:
  jmp .L78
  .L77:
  mov rax, 0
  .L78:
  jmp .L76
  .L75:
  mov rax, 0
  .L76:
  jmp .L74
  .L73:
  mov rax, 0
  .L74:
  jmp .L72
  .L71:
  call rt_trap_impossible
  .L72:
  .L70:
  .L68:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_unboxedCandidateOfData
vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_unboxedCandidateOfData:
  push rbp
  mov rbp, rsp
  sub rsp, 720
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L89:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Bool_x46_not
  test rax, rax
  je .L90
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L91
  .L90:
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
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
  mov rax, [rbp-64]
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_isUnboxedCanonical
  test rax, rax
  je .L92
  mov rax, 1
  jmp .L93x
  .L92:
  mov rdi, [rbp-136]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_isTypeConstructorName
  .L93:
  test rax, rax
  je .L94
  .L93x:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L95
  .L94:
  mov rax, [rbp-24]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-152]
  mov rax, [rdx+24]
  mov rdx, [rbp-152]
  mov rax, [rdx+32]
  mov rdx, [rbp-152]
  mov rax, [rdx+40]
  mov rdx, [rbp-152]
  mov rax, [rdx+48]
  mov rdx, [rbp-152]
  mov rax, [rdx+56]
  mov rdx, [rbp-152]
  mov rax, [rdx+64]
  mov rax, [rbp-176]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 0
  jne .L96
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L97
  .L96:
  cmp qword ptr [rbp-240], 1
  jne .L98
  .L96x:
  mov rdx, [rbp-232]
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-232]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  cmp qword ptr [rbp-280], 0
  jne .L100
  mov rdi, [rbp-256]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_ctorKeepFlags
  mov qword ptr [rbp-288], rax
  mov rax, 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_keptIndicesGo
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  cmp qword ptr [rbp-312], 0
  jne .L102
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L103
  .L102:
  cmp qword ptr [rbp-312], 1
  jne .L104
  .L102x:
  mov rdx, [rbp-304]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-304]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  cmp qword ptr [rbp-352], 0
  jne .L106
  mov rax, [rbp-328]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-384], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-360]
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L108
  mov rax, 512
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-416]
  mov rax, [rdx+8]
  mov rdx, [rbp-416]
  mov rax, [rdx+16]
  mov rdx, [rbp-416]
  mov rax, [rdx+24]
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-416]
  mov rax, [rdx+32]
  mov rax, [rbp-448]
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-400]
  mov rsi, [rbp-408]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_ctorFieldDomainTermGo
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-480], rax
  cmp qword ptr [rbp-480], 1
  jne .L110
  mov rdx, [rbp-472]
  mov rax, [rdx+8]
  mov qword ptr [rbp-488], rax
  mov rax, 64
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-504], rax
  call rt_alloc16
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-520], rdx
  mov rax, [rbp-488]
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-496]
  mov rsi, [rbp-504]
  mov rdx, [rbp-520]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_termIsFunctionFuel
  test rax, rax
  je .L112
  call rt_alloc16
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L113
  .L112:
  mov rdi, [rbp-16]
  mov rsi, [rbp-488]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_termRepresentable
  test rax, rax
  je .L114
  mov rax, [rbp-24]
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-552], rax
  mov rdx, [rbp-544]
  mov rax, [rdx+8]
  mov rdx, [rbp-544]
  mov rax, [rdx+16]
  mov rdx, [rbp-544]
  mov rax, [rdx+24]
  mov rdx, [rbp-544]
  mov rax, [rdx+32]
  mov rdx, [rbp-544]
  mov rax, [rdx+40]
  mov rdx, [rbp-544]
  mov rax, [rdx+48]
  mov rdx, [rbp-544]
  mov rax, [rdx+56]
  mov rdx, [rbp-544]
  mov rax, [rdx+64]
  mov rax, [rbp-552]
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-640], rax
  call rt_alloc32
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-624]
  mov rdx, [rbp-648]
  mov qword ptr [rdx], rax
  mov rax, [rbp-632]
  mov rdx, [rbp-648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-640]
  mov rdx, [rbp-648]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-656], rdx
  call rt_alloc16
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-672], rdx
  call rt_alloc32
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-656]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L115
  .L114:
  call rt_alloc16
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L115:
  .L113:
  jmp .L111
  .L110:
  cmp qword ptr [rbp-480], 0
  jne .L116
  .L110x:
  call rt_alloc16
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L117
  .L116:
  call rt_trap_impossible
  .L117:
  .L111:
  jmp .L109
  .L108:
  call rt_alloc16
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L109:
  jmp .L107
  .L106:
  call rt_alloc16
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L107:
  jmp .L105
  .L104:
  call rt_trap_impossible
  .L105:
  .L103:
  jmp .L101
  .L100:
  call rt_alloc16
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L101:
  jmp .L99
  .L98:
  call rt_trap_impossible
  .L99:
  .L97:
  .L95:
  .L91:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_lookupNeighbors
vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_lookupNeighbors:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L118:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L119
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
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L121
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  jmp .L122
  .L121:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L118
  .L122:
  jmp .L120
  .L119:
  cmp qword ptr [rbp-40], 0
  jne .L123
  .L119x:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L124
  .L123:
  call rt_trap_impossible
  .L124:
  .L120:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_reachesBackTo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_reachesBackTo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L125:
  test rbx, rbx
  jg .L126
  .L125x:
  mov rax, 1
  jmp .L127
  .L126:
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_lookupNeighbors
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L128
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-40]
  call rt_str_eq
  test rax, rax
  je .L130
  mov rax, 1
  jmp .L131
  .L130:
  mov rdi, [rbp-72]
  mov rsi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L132
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rcx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_anyReachBack
  .L132:
  cmp rbx, 1
  jg .L134
  .L132x:
  mov rax, 1
  jmp .L135
  .L134:
  mov rax, rbx
  sub rax, 2
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-128]
  mov rsi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rcx, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov r8, rax
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_reachesBackTo
  test rax, rax
  je .L136
  mov rax, 1
  jmp .L137
  .L136:
  mov rax, rbx
  sub rax, 2
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rcx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_anyReachBack
  .L137:
  .L135:
  .L133:
  .L131:
  jmp .L129
  .L128:
  cmp qword ptr [rbp-64], 0
  jne .L138
  .L128x:
  mov rax, 0
  jmp .L139
  .L138:
  call rt_trap_impossible
  .L139:
  .L129:
  .L127:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_anyReachBack
vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_anyReachBack:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L140:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L141
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-40]
  call rt_str_eq
  test rax, rax
  je .L143
  mov rax, 1
  jmp .L144
  .L143:
  mov rdi, [rbp-72]
  mov rsi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L145
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-48], rax
  jmp .L140
  .L145:
  test rbx, rbx
  jg .L147
  .L145x:
  mov rax, 1
  jmp .L148
  .L147:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-128], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-128]
  mov rcx, [rbp-136]
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_reachesBackTo
  test rax, rax
  je .L149
  mov rax, 1
  jmp .L150
  .L149:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-48], rax
  jmp .L140
  .L150:
  .L148:
  .L146:
  .L144:
  jmp .L142
  .L141:
  cmp qword ptr [rbp-64], 0
  jne .L151
  .L141x:
  mov rax, 0
  jmp .L152
  .L151:
  call rt_trap_impossible
  .L152:
  .L142:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_unboxedInfoName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_unboxedInfoName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L153:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_lookupUnboxedInfo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_lookupUnboxedInfo:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L154:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L155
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
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-16]
  call rt_str_eq
  test rax, rax
  je .L157
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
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
  jmp .L158
  .L157:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L154
  .L158:
  jmp .L156
  .L155:
  cmp qword ptr [rbp-40], 0
  jne .L159
  .L155x:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L160
  .L159:
  call rt_trap_impossible
  .L160:
  .L156:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_unboxedCandName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_unboxedCandName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L161:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_candidateRefs_lam165
vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_candidateRefs_lam165:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_memName
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_candidateRefs
vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_candidateRefs:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L162:
  mov rax, 512
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov rax, [rbp-104]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov rdx, [rbp-120]
  mov rax, [rdx+16]
  mov rdx, [rbp-120]
  mov rax, [rdx+24]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-120]
  mov rax, [rdx+32]
  mov rax, [rbp-152]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-80]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_ctorFieldDomainTermGo
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-184], rax
  cmp qword ptr [rbp-184], 1
  jne .L163
  mov rdx, [rbp-176]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_candidateRefs_lam165]
  mov rdx, [rbp-200]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-208], rdx
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-224], rdx
  mov rax, [rbp-192]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermPlain_x36_s17
  mov qword ptr [rbp-240], rax
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-240]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_reverseOnto
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_filter
  .L163:
  cmp qword ptr [rbp-184], 0
  jne .L166
  .L163x:
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L167
  .L166:
  call rt_trap_impossible
  .L167:
  .L164:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_candidateEdges_lam169
vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_candidateEdges_lam169:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_candidateRefs
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_candidateEdges
vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_candidateEdges:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L168:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_candidateEdges_lam169]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_unboxedCandidateOfData
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_unboxedCandidateOfData:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_unboxedCandidateOfData
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_unboxedCandName
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_unboxedCandName:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_unboxedCandName
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_unboxedInfoOf_lam173
vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_unboxedInfoOf_lam173:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov rdx, [rbp-104]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_unboxedInfoOf_lam174
vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_unboxedInfoOf_lam174:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rax, [rbp-64]
  mov qword ptr [rbp-88], rax
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov rdx, [rbp-128]
  mov rax, [rdx+16]
  mov rax, [rbp-136]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov rdx, [rbp-168]
  mov rax, [rdx+16]
  mov rax, [rbp-176]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-120]
  mov rcx, [rbp-160]
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_reachesBackTo
  xor rax, 1
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_unboxedInfoOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_unboxedInfoOf:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L170:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_unboxedCandidateOfData_2]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L171
  mov rsi, [rbp-32]
  mov rdi, [rbp-24]
  mov r11, [rdi]
  call r11
  jmp .L172
  .L171:
  sub rsp, 8
  mov rax, [rbp-32]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-24]
  call rt_apply
  add rsp, 16
  .L172:
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, rax
  call vuna_Base_x46_Data_x46_List_x46_concatMapGo
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_unboxedCandName_1]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rdx, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_candidateEdges
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call rt_nat_from_int
  mov qword ptr [rbp-120], rax
  mov rax, 2
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_nat_add
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_unboxedInfoOf_lam173_1]
  mov qword ptr [rbp-144], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-152], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_unboxedInfoOf_lam174]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-160], rdx
  mov rax, [rbp-72]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_unboxedInfoName
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_unboxedInfoName:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_unboxedInfoName
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_unboxedFamilySet
vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_unboxedFamilySet:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L175:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_unboxedInfoName_1]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Representation_x46_unboxedInfoOf
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.section .note.GNU-stack,"",@progbits
