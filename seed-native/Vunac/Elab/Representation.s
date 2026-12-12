.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 40
  .ascii "Vunac.Elab.Representation.keptIndicesGo\000"
.Llit_1:
  .quad 37
  .ascii "Vunac.Elab.Representation.findDtData\000"
.Llit_2:
  .quad 40
  .ascii "Vunac.Elab.Representation.knownTypeHead\000"
.Llit_3:
  .quad 51
  .ascii "Vunac.Elab.Representation.termAppHeadRepresentable\000"
.Llit_4:
  .quad 44
  .ascii "Vunac.Elab.Representation.termRepresentable\000"
.Llit_5:
  .quad 48
  .ascii "Vunac.Elab.Representation.ctorFieldDomainTermGo\000"
.Llit_6:
  .quad 41
  .ascii "Vunac.Elab.Representation.substFamArgsGo\000"
.Llit_7:
  .quad 45
  .ascii "Vunac.Elab.Representation.termIsFunctionFuel\000"
.Llit_8:
  .quad 45
  .ascii "Vunac.Elab.Representation.termIsFunctionHead\000"
.Llit_9:
  .quad 49
  .ascii "Vunac.Elab.Representation.unboxedCandidateOfData\000"
.Llit_10:
  .quad 42
  .ascii "Vunac.Elab.Representation.lookupNeighbors\000"
.Llit_11:
  .quad 40
  .ascii "Vunac.Elab.Representation.reachesBackTo\000"
.Llit_12:
  .quad 39
  .ascii "Vunac.Elab.Representation.anyReachBack\000"
.Llit_13:
  .quad 42
  .ascii "Vunac.Elab.Representation.unboxedInfoName\000"
.Llit_14:
  .quad 44
  .ascii "Vunac.Elab.Representation.lookupUnboxedInfo\000"
.Llit_15:
  .quad 42
  .ascii "Vunac.Elab.Representation.unboxedCandName\000"
.Llit_16:
  .quad 42
  .ascii "Vunac.Elab.Representation.unboxedCandCtor\000"
.Llit_17:
  .quad 43
  .ascii "Vunac.Elab.Representation.unboxedCandIndex\000"
.Llit_18:
  .quad 40
  .ascii "Vunac.Elab.Representation.candidateRefs\000"
.section .text
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_ctorKeepFlags_lam1
vuna_Vunac_x46_Elab_x46_Representation_x46_ctorKeepFlags_lam1:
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
  call vuna_Vunac_x46_Core_x46_Term_x46_rigIsErased
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46_not
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_ctorKeepFlags
vuna_Vunac_x46_Elab_x46_Representation_x46_ctorKeepFlags:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Elab_x46_Representation_x46_ctorKeepFlags_lam1_1]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorTelescope
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_keptIndicesGo
vuna_Vunac_x46_Elab_x46_Representation_x46_keptIndicesGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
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
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  test rax, rax
  je .L5
  mov qword ptr [rbp-64], rbx
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  mov rax, rbx
  add rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Representation_x46_keptIndicesGo
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rdx+8], rbx
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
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
  lea rax, [rip + rt_zero_ctor]
  jmp .L8
  .L7:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L8:
  .L4:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_keptIndices
vuna_Vunac_x46_Elab_x46_Representation_x46_keptIndices:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L9:
  mov rdi, [rbp-16]
  mov rsi, 0
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Representation_x46_keptIndicesGo
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_isSpecialUnboxFamily
vuna_Vunac_x46_Elab_x46_Representation_x46_isSpecialUnboxFamily:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L10:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Intrinsics_x46_isUnboxedCanonical
  test rax, rax
  je .L11
  mov rax, 1
  jmp .L12
  .L11:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Intrinsics_x46_isTypeConstructorName
  .L12:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_findDtData
vuna_Vunac_x46_Elab_x46_Representation_x46_findDtData:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L13:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L14
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDataName
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L16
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L17
  .L16:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L13
  .L17:
  jmp .L15
  .L14:
  cmp qword ptr [rbp-40], 0
  jne .L18
  .L14x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L19
  .L18:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L19:
  .L15:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_knownTypeHead
