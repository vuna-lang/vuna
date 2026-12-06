.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 1
  .ascii "_"
.Llit_1:
  .quad 0
  .ascii ""
.Llit_2:
  .quad 22
  .ascii "rename unused binder `"
.Llit_3:
  .quad 7
  .ascii "` to `_"
.Llit_4:
  .quad 1
  .ascii "`"
.Llit_5:
  .quad 3
  .ascii "use"
.Llit_6:
  .quad 31
  .ascii "usage vector lost lambda binder"
.Llit_7:
  .quad 29
  .ascii "usage vector lost case binder"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_isInternalBinderName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_isInternalBinderName:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L1
  mov rax, 1
  jmp .L2
  .L1:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Frontend_x46_Reserved_x46_isInternalSyntaxName
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uZeroOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uZeroOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L3:
  mov rax, [rbp-16]
  test rax, rax
  jg .L4
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-24], 0
  jmp .L5
  .L4:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uZeroOf
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L5:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uVarAtGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uVarAtGo:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L6:
  mov rax, [rbp-16]
  test rax, rax
  jg .L7
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-32], 0
  jmp .L8
  .L7:
  mov rax, [rbp-24]
  shl rax, 1
  sar rax, 1
  test rax, rax
  jne .L9
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  jmp .L10
  .L9:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L10:
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uVarAtGo
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L8:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uVarAt
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uVarAt:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov r12, rdi
  mov rbx, rsi
  .L11:
  test rbx, rbx
  jge .L12
  .L11x:
  mov rax, 1
  jmp .L13x
  .L12:
  xor rax, rax
  cmp rbx, r12
  setge al
  .L13:
  test rax, rax
  je .L14
  .L13x:
  mov rdi, r12
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uZeroOf
  .L14:
  mov rdi, r12
  mov rsi, rbx
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uVarAtGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uAdd
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uAdd:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L16:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L17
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
  jne .L19
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigAdd
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uAdd
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L20
  .L19:
  cmp qword ptr [rbp-72], 0
  jne .L21
  .L19x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  jmp .L22
  .L21:
  call rt_trap_impossible
  .L22:
  .L20:
  jmp .L18
  .L17:
  cmp qword ptr [rbp-40], 0
  jne .L23
  .L17x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L24
  .L23:
  call rt_trap_impossible
  .L24:
  .L18:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uScale_lam26
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uScale_lam26:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rax
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigScale
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uScale
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uScale:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L25:
  call rt_alloc32
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uScale_lam26]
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
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uJoin
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uJoin:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L27:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L28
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
  jne .L30
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigJoin
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uJoin
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L31
  .L30:
  cmp qword ptr [rbp-72], 0
  jne .L32
  .L30x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  jmp .L33
  .L32:
  call rt_trap_impossible
  .L33:
  .L31:
  jmp .L29
  .L28:
  cmp qword ptr [rbp-40], 0
  jne .L34
  .L28x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L35
  .L34:
  call rt_trap_impossible
  .L35:
  .L29:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_resolvedBinderSpan
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_resolvedBinderSpan:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L36:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_isSpanEmpty
  test rax, rax
  je .L37
  mov rax, [rbp-24]
  jmp .L38
  .L37:
  mov rax, [rbp-16]
  .L38:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_binderEditSpan
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_binderEditSpan:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L39:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_spanEndOffset
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_spanStartOffset
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Loc_x46_isSpanEmpty
  test rax, rax
  je .L40
  mov rax, 1
  jmp .L41x
  .L40:
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_neq_int
  .L41:
  test rax, rax
  je .L42
  .L41x:
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L43
  .L42:
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L43:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_hasEditSpan
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_hasEditSpan:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L44:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L45
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L46
  .L45:
  cmp qword ptr [rbp-32], 0
  jne .L47
  .L45x:
  mov rax, 0
  jmp .L48
  .L47:
  call rt_trap_impossible
  .L48:
  .L46:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_isRigZero
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_isRigZero:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L49:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L50
  mov rax, 1
  jmp .L51
  .L50:
  mov rax, 0
  .L51:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_shadowedByRuntime
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_shadowedByRuntime:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L52:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L53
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
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_isRigZero
  test rax, rax
  je .L55
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L52
  .L55:
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-16]
  call rt_str_eq
  test rax, rax
  je .L57
  mov rax, 1
  jmp .L58
  .L57:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L52
  .L58:
  .L56:
  jmp .L54
  .L53:
  cmp qword ptr [rbp-40], 0
  jne .L59
  .L53x:
  mov rax, 0
  jmp .L60
  .L59:
  call rt_trap_impossible
  .L60:
  .L54:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuelMax
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuelMax:
  mov rax, 1000000
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuelFor
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuelFor:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L61:
  mov rax, 1024
  mov qword ptr [rbp-24], rax
  mov rax, 4
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSize
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_mul
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuelMax]
  call rt_gt_int
  test rax, rax
  je .L62
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuelMax]
  jmp .L63
  .L62:
  mov rax, [rbp-56]
  .L63:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_ctorFamilyLinear
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_ctorFamilyLinear:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L64:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dtCtorLookupEc
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L65
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorFamily
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_dtDataLookupEc
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 1
  jne .L67
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataLinear
  .L67:
  cmp qword ptr [rbp-80], 0
  jne .L69
  .L67x:
  mov rax, 0
  jmp .L70
  .L69:
  call rt_trap_impossible
  .L70:
  .L68:
  jmp .L66
  .L65:
  cmp qword ptr [rbp-40], 0
  jne .L71
  .L65x:
  mov rax, 0
  jmp .L72
  .L71:
  call rt_trap_impossible
  .L72:
  .L66:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuel_lam106
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuel_lam106:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-56], 0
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
  mov rax, rsi
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_isRigZero
  test rax, rax
  je .L107
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-88], rax
  mov rax, 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rcx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuel
  .L107:
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsLinear
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rcx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuel
  .L108:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuel_lam118
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuel_lam118:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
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
  mov rax, rsi
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rcx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuel
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuel_lam117
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuel_lam117:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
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
  mov rax, rsi
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rcx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuel
  mov qword ptr [rbp-112], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuel_lam118]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuel_lam123
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuel_lam123:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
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
  mov rax, rsi
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rcx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuel
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuel_lam126
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuel_lam126:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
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
  mov rax, rsi
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-40]
  mov r8, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capAltsFuel
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuel
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuel:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 928
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov r12, r8
  .L73:
  test rbx, rbx
  jg .L74
  .L73x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr0
  .L74:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L76
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+24]
  mov rax, 0
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L77
  .L76:
  cmp qword ptr [rbp-88], 2
  jne .L78
  .L76x:
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  jmp .L79
  .L78:
  cmp qword ptr [rbp-88], 12
  jne .L80
  .L78x:
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L81
  .L80:
  cmp qword ptr [rbp-88], 18
  jne .L82
  .L80x:
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  jmp .L83
  .L82:
  cmp qword ptr [rbp-88], 13
  jne .L84
  .L82x:
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  jmp .L85
  .L84:
  cmp qword ptr [rbp-88], 16
  jne .L86
  .L84x:
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov rax, 0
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
  mov qword ptr [rbp-248], 0
  jmp .L87
  .L86:
  cmp qword ptr [rbp-88], 14
  jne .L88
  .L86x:
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  jmp .L89
  .L88:
  cmp qword ptr [rbp-88], 1
  jne .L90
  .L88x:
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  jmp .L91
  .L90:
  cmp qword ptr [rbp-88], 3
  jne .L92
  .L90x:
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov rax, 0
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  jmp .L93
  .L92:
  cmp qword ptr [rbp-88], 4
  jne .L94
  .L92x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov rdx, [rbp-80]
  mov rax, [rdx+24]
  mov rdx, [rbp-80]
  mov rax, [rdx+32]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+40]
  mov rax, 0
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-376], 0
  jmp .L95
  .L94:
  cmp qword ptr [rbp-88], 5
  jne .L96
  .L94x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov rdx, [rbp-80]
  mov rax, [rdx+24]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+32]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-400]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_lamMarkOf
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-432], rax
  cmp qword ptr [rbp-432], 1
  jne .L98
  test r12, r12
  je .L100
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-40], rax
  mov r12, 0
  jmp .L73
  .L100:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 76
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rsi, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L98:
  cmp qword ptr [rbp-432], 0
  jne .L102
  .L98x:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-40], rax
  mov r12, 0
  jmp .L73
  .L102:
  call rt_trap_impossible
  .L103:
  .L99:
  jmp .L97
  .L96:
  cmp qword ptr [rbp-88], 6
  jne .L104
  .L96x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+24]
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-536], rax
  mov rax, 1
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-512]
  mov rsi, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rcx, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuel
  mov qword ptr [rbp-552], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-560], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuel_lam106]
  mov rdx, [rbp-560]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L104:
  cmp qword ptr [rbp-88], 7
  jne .L109
  .L104x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-584], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capArgsFuel
  .L109:
  cmp qword ptr [rbp-88], 8
  jne .L111
  .L109x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-592], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-600], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capArgsFuel
  .L111:
  cmp qword ptr [rbp-88], 17
  jne .L113
  .L111x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-608], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-616], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rcx, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capArgsFuel
  .L113:
  cmp qword ptr [rbp-88], 15
  jne .L115
  .L113x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-624], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov qword ptr [rbp-632], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-640], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-672], rax
  mov rax, 1
  mov qword ptr [rbp-680], rax
  mov rdi, [rbp-648]
  mov rsi, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rdx, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rcx, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuel
  mov qword ptr [rbp-688], rax
  mov rdi, 64
  call rt_alloc_fast
  mov qword ptr [rax+64], 0
  mov qword ptr [rax+72], 0
  mov qword ptr [rax+80], 0
  mov qword ptr [rax+88], 0
  mov qword ptr [rax+96], 0
  mov qword ptr [rax+104], 0
  mov qword ptr [rax+112], 0
  mov qword ptr [rbp-696], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuel_lam117]
  mov rdx, [rbp-696]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-696]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-696]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-696]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-696]
  mov qword ptr [rdx+32], rax
  mov rax, r12
  mov rdx, [rbp-696]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rdx, [rbp-696]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rdx, [rbp-696]
  mov qword ptr [rdx+56], rax
  mov rax, rdx
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L115:
  cmp qword ptr [rbp-88], 10
  jne .L119
  .L115x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-712], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov rdx, [rbp-80]
  mov rax, [rdx+24]
  mov rdx, [rbp-80]
  mov rax, [rdx+32]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+40]
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-40], rax
  mov r12, 1
  jmp .L73
  .L119:
  cmp qword ptr [rbp-88], 11
  jne .L121
  .L119x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-752], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov rdx, [rbp-80]
  mov rax, [rdx+24]
  mov rdx, [rbp-80]
  mov rax, [rdx+32]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-784], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-816], rax
  mov rax, 1
  mov qword ptr [rbp-824], rax
  mov rdi, [rbp-792]
  mov rsi, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov rdx, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov rcx, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuel
  mov qword ptr [rbp-832], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-840], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuel_lam123]
  mov rdx, [rbp-840]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-840]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-840]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-840]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-840]
  mov qword ptr [rdx+32], rax
  mov rax, r12
  mov rdx, [rbp-840]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rdx, [rbp-840]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-848], rax
  mov rdi, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L121:
  cmp qword ptr [rbp-88], 9
  jne .L124
  .L121x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-856], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-864], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov qword ptr [rbp-896], rax
  mov rax, 1
  mov qword ptr [rbp-904], rax
  mov rdi, [rbp-872]
  mov rsi, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov rcx, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuel
  mov qword ptr [rbp-912], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-920], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuel_lam126]
  mov rdx, [rbp-920]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-920]
  mov qword ptr [rdx+8], 1
  mov rax, rbx
  mov rdx, [rbp-920]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-920]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-920]
  mov qword ptr [rdx+32], rax
  mov rax, r12
  mov rdx, [rbp-920]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rdx, [rbp-920]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-928], rax
  mov rdi, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L124:
  call rt_trap_impossible
  .L125:
  .L122:
  .L120:
  .L116:
  .L114:
  .L112:
  .L110:
  .L105:
  .L97:
  .L95:
  .L93:
  .L91:
  .L89:
  .L87:
  .L85:
  .L83:
  .L81:
  .L79:
  .L77:
  .L75:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capArgsFuel
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capArgsFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L127:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_ctorFamilyLinear
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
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
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capArgsGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capArgsGo_lam133
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capArgsGo_lam133:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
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
  mov rax, rsi
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rcx, [rbp-88]
  mov r8, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capArgsGo
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capArgsGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capArgsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L128:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L129
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  test rax, rax
  je .L131
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsLinear
  jmp .L132
  .L131:
  mov rax, 0
  .L132:
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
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
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuel
  mov qword ptr [rbp-160], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-168], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capArgsGo_lam133]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L129:
  cmp qword ptr [rbp-64], 0
  jne .L134
  .L129x:
  mov rax, 0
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
  mov qword ptr [rbp-192], 0
  jmp .L135
  .L134:
  call rt_trap_impossible
  .L135:
  .L130:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capAltsFuel_lam139
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capAltsFuel_lam139:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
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
  mov rax, rsi
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rcx, [rbp-88]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capAltsFuel
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capAltsFuel
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capAltsFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L136:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L137
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rcx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov r8, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuel
  mov qword ptr [rbp-160], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-168], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capAltsFuel_lam139]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L137:
  cmp qword ptr [rbp-64], 0
  jne .L140
  .L137x:
  mov rax, 0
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
  mov qword ptr [rbp-192], 0
  jmp .L141
  .L140:
  call rt_trap_impossible
  .L141:
  .L138:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheck
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheck:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L142:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuelFor
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, [rbp-72]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheckFuel
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_defSpanOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_defSpanOf:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L143:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefSpan
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L144
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  jmp .L145
  .L144:
  cmp qword ptr [rbp-32], 0
  jne .L146
  .L144x:
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-48], rax
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rax, 0
  mov qword ptr [rbp-88], rax
  mov rax, 0
  mov qword ptr [rbp-96], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  jmp .L147
  .L146:
  call rt_trap_impossible
  .L147:
  .L145:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkDefCapture
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkDefCapture:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L148:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_defSpanOf
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_capCheck
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_renameSuggestion
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_renameSuggestion:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L149:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L150
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-64], rax
  mov rsi, [rbp-16]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_3]
  mov rsi, rax
  mov rdi, [rbp-64]
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  mov rsi, [rbp-16]
  mov rdi, rax
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_4]
  mov rsi, rax
  mov rdi, [rbp-64]
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-88], rdx
  mov rax, [rbp-56]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_str_concat
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-136], rdx
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-152], rdx
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-184], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withSuggestion
  .L150:
  cmp qword ptr [rbp-48], 0
  jne .L152
  .L150x:
  mov rax, [rbp-32]
  jmp .L153
  .L152:
  call rt_trap_impossible
  .L153:
  .L151:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_resetUseSpans
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_resetUseSpans:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L154:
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
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutUseSpans
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_recordUseSpan
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_recordUseSpan:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L155:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-72], rdx
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecUseSpans
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutUseSpans
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_usesOf_lam157
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_usesOf_lam157:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-32], rsi
  mov rdi, rsi
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_usesOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_usesOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L156:
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf_1]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_usesOf_lam157]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-48], rdx
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecUseSpans
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-72], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_reverse
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_withUseSpans
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_withUseSpans:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L158:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L159
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-88], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withField
  mov qword ptr [rbp-24], rax
  jmp .L158
  .L159:
  cmp qword ptr [rbp-40], 0
  jne .L161
  .L159x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L162
  .L161:
  call rt_trap_impossible
  .L162:
  .L160:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_withUseFields
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_withUseFields:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L163:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_usesOf
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_withUseSpans
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkBinderRig_lam171
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkBinderRig_lam171:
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
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withField
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_withUseFields
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkBinderRig_lam176
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkBinderRig_lam176:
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
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, 2
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withField
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_withUseFields
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkBinderRig_lam181
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkBinderRig_lam181:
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
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rax, 1
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_withField
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_withUseFields
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkBinderRig
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkBinderRig:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L164:
  mov rdx, [rbp-40]
  mov r12, [rdx]
  cmp r12, 2
  jne .L165
  mov rax, 0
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
  jmp .L166
  .L165:
  cmp r12, 1
  jne .L167
  .L165x:
  mov rdx, [rbp-48]
  mov rax, [rdx]
  mov rbx, rax
  test rbx, rbx
  jne .L169
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkBinderRig_lam171]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-112], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 68
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-144], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-144]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  .L169:
  cmp rbx, 1
  jne .L172
  .L169x:
  mov rax, 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L173
  .L172:
  cmp rbx, 2
  jne .L174
  .L172x:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-184], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkBinderRig_lam176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-192], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 69
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-224], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-224]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  .L174:
  call rt_trap_impossible
  .L175:
  .L173:
  .L170:
  jmp .L168
  .L167:
  test r12, r12
  jne .L177
  .L167x:
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_isRigZero
  test rax, rax
  je .L179
  mov rax, 0
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L180
  .L179:
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-264], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkBinderRig_lam181]
  mov rdx, [rbp-264]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-272], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 70
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-304], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-280]
  mov rsi, [rbp-304]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-272]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_onErrDiag
  .L180:
  jmp .L178
  .L177:
  call rt_trap_impossible
  .L178:
  .L168:
  .L166:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_warnAt
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_warnAt:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .p2align 4
  .L182:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnDiagAt
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddWarning
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_warnAt1
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_warnAt1:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L183:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  call rt_array_empty
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_warnAt
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_warnAt1Mod
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_warnAt1Mod:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L184:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  call rt_array_empty
  mov qword ptr [rbp-88], rax
  mov rax, 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, [rbp-80]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnDiagAtMod
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddWarning
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_renameSuggestion
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_renameSuggestion:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_renameSuggestion
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_warnUnusedBinder
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_warnUnusedBinder:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L185:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_renameSuggestion_3]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L186
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rdi, [rbp-56]
  mov r11, [rdi]
  call r11
  jmp .L187
  .L186:
  mov rax, [rbp-72]
  push rax
  mov rax, [rbp-64]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-56]
  call rt_apply
  add rsp, 16
  .L187:
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-112], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rcx, [rbp-112]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_warnAt1Mod
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkLamBinder_lam199
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkLamBinder_lam199:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkLamBinder
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkLamBinder:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L188:
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L189
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_isRigZero
  test rax, rax
  je .L191
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_isInternalBinderName
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Bool_x46_not
  jmp .L192
  .L191:
  mov rax, 0
  .L192:
  test rax, rax
  je .L193
  .L192x:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_hasEditSpan
  jmp .L194
  .L193:
  mov rax, 0
  .L194:
  test rax, rax
  je .L195
  .L194x:
  mov rdx, [rbp-48]
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 2
  jne .L197
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_warnUnusedBinder
  jmp .L198
  .L197:
  mov rax, [rbp-16]
  .L198:
  jmp .L196
  .L195:
  mov rax, [rbp-16]
  .L196:
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsi, [rbp-24]
  mov rdx, [rbp-40]
  mov rcx, [rbp-48]
  mov r8, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkBinderRig
  mov qword ptr [rbp-128], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-136], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkLamBinder_lam199]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L189:
  cmp qword ptr [rbp-72], 0
  jne .L200
  .L189x:
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L200:
  call rt_trap_impossible
  .L201:
  .L190:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkAltBindersGo_lam221
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkAltBindersGo_lam221:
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
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rcx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkAltBindersGo
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkAltBindersGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkAltBindersGo:
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L202:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L203
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderNameOf
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderRigOf
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderSpanOf
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_resolvedBinderSpan
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderSpanOf
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_binderEditSpan
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderPairs
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 0
  jne .L205
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostic_x46_icInternal
  .L205:
  cmp qword ptr [rbp-160], 1
  jne .L207
  .L205x:
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_isInternalBinderName
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  mov qword ptr [rbp-192], 0
  call vuna_Base_x46_Data_x46_Bool_x46_not
  test rax, rax
  je .L209
  mov rdi, [rbp-80]
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_shadowedByRuntime
  jmp .L210
  .L209:
  mov rax, 0
  .L210:
  test rax, rax
  je .L211
  .L210x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rcx, rax
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_warnAt1
  jmp .L212
  .L211:
  mov rax, [rbp-16]
  .L212:
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-176]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_isRigZero
  test rax, rax
  je .L213
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_isInternalBinderName
  mov qword ptr [rbp-256], rax
  mov rdi, rax
  mov qword ptr [rbp-256], 0
  call vuna_Base_x46_Data_x46_Bool_x46_not
  jmp .L214
  .L213:
  mov rax, 0
  .L214:
  test rax, rax
  je .L215
  .L214x:
  mov rdi, [rbp-136]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_hasEditSpan
  jmp .L216
  .L215:
  mov rax, 0
  .L216:
  test rax, rax
  je .L217
  .L216x:
  mov rdx, [rbp-88]
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 2
  jne .L219
  mov rdi, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rsi, [rbp-112]
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rcx, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_warnUnusedBinder
  jmp .L220
  .L219:
  mov rax, [rbp-248]
  .L220:
  jmp .L218
  .L217:
  mov rax, [rbp-248]
  .L218:
  mov qword ptr [rbp-280], rax
  mov rdi, rax
  mov rsi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rcx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov r8, [rbp-176]
  mov qword ptr [rbp-176], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkBinderRig
  mov qword ptr [rbp-288], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-296], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkAltBindersGo_lam221]
  mov rdx, [rbp-296]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L207:
  call rt_trap_impossible
  .L208:
  .L206:
  jmp .L204
  .L203:
  cmp qword ptr [rbp-56], 0
  jne .L222
  .L203x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-344], 0
  jmp .L223
  .L222:
  call rt_trap_impossible
  .L223:
  .L204:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkAltBinders
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkAltBinders:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .p2align 4
  .L224:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkAltBindersGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam245
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam245:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rax, rsi
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rax, rdx
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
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
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam244
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam244:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rsi
  mov qword ptr [rbp-56], rdx
  mov rdi, rdx
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, rax
  mov qword ptr [rbp-40], 0
  mov rcx, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov r8, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov r9, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkLamBinder
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam245_2]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_step
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam251
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam251:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uScale
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uAdd
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam248
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam248:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rsi
  mov qword ptr [rbp-56], rdx
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_isRigZero
  test rax, rax
  je .L249
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L250
  .L249:
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rcx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm
  mov qword ptr [rbp-104], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam251]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_step
  .L250:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam264
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam264:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rdi, rax
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uAdd
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam263
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam263:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov qword ptr [rbp-56], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_bindersOfPairs
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rcx, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkAltBinders
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam264]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_step
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam262
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam262:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rsi
  mov qword ptr [rbp-64], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rcx, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm
  mov qword ptr [rbp-112], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam263]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_step
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam268
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam268:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov rdi, rax
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uAdd
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam267
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam267:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov qword ptr [rbp-40], rsi
  mov qword ptr [rbp-48], rdx
  mov rdi, rdx
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rcx, rax
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkAlts
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam268]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_step
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam273
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam273:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rsi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uJoin
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uAdd
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam272
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam272:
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
  mov qword ptr [rbp-48], rsi
  mov qword ptr [rbp-56], rdx
  mov rdi, rdx
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rcx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm
  mov qword ptr [rbp-64], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam273]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_step
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam271
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam271:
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
  mov qword ptr [rbp-48], rsi
  mov qword ptr [rbp-56], rdx
  mov rdi, rdx
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rcx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm
  mov qword ptr [rbp-64], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam272]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_step
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm:
  push rbp
  mov rbp, rsp
  sub rsp, 1472
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1416], 0
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rbp-1288], 0
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rbp-1160], 0
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1000], 0
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-984], 0
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-720], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L225:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L226
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L228
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  jmp .L229
  .L228:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_recordUseSpan
  .L229:
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov qword ptr [rbp-120], 0
  call rt_nat_to_int
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uVarAt
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L227
  .L226:
  cmp qword ptr [rbp-56], 1
  jne .L230
  .L226x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  mov qword ptr [rbp-192], 0
  call rt_nat_to_int
  mov qword ptr [rbp-200], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uZeroOf
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  jmp .L231
  .L230:
  cmp qword ptr [rbp-56], 2
  jne .L232
  .L230x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-256], rax
  mov rdi, rax
  mov qword ptr [rbp-256], 0
  call rt_nat_to_int
  mov qword ptr [rbp-264], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uZeroOf
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  jmp .L233
  .L232:
  cmp qword ptr [rbp-56], 3
  jne .L234
  .L232x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-320], rax
  mov rdi, rax
  mov qword ptr [rbp-320], 0
  call rt_nat_to_int
  mov qword ptr [rbp-328], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uZeroOf
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-368], 0
  jmp .L235
  .L234:
  cmp qword ptr [rbp-56], 4
  jne .L236
  .L234x:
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
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-416], rax
  mov rdi, rax
  mov qword ptr [rbp-416], 0
  call rt_nat_to_int
  mov qword ptr [rbp-424], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uZeroOf
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-464], 0
  jmp .L237
  .L236:
  cmp qword ptr [rbp-56], 5
  jne .L238
  .L236x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-496]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_resolvedBinderSpan
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-472]
  mov rsi, [rbp-496]
  mov qword ptr [rbp-496], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_binderEditSpan
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-472]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_isInternalBinderName
  mov qword ptr [rbp-528], rax
  mov rdi, rax
  mov qword ptr [rbp-528], 0
  call vuna_Base_x46_Data_x46_Bool_x46_not
  test rax, rax
  je .L240
  mov rdi, [rbp-472]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_shadowedByRuntime
  jmp .L241
  .L240:
  mov rax, 0
  .L241:
  test rax, rax
  je .L242
  .L241x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rsi, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rcx, rax
  mov qword ptr [rbp-576], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_warnAt1
  jmp .L243
  .L242:
  mov rax, [rbp-16]
  .L243:
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-616], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-640], rax
  call rt_alloc32
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rdx, [rbp-648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rdx, [rbp-648]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rsi, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rcx, rax
  mov qword ptr [rbp-664], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm
  mov qword ptr [rbp-672], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-680], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam244]
  mov rdx, [rbp-680]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-688], rax
  mov rdi, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_step
  .L238:
  cmp qword ptr [rbp-56], 6
  jne .L246
  .L238x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-696], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-704], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-712], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-696]
  mov qword ptr [rbp-696], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm
  mov qword ptr [rbp-728], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-736], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam248]
  mov rdx, [rbp-736]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-736]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-736]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-736]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rdx, [rbp-736]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rdx, [rbp-736]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-744], rax
  mov rdi, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_step
  .L246:
  cmp qword ptr [rbp-56], 7
  jne .L252
  .L246x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov qword ptr [rbp-792], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-800], rax
  mov rdi, rax
  mov qword ptr [rbp-800], 0
  call rt_nat_to_int
  mov qword ptr [rbp-808], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uZeroOf
  mov qword ptr [rbp-816], rax
  mov rdi, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rsi, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rdx, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov rcx, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkArgsGo
  .L252:
  cmp qword ptr [rbp-56], 8
  jne .L254
  .L252x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-832], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-840], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-864], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-872], rax
  mov rdi, rax
  mov qword ptr [rbp-872], 0
  call rt_nat_to_int
  mov qword ptr [rbp-880], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uZeroOf
  mov qword ptr [rbp-888], rax
  mov rdi, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov rsi, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov rdx, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rcx, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkArgsGo
  .L254:
  cmp qword ptr [rbp-56], 17
  jne .L256
  .L254x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-936], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-944], rax
  mov rdi, rax
  mov qword ptr [rbp-944], 0
  call rt_nat_to_int
  mov qword ptr [rbp-952], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uZeroOf
  mov qword ptr [rbp-960], rax
  mov rdi, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov rsi, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rdx, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rcx, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkArgsGo
  .L256:
  cmp qword ptr [rbp-56], 10
  jne .L258
  .L256x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-968], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-40], rax
  jmp .L225
  .L258:
  cmp qword ptr [rbp-56], 11
  jne .L260
  .L258x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1008], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1024], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1040], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm
  mov qword ptr [rbp-1048], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1056], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam262]
  mov rdx, [rbp-1056]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rbp-1064], rax
  mov rdi, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_step
  .L260:
  cmp qword ptr [rbp-56], 9
  jne .L265
  .L260x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1072], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1080], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-1072]
  mov qword ptr [rbp-1072], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm
  mov qword ptr [rbp-1088], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1096], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam267]
  mov rdx, [rbp-1096]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-1104], rax
  mov rdi, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_step
  .L265:
  cmp qword ptr [rbp-56], 15
  jne .L269
  .L265x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1112], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1120], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1128], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm
  mov qword ptr [rbp-1136], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1144], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm_lam271]
  mov rdx, [rbp-1144]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rbp-1152], rax
  mov rdi, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_step
  .L269:
  cmp qword ptr [rbp-56], 12
  jne .L274
  .L269x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-1168], rax
  mov rdi, rax
  mov qword ptr [rbp-1168], 0
  call rt_nat_to_int
  mov qword ptr [rbp-1176], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uZeroOf
  mov qword ptr [rbp-1184], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1200], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov rdx, [rbp-1200]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1216], 0
  jmp .L275
  .L274:
  cmp qword ptr [rbp-56], 18
  jne .L276
  .L274x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-1232], rax
  mov rdi, rax
  mov qword ptr [rbp-1232], 0
  call rt_nat_to_int
  mov qword ptr [rbp-1240], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uZeroOf
  mov qword ptr [rbp-1248], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov rdx, [rbp-1264]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rbp-1272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov rdx, [rbp-1280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1280], 0
  jmp .L277
  .L276:
  cmp qword ptr [rbp-56], 13
  jne .L278
  .L276x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-1296], rax
  mov rdi, rax
  mov qword ptr [rbp-1296], 0
  call rt_nat_to_int
  mov qword ptr [rbp-1304], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uZeroOf
  mov qword ptr [rbp-1312], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1328], rax
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov rdx, [rbp-1328]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1320], 0
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rbp-1336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1344], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov rdx, [rbp-1344]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1344], 0
  jmp .L279
  .L278:
  cmp qword ptr [rbp-56], 16
  jne .L280
  .L278x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-1360], rax
  mov rdi, rax
  mov qword ptr [rbp-1360], 0
  call rt_nat_to_int
  mov qword ptr [rbp-1368], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uZeroOf
  mov qword ptr [rbp-1376], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1392], rax
  mov rax, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov rdx, [rbp-1392]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1384]
  mov qword ptr [rbp-1384], 0
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rbp-1400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1408], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1408], 0
  jmp .L281
  .L280:
  cmp qword ptr [rbp-56], 14
  jne .L282
  .L280x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-1424], rax
  mov rdi, rax
  mov qword ptr [rbp-1424], 0
  call rt_nat_to_int
  mov qword ptr [rbp-1432], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uZeroOf
  mov qword ptr [rbp-1440], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1448], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1456], rax
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov rdx, [rbp-1456]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov rdx, [rbp-1456]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1456], 0
  mov qword ptr [rbp-1464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1472], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rdx, [rbp-1472]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1472], 0
  jmp .L283
  .L282:
  call rt_trap_impossible
  .L283:
  .L281:
  .L279:
  .L277:
  .L275:
  .L270:
  .L266:
  .L261:
  .L259:
  .L257:
  .L255:
  .L253:
  .L247:
  .L239:
  .L237:
  .L235:
  .L233:
  .L231:
  .L227:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkArgsGo_lam289
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkArgsGo_lam289:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-64], 0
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
  mov qword ptr [rbp-72], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uScale
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uAdd
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rcx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkArgsGo
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkArgsGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkArgsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L284:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L285
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_isRigZero
  test rax, rax
  je .L287
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], rax
  jmp .L284
  .L287:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm
  mov qword ptr [rbp-112], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkArgsGo_lam289]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_step
  .L285:
  cmp qword ptr [rbp-64], 0
  jne .L290
  .L285x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  jmp .L291
  .L290:
  call rt_trap_impossible
  .L291:
  .L286:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkAlts
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkAlts:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L292:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rcx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkAltsGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkAltsGo_lam297
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkAltsGo_lam297:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-56], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-48], rsi
  mov qword ptr [rbp-64], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L298
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  mov qword ptr [rbp-112], 0
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uJoin
  jmp .L299
  .L298:
  cmp qword ptr [rbp-104], 0
  jne .L300
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  jmp .L301
  .L300:
  call rt_trap_impossible
  .L301:
  .L299:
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
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rcx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov r8, rax
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkAltsGo
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkAltsGo_lam296
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkAltsGo_lam296:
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
  mov rax, [rdi+48]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rsi
  mov qword ptr [rbp-64], rdx
  mov rdi, rdx
  mov qword ptr [rbp-64], 0
  mov rsi, [rbp-16]
  mov rdx, rax
  mov qword ptr [rbp-48], 0
  mov rcx, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkAltBinders
  mov qword ptr [rbp-72], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkAltsGo_lam297]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rdx, [rbp-80]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_step
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkAltsGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkAltsGo:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L293:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L294
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderPairs
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov qword ptr [rbp-120], 0
  call vuna_Base_x46_Data_x46_List_x46_reverse
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rsi, rax
  mov qword ptr [rbp-136], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-104]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  mov qword ptr [rbp-152], 0
  call rt_nat_to_int
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rcx, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm
  mov qword ptr [rbp-168], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-176], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkAltsGo_lam296]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_step
  .L294:
  cmp qword ptr [rbp-64], 0
  jne .L302
  .L294x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L304
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  jmp .L305
  .L304:
  cmp qword ptr [rbp-200], 0
  jne .L306
  .L304x:
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-256], rax
  mov rdi, rax
  mov qword ptr [rbp-256], 0
  call rt_nat_to_int
  mov qword ptr [rbp-264], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_uZeroOf
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  jmp .L307
  .L306:
  call rt_trap_impossible
  .L307:
  .L305:
  jmp .L303
  .L302:
  call rt_trap_impossible
  .L303:
  .L295:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkDefUsage_lam313
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkDefUsage_lam313:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkDefUsage
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkDefUsage:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rax, rdx
  mov qword ptr [rbp-40], rcx
  .L308:
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L309
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  jmp .L310
  .L309:
  cmp qword ptr [rbp-56], 0
  jne .L311
  .L309x:
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rax, 0
  mov qword ptr [rbp-88], rax
  mov rax, 0
  mov qword ptr [rbp-96], rax
  mov rax, 0
  mov qword ptr [rbp-104], rax
  mov rax, 0
  mov qword ptr [rbp-112], rax
  mov rax, 0
  mov qword ptr [rbp-120], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+48], rax
  mov rax, rdx
  jmp .L312
  .L311:
  call rt_trap_impossible
  .L312:
  .L310:
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_resetUseSpans
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-160], rax
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-176], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-152]
  mov rsi, [rbp-160]
  mov rdx, [rbp-176]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkTerm
  mov qword ptr [rbp-192], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkDefUsage_lam313_2]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_step
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkProgramUsageGo_lam330
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkProgramUsageGo_lam330:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov qword ptr [rbp-24], 0
  mov rsi, rax
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkProgramUsageGo
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkProgramUsageGo_lam329
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkProgramUsageGo_lam329:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov rax, [rdi+32]
  mov qword ptr [rbp-32], rax
  mov rax, [rdi+40]
  mov qword ptr [rbp-40], rax
  mov rax, rsi
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefSpan
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rcx, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkDefUsage
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkProgramUsageGo_lam330]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkProgramUsageGo
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkProgramUsageGo:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L314:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L315
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-72], rdx
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefType
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_containmentInType
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L317
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_defSpanOf
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 77
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L317:
  cmp qword ptr [rbp-104], 0
  jne .L319
  .L317x:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDefTbl
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolsP
  mov qword ptr [rbp-168], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_defaultFuel]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-160]
  mov rsi, [rbp-168]
  mov rdx, [rbp-176]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_force
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isTypeLayerSignature
  test rax, rax
  je .L321
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L314
  .L321:
  mov rdi, [rbp-16]
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Meta_x46_isLinearType
  test rax, rax
  je .L323
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_defSpanOf
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 75
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Elab_x46_tcErr1
  .L323:
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefBody
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  cmp qword ptr [rbp-248], 0
  jne .L325
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L314
  .L325:
  cmp qword ptr [rbp-248], 1
  jne .L327
  .L325x:
  mov rdx, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_resetUseSpans
  mov qword ptr [rbp-264], rax
  mov rdi, rax
  mov rsi, [rbp-48]
  mov rdx, [rbp-256]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkDefCapture
  mov qword ptr [rbp-272], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-280], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkProgramUsageGo_lam329]
  mov rdx, [rbp-280]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Common_x46_bind
  .L327:
  call rt_trap_impossible
  .L328:
  .L326:
  .L324:
  .L322:
  jmp .L320
  .L319:
  call rt_trap_impossible
  .L320:
  .L318:
  jmp .L316
  .L315:
  cmp qword ptr [rbp-40], 0
  jne .L331
  .L315x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  jmp .L332
  .L331:
  call rt_trap_impossible
  .L332:
  .L316:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkProgramUsage
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkProgramUsage:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L333:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_checkProgramUsageGo
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_warnAt0Mod
vuna_Vuna_x46_Compiler_x46_Elab_x46_Usage_x46_warnAt0Mod:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L334:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  call rt_array_empty
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rcx, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnDiagAtMod
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddWarning
.section .note.GNU-stack,"",@progbits