vuna_Vunac_x46_Elab_x46_Representation_x46_knownTypeHead:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L20:
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_intTypeName]
  call rt_str_eq
  test rax, rax
  je .L21
  mov rax, 1
  jmp .L22x
  .L21:
  mov rdi, [rbp-24]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_strTypeName]
  call rt_str_eq
  .L22:
  test rax, rax
  je .L23
  .L22x:
  mov rax, 1
  jmp .L24x
  .L23:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Intrinsics_x46_isUnboxedCanonical
  .L24:
  test rax, rax
  je .L25
  .L24x:
  mov rax, 1
  jmp .L26x
  .L25:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_Intrinsics_x46_isTypeConstructorName
  .L26:
  test rax, rax
  je .L27
  .L26x:
  mov rax, 1
  jmp .L28
  .L27:
  mov rdi, [rbp-24]
  mov rsi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Representation_x46_findDtData
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L29
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L30
  .L29:
  test rbx, rbx
  jne .L31
  .L29x:
  mov rax, 0
  jmp .L32
  .L31:
  lea rdi, [rip + .Llit_2]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-32]
  call rt_trap_case
  .L32:
  .L30:
  .L28:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_termAppHeadRepresentable
vuna_Vunac_x46_Elab_x46_Representation_x46_termAppHeadRepresentable:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L33:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 6
  jne .L34
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-24], rax
  jmp .L33
  .L34:
  cmp qword ptr [rbp-40], 2
  jne .L36
  .L34x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Representation_x46_knownTypeHead
  .L36:
  mov rax, 0
  .L37:
  .L35:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_termRepresentable
vuna_Vunac_x46_Elab_x46_Representation_x46_termRepresentable:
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
  .L38:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L39
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+24]
  mov rax, 1
  jmp .L40
  .L39:
  cmp qword ptr [rbp-40], 17
  jne .L41
  .L39x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Representation_x46_knownTypeHead
  .L41:
  cmp qword ptr [rbp-40], 2
  jne .L43
  .L41x:
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Representation_x46_knownTypeHead
  .L43:
  cmp qword ptr [rbp-40], 6
  jne .L45
  .L43x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-96]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Representation_x46_termAppHeadRepresentable
  .L45:
  cmp qword ptr [rbp-40], 4
  jne .L47
  .L45x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-152], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-152]
  call vuna_Vunac_x46_Elab_x46_Representation_x46_termRepresentable
  test rax, rax
  je .L49
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-24], rax
  jmp .L38
  .L49:
  mov rax, 0
  .L50:
  jmp .L48
  .L47:
  mov rax, 0
  .L48:
  .L46:
  .L44:
  .L42:
  .L40:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_ctorFieldDomainTermGo
vuna_Vunac_x46_Elab_x46_Representation_x46_ctorFieldDomainTermGo:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L51:
  test r12, r12
  jg .L52
  .L51x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L53
  .L52:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 4
  jne .L54
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-88], rax
  test rbx, rbx
  jg .L56
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L57
  .L56:
  sub r12, 1
  sub rbx, 1
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-32], rax
  jmp .L51
  .L57:
  jmp .L55
  .L54:
  lea rax, [rip + rt_zero_ctor]
  .L55:
  .L53:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_ctorFieldDomainTerm
vuna_Vunac_x46_Elab_x46_Representation_x46_ctorFieldDomainTerm:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L58:
  mov rax, 512
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtCtorType
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Representation_x46_ctorFieldDomainTermGo
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_substFamArgsGo
vuna_Vunac_x46_Elab_x46_Representation_x46_substFamArgsGo:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L59:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L60
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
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
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov rdx, rax
  call vuna_Vunac_x46_Core_x46_Term_x46_substVarAt
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-88]
  mov rbx, rax
  jmp .L59
  .L60:
  cmp qword ptr [rbp-56], 0
  jne .L62
  .L60x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L63
  .L62:
  lea rdi, [rip + .Llit_6]
  add rdi, 8
  mov rsi, [rbp-56]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_trap_case
  .L63:
  .L61:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_substFamArgs
vuna_Vunac_x46_Elab_x46_Representation_x46_substFamArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L64:
  mov rdi, [rbp-16]
  mov rsi, 0
  mov rdx, [rbp-24]
  mov rcx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Representation_x46_substFamArgsGo
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_termIsFunctionFuel
vuna_Vunac_x46_Elab_x46_Representation_x46_termIsFunctionFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L65:
  mov rax, [rbp-16]
  test rax, rax
  jg .L66
  mov rax, 1
  jmp .L67
  .L66:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 4
  jne .L68
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov rax, 1
  jmp .L69
  .L68:
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vunac_x46_Core_x46_Term_x46_flattenTermApp
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 2
  jne .L70
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  mov qword ptr [rbp-168], 0
  call vuna_Base_x46_Data_x46_List_x46_map_x36_s9423
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-136]
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rcx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Representation_x46_termIsFunctionHead
  .L70:
  mov rax, 0
  .L71:
  .L69:
  .L67:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_termIsFunctionHead
vuna_Vunac_x46_Elab_x46_Representation_x46_termIsFunctionHead:
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L72:
  mov rdi, [rbp-40]
  mov rsi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L73
  mov rax, 0
  jmp .L74
  .L73:
  mov rdi, [rbp-40]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Representation_x46_findDtData
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov r14, [rdx]
  test r14, r14
  jne .L75
  mov rax, 0
  jmp .L76
  .L75:
  cmp r14, 1
  jne .L77
  .L75x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov r13, [rdx+8]
  mov rdi, r13
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDataCtors
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L79
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-88], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L81
  mov rdi, [rbp-104]
  call vuna_Vunac_x46_Elab_x46_Representation_x46_ctorKeepFlags
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vunac_x46_Elab_x46_Representation_x46_keptIndices
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L83
  mov rdx, [rbp-152]
  mov r12, [rdx+8]
  mov qword ptr [rbp-152], 0
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 0
  jne .L85
  mov qword ptr [rbp-200], r12
  mov qword ptr [rbp-208], r13
  mov rdx, r13
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdi, rax
  mov qword ptr [rbp-216], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-224], rax
  mov rdi, rax
  mov qword ptr [rbp-224], 0
  call rt_nat_to_int
  mov qword ptr [rbp-232], rax
  mov rdi, r12
  mov qword ptr [rbp-200], 0
  mov rsi, rax
  call rt_lt_int
  test rax, rax
  je .L87
  mov rax, 0
  jmp .L88
  .L87:
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-240], rax
  mov rdi, rax
  mov qword ptr [rbp-240], 0
  call rt_nat_to_int
  mov qword ptr [rbp-248], rax
  mov qword ptr [rbp-256], r13
  mov rdx, r13
  mov qword ptr [rbp-256], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rdi, rax
  mov qword ptr [rbp-264], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-272], rax
  mov rdi, rax
  mov qword ptr [rbp-272], 0
  call rt_nat_to_int
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  call rt_neq_int
  test rax, rax
  je .L89
  mov rax, 1
  jmp .L90
  .L89:
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, r12
  call vuna_Vunac_x46_Elab_x46_Representation_x46_ctorFieldDomainTerm
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L91
  mov rax, 1
  jmp .L92
  .L91:
  cmp rbx, 1
  jne .L93
  .L91x:
  mov rdx, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-352], rax
  mov rdi, r12
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-304]
  mov qword ptr [rbp-304], 0
  call vuna_Vunac_x46_Elab_x46_Representation_x46_substFamArgs
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-312]
  mov rsi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Representation_x46_termIsFunctionFuel
  .L93:
  lea rdi, [rip + .Llit_8]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-288]
  mov qword ptr [rbp-288], 0
  call rt_trap_case
  .L94:
  .L92:
  .L90:
  .L88:
  jmp .L86
  .L85:
  mov rax, 0
  .L86:
  jmp .L84
  .L83:
  mov rax, 0
  .L84:
  jmp .L82
  .L81:
  mov rax, 0
  .L82:
  jmp .L80
  .L79:
  mov rax, 0
  .L80:
  jmp .L78
  .L77:
  lea rdi, [rip + .Llit_8]
  add rdi, 8
  mov rsi, r14
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_trap_case
  .L78:
  .L76:
  .L74:
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_termIsFunction
vuna_Vunac_x46_Elab_x46_Representation_x46_termIsFunction:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L95:
  mov rax, 64
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Elab_x46_Representation_x46_termIsFunctionFuel
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedCandidateOfData
vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedCandidateOfData:
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L96:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Core_x46_not
  test rax, rax
  je .L97
  lea rax, [rip + rt_zero_ctor]
  jmp .L98
  .L97:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDataName
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Representation_x46_isSpecialUnboxFamily
  test rax, rax
  je .L99
  lea rax, [rip + rt_zero_ctor]
  jmp .L100
  .L99:
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDataCtors
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov r14, [rdx]
  test r14, r14
  jne .L101
  lea rax, [rip + rt_zero_ctor]
  jmp .L102
  .L101:
  cmp r14, 1
  jne .L103
  .L101x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L105
  mov rdi, [rbp-72]
  call vuna_Vunac_x46_Elab_x46_Representation_x46_ctorKeepFlags
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Representation_x46_keptIndices
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov r13, [rdx]
  test r13, r13
  jne .L107
  lea rax, [rip + rt_zero_ctor]
  jmp .L108
  .L107:
  cmp r13, 1
  jne .L109
  .L107x:
  mov rdx, [rbp-112]
  mov r12, [rdx+8]
  mov rdx, [rdx+16]
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 0
  jne .L111
  mov qword ptr [rbp-160], r12
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-192], rax
  mov rdi, r12
  mov rsi, rax
  call rt_ge_int
  test rax, rax
  je .L113
  mov rdi, [rbp-72]
  mov rsi, r12
  call vuna_Vunac_x46_Elab_x46_Representation_x46_ctorFieldDomainTerm
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L115
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Representation_x46_termIsFunction
  test rax, rax
  je .L117
  lea rax, [rip + rt_zero_ctor]
  jmp .L118
  .L117:
  mov rdi, [rbp-16]
  mov rsi, [rbp-216]
  call vuna_Vunac_x46_Elab_x46_Representation_x46_termRepresentable
  test rax, rax
  je .L119
  mov rdi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Types_x46_dtDataName
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-232], rax
  mov qword ptr [rbp-240], r12
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-248]
  mov qword ptr [rdx], rax
  mov rax, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rdx+16], r12
  mov qword ptr [rbp-256], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L120
  .L119:
  lea rax, [rip + rt_zero_ctor]
  .L120:
  .L118:
  jmp .L116
  .L115:
  test rbx, rbx
  jne .L121
  .L115x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L122
  .L121:
  lea rdi, [rip + .Llit_9]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-200]
  call rt_trap_case
  .L122:
  .L116:
  jmp .L114
  .L113:
  lea rax, [rip + rt_zero_ctor]
  .L114:
  jmp .L112
  .L111:
  lea rax, [rip + rt_zero_ctor]
  .L112:
  jmp .L110
  .L109:
  lea rdi, [rip + .Llit_9]
  add rdi, 8
  mov rsi, r13
  mov rdx, [rbp-112]
  call rt_trap_case
  .L110:
  .L108:
  jmp .L106
  .L105:
  lea rax, [rip + rt_zero_ctor]
  .L106:
  jmp .L104
  .L103:
  lea rdi, [rip + .Llit_9]
  add rdi, 8
  mov rsi, r14
  mov rdx, [rbp-56]
  call rt_trap_case
  .L104:
  .L102:
  .L100:
  .L98:
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_gv_Vunac_x46_Elab_x46_Representation_x46_unboxedCandidateOfData
vuna_gv_Vunac_x46_Elab_x46_Representation_x46_unboxedCandidateOfData:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedCandidateOfData
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedCandidates
vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedCandidates:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L123:
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Representation_x46_unboxedCandidateOfData_2]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L124
  mov rsi, [rbp-32]
  mov rdi, [rbp-24]
  mov r11, [rdi]
  call r11
  jmp .L125
  .L124:
  sub rsp, 8
  mov rax, [rbp-32]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-24]
  call rt_apply
  add rsp, 16
  .L125:
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_concatMap
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_lookupNeighbors
vuna_Vunac_x46_Elab_x46_Representation_x46_lookupNeighbors:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L126:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L127
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L129
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  .L129:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L126
  .L127:
  cmp qword ptr [rbp-40], 0
  jne .L131
  .L127x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L132
  .L131:
  lea rdi, [rip + .Llit_10]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L132:
  .L128:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_reachesBackTo
vuna_Vunac_x46_Elab_x46_Representation_x46_reachesBackTo:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L133:
  test rbx, rbx
  jg .L134
  .L133x:
  mov rax, 1
  jmp .L135
  .L134:
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Representation_x46_lookupNeighbors
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L136
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-40]
  call rt_str_eq
  test rax, rax
  je .L138
  mov rax, 1
  jmp .L139
  .L138:
  mov rdi, [rbp-72]
  mov rsi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L140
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
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Representation_x46_anyReachBack
  .L140:
  cmp rbx, 1
  jg .L142
  .L140x:
  mov rax, 1
  jmp .L143
  .L142:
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
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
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
  call vuna_Vunac_x46_Elab_x46_Representation_x46_reachesBackTo
  test rax, rax
  je .L144
  mov rax, 1
  jmp .L145
  .L144:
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
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Elab_x46_Representation_x46_anyReachBack
  .L145:
  .L143:
  .L141:
  .L139:
  jmp .L137
  .L136:
  test r12, r12
  jne .L146
  .L136x:
  mov rax, 0
  jmp .L147
  .L146:
  lea rdi, [rip + .Llit_11]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_trap_case
  .L147:
  .L137:
  .L135:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_anyReachBack
vuna_Vunac_x46_Elab_x46_Representation_x46_anyReachBack:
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
  .L148:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L149
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-40]
  call rt_str_eq
  test rax, rax
  je .L151
  mov rax, 1
  jmp .L152
  .L151:
  mov rdi, [rbp-72]
  mov rsi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_memName
  test rax, rax
  je .L153
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-48], rax
  jmp .L148
  .L153:
  test rbx, rbx
  jg .L155
  .L153x:
  mov rax, 1
  jmp .L156
  .L155:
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
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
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
  call vuna_Vunac_x46_Elab_x46_Representation_x46_reachesBackTo
  test rax, rax
  je .L157
  mov rax, 1
  jmp .L158
  .L157:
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
  jmp .L148
  .L158:
  .L156:
  .L154:
  .L152:
  jmp .L150
  .L149:
  cmp qword ptr [rbp-64], 0
  jne .L159
  .L149x:
  mov rax, 0
  jmp .L160
  .L159:
  lea rdi, [rip + .Llit_12]
  add rdi, 8
  mov rsi, [rbp-64]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call rt_trap_case
  .L160:
  .L150:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedInfoName
vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedInfoName:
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
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_lookupUnboxedInfo
vuna_Vunac_x46_Elab_x46_Representation_x46_lookupUnboxedInfo:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L162:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L163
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
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-16]
  call rt_str_eq
  test rax, rax
  je .L165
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
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L166
  .L165:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L162
  .L166:
  jmp .L164
  .L163:
  cmp qword ptr [rbp-40], 0
  jne .L167
  .L163x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L168
  .L167:
  lea rdi, [rip + .Llit_14]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L168:
  .L164:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedCandName
vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedCandName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L169:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vunac_x46_Elab_x46_Representation_x46_unboxedCandName
vuna_gv_Vunac_x46_Elab_x46_Representation_x46_unboxedCandName:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedCandName
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_candidateNames
vuna_Vunac_x46_Elab_x46_Representation_x46_candidateNames:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L170:
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Representation_x46_unboxedCandName_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedCandCtor
vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedCandCtor:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L171:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedCandIndex
vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedCandIndex:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L172:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_candidateRefs_lam176
vuna_Vunac_x46_Elab_x46_Representation_x46_candidateRefs_lam176:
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
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_candidateRefs
vuna_Vunac_x46_Elab_x46_Representation_x46_candidateRefs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L173:
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedCandCtor
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedCandIndex
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vunac_x46_Elab_x46_Representation_x46_ctorFieldDomainTerm
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L174
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Representation_x46_candidateRefs_lam176]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-88], rdx
  mov rdi, [rbp-72]
  call vuna_Vunac_x46_Core_x46_Term_x46_termGlobalNames
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_filter
  .L174:
  test rbx, rbx
  jne .L177
  .L174x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L178
  .L177:
  lea rdi, [rip + .Llit_18]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-56]
  call rt_trap_case
  .L178:
  .L175:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_candidateEdges_lam180
vuna_Vunac_x46_Elab_x46_Representation_x46_candidateEdges_lam180:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, rsi
  call vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedCandName
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Representation_x46_candidateRefs
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_candidateEdges
vuna_Vunac_x46_Elab_x46_Representation_x46_candidateEdges:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L179:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Representation_x46_candidateEdges_lam180]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-48], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedInfoOf_lam182
vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedInfoOf_lam182:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedCandName
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedCandCtor
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedCandIndex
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
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedInfoOf_lam183
vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedInfoOf_lam183:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, rsi
  call vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedCandName
  mov qword ptr [rbp-56], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedCandName
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedCandName
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-80]
  mov rcx, [rbp-88]
  mov r8, rax
  call vuna_Vunac_x46_Elab_x46_Representation_x46_reachesBackTo
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  call vuna_Core_x46_not
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedInfoOf
vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedInfoOf:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L181:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedCandidates
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Vunac_x46_Elab_x46_Representation_x46_candidateNames
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rdx, [rbp-24]
  call vuna_Vunac_x46_Elab_x46_Representation_x46_candidateEdges
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-48], rax
  mov rax, 2
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_nat_add
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedInfoOf_lam182_1]
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedInfoOf_lam183]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-88], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_gv_Vunac_x46_Elab_x46_Representation_x46_unboxedInfoName
vuna_gv_Vunac_x46_Elab_x46_Representation_x46_unboxedInfoName:
  mov rdi, rsi
  jmp vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedInfoName
.globl vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedFamilySet
vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedFamilySet:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L184:
  lea rax, [rip + vuna_static_vuna_gv_Vunac_x46_Elab_x46_Representation_x46_unboxedInfoName_1]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Elab_x46_Representation_x46_unboxedInfoOf
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.section .note.GNU-stack,"",@progbits
