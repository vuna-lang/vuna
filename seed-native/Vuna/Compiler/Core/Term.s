.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 0
  .ascii ""
.Llit_1:
  .quad 1
  .ascii " "
.Llit_2:
  .quad 2
  .ascii "\\\""
.Llit_3:
  .quad 2
  .ascii "\\\\"
.Llit_4:
  .quad 2
  .ascii "\\n"
.Llit_5:
  .quad 2
  .ascii "\\t"
.Llit_6:
  .quad 2
  .ascii "\\r"
.Llit_7:
  .quad 1
  .ascii "\""
.Llit_8:
  .quad 3
  .ascii "if "
.Llit_9:
  .quad 6
  .ascii " then "
.Llit_10:
  .quad 6
  .ascii " else "
.Llit_11:
  .quad 4
  .ascii "True"
.Llit_12:
  .quad 5
  .ascii "False"
.Llit_13:
  .quad 5
  .ascii "case "
.Llit_14:
  .quad 4
  .ascii " of "
.Llit_15:
  .quad 6
  .ascii " with "
.Llit_16:
  .quad 1
  .ascii "."
.Llit_17:
  .quad 1
  .ascii "#"
.Llit_18:
  .quad 1
  .ascii "("
.Llit_19:
  .quad 1
  .ascii ")"
.Llit_20:
  .quad 1
  .ascii "\\"
.Llit_21:
  .quad 4
  .ascii " => "
.Llit_22:
  .quad 1
  .ascii "_"
.Llit_23:
  .quad 4
  .ascii " -> "
.Llit_24:
  .quad 1
  .ascii "{"
.Llit_25:
  .quad 3
  .ascii " : "
.Llit_26:
  .quad 5
  .ascii "} -> "
.Llit_27:
  .quad 5
  .ascii ") -> "
.Llit_28:
  .quad 4
  .ascii "Type"
.Llit_29:
  .quad 5
  .ascii "Type "
.Llit_30:
  .quad 1
  .ascii "?"
.Llit_31:
  .quad 3
  .ascii " | "
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsErased
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsErased:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 2
  jne .L1
  mov rax, 0
  jmp .L2
  .L1:
  cmp rbx, 1
  jne .L3
  .L1x:
  mov rax, 0
  jmp .L4
  .L3:
  test rbx, rbx
  jne .L5
  .L3x:
  mov rax, 1
  jmp .L6
  .L5:
  call rt_trap_impossible
  .L6:
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsLinear
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigIsLinear:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L7:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L8
  mov rax, 1
  jmp .L9
  .L8:
  mov rax, 0
  .L9:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigAdd
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigAdd:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L10:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L11
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L13
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L14
  .L13:
  cmp qword ptr [rbp-56], 0
  jne .L15
  .L13x:
  mov rax, [rbp-16]
  jmp .L16
  .L15:
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  .L16:
  .L14:
  jmp .L12
  .L11:
  cmp qword ptr [rbp-40], 0
  jne .L17
  .L11x:
  mov rax, [rbp-24]
  jmp .L18
  .L17:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L19
  mov rax, [rbp-16]
  jmp .L20
  .L19:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  .L20:
  .L18:
  .L12:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigScale
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigScale:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L21:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 2
  jne .L22
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L24
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L25
  .L24:
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  .L25:
  jmp .L23
  .L22:
  cmp rbx, 1
  jne .L26
  .L22x:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L28
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L29
  .L28:
  mov rax, [rbp-24]
  .L29:
  jmp .L27
  .L26:
  test rbx, rbx
  jne .L30
  .L26x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L31
  .L30:
  call rt_trap_impossible
  .L31:
  .L27:
  .L23:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigJoin
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_rigJoin:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L32:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 2
  jne .L33
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L34
  .L33:
  cmp rbx, 1
  jne .L35
  .L33x:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 2
  jne .L37
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L38
  .L37:
  cmp qword ptr [rbp-64], 1
  jne .L39
  .L37x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L40
  .L39:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  .L40:
  .L38:
  jmp .L36
  .L35:
  test rbx, rbx
  jne .L41
  .L35x:
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 2
  jne .L43
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L44
  .L43:
  cmp qword ptr [rbp-104], 0
  jne .L45
  .L43x:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L46
  .L45:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  .L46:
  .L44:
  jmp .L42
  .L41:
  call rt_trap_impossible
  .L42:
  .L36:
  .L34:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_noArgRigs_lam47
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_noArgRigs_lam47:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov rax, rsi
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_noArgRigs
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_noArgRigs:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_noArgRigs_lam47_1]
  mov qword ptr [rbp-16], rax
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-24]
  mov qword ptr [rdx], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelToInt
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelToInt:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L48:
  mov rax, rdi
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelZero
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelZero:
  mov rax, 0
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelSucc
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelSucc:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L49:
  mov rax, rdi
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelMax
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelMax:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L50:
  cmp rdi, rsi
  jl .L51
  .L50x:
  mov rax, rdi
  jmp .L52
  .L51:
  mov rax, rsi
  .L52:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelOfInt
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelOfInt:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L53:
  mov rax, rdi
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelEq
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelEq:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L54:
  xor rax, rax
  cmp rdi, rsi
  sete al
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelLt
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_levelLt:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L55:
  xor rax, rax
  cmp rdi, rsi
  setl al
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderNameOf
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderNameOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L56:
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
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderRigOf
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderRigOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L57:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderSpanOf
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderSpanOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L58:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderPair
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderPair:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L59:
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
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderPairs
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderPairs:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L60:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderPair_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderOfPair
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderOfPair:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L61:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Source_x46_spanEmpty]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_bindersOfPairs
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_bindersOfPairs:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L62:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderOfPair_1]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_defaultFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_defaultFuel:
  mov rax, 512
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_flattenTermAppGo
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_flattenTermAppGo:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L63:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 17
  jne .L64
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
  jmp .L65
  .L64:
  cmp qword ptr [rbp-40], 6
  jne .L66
  .L64x:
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
  jmp .L63
  .L66:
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
  .L67:
  .L65:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_spineOfType
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_spineOfType:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L68:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 2
  jne .L69
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L70
  .L69:
  cmp rbx, 17
  jne .L71
  .L69x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  lea rax, [rip + vuna_static_vuna_gv_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf_1]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov qword ptr [rbp-112], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  jmp .L72
  .L71:
  cmp rbx, 6
  jne .L73
  .L71x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_spineOfType
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-208], rax
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, rax
  mov qword ptr [rbp-240], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  jmp .L74
  .L73:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-264], rax
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L74:
  .L72:
  .L70:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_resultSpine
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_resultSpine:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L75:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L76
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-16], rax
  jmp .L75
  .L76:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_spineOfType
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeCap
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeCap:
  mov rax, 1000000
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeArgTerms
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeArgTerms:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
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
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeArgTerms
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
  jmp .L80
  .L79:
  cmp qword ptr [rbp-32], 0
  jne .L81
  .L79x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L82
  .L81:
  call rt_trap_impossible
  .L82:
  .L80:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaLookup
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaLookup:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L83:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov rdx, [rbp-16]
  mov rcx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_lookup
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_solsEmpty
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_solsEmpty:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-64], rdx
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov qword ptr [rbp-80], rax
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_solsLookup
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_solsLookup:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L84:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov rdx, [rbp-16]
  mov rcx, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_lookup
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_solsCons
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_solsCons:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L85:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov rdx, [rbp-16]
  mov rcx, [rbp-24]
  mov r8, [rbp-48]
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  mov rax, [rbp-56]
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
  mov rax, [rbp-64]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaScanBound
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaScanBound:
  mov rax, 262144
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termGlobalNameAt
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termGlobalNameAt:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L86:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 17
  jne .L87
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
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
  jmp .L88
  .L87:
  cmp qword ptr [rbp-40], 2
  jne .L89
  .L87x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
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
  mov rax, rdx
  jmp .L90
  .L89:
  mov rax, [rbp-16]
  .L90:
  .L88:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_defLookup
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_defLookup:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L91:
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov rdx, [rbp-16]
  mov rcx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_lookup
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaAt
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaAt:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, rsi
  mov qword ptr [rbp-32], rdx
  .L92:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L93
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  xor rax, rax
  mov r11, rdi
  mov r10, [rbp-56]
  cmp r11, r10
  sete al
  jmp .L94
  .L93:
  mov rax, 0
  .L94:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_lamMarkOf
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_lamMarkOf:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L95:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L96
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rax, [rbp-56]
  jmp .L97
  .L96:
  cmp qword ptr [rbp-32], 0
  jne .L98
  .L96x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L99
  .L98:
  call rt_trap_impossible
  .L99:
  .L97:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_lamBinderTyOf
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_lamBinderTyOf:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L100:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L101
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L102
  .L101:
  cmp qword ptr [rbp-32], 0
  jne .L103
  .L101x:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L104
  .L103:
  call rt_trap_impossible
  .L104:
  .L102:
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L105
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L106
  .L105:
  cmp qword ptr [rbp-136], 1
  jne .L107
  .L105x:
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov rax, [rbp-168]
  jmp .L108
  .L107:
  call rt_trap_impossible
  .L108:
  .L106:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_lamResultTyOf
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_lamResultTyOf:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L109:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L110
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L111
  .L110:
  cmp qword ptr [rbp-32], 0
  jne .L112
  .L110x:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L113
  .L112:
  call rt_trap_impossible
  .L113:
  .L111:
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L114
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L115
  .L114:
  cmp qword ptr [rbp-136], 1
  jne .L116
  .L114x:
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  jmp .L117
  .L116:
  call rt_trap_impossible
  .L117:
  .L115:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_lamTyOf
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_lamTyOf:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L118:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L119
  mov rdx, [rbp-24]
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L121
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L122
  .L121:
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-80], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-112], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L122:
  jmp .L120
  .L119:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-136], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L120:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_markLamLinear
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_markLamLinear:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L123:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L124
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L125
  .L124:
  cmp qword ptr [rbp-32], 0
  jne .L126
  .L124x:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L127
  .L126:
  call rt_trap_impossible
  .L127:
  .L125:
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L128
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-152], rdx
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L129
  .L128:
  cmp qword ptr [rbp-136], 1
  jne .L130
  .L128x:
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  jmp .L131
  .L130:
  call rt_trap_impossible
  .L131:
  .L129:
  mov qword ptr [rbp-192], rax
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-208], rdx
  mov rax, [rbp-192]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov rax, [rbp-224]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-280]
  mov qword ptr [rdx], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-288], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasAlt
vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasAlt:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  mov rcx, r8
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasAlt
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 1424
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1424], 0
  mov qword ptr [rbp-1416], 0
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rbp-1400], 0
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rbp-1384], 0
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rbp-1368], 0
  mov qword ptr [rbp-1360], 0
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  mov qword ptr [rbp-40], rcx
  .L132:
  test r12, r12
  jg .L133
  .L132x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L134
  .L133:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L135
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L137
  mov rsi, [rbp-80]
  mov rdx, [rbp-88]
  mov rdi, [rbp-72]
  mov r11, [rdi]
  call r11
  jmp .L138
  .L137:
  mov rax, [rbp-88]
  push rax
  mov rax, [rbp-80]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-72]
  call rt_apply
  add rsp, 16
  .L138:
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L139
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L140
  .L139:
  cmp qword ptr [rbp-104], 1
  jne .L141
  .L139x:
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  sub r12, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-40], rax
  jmp .L132
  .L141:
  call rt_trap_impossible
  .L142:
  .L140:
  jmp .L136
  .L135:
  cmp qword ptr [rbp-56], 4
  jne .L143
  .L135x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-176], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-200]
  mov rcx, rax
  mov qword ptr [rbp-208], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-216], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-232], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-224]
  mov rsi, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov rcx, rax
  mov qword ptr [rbp-248], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-256], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-264]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-264], 0
  jmp .L144
  .L143:
  cmp qword ptr [rbp-56], 5
  jne .L145
  .L143x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-320], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-336], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-328]
  mov rsi, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-344]
  mov rcx, rax
  mov qword ptr [rbp-352], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasSlot
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-368], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-384], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-376]
  mov rsi, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-392]
  mov rcx, rax
  mov qword ptr [rbp-400], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-408], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-416]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-416], 0
  jmp .L146
  .L145:
  cmp qword ptr [rbp-56], 6
  jne .L147
  .L145x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-448], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-464], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-456]
  mov rsi, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-472]
  mov rcx, rax
  mov qword ptr [rbp-480], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-488], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-504], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-496]
  mov rsi, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-512]
  mov rcx, rax
  mov qword ptr [rbp-520], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-544], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, [rbp-552]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-552], 0
  jmp .L148
  .L147:
  cmp qword ptr [rbp-56], 7
  jne .L149
  .L147x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-576], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-592], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-584]
  mov rsi, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, [rbp-600]
  mov rcx, rax
  mov qword ptr [rbp-608], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasArgs
  mov qword ptr [rbp-616], rax
  call rt_alloc32
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rdx, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-624], 0
  jmp .L150
  .L149:
  cmp qword ptr [rbp-56], 8
  jne .L151
  .L149x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-632], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-648], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-664], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-680], rax
  mov rdi, [rbp-656]
  mov rsi, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov rdx, [rbp-672]
  mov rcx, rax
  mov qword ptr [rbp-680], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasArgs
  mov qword ptr [rbp-688], rax
  call rt_alloc32
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rdx, [rbp-696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rdx, [rbp-696]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-696], 0
  jmp .L152
  .L151:
  cmp qword ptr [rbp-56], 17
  jne .L153
  .L151x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-704], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-720], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-736], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov qword ptr [rbp-752], rax
  mov rdi, [rbp-728]
  mov rsi, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov rdx, [rbp-744]
  mov rcx, rax
  mov qword ptr [rbp-752], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasArgs
  mov qword ptr [rbp-760], rax
  call rt_alloc32
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdx, [rbp-768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rdx, [rbp-768]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-768], 0
  jmp .L154
  .L153:
  cmp qword ptr [rbp-56], 10
  jne .L155
  .L153x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-776], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-784], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-792], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov qword ptr [rbp-800], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-808], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-824], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-832], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-816]
  mov rsi, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rdx, [rbp-832]
  mov rcx, rax
  mov qword ptr [rbp-840], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-856], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-800]
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-880], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-872]
  mov rdx, [rbp-888]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-880]
  mov rdx, [rbp-888]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-888], 0
  jmp .L156
  .L155:
  cmp qword ptr [rbp-56], 11
  jne .L157
  .L155x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-896], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-904], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov qword ptr [rbp-912], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov qword ptr [rbp-920], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-928], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-944], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-960], rax
  mov rdi, [rbp-936]
  mov rsi, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rdx, [rbp-952]
  mov rcx, rax
  mov qword ptr [rbp-960], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-976], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-984], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-992], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1008], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1016], rax
  mov rdi, [rbp-912]
  mov qword ptr [rbp-912], 0
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-1024], rax
  mov rdi, rax
  mov qword ptr [rbp-1024], 0
  call rt_nat_from_int
  mov qword ptr [rbp-1032], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-1040], rax
  mov rdi, [rbp-1016]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov qword ptr [rbp-1056], rax
  mov rdi, [rbp-1000]
  mov rsi, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov rdx, [rbp-1048]
  mov rcx, rax
  mov qword ptr [rbp-1056], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-1064], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1072], 0
  jmp .L158
  .L157:
  cmp qword ptr [rbp-56], 9
  jne .L159
  .L157x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1080], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1088], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1096], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1104], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rbp-1120], rax
  mov rdi, [rbp-1096]
  mov rsi, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov rdx, [rbp-1112]
  mov rcx, rax
  mov qword ptr [rbp-1120], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-1128], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasAlt_4]
  mov qword ptr [rbp-1136], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1152], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-1136]
  mov rax, [rax+8]
  cmp rax, 3
  jne .L161
  mov rsi, [rbp-1144]
  mov rdx, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rcx, [rbp-1160]
  mov rdi, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov r11, [rdi]
  call r11
  jmp .L162
  .L161:
  sub rsp, 8
  mov rax, [rbp-1160]
  push rax
  mov rax, [rbp-1152]
  push rax
  mov rax, [rbp-1144]
  push rax
  mov rdx, rsp
  mov rsi, 3
  mov rdi, [rbp-1136]
  call rt_apply
  add rsp, 32
  .L162:
  mov qword ptr [rbp-1168], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1176], rax
  mov rdi, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov rsi, rax
  mov qword ptr [rbp-1176], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1184], rax
  call rt_alloc32
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov rdx, [rbp-1192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov rdx, [rbp-1192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1192], 0
  jmp .L160
  .L159:
  cmp qword ptr [rbp-56], 15
  jne .L163
  .L159x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1200], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1208], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1216], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1224], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1232], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1240], rax
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1248], rax
  mov rdi, [rbp-1224]
  mov rsi, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rdx, [rbp-1240]
  mov rcx, rax
  mov qword ptr [rbp-1248], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-1256], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1272], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1280], rax
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov qword ptr [rbp-1288], rax
  mov rdi, [rbp-1264]
  mov rsi, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov rdx, [rbp-1280]
  mov rcx, rax
  mov qword ptr [rbp-1288], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-1296], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-1312], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1320], rax
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rbp-1328], rax
  mov rdi, [rbp-1304]
  mov rsi, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov rdx, [rbp-1320]
  mov rcx, rax
  mov qword ptr [rbp-1328], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-1336], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1344], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov rdx, [rbp-1344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov rdx, [rbp-1344]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov rdx, [rbp-1344]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1344], 0
  jmp .L164
  .L163:
  cmp qword ptr [rbp-56], 12
  jne .L165
  .L163x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L166
  .L165:
  cmp qword ptr [rbp-56], 18
  jne .L167
  .L165x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L168
  .L167:
  cmp qword ptr [rbp-56], 13
  jne .L169
  .L167x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L170
  .L169:
  cmp qword ptr [rbp-56], 14
  jne .L171
  .L169x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L172
  .L171:
  cmp qword ptr [rbp-56], 16
  jne .L173
  .L171x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L174
  .L173:
  cmp qword ptr [rbp-56], 0
  jne .L175
  .L173x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+24]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L176
  .L175:
  cmp qword ptr [rbp-56], 2
  jne .L177
  .L175x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L178
  .L177:
  cmp qword ptr [rbp-56], 3
  jne .L179
  .L177x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  jmp .L180
  .L179:
  call rt_trap_impossible
  .L180:
  .L178:
  .L176:
  .L174:
  .L172:
  .L170:
  .L168:
  .L166:
  .L164:
  .L160:
  .L158:
  .L156:
  .L154:
  .L152:
  .L150:
  .L148:
  .L146:
  .L144:
  .L136:
  .L134:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasArgs
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L181:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L182
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-88]
  mov qword ptr [rbp-88], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-32]
  mov rcx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasArgs
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L183
  .L182:
  cmp qword ptr [rbp-56], 0
  jne .L184
  .L182x:
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  jmp .L185
  .L184:
  call rt_trap_impossible
  .L185:
  .L183:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasSlot
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasSlot:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L186:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L187
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 1
  jne .L189
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L190
  .L189:
  cmp qword ptr [rbp-120], 0
  jne .L191
  .L189x:
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  jmp .L192
  .L191:
  call rt_trap_impossible
  .L192:
  .L190:
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L193
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-32]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-192]
  mov rsi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov rcx, rax
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  jmp .L194
  .L193:
  cmp qword ptr [rbp-176], 0
  jne .L195
  .L193x:
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  jmp .L196
  .L195:
  call rt_trap_impossible
  .L196:
  .L194:
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  jmp .L188
  .L187:
  cmp qword ptr [rbp-56], 0
  jne .L197
  .L187x:
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  jmp .L198
  .L197:
  call rt_trap_impossible
  .L198:
  .L188:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasAlt
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L199:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov qword ptr [rbp-120], 0
  call rt_nat_from_int
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-144]
  mov rcx, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuelMax
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuelMax:
  mov rax, 1000000
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_freeVarAt
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_freeVarAt:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-24], rsi
  .L200:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L201
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  xor rax, rax
  mov r11, [rbp-56]
  cmp r11, rdi
  setge al
  jmp .L202
  .L201:
  mov rax, 0
  .L202:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_negativeVarAt
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_negativeVarAt:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, rdi
  mov qword ptr [rbp-24], rsi
  .L203:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 0
  jne .L204
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  xor rax, rax
  mov r11, [rbp-56]
  test r11, r11
  setl al
  jmp .L205
  .L204:
  mov rax, 0
  .L205:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_isTypeValue
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_isTypeValue:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L206:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L207
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L208
  .L207:
  mov rax, 0
  .L208:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_typeLevelOf
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_typeLevelOf:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L209:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L210
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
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
  jmp .L211
  .L210:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L211:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showBinders
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showBinders:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L212:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L213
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
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showBinders
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  jmp .L214
  .L213:
  cmp qword ptr [rbp-32], 0
  jne .L215
  .L213x:
  lea rax, [rip + .Llit_0]
  jmp .L216
  .L215:
  call rt_trap_impossible
  .L216:
  .L214:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreChars
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreChars:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L217:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L218
  mov rdx, [rbp-24]
  mov rbx, [rdx+8]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  cmp rbx, 34
  jne .L220
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreChars
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L220:
  cmp rbx, 92
  jne .L222
  .L220x:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreChars
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L222:
  cmp rbx, 10
  jne .L224
  .L222x:
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreChars
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L224:
  cmp rbx, 9
  jne .L226
  .L224x:
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreChars
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L226:
  cmp rbx, 13
  jne .L228
  .L226x:
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreChars
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L228:
  mov qword ptr [rbp-136], rbx
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rbx
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  mov qword ptr [rbp-168], 0
  call rt_strPack
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreChars
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L218:
  cmp qword ptr [rbp-32], 0
  jne .L230
  .L218x:
  lea rax, [rip + .Llit_0]
  jmp .L231
  .L230:
  call rt_trap_impossible
  .L231:
  .L219:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreString
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreString:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L232:
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreChars
  mov rsi, rax
  mov rdi, [rbp-24]
  call rt_str_concat
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_7]
  mov rsi, rax
  mov rdi, [rbp-24]
  call rt_str_concat
  mov qword ptr [rbp-24], rax
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_caseAltName
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_caseAltName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L233:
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
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_caseAltBinders
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_caseAltBinders:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L234:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_caseAltBody
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_caseAltBody:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L235:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeAltTerms
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeAltTerms:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  .L236:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L237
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
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeAltTerms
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
  jmp .L238
  .L237:
  cmp qword ptr [rbp-32], 0
  jne .L239
  .L237x:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L240
  .L239:
  call rt_trap_impossible
  .L240:
  .L238:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAllChildren
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAllChildren:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1040
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L241:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 15
  jne .L242
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-56]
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
  mov qword ptr [rbp-112], rdx
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-128], rdx
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L243
  .L242:
  cmp rbx, 11
  jne .L244
  .L242x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-192], rax
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-208], rdx
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-224], rdx
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L245
  .L244:
  cmp rbx, 10
  jne .L246
  .L244x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rax, [rbp-240]
  mov qword ptr [rbp-280], rax
  call rt_alloc16
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-296], rdx
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L247
  .L246:
  cmp rbx, 9
  jne .L248
  .L246x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-320]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeAltTerms
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L249
  .L248:
  cmp rbx, 17
  jne .L250
  .L248x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-360], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeArgTerms
  .L250:
  cmp rbx, 8
  jne .L252
  .L250x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeArgTerms
  .L252:
  cmp rbx, 18
  jne .L254
  .L252x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L255
  .L254:
  cmp rbx, 7
  jne .L256
  .L254x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-408], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeArgTerms
  .L256:
  cmp rbx, 6
  jne .L258
  .L256x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rax, [rbp-416]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-456], rax
  call rt_alloc16
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-472], rdx
  call rt_alloc32
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-456]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-488], rdx
  call rt_alloc32
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-448]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-488]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L259
  .L258:
  cmp rbx, 5
  jne .L260
  .L258x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-552], rax
  cmp qword ptr [rbp-552], 1
  jne .L262
  mov rdx, [rbp-544]
  mov rax, [rdx+8]
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-568]
  mov rax, [rdx+8]
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-568]
  mov rax, [rdx+16]
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-608], rax
  cmp qword ptr [rbp-608], 1
  jne .L264
  mov rdx, [rbp-600]
  mov rax, [rdx+8]
  mov qword ptr [rbp-624], rax
  call rt_alloc16
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-640], rdx
  call rt_alloc32
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-624]
  mov rdx, [rbp-648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-640]
  mov rdx, [rbp-648]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L265
  .L264:
  cmp qword ptr [rbp-608], 0
  jne .L266
  .L264x:
  call rt_alloc16
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L267
  .L266:
  call rt_trap_impossible
  .L267:
  .L265:
  mov qword ptr [rbp-664], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-680], rax
  cmp qword ptr [rbp-680], 1
  jne .L268
  mov rdx, [rbp-672]
  mov rax, [rdx+8]
  mov qword ptr [rbp-696], rax
  call rt_alloc16
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-712], rdx
  call rt_alloc32
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-696]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-712]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L269
  .L268:
  cmp qword ptr [rbp-680], 0
  jne .L270
  .L268x:
  call rt_alloc16
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L271
  .L270:
  call rt_trap_impossible
  .L271:
  .L269:
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-664]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  jmp .L263
  .L262:
  cmp qword ptr [rbp-552], 0
  jne .L272
  .L262x:
  call rt_alloc16
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L273
  .L272:
  call rt_trap_impossible
  .L273:
  .L263:
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-760], rax
  call rt_alloc16
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-776], rdx
  call rt_alloc32
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-760]
  mov rdx, [rbp-784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-776]
  mov rdx, [rbp-784]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-792], rax
  mov rdi, [rbp-752]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Data_x46_List_x46_append
  .L260:
  cmp rbx, 4
  jne .L274
  .L260x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-824], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov qword ptr [rbp-832], rax
  mov rax, [rbp-824]
  mov qword ptr [rbp-840], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-848], rax
  call rt_alloc16
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-864], rdx
  call rt_alloc32
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-848]
  mov rdx, [rbp-872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-864]
  mov rdx, [rbp-872]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-880], rdx
  call rt_alloc32
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-840]
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-880]
  mov rdx, [rbp-888]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L275
  .L274:
  cmp rbx, 14
  jne .L276
  .L274x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L277
  .L276:
  cmp rbx, 16
  jne .L278
  .L276x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L279
  .L278:
  cmp rbx, 13
  jne .L280
  .L278x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L281
  .L280:
  cmp rbx, 12
  jne .L282
  .L280x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L283
  .L282:
  cmp rbx, 3
  jne .L284
  .L282x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L285
  .L284:
  cmp rbx, 2
  jne .L286
  .L284x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-984], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L287
  .L286:
  cmp rbx, 1
  jne .L288
  .L286x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L289
  .L288:
  test rbx, rbx
  jne .L290
  .L288x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L291
  .L290:
  call rt_trap_impossible
  .L291:
  .L289:
  .L287:
  .L285:
  .L283:
  .L281:
  .L279:
  .L277:
  .L275:
  .L261:
  .L259:
  .L257:
  .L255:
  .L253:
  .L251:
  .L249:
  .L247:
  .L245:
  .L243:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeGo
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeGo:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L292:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L293
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  test rax, rax
  jg .L295
  mov rax, 0
  jmp .L296
  .L295:
  mov rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAllChildren
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rsi, rax
  mov qword ptr [rbp-88], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeGo
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L296:
  jmp .L294
  .L293:
  cmp qword ptr [rbp-40], 0
  jne .L297
  .L293x:
  mov rax, 0
  jmp .L298
  .L297:
  call rt_trap_impossible
  .L298:
  .L294:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSize
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSize:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L299:
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeCap]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-48], rdx
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeGo
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermPlain
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermPlain:
  push rbp
  mov rbp, rsp
  sub rsp, 528
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L300:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L301
  mov rsi, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdi, [rbp-40]
  mov r11, [rdi]
  call r11
  jmp .L302
  .L301:
  mov rax, [rbp-56]
  push rax
  mov rax, [rbp-48]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L302:
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 0
  jne .L303
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L304
  .L303:
  cmp qword ptr [rbp-80], 1
  jne .L305
  .L303x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L306
  .L305:
  cmp qword ptr [rbp-80], 2
  jne .L307
  .L305x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L308
  .L307:
  cmp qword ptr [rbp-80], 3
  jne .L309
  .L307x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L310
  .L309:
  cmp qword ptr [rbp-80], 12
  jne .L311
  .L309x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L312
  .L311:
  cmp qword ptr [rbp-80], 13
  jne .L313
  .L311x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L314
  .L313:
  cmp qword ptr [rbp-80], 16
  jne .L315
  .L313x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L316
  .L315:
  cmp qword ptr [rbp-80], 14
  jne .L317
  .L315x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L318
  .L317:
  cmp qword ptr [rbp-80], 18
  jne .L319
  .L317x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L320
  .L319:
  cmp qword ptr [rbp-80], 4
  jne .L321
  .L319x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov rdx, [rbp-72]
  mov rax, [rdx+32]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-216], rax
  mov rdi, rax
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-200]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermPlain
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-16], rax
  jmp .L300
  .L321:
  cmp qword ptr [rbp-80], 5
  jne .L323
  .L321x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov rdx, [rbp-72]
  mov rax, [rdx+32]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-32], rax
  jmp .L300
  .L323:
  cmp qword ptr [rbp-80], 6
  jne .L325
  .L323x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+32]
  mov rax, [rbp-16]
  mov qword ptr [rbp-296], rax
  mov rdi, rax
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-264]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermPlain
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-16], rax
  jmp .L300
  .L325:
  cmp qword ptr [rbp-80], 7
  jne .L327
  .L325x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermArgs
  .L327:
  cmp qword ptr [rbp-80], 8
  jne .L329
  .L327x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermArgs
  .L329:
  cmp qword ptr [rbp-80], 17
  jne .L331
  .L329x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermArgs
  .L331:
  cmp qword ptr [rbp-80], 9
  jne .L333
  .L331x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-368], rax
  mov rdi, rax
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-352]
  mov qword ptr [rbp-352], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermPlain
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rsi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermAlts
  .L333:
  cmp qword ptr [rbp-80], 10
  jne .L335
  .L333x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov rdx, [rbp-72]
  mov rax, [rdx+32]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+40]
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-32], rax
  jmp .L300
  .L335:
  cmp qword ptr [rbp-80], 11
  jne .L337
  .L335x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov rdx, [rbp-72]
  mov rax, [rdx+32]
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-472], rax
  mov rdi, rax
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-432]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermPlain
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-16], rax
  jmp .L300
  .L337:
  cmp qword ptr [rbp-80], 15
  jne .L339
  .L337x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-512], rax
  mov rdi, rax
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rdx, [rbp-480]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermPlain
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-512]
  mov rsi, [rbp-520]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermPlain
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-16], rax
  jmp .L300
  .L339:
  call rt_trap_impossible
  .L340:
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
  .L318:
  .L316:
  .L314:
  .L312:
  .L310:
  .L308:
  .L306:
  .L304:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermArgs
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermArgs:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L341:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L342
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermPlain
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-16], rax
  jmp .L341
  .L342:
  cmp qword ptr [rbp-48], 0
  jne .L344
  .L342x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L345
  .L344:
  call rt_trap_impossible
  .L345:
  .L343:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermAlts
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermAlts:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L346:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L347
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermPlain
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-16], rax
  jmp .L346
  .L347:
  cmp qword ptr [rbp-48], 0
  jne .L349
  .L347x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L350
  .L349:
  call rt_trap_impossible
  .L350:
  .L348:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 832
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-736], 0
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-608], 0
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L351:
  test rbx, rbx
  jg .L352
  .L351x:
  mov rax, 1
  jmp .L353
  .L352:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L354
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov rdx, [rbp-56]
  mov rcx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L356
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L357
  .L356:
  cmp qword ptr [rbp-104], 0
  jne .L358
  .L356x:
  mov rax, 1
  jmp .L359
  .L358:
  call rt_trap_impossible
  .L359:
  .L357:
  jmp .L355
  .L354:
  cmp qword ptr [rbp-48], 0
  jne .L360
  .L354x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L361
  .L360:
  cmp qword ptr [rbp-48], 2
  jne .L362
  .L360x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L363
  .L362:
  cmp qword ptr [rbp-48], 3
  jne .L364
  .L362x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L365
  .L364:
  cmp qword ptr [rbp-48], 4
  jne .L366
  .L364x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-192], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-200]
  mov rsi, [rbp-208]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  test rax, rax
  je .L368
  mov rax, 1
  jmp .L369
  .L368:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-32], rax
  jmp .L351
  .L369:
  jmp .L367
  .L366:
  cmp qword ptr [rbp-48], 5
  jne .L370
  .L366x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 1
  jne .L372
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-288]
  mov rax, [rdx+8]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-288]
  mov rax, [rdx+16]
  mov qword ptr [rbp-312], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-320]
  mov rsi, [rbp-328]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaMaybeFuel
  test rax, rax
  je .L374
  mov rax, 1
  jmp .L375
  .L374:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-344]
  mov rsi, [rbp-352]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaMaybeFuel
  .L375:
  jmp .L373
  .L372:
  cmp qword ptr [rbp-272], 0
  jne .L376
  .L372x:
  mov rax, 0
  jmp .L377
  .L376:
  call rt_trap_impossible
  .L377:
  .L373:
  test rax, rax
  je .L378
  .L373x:
  mov rax, 1
  jmp .L379
  .L378:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-32], rax
  jmp .L351
  .L379:
  jmp .L371
  .L370:
  cmp qword ptr [rbp-48], 6
  jne .L380
  .L370x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-408]
  mov rsi, [rbp-416]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  test rax, rax
  je .L382
  mov rax, 1
  jmp .L383
  .L382:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-32], rax
  jmp .L351
  .L383:
  jmp .L381
  .L380:
  cmp qword ptr [rbp-48], 7
  jne .L384
  .L380x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-440], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-448]
  mov rsi, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaArgsFuel
  .L384:
  cmp qword ptr [rbp-48], 18
  jne .L386
  .L384x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L387
  .L386:
  cmp qword ptr [rbp-48], 8
  jne .L388
  .L386x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-488], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-496]
  mov rsi, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaArgsFuel
  .L388:
  cmp qword ptr [rbp-48], 17
  jne .L390
  .L388x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-528], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-536]
  mov rsi, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaArgsFuel
  .L390:
  cmp qword ptr [rbp-48], 10
  jne .L392
  .L390x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-32], rax
  jmp .L351
  .L392:
  cmp qword ptr [rbp-48], 11
  jne .L394
  .L392x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-600], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-632], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-656], rax
  mov rdi, [rbp-640]
  mov rsi, [rbp-648]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  test rax, rax
  je .L396
  mov rax, 1
  jmp .L397
  .L396:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-32], rax
  jmp .L351
  .L397:
  jmp .L395
  .L394:
  cmp qword ptr [rbp-48], 9
  jne .L398
  .L394x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-664], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-672], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-696], rax
  mov rdi, [rbp-680]
  mov rsi, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rdx, rax
  mov qword ptr [rbp-696], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  test rax, rax
  je .L400
  mov rax, 1
  jmp .L401
  .L400:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-720], rax
  mov rdi, [rbp-704]
  mov rsi, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaAltsFuel
  .L401:
  jmp .L399
  .L398:
  cmp qword ptr [rbp-48], 12
  jne .L402
  .L398x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L403
  .L402:
  cmp qword ptr [rbp-48], 13
  jne .L404
  .L402x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L405
  .L404:
  cmp qword ptr [rbp-48], 16
  jne .L406
  .L404x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L407
  .L406:
  cmp qword ptr [rbp-48], 14
  jne .L408
  .L406x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L409
  .L408:
  cmp qword ptr [rbp-48], 15
  jne .L410
  .L408x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-760], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-768], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-776], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-800], rax
  mov rdi, [rbp-784]
  mov rsi, [rbp-792]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  test rax, rax
  je .L412
  mov rax, 1
  jmp .L413x
  .L412:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-808], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-824], rax
  mov rdi, [rbp-808]
  mov rsi, [rbp-816]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  .L413:
  test rax, rax
  je .L414
  .L413x:
  mov rax, 1
  jmp .L415
  .L414:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-32], rax
  jmp .L351
  .L415:
  jmp .L411
  .L410:
  call rt_trap_impossible
  .L411:
  .L409:
  .L407:
  .L405:
  .L403:
  .L399:
  .L395:
  .L393:
  .L391:
  .L389:
  .L387:
  .L385:
  .L381:
  .L371:
  .L367:
  .L365:
  .L363:
  .L361:
  .L355:
  .L353:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaMaybeFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaMaybeFuel:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L416:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L417
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  .L417:
  cmp qword ptr [rbp-48], 0
  jne .L419
  .L417x:
  mov rax, 0
  jmp .L420
  .L419:
  call rt_trap_impossible
  .L420:
  .L418:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaArgsFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaArgsFuel:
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
  mov qword ptr [rbp-32], rdx
  .L421:
  test rbx, rbx
  jg .L422
  .L421x:
  mov rax, 1
  jmp .L423
  .L422:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L424
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  test rax, rax
  je .L426
  mov rax, 1
  jmp .L427
  .L426:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L421
  .L427:
  jmp .L425
  .L424:
  cmp qword ptr [rbp-48], 0
  jne .L428
  .L424x:
  mov rax, 0
  jmp .L429
  .L428:
  call rt_trap_impossible
  .L429:
  .L425:
  .L423:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaAltsFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaAltsFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L430:
  test rbx, rbx
  jg .L431
  .L430x:
  mov rax, 1
  jmp .L432
  .L431:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L433
  mov rax, 0
  jmp .L434
  .L433:
  cmp qword ptr [rbp-48], 1
  jne .L435
  .L433x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  test rax, rax
  je .L437
  mov rax, 1
  jmp .L438
  .L437:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L430
  .L438:
  jmp .L436
  .L435:
  call rt_trap_impossible
  .L436:
  .L434:
  .L432:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L439:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L440
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov r11, [rdi]
  call r11
  jmp .L441
  .L440:
  mov rax, [rbp-56]
  push rax
  mov rax, [rbp-48]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-40]
  call rt_apply
  add rsp, 16
  .L441:
  test rax, rax
  je .L442
  .L441x:
  mov rax, 1
  jmp .L443
  .L442:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedKids
  .L443:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedKids
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedKids:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 688
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-520], 0
  mov qword ptr [rbp-512], 0
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L444:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 16
  jne .L445
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L446
  .L445:
  cmp r12, 15
  jne .L447
  .L445x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L449
  mov rax, 1
  jmp .L450x
  .L449:
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  .L450:
  test rax, rax
  je .L451
  .L450x:
  mov rax, 1
  jmp .L452
  .L451:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rbx
  mov rdx, [rbp-80]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  .L452:
  jmp .L448
  .L447:
  cmp r12, 14
  jne .L453
  .L447x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L454
  .L453:
  cmp r12, 13
  jne .L455
  .L453x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L456
  .L455:
  cmp r12, 12
  jne .L457
  .L455x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L458
  .L457:
  cmp r12, 9
  jne .L459
  .L457x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L461
  mov rax, 1
  jmp .L462
  .L461:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rbx
  mov rdx, [rbp-120]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedAlts
  .L462:
  jmp .L460
  .L459:
  cmp r12, 11
  jne .L463
  .L459x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L465
  mov rax, 1
  jmp .L466
  .L465:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-168], rax
  mov qword ptr [rbp-176], rbx
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  mov qword ptr [rbp-184], 0
  call rt_nat_from_int
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-200], rax
  mov rdi, rbx
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, [rbp-208]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  .L466:
  jmp .L464
  .L463:
  cmp r12, 10
  jne .L467
  .L463x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rbx
  mov rdx, [rbp-224]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  .L467:
  cmp r12, 17
  jne .L469
  .L467x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 1
  jne .L471
  mov rdx, [rbp-280]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-320]
  mov qword ptr [rbp-320], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L473
  mov rax, 1
  jmp .L474
  .L473:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rbx
  mov rdx, [rbp-304]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedArgs
  .L474:
  jmp .L472
  .L471:
  cmp qword ptr [rbp-288], 0
  jne .L475
  .L471x:
  mov rax, 0
  jmp .L476
  .L475:
  call rt_trap_impossible
  .L476:
  .L472:
  jmp .L470
  .L469:
  cmp r12, 8
  jne .L477
  .L469x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-360], rax
  cmp qword ptr [rbp-360], 1
  jne .L479
  mov rdx, [rbp-352]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-392]
  mov qword ptr [rbp-392], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L481
  mov rax, 1
  jmp .L482
  .L481:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rbx
  mov rdx, [rbp-376]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedArgs
  .L482:
  jmp .L480
  .L479:
  cmp qword ptr [rbp-360], 0
  jne .L483
  .L479x:
  mov rax, 0
  jmp .L484
  .L483:
  call rt_trap_impossible
  .L484:
  .L480:
  jmp .L478
  .L477:
  cmp r12, 18
  jne .L485
  .L477x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L486
  .L485:
  cmp r12, 7
  jne .L487
  .L485x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-440], rax
  cmp qword ptr [rbp-440], 1
  jne .L489
  mov rdx, [rbp-432]
  mov rax, [rdx+8]
  mov qword ptr [rbp-448], rax
  mov rdx, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-448]
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-472]
  mov qword ptr [rbp-472], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L491
  mov rax, 1
  jmp .L492
  .L491:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rbx
  mov rdx, [rbp-456]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedArgs
  .L492:
  jmp .L490
  .L489:
  cmp qword ptr [rbp-440], 0
  jne .L493
  .L489x:
  mov rax, 0
  jmp .L494
  .L493:
  call rt_trap_impossible
  .L494:
  .L490:
  jmp .L488
  .L487:
  cmp r12, 6
  jne .L495
  .L487x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-488]
  mov qword ptr [rbp-488], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L497
  mov rax, 1
  jmp .L498
  .L497:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rbx
  mov rdx, [rbp-496]
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  .L498:
  jmp .L496
  .L495:
  cmp r12, 5
  jne .L499
  .L495x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-536], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-536]
  mov qword ptr [rbp-536], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedSlot
  test rax, rax
  je .L501
  mov rax, 1
  jmp .L502
  .L501:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-560], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rsi, [rbp-568]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  .L502:
  jmp .L500
  .L499:
  cmp r12, 4
  jne .L503
  .L499x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-608], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-608]
  mov qword ptr [rbp-608], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L505
  mov rax, 1
  jmp .L506
  .L505:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-624], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rsi, [rbp-632]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  .L506:
  jmp .L504
  .L503:
  cmp r12, 3
  jne .L507
  .L503x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L508
  .L507:
  cmp r12, 2
  jne .L509
  .L507x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L510
  .L509:
  cmp r12, 1
  jne .L511
  .L509x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L512
  .L511:
  test r12, r12
  jne .L513
  .L511x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L514
  .L513:
  call rt_trap_impossible
  .L514:
  .L512:
  .L510:
  .L508:
  .L504:
  .L500:
  .L496:
  .L488:
  .L486:
  .L478:
  .L470:
  .L468:
  .L464:
  .L460:
  .L458:
  .L456:
  .L454:
  .L448:
  .L446:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedSlot
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedSlot:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L515:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L516
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedMaybe
  test rax, rax
  je .L518
  mov rax, 1
  jmp .L519
  .L518:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, [rbp-104]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedMaybe
  .L519:
  jmp .L517
  .L516:
  cmp qword ptr [rbp-48], 0
  jne .L520
  .L516x:
  mov rax, 0
  jmp .L521
  .L520:
  call rt_trap_impossible
  .L521:
  .L517:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedMaybe
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedMaybe:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L522:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L523
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  .L523:
  cmp qword ptr [rbp-48], 0
  jne .L525
  .L523x:
  mov rax, 0
  jmp .L526
  .L525:
  call rt_trap_impossible
  .L526:
  .L524:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedArgs
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedArgs:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L527:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L528
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdi, [rbp-16]
  mov rsi, rbx
  mov rdx, [rbp-80]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L530
  mov rax, 1
  jmp .L531
  .L530:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L527
  .L531:
  jmp .L529
  .L528:
  cmp qword ptr [rbp-48], 0
  jne .L532
  .L528x:
  mov rax, 0
  jmp .L533
  .L532:
  call rt_trap_impossible
  .L533:
  .L529:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedAlts
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedAlts:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L534:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L535
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-80], rbx
  mov rax, [rbp-56]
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
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  call rt_nat_from_int
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-144], rax
  mov rdi, rbx
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov rdx, [rbp-160]
  mov rax, [rdx+16]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-152]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped
  test rax, rax
  je .L537
  mov rax, 1
  jmp .L538
  .L537:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L534
  .L538:
  jmp .L536
  .L535:
  cmp qword ptr [rbp-48], 0
  jne .L539
  .L535x:
  mov rax, 0
  jmp .L540
  .L539:
  call rt_trap_impossible
  .L540:
  .L536:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam556
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam556:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-88], 0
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
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+16]
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  mov qword ptr [rbp-168], 0
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-176], rax
  mov rdi, rax
  mov qword ptr [rbp-176], 0
  call rt_nat_from_int
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-208]
  mov rax, [rdx+8]
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-200]
  mov rdx, rax
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam563
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam563:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam566
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam566:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam571
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam571:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam614
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam614:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-88], 0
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
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+16]
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  mov qword ptr [rbp-168], 0
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-176], rax
  mov rdi, rax
  mov qword ptr [rbp-176], 0
  call rt_nat_from_int
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-208]
  mov rax, [rdx+8]
  mov rdx, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, [rbp-200]
  mov rdx, rax
  mov qword ptr [rbp-240], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam621
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam621:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam624
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam624:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam629
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam629:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov rax, [rdi+24]
  mov qword ptr [rbp-24], rax
  mov qword ptr [rbp-32], rsi
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  mov qword ptr [rbp-56], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rsi, [rbp-48]
  mov rdx, rax
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped:
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 3312
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-3312], 0
  mov qword ptr [rbp-3232], 0
  mov qword ptr [rbp-3200], 0
  mov qword ptr [rbp-3176], 0
  mov qword ptr [rbp-3152], 0
  mov qword ptr [rbp-2680], 0
  mov qword ptr [rbp-2416], 0
  mov qword ptr [rbp-1896], 0
  mov qword ptr [rbp-1872], 0
  mov qword ptr [rbp-1848], 0
  mov qword ptr [rbp-1696], 0
  mov qword ptr [rbp-1688], 0
  mov qword ptr [rbp-1592], 0
  mov qword ptr [rbp-1568], 0
  mov qword ptr [rbp-1544], 0
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L541:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L542
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r13, rax
  cmp r13, 16
  jne .L544
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L545
  .L544:
  cmp r13, 15
  jne .L546
  .L544x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, [rbp-144]
  mov rdx, rax
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rsi, [rbp-176]
  mov rdx, rax
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-200], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, [rbp-208]
  mov rdx, rax
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-224], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  jmp .L547
  .L546:
  cmp r13, 14
  jne .L548
  .L546x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  jmp .L549
  .L548:
  cmp r13, 13
  jne .L550
  .L548x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-280], 0
  jmp .L551
  .L550:
  cmp r13, 12
  jne .L552
  .L550x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  jmp .L553
  .L552:
  cmp r13, 9
  jne .L554
  .L552x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-328], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rsi, [rbp-336]
  mov rdx, rax
  mov qword ptr [rbp-344], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-352], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-360], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam556]
  mov rdx, [rbp-360]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov rax, rbx
  mov rdx, [rbp-360]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rsi, rax
  mov qword ptr [rbp-376], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-392], 0
  jmp .L555
  .L554:
  cmp r13, 11
  jne .L557
  .L554x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-408], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+32]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-440], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rsi, [rbp-448]
  mov rdx, rax
  mov qword ptr [rbp-456], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-496], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-416]
  mov qword ptr [rbp-416], 0
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-512], rax
  mov rdi, rax
  mov qword ptr [rbp-512], 0
  call rt_nat_from_int
  mov qword ptr [rbp-520], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-504]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rsi, [rbp-536]
  mov rdx, rax
  mov qword ptr [rbp-544], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-552], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-560], 0
  jmp .L558
  .L557:
  cmp r13, 10
  jne .L559
  .L557x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-568], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov qword ptr [rbp-584], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+32]
  mov qword ptr [rbp-592], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-608], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rsi, [rbp-616]
  mov rdx, rax
  mov qword ptr [rbp-624], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-664], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rdx, [rbp-672]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rdx, [rbp-672]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-656]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-664]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-672], 0
  jmp .L560
  .L559:
  cmp r13, 17
  jne .L561
  .L559x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-680], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-696], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-704], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam563]
  mov rdx, [rbp-704]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-704]
  mov qword ptr [rdx+16], rax
  mov rax, rbx
  mov rdx, [rbp-704]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-720], rax
  mov rdi, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov rsi, rax
  mov qword ptr [rbp-720], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-728], rax
  call rt_alloc32
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rdx, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rdx, [rbp-736]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-736], 0
  jmp .L562
  .L561:
  cmp r13, 8
  jne .L564
  .L561x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-744], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov qword ptr [rbp-760], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-768], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam566]
  mov rdx, [rbp-768]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-768]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-768]
  mov qword ptr [rdx+16], rax
  mov rax, rbx
  mov rdx, [rbp-768]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-784], rax
  mov rdi, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rsi, rax
  mov qword ptr [rbp-784], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-792], rax
  call rt_alloc32
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rdx, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rdx, [rbp-800]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-800], 0
  jmp .L565
  .L564:
  cmp r13, 18
  jne .L567
  .L564x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-816], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-816]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-824], 0
  jmp .L568
  .L567:
  cmp r13, 7
  jne .L569
  .L567x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-832], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-840], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov qword ptr [rbp-848], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-856], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam571]
  mov rdx, [rbp-856]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-856]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-856]
  mov qword ptr [rdx+16], rax
  mov rax, rbx
  mov rdx, [rbp-856]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-856], 0
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-840]
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-872], rax
  mov rdi, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rsi, rax
  mov qword ptr [rbp-872], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-880], rax
  call rt_alloc32
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-888], 0
  jmp .L570
  .L569:
  cmp r13, 6
  jne .L572
  .L569x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-896], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-904], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov qword ptr [rbp-912], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-928], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-944], rax
  mov rdi, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rsi, [rbp-936]
  mov rdx, rax
  mov qword ptr [rbp-944], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-960], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-968], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-976], rax
  mov rdi, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov rsi, [rbp-968]
  mov rdx, rax
  mov qword ptr [rbp-976], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-984], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-992], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-1000], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-952]
  mov qword ptr [rbp-952], 0
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rdx, [rbp-1008]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1008], 0
  jmp .L573
  .L572:
  cmp r13, 5
  jne .L574
  .L572x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1016], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1024], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1032], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1040], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1064], rax
  cmp qword ptr [rbp-1064], 1
  jne .L576
  mov rdx, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1088], rax
  mov rdx, [rbp-1080]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1096], rax
  mov rdx, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-1096]
  mov qword ptr [rbp-1096], 0
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1120], rax
  cmp qword ptr [rbp-1120], 0
  jne .L578
  call rt_alloc16
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1128], 0
  jmp .L579
  .L578:
  cmp qword ptr [rbp-1120], 1
  jne .L580
  .L578x:
  mov rdx, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1136], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1144], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rbp-1160], rax
  mov rdi, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov rsi, [rbp-1152]
  mov rdx, rax
  mov qword ptr [rbp-1160], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov rdx, [rbp-1176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1176], 0
  jmp .L581
  .L580:
  call rt_trap_impossible
  .L581:
  .L579:
  mov qword ptr [rbp-1184], rax
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1200], rax
  cmp qword ptr [rbp-1200], 0
  jne .L582
  call rt_alloc16
  mov qword ptr [rbp-1208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1208], 0
  jmp .L583
  .L582:
  cmp qword ptr [rbp-1200], 1
  jne .L584
  .L582x:
  mov rdx, [rbp-1192]
  mov qword ptr [rbp-1192], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1216], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1224], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1232], rax
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rbp-1240], rax
  mov rdi, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov rsi, [rbp-1232]
  mov rdx, rax
  mov qword ptr [rbp-1240], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1256], 0
  jmp .L585
  .L584:
  call rt_trap_impossible
  .L585:
  .L583:
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rbp-1272], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rbp-1280], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rbp-1288], rax
  call rt_alloc32
  mov qword ptr [rbp-1296], rax
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov rdx, [rbp-1296]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov rdx, [rbp-1296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov rdx, [rbp-1296]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1296], 0
  mov qword ptr [rbp-1304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov rdx, [rbp-1312]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1312], 0
  jmp .L577
  .L576:
  cmp qword ptr [rbp-1064], 0
  jne .L586
  .L576x:
  call rt_alloc16
  mov qword ptr [rbp-1320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-1320], 0
  jmp .L587
  .L586:
  call rt_trap_impossible
  .L587:
  .L577:
  mov qword ptr [rbp-1328], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rbp-1336], rax
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1024], 0
  mov qword ptr [rbp-1344], rax
  mov rax, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rbp-1352], rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rbp-1360], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1368], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1376], rax
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rbp-1384], rax
  mov rdi, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov rsi, [rbp-1376]
  mov rdx, rax
  mov qword ptr [rbp-1384], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1392], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1400], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov rdx, [rbp-1400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov rdx, [rbp-1400]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov rdx, [rbp-1400]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov rdx, [rbp-1400]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1392]
  mov qword ptr [rbp-1392], 0
  mov rdx, [rbp-1400]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1400], 0
  jmp .L575
  .L574:
  cmp r13, 4
  jne .L588
  .L574x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1408], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1416], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1424], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1432], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-1440], rax
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rbp-1448], rax
  mov rax, [rbp-1416]
  mov qword ptr [rbp-1456], rax
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov qword ptr [rbp-1464], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1472], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1480], rax
  mov rax, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov qword ptr [rbp-1488], rax
  mov rdi, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov rsi, [rbp-1480]
  mov rdx, rax
  mov qword ptr [rbp-1488], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1496], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1504], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1512], rax
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1440], 0
  mov qword ptr [rbp-1520], rax
  mov rdi, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov rsi, [rbp-1512]
  mov rdx, rax
  mov qword ptr [rbp-1520], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1528], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1536], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov rdx, [rbp-1536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1456]
  mov rdx, [rbp-1536]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1464]
  mov qword ptr [rbp-1464], 0
  mov rdx, [rbp-1536]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov rdx, [rbp-1536]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-1528]
  mov qword ptr [rbp-1528], 0
  mov rdx, [rbp-1536]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-1536], 0
  jmp .L589
  .L588:
  cmp r13, 3
  jne .L590
  .L588x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1552], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1560], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-1552]
  mov rdx, [rbp-1560]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1560], 0
  jmp .L591
  .L590:
  cmp r13, 2
  jne .L592
  .L590x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1576], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1584], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1576]
  mov qword ptr [rbp-1576], 0
  mov rdx, [rbp-1584]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1584], 0
  jmp .L593
  .L592:
  cmp r13, 1
  jne .L594
  .L592x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1600], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1600]
  mov rdx, [rbp-1608]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1608], 0
  jmp .L595
  .L594:
  test r13, r13
  jne .L596
  .L594x:
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1616], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1624], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1632], rax
  xor rax, rax
  mov r11, [rbp-1624]
  mov r10, [rbp-56]
  mov r8, rbx
  add r10, r8
  shl r10, 1
  sar r10, 1
  cmp r11, r10
  sete al
  test rax, rax
  je .L598
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L599
  .L598:
  mov rax, [rbp-1616]
  mov qword ptr [rbp-1616], 0
  mov qword ptr [rbp-1640], rax
  mov rax, [rbp-1624]
  mov qword ptr [rbp-1648], rax
  mov rax, [rbp-1632]
  mov qword ptr [rbp-1632], 0
  mov qword ptr [rbp-1656], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1664], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1640]
  mov qword ptr [rbp-1640], 0
  mov rdx, [rbp-1664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1648]
  mov rdx, [rbp-1664]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov rdx, [rbp-1664]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L599:
  jmp .L597
  .L596:
  call rt_trap_impossible
  .L597:
  .L595:
  .L593:
  .L591:
  .L589:
  .L575:
  .L573:
  .L570:
  .L568:
  .L565:
  .L562:
  .L560:
  .L558:
  .L555:
  .L553:
  .L551:
  .L549:
  .L547:
  .L545:
  jmp .L543
  .L542:
  cmp qword ptr [rbp-48], 0
  jne .L600
  .L542x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1672], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-1680], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 16
  jne .L602
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1704], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1712], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-1704]
  mov qword ptr [rbp-1704], 0
  mov rdx, [rbp-1712]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1712], 0
  jmp .L603
  .L602:
  cmp r12, 15
  jne .L604
  .L602x:
  mov rdx, [rbp-1680]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1720], rax
  mov rdx, [rbp-1680]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1728], rax
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-1736], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1744], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1752], rax
  mov rax, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  mov qword ptr [rbp-1760], rax
  mov rdi, [rbp-1744]
  mov qword ptr [rbp-1744], 0
  mov rsi, [rbp-1752]
  mov rdx, rax
  mov qword ptr [rbp-1760], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1768], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1776], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1784], rax
  mov rax, [rbp-1728]
  mov qword ptr [rbp-1728], 0
  mov qword ptr [rbp-1792], rax
  mov rdi, [rbp-1776]
  mov qword ptr [rbp-1776], 0
  mov rsi, [rbp-1784]
  mov rdx, rax
  mov qword ptr [rbp-1792], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1800], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-1808], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1816], rax
  mov rax, [rbp-1736]
  mov qword ptr [rbp-1736], 0
  mov qword ptr [rbp-1824], rax
  mov rdi, [rbp-1808]
  mov qword ptr [rbp-1808], 0
  mov rsi, [rbp-1816]
  mov rdx, rax
  mov qword ptr [rbp-1824], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1832], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1840], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-1768]
  mov qword ptr [rbp-1768], 0
  mov rdx, [rbp-1840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1800]
  mov qword ptr [rbp-1800], 0
  mov rdx, [rbp-1840]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  mov rdx, [rbp-1840]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1840], 0
  jmp .L605
  .L604:
  cmp r12, 14
  jne .L606
  .L604x:
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1856], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1864], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-1856]
  mov rdx, [rbp-1864]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1864], 0
  jmp .L607
  .L606:
  cmp r12, 13
  jne .L608
  .L606x:
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1880], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1888], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, [rbp-1880]
  mov qword ptr [rbp-1880], 0
  mov rdx, [rbp-1888]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1888], 0
  jmp .L609
  .L608:
  cmp r12, 12
  jne .L610
  .L608x:
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1904], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1912], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-1904]
  mov rdx, [rbp-1912]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1912], 0
  jmp .L611
  .L610:
  cmp r12, 9
  jne .L612
  .L610x:
  mov rdx, [rbp-1680]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1920], rax
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1928], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-1936], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-1944], rax
  mov rax, [rbp-1920]
  mov qword ptr [rbp-1920], 0
  mov qword ptr [rbp-1952], rax
  mov rdi, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  mov rsi, [rbp-1944]
  mov rdx, rax
  mov qword ptr [rbp-1952], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-1960], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1968], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam614]
  mov rdx, [rbp-1968]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-1968]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-1968]
  mov qword ptr [rdx+16], rax
  mov rax, rbx
  mov rdx, [rbp-1968]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-1968], 0
  mov qword ptr [rbp-1976], rax
  mov rax, [rbp-1928]
  mov qword ptr [rbp-1928], 0
  mov qword ptr [rbp-1984], rax
  mov rdi, [rbp-1976]
  mov qword ptr [rbp-1976], 0
  mov rsi, rax
  mov qword ptr [rbp-1984], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-1992], rax
  call rt_alloc32
  mov qword ptr [rbp-2000], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-1960]
  mov qword ptr [rbp-1960], 0
  mov rdx, [rbp-2000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1992]
  mov qword ptr [rbp-1992], 0
  mov rdx, [rbp-2000]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2000], 0
  jmp .L613
  .L612:
  cmp r12, 11
  jne .L615
  .L612x:
  mov rdx, [rbp-1680]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2008], rax
  mov rdx, [rbp-1680]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2016], rax
  mov rdx, [rbp-1680]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2024], rax
  mov rdx, [rbp-1680]
  mov rax, [rdx+32]
  mov qword ptr [rbp-2032], rax
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-2040], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-2048], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2056], rax
  mov rax, [rbp-2008]
  mov qword ptr [rbp-2008], 0
  mov qword ptr [rbp-2064], rax
  mov rdi, [rbp-2048]
  mov qword ptr [rbp-2048], 0
  mov rsi, [rbp-2056]
  mov rdx, rax
  mov qword ptr [rbp-2064], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-2072], rax
  mov rax, [rbp-2016]
  mov qword ptr [rbp-2016], 0
  mov qword ptr [rbp-2080], rax
  mov rax, [rbp-2024]
  mov qword ptr [rbp-2088], rax
  mov rax, [rbp-2032]
  mov qword ptr [rbp-2032], 0
  mov qword ptr [rbp-2096], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-2104], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2112], rax
  mov rdi, [rbp-2024]
  mov qword ptr [rbp-2024], 0
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-2120], rax
  mov rdi, rax
  mov qword ptr [rbp-2120], 0
  call rt_nat_from_int
  mov qword ptr [rbp-2128], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-2136], rax
  mov rdi, [rbp-2112]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-2144], rax
  mov rax, [rbp-2040]
  mov qword ptr [rbp-2040], 0
  mov qword ptr [rbp-2152], rax
  mov rdi, [rbp-2104]
  mov qword ptr [rbp-2104], 0
  mov rsi, [rbp-2144]
  mov rdx, rax
  mov qword ptr [rbp-2152], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-2160], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2168], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-2072]
  mov qword ptr [rbp-2072], 0
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2080]
  mov qword ptr [rbp-2080], 0
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2088]
  mov qword ptr [rbp-2088], 0
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2096]
  mov qword ptr [rbp-2096], 0
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2160]
  mov qword ptr [rbp-2160], 0
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-2168], 0
  jmp .L616
  .L615:
  cmp r12, 10
  jne .L617
  .L615x:
  mov rdx, [rbp-1680]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2176], rax
  mov rdx, [rbp-1680]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2184], rax
  mov rdx, [rbp-1680]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2192], rax
  mov rdx, [rbp-1680]
  mov rax, [rdx+32]
  mov qword ptr [rbp-2200], rax
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-2208], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-2216], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2224], rax
  mov rax, [rbp-2176]
  mov qword ptr [rbp-2176], 0
  mov qword ptr [rbp-2232], rax
  mov rdi, [rbp-2216]
  mov qword ptr [rbp-2216], 0
  mov rsi, [rbp-2224]
  mov rdx, rax
  mov qword ptr [rbp-2232], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-2240], rax
  mov rax, [rbp-2184]
  mov qword ptr [rbp-2184], 0
  mov qword ptr [rbp-2248], rax
  mov rax, [rbp-2192]
  mov qword ptr [rbp-2192], 0
  mov qword ptr [rbp-2256], rax
  mov rax, [rbp-2200]
  mov qword ptr [rbp-2264], rax
  mov rax, [rbp-2208]
  mov qword ptr [rbp-2272], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2280], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-2240]
  mov qword ptr [rbp-2240], 0
  mov rdx, [rbp-2280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2248]
  mov qword ptr [rbp-2248], 0
  mov rdx, [rbp-2280]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2256]
  mov qword ptr [rbp-2256], 0
  mov rdx, [rbp-2280]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2264]
  mov rdx, [rbp-2280]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-2272]
  mov rdx, [rbp-2280]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-2280], 0
  jmp .L618
  .L617:
  cmp r12, 17
  jne .L619
  .L617x:
  mov rdx, [rbp-1680]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2288], rax
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2296], rax
  mov rax, [rbp-2288]
  mov qword ptr [rbp-2288], 0
  mov qword ptr [rbp-2304], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2312], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam621]
  mov rdx, [rbp-2312]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-2312]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-2312]
  mov qword ptr [rdx+16], rax
  mov rax, rbx
  mov rdx, [rbp-2312]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2312], 0
  mov qword ptr [rbp-2320], rax
  mov rax, [rbp-2296]
  mov qword ptr [rbp-2296], 0
  mov qword ptr [rbp-2328], rax
  mov rdi, [rbp-2320]
  mov qword ptr [rbp-2320], 0
  mov rsi, rax
  mov qword ptr [rbp-2328], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-2336], rax
  call rt_alloc32
  mov qword ptr [rbp-2344], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-2304]
  mov qword ptr [rbp-2304], 0
  mov rdx, [rbp-2344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2336]
  mov qword ptr [rbp-2336], 0
  mov rdx, [rbp-2344]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2344], 0
  jmp .L620
  .L619:
  cmp r12, 8
  jne .L622
  .L619x:
  mov rdx, [rbp-1680]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2352], rax
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2360], rax
  mov rax, [rbp-2352]
  mov qword ptr [rbp-2352], 0
  mov qword ptr [rbp-2368], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2376], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam624]
  mov rdx, [rbp-2376]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-2376]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-2376]
  mov qword ptr [rdx+16], rax
  mov rax, rbx
  mov rdx, [rbp-2376]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2376], 0
  mov qword ptr [rbp-2384], rax
  mov rax, [rbp-2360]
  mov qword ptr [rbp-2360], 0
  mov qword ptr [rbp-2392], rax
  mov rdi, [rbp-2384]
  mov qword ptr [rbp-2384], 0
  mov rsi, rax
  mov qword ptr [rbp-2392], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-2400], rax
  call rt_alloc32
  mov qword ptr [rbp-2408], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-2368]
  mov qword ptr [rbp-2368], 0
  mov rdx, [rbp-2408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2400]
  mov qword ptr [rbp-2400], 0
  mov rdx, [rbp-2408]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2408], 0
  jmp .L623
  .L622:
  cmp r12, 18
  jne .L625
  .L622x:
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2432], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, [rbp-2424]
  mov rdx, [rbp-2432]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2432], 0
  jmp .L626
  .L625:
  cmp r12, 7
  jne .L627
  .L625x:
  mov rdx, [rbp-1680]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2440], rax
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2448], rax
  mov rax, [rbp-2440]
  mov qword ptr [rbp-2440], 0
  mov qword ptr [rbp-2456], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2464], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped_lam629]
  mov rdx, [rbp-2464]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-2464]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rdx, [rbp-2464]
  mov qword ptr [rdx+16], rax
  mov rax, rbx
  mov rdx, [rbp-2464]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-2464], 0
  mov qword ptr [rbp-2472], rax
  mov rax, [rbp-2448]
  mov qword ptr [rbp-2448], 0
  mov qword ptr [rbp-2480], rax
  mov rdi, [rbp-2472]
  mov qword ptr [rbp-2472], 0
  mov rsi, rax
  mov qword ptr [rbp-2480], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-2488], rax
  call rt_alloc32
  mov qword ptr [rbp-2496], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-2456]
  mov qword ptr [rbp-2456], 0
  mov rdx, [rbp-2496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2488]
  mov qword ptr [rbp-2488], 0
  mov rdx, [rbp-2496]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2496], 0
  jmp .L628
  .L627:
  cmp r12, 6
  jne .L630
  .L627x:
  mov rdx, [rbp-1680]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2504], rax
  mov rdx, [rbp-1680]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2512], rax
  mov rdx, [rbp-1680]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2520], rax
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+32]
  mov qword ptr [rbp-2528], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-2536], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2544], rax
  mov rax, [rbp-2504]
  mov qword ptr [rbp-2504], 0
  mov qword ptr [rbp-2552], rax
  mov rdi, [rbp-2536]
  mov qword ptr [rbp-2536], 0
  mov rsi, [rbp-2544]
  mov rdx, rax
  mov qword ptr [rbp-2552], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-2560], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-2568], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2576], rax
  mov rax, [rbp-2512]
  mov qword ptr [rbp-2512], 0
  mov qword ptr [rbp-2584], rax
  mov rdi, [rbp-2568]
  mov qword ptr [rbp-2568], 0
  mov rsi, [rbp-2576]
  mov rdx, rax
  mov qword ptr [rbp-2584], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-2592], rax
  mov rax, [rbp-2520]
  mov qword ptr [rbp-2520], 0
  mov qword ptr [rbp-2600], rax
  mov rax, [rbp-2528]
  mov qword ptr [rbp-2528], 0
  mov qword ptr [rbp-2608], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2616], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-2560]
  mov qword ptr [rbp-2560], 0
  mov rdx, [rbp-2616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2592]
  mov qword ptr [rbp-2592], 0
  mov rdx, [rbp-2616]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2600]
  mov qword ptr [rbp-2600], 0
  mov rdx, [rbp-2616]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2608]
  mov qword ptr [rbp-2608], 0
  mov rdx, [rbp-2616]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2616], 0
  jmp .L631
  .L630:
  cmp r12, 5
  jne .L632
  .L630x:
  mov rdx, [rbp-1680]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2624], rax
  mov rdx, [rbp-1680]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2632], rax
  mov rdx, [rbp-1680]
  mov rax, [rdx+24]
  mov qword ptr [rbp-2640], rax
  mov rdx, [rbp-1680]
  mov rax, [rdx+32]
  mov qword ptr [rbp-2648], rax
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-2656], rax
  mov rax, [rbp-2640]
  mov qword ptr [rbp-2640], 0
  mov qword ptr [rbp-2664], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2672], rax
  cmp qword ptr [rbp-2672], 1
  jne .L634
  mov rdx, [rbp-2664]
  mov qword ptr [rbp-2664], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2688], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2696], rax
  mov rdx, [rbp-2688]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2704], rax
  mov rdx, [rbp-2688]
  mov qword ptr [rbp-2688], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2712], rax
  mov rax, [rbp-2704]
  mov qword ptr [rbp-2704], 0
  mov qword ptr [rbp-2720], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2728], rax
  cmp qword ptr [rbp-2728], 0
  jne .L636
  call rt_alloc16
  mov qword ptr [rbp-2736], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-2736], 0
  jmp .L637
  .L636:
  cmp qword ptr [rbp-2728], 1
  jne .L638
  .L636x:
  mov rdx, [rbp-2720]
  mov qword ptr [rbp-2720], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2744], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-2752], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2760], rax
  mov rax, [rbp-2744]
  mov qword ptr [rbp-2744], 0
  mov qword ptr [rbp-2768], rax
  mov rdi, [rbp-2752]
  mov qword ptr [rbp-2752], 0
  mov rsi, [rbp-2760]
  mov rdx, rax
  mov qword ptr [rbp-2768], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-2776], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2776]
  mov qword ptr [rbp-2776], 0
  mov rdx, [rbp-2784]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2784], 0
  jmp .L639
  .L638:
  call rt_trap_impossible
  .L639:
  .L637:
  mov qword ptr [rbp-2792], rax
  mov rax, [rbp-2712]
  mov qword ptr [rbp-2712], 0
  mov qword ptr [rbp-2800], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2808], rax
  cmp qword ptr [rbp-2808], 0
  jne .L640
  call rt_alloc16
  mov qword ptr [rbp-2816], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-2816], 0
  jmp .L641
  .L640:
  cmp qword ptr [rbp-2808], 1
  jne .L642
  .L640x:
  mov rdx, [rbp-2800]
  mov qword ptr [rbp-2800], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2824], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-2832], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2840], rax
  mov rax, [rbp-2824]
  mov qword ptr [rbp-2824], 0
  mov qword ptr [rbp-2848], rax
  mov rdi, [rbp-2832]
  mov qword ptr [rbp-2832], 0
  mov rsi, [rbp-2840]
  mov rdx, rax
  mov qword ptr [rbp-2848], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-2856], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2864], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2856]
  mov qword ptr [rbp-2856], 0
  mov rdx, [rbp-2864]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2864], 0
  jmp .L643
  .L642:
  call rt_trap_impossible
  .L643:
  .L641:
  mov qword ptr [rbp-2872], rax
  mov rax, [rbp-2696]
  mov qword ptr [rbp-2696], 0
  mov qword ptr [rbp-2880], rax
  mov rax, [rbp-2792]
  mov qword ptr [rbp-2792], 0
  mov qword ptr [rbp-2888], rax
  mov rax, [rbp-2872]
  mov qword ptr [rbp-2872], 0
  mov qword ptr [rbp-2896], rax
  call rt_alloc32
  mov qword ptr [rbp-2904], rax
  mov rax, [rbp-2880]
  mov qword ptr [rbp-2880], 0
  mov rdx, [rbp-2904]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2888]
  mov qword ptr [rbp-2888], 0
  mov rdx, [rbp-2904]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2896]
  mov qword ptr [rbp-2896], 0
  mov rdx, [rbp-2904]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2904], 0
  mov qword ptr [rbp-2912], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2912]
  mov qword ptr [rbp-2912], 0
  mov rdx, [rbp-2920]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2920], 0
  jmp .L635
  .L634:
  cmp qword ptr [rbp-2672], 0
  jne .L644
  .L634x:
  call rt_alloc16
  mov qword ptr [rbp-2928], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-2928], 0
  jmp .L645
  .L644:
  call rt_trap_impossible
  .L645:
  .L635:
  mov qword ptr [rbp-2936], rax
  mov rax, [rbp-2624]
  mov qword ptr [rbp-2624], 0
  mov qword ptr [rbp-2944], rax
  mov rax, [rbp-2632]
  mov qword ptr [rbp-2632], 0
  mov qword ptr [rbp-2952], rax
  mov rax, [rbp-2936]
  mov qword ptr [rbp-2936], 0
  mov qword ptr [rbp-2960], rax
  mov rax, [rbp-2648]
  mov qword ptr [rbp-2648], 0
  mov qword ptr [rbp-2968], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-2976], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-2984], rax
  mov rax, [rbp-2656]
  mov qword ptr [rbp-2656], 0
  mov qword ptr [rbp-2992], rax
  mov rdi, [rbp-2976]
  mov qword ptr [rbp-2976], 0
  mov rsi, [rbp-2984]
  mov rdx, rax
  mov qword ptr [rbp-2992], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-3000], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3008], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-2944]
  mov qword ptr [rbp-2944], 0
  mov rdx, [rbp-3008]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2952]
  mov qword ptr [rbp-2952], 0
  mov rdx, [rbp-3008]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2960]
  mov qword ptr [rbp-2960], 0
  mov rdx, [rbp-3008]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2968]
  mov qword ptr [rbp-2968], 0
  mov rdx, [rbp-3008]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-3000]
  mov qword ptr [rbp-3000], 0
  mov rdx, [rbp-3008]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-3008], 0
  jmp .L633
  .L632:
  cmp r12, 4
  jne .L646
  .L632x:
  mov rdx, [rbp-1680]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3016], rax
  mov rdx, [rbp-1680]
  mov rax, [rdx+16]
  mov qword ptr [rbp-3024], rax
  mov rdx, [rbp-1680]
  mov rax, [rdx+24]
  mov qword ptr [rbp-3032], rax
  mov rdx, [rbp-1680]
  mov rax, [rdx+32]
  mov qword ptr [rbp-3040], rax
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-3048], rax
  mov rax, [rbp-3016]
  mov qword ptr [rbp-3016], 0
  mov qword ptr [rbp-3056], rax
  mov rax, [rbp-3024]
  mov qword ptr [rbp-3064], rax
  mov rax, [rbp-3032]
  mov qword ptr [rbp-3032], 0
  mov qword ptr [rbp-3072], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-3080], rax
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-3088], rax
  mov rax, [rbp-3040]
  mov qword ptr [rbp-3040], 0
  mov qword ptr [rbp-3096], rax
  mov rdi, [rbp-3080]
  mov qword ptr [rbp-3080], 0
  mov rsi, [rbp-3088]
  mov rdx, rax
  mov qword ptr [rbp-3096], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-3104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-3112], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-3120], rax
  mov rax, [rbp-3048]
  mov qword ptr [rbp-3048], 0
  mov qword ptr [rbp-3128], rax
  mov rdi, [rbp-3112]
  mov qword ptr [rbp-3112], 0
  mov rsi, [rbp-3120]
  mov rdx, rax
  mov qword ptr [rbp-3128], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-3136], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3144], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-3056]
  mov qword ptr [rbp-3056], 0
  mov rdx, [rbp-3144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3064]
  mov rdx, [rbp-3144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3072]
  mov qword ptr [rbp-3072], 0
  mov rdx, [rbp-3144]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-3104]
  mov qword ptr [rbp-3104], 0
  mov rdx, [rbp-3144]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-3136]
  mov qword ptr [rbp-3136], 0
  mov rdx, [rbp-3144]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-3144], 0
  jmp .L647
  .L646:
  cmp r12, 3
  jne .L648
  .L646x:
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3168], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-3160]
  mov rdx, [rbp-3168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3168], 0
  jmp .L649
  .L648:
  cmp r12, 2
  jne .L650
  .L648x:
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3192], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-3184]
  mov qword ptr [rbp-3184], 0
  mov rdx, [rbp-3192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3192], 0
  jmp .L651
  .L650:
  cmp r12, 1
  jne .L652
  .L650x:
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3208]
  mov rdx, [rbp-3216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3216], 0
  jmp .L653
  .L652:
  test r12, r12
  jne .L654
  .L652x:
  mov rdx, [rbp-1680]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3224], rax
  mov rdx, [rbp-1680]
  mov r14, [rdx+16]
  mov rdx, [rbp-1680]
  mov qword ptr [rbp-1680], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-3240], rax
  cmp r14, rbx
  jl .L656
  mov rax, [rbp-3224]
  mov qword ptr [rbp-3224], 0
  mov qword ptr [rbp-3248], rax
  mov rax, r14
  mov r11, [rbp-1672]
  add rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-3256], rax
  mov rax, [rbp-3240]
  mov qword ptr [rbp-3240], 0
  mov qword ptr [rbp-3264], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3248]
  mov qword ptr [rbp-3248], 0
  mov rdx, [rbp-3272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3256]
  mov rdx, [rbp-3272]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3264]
  mov qword ptr [rbp-3264], 0
  mov rdx, [rbp-3272]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-3272], 0
  jmp .L657
  .L656:
  mov rax, [rbp-3224]
  mov qword ptr [rbp-3224], 0
  mov qword ptr [rbp-3280], rax
  mov qword ptr [rbp-3288], r14
  mov rax, [rbp-3240]
  mov qword ptr [rbp-3240], 0
  mov qword ptr [rbp-3296], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-3280]
  mov qword ptr [rbp-3280], 0
  mov rdx, [rbp-3304]
  mov qword ptr [rdx+8], rax
  mov rax, r14
  mov rdx, [rbp-3304]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3296]
  mov qword ptr [rbp-3296], 0
  mov rdx, [rbp-3304]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  .L657:
  jmp .L655
  .L654:
  call rt_trap_impossible
  .L655:
  .L653:
  .L651:
  .L649:
  .L647:
  .L633:
  .L631:
  .L628:
  .L626:
  .L623:
  .L620:
  .L618:
  .L616:
  .L613:
  .L611:
  .L609:
  .L607:
  .L605:
  .L603:
  jmp .L601
  .L600:
  call rt_trap_impossible
  .L601:
  .L543:
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_shift
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_shift:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L658:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-56], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuelFor
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuelFor:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L659:
  mov rax, 128
  mov qword ptr [rbp-24], rax
  mov rax, 4
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeCap]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-64], rdx
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termSizeGo
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_mul
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuelMax]
  call rt_gt_int
  test rax, rax
  je .L660
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuelMax]
  jmp .L661
  .L660:
  mov rax, [rbp-104]
  .L661:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetas
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetas:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L662:
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuelFor
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetasFuel
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetaVarGo_lam664
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetaVarGo_lam664:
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
  cmp rdx, [rbp-16]
  jne .L665
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, rsi
  mov r11, [rbp-32]
  sub rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Source_x46_spanEmpty]
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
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
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L666
  .L665:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L666:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetaVarGo
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetaVarGo:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L663:
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-56], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetaVarGo_lam664]
  mov rdx, [rbp-56]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], 2
  mov rax, [rbp-16]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+32], rax
  mov qword ptr [rbp-64], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetas
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetaVar
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetaVar:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .p2align 4
  .L667:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, 0
  mov r8, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_substMetaVarGo
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_insertDictBinderGo
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_insertDictBinderGo:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L668:
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 4
  jne .L669
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  cmp rax, [rbp-24]
  jne .L671
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-144], rax
  mov rax, 1
  mov qword ptr [rbp-152], rax
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-176], rax
  mov rax, 1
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
  mov qword ptr [rbp-200], rax
  mov rax, 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, [rbp-208]
  mov rdx, rax
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-224], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  jmp .L672
  .L671:
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-40]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rsi, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rcx, [rbp-312]
  mov r8, rax
  mov qword ptr [rbp-320], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_insertDictBinderGo
  mov qword ptr [rbp-328], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  .L672:
  jmp .L670
  .L669:
  mov rax, [rbp-48]
  .L670:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_insertDictBinder
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_insertDictBinder:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .p2align 4
  .L673:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, 0
  mov r8, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_insertDictBinderGo
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_insertImplicitBinderGo
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_insertImplicitBinderGo:
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L674:
  mov rax, [rbp-56]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 4
  jne .L675
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+32]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-48]
  cmp rax, [rbp-24]
  jne .L677
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-152], rax
  mov rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-176], rax
  mov rax, 1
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
  mov qword ptr [rbp-200], rax
  mov rax, 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rsi, [rbp-208]
  mov rdx, rax
  mov qword ptr [rbp-216], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-224], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  jmp .L678
  .L677:
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-48]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rsi, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rcx, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov r8, [rbp-320]
  mov r9, rax
  mov qword ptr [rbp-328], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_insertImplicitBinderGo
  mov qword ptr [rbp-336], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  .L678:
  jmp .L676
  .L675:
  mov rax, [rbp-56]
  .L676:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_insertImplicitBinder
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_insertImplicitBinder:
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
  .L679:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rcx, [rbp-40]
  mov r8, 0
  mov r9, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_insertImplicitBinderGo
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasFreeTermVar
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasFreeTermVar:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L680:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped_x36_s18
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasNegativeVar
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasNegativeVar:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L681:
  mov rdi, 0
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped_x36_s19
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 640
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-624], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-408], 0
  mov qword ptr [rbp-312], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-224], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  .L682:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 15
  jne .L683
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-40]
  mov qword ptr [rbp-40], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_9]
  mov rsi, rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_10]
  mov rsi, rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call rt_str_concat
  mov qword ptr [rbp-64], rax
  jmp .L684
  .L683:
  cmp rbx, 14
  jne .L685
  .L683x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  test rax, rax
  je .L687
  lea rax, [rip + .Llit_11]
  jmp .L688
  .L687:
  lea rax, [rip + .Llit_12]
  .L688:
  jmp .L686
  .L685:
  cmp rbx, 16
  jne .L689
  .L685x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  jmp .L690
  .L689:
  cmp rbx, 13
  jne .L691
  .L689x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_strUnpack
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  mov qword ptr [rbp-104], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreChars
  mov rsi, rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_7]
  mov rsi, rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call rt_str_concat
  mov qword ptr [rbp-96], rax
  jmp .L692
  .L691:
  cmp rbx, 18
  jne .L693
  .L691x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_from_int
  .L693:
  cmp rbx, 12
  jne .L695
  .L693x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_from_int
  .L695:
  cmp rbx, 9
  jne .L697
  .L695x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-128]
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call rt_str_concat
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_14]
  mov rsi, rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call rt_str_concat
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreAlts
  mov rsi, rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  call rt_str_concat
  mov qword ptr [rbp-144], rax
  jmp .L698
  .L697:
  cmp rbx, 11
  jne .L699
  .L697x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov qword ptr [rbp-192], rax
  lea rax, [rip + .Llit_15]
  mov rsi, rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  lea rax, [rip + .Llit_1]
  mov rsi, rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  call rt_str_concat
  mov qword ptr [rbp-192], rax
  jmp .L700
  .L699:
  cmp rbx, 10
  jne .L701
  .L699x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-200]
  mov qword ptr [rbp-200], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov qword ptr [rbp-240], rax
  lea rax, [rip + .Llit_16]
  mov rsi, rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  call rt_str_concat
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rsi, rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  call rt_str_concat
  mov qword ptr [rbp-240], rax
  lea rax, [rip + .Llit_17]
  mov rsi, rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  call rt_str_concat
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  call rt_str_from_int
  mov rsi, rax
  mov rdi, [rbp-240]
  mov qword ptr [rbp-240], 0
  call rt_str_concat
  mov qword ptr [rbp-240], rax
  jmp .L702
  .L701:
  cmp rbx, 17
  jne .L703
  .L701x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  cmp qword ptr [rbp-272], 1
  jne .L705
  mov rdx, [rbp-264]
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rax, [rdx+8]
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rsi, rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  call rt_str_concat
  mov qword ptr [rbp-320], rax
  lea rax, [rip + .Llit_1]
  mov rsi, rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  call rt_str_concat
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  call rt_str_concat
  mov qword ptr [rbp-320], rax
  lea rax, [rip + .Llit_19]
  mov rsi, rax
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  call rt_str_concat
  mov qword ptr [rbp-320], rax
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_recordAppShow
  .L705:
  cmp qword ptr [rbp-272], 0
  jne .L707
  .L705x:
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  jmp .L708
  .L707:
  call rt_trap_impossible
  .L708:
  .L706:
  jmp .L704
  .L703:
  cmp rbx, 8
  jne .L709
  .L703x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-352], rax
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rsi, rax
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call rt_str_concat
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showArgTerms
  mov rsi, rax
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call rt_str_concat
  mov qword ptr [rbp-360], rax
  lea rax, [rip + .Llit_19]
  mov rsi, rax
  mov rdi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call rt_str_concat
  mov qword ptr [rbp-360], rax
  jmp .L710
  .L709:
  cmp rbx, 7
  jne .L711
  .L709x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-376], rax
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rsi, rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  call rt_str_concat
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov qword ptr [rbp-376], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showArgTerms
  mov rsi, rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  call rt_str_concat
  mov qword ptr [rbp-384], rax
  lea rax, [rip + .Llit_19]
  mov rsi, rax
  mov rdi, [rbp-384]
  mov qword ptr [rbp-384], 0
  call rt_str_concat
  mov qword ptr [rbp-384], rax
  jmp .L712
  .L711:
  cmp rbx, 6
  jne .L713
  .L711x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+32]
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-392]
  mov qword ptr [rbp-392], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  call rt_str_concat
  mov qword ptr [rbp-424], rax
  lea rax, [rip + .Llit_1]
  mov rsi, rax
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  call rt_str_concat
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  call rt_str_concat
  mov qword ptr [rbp-424], rax
  lea rax, [rip + .Llit_19]
  mov rsi, rax
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  call rt_str_concat
  mov qword ptr [rbp-424], rax
  jmp .L714
  .L713:
  cmp rbx, 5
  jne .L715
  .L713x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-432], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-464], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rsi, rax
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  call rt_str_concat
  mov qword ptr [rbp-472], rax
  lea rax, [rip + .Llit_21]
  mov rsi, rax
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  call rt_str_concat
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-464]
  mov qword ptr [rbp-464], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  call rt_str_concat
  mov qword ptr [rbp-472], rax
  jmp .L716
  .L715:
  cmp rbx, 4
  jne .L717
  .L715x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-520], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rsi, rax
  mov qword ptr [rbp-528], 0
  call rt_str_eq
  test rax, rax
  je .L719
  mov rdi, [rbp-504]
  mov qword ptr [rbp-504], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov qword ptr [rbp-536], rax
  lea rax, [rip + .Llit_23]
  mov rsi, rax
  mov rdi, [rbp-536]
  mov qword ptr [rbp-536], 0
  call rt_str_concat
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-536]
  mov qword ptr [rbp-536], 0
  call rt_str_concat
  mov qword ptr [rbp-536], rax
  jmp .L720
  .L719:
  mov rax, [rbp-488]
  test rax, rax
  je .L721
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rsi, rax
  mov rdi, [rbp-544]
  mov qword ptr [rbp-544], 0
  call rt_str_concat
  mov qword ptr [rbp-544], rax
  lea rax, [rip + .Llit_25]
  mov rsi, rax
  mov rdi, [rbp-544]
  mov qword ptr [rbp-544], 0
  call rt_str_concat
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-504]
  mov qword ptr [rbp-504], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-544]
  mov qword ptr [rbp-544], 0
  call rt_str_concat
  mov qword ptr [rbp-544], rax
  lea rax, [rip + .Llit_26]
  mov rsi, rax
  mov rdi, [rbp-544]
  mov qword ptr [rbp-544], 0
  call rt_str_concat
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-544]
  mov qword ptr [rbp-544], 0
  call rt_str_concat
  mov qword ptr [rbp-544], rax
  jmp .L722
  .L721:
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rsi, rax
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  call rt_str_concat
  mov qword ptr [rbp-552], rax
  lea rax, [rip + .Llit_25]
  mov rsi, rax
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  call rt_str_concat
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-504]
  mov qword ptr [rbp-504], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  call rt_str_concat
  mov qword ptr [rbp-552], rax
  lea rax, [rip + .Llit_27]
  mov rsi, rax
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  call rt_str_concat
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-512]
  mov qword ptr [rbp-512], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-552]
  mov qword ptr [rbp-552], 0
  call rt_str_concat
  mov qword ptr [rbp-552], rax
  .L722:
  .L720:
  jmp .L718
  .L717:
  cmp rbx, 3
  jne .L723
  .L717x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-560], rax
  test rax, rax
  jne .L725
  lea rax, [rip + .Llit_28]
  jmp .L726
  .L725:
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-560]
  call rt_str_from_int
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L726:
  jmp .L724
  .L723:
  cmp rbx, 2
  jne .L727
  .L723x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  jmp .L728
  .L727:
  cmp rbx, 1
  jne .L729
  .L727x:
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-592], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-600], rax
  mov rdi, [rbp-592]
  call rt_str_from_int
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L729:
  test rbx, rbx
  jne .L731
  .L729x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-616], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  jmp .L732
  .L731:
  call rt_trap_impossible
  .L732:
  .L730:
  .L728:
  .L724:
  .L718:
  .L716:
  .L714:
  .L712:
  .L710:
  .L704:
  .L702:
  .L700:
  .L698:
  .L696:
  .L694:
  .L692:
  .L690:
  .L686:
  .L684:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showArgTerms
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showArgTerms:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L733:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L734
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
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showArgTerms
  mov rsi, rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call rt_str_concat
  mov qword ptr [rbp-80], rax
  jmp .L735
  .L734:
  cmp qword ptr [rbp-32], 0
  jne .L736
  .L734x:
  lea rax, [rip + .Llit_0]
  jmp .L737
  .L736:
  call rt_trap_impossible
  .L737:
  .L735:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_recordAppShow
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_recordAppShow:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L738:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L739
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
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_1]
  mov rsi, rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_19]
  mov rsi, rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-24], rax
  jmp .L738
  .L739:
  cmp qword ptr [rbp-40], 0
  jne .L741
  .L739x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  jmp .L742
  .L741:
  call rt_trap_impossible
  .L742:
  .L740:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreAlts
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreAlts:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L743:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L744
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
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-88], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderPair_1]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-104]
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+16]
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rsi, rax
  mov qword ptr [rbp-136], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-144], rax
  mov rdi, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showBinders
  mov rsi, rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_21]
  mov rsi, rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  mov qword ptr [rbp-184], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showTerm
  mov rsi, rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_31]
  mov rsi, rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_showCoreAlts
  mov rsi, rax
  mov rdi, [rbp-88]
  mov qword ptr [rbp-88], 0
  call rt_str_concat
  mov qword ptr [rbp-88], rax
  jmp .L745
  .L744:
  cmp qword ptr [rbp-32], 0
  jne .L746
  .L744x:
  lea rax, [rip + .Llit_0]
  jmp .L747
  .L746:
  call rt_trap_impossible
  .L747:
  .L745:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaValueFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaValueFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 704
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-696], 0
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-672], 0
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-536], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L748:
  test rbx, rbx
  jg .L749
  .L748x:
  mov rax, 1
  jmp .L750
  .L749:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 4
  jne .L751
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov rdx, [rbp-56]
  mov rcx, [rbp-80]
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L753
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-32], rax
  jmp .L748
  .L753:
  cmp qword ptr [rbp-112], 0
  jne .L755
  .L753x:
  mov rax, 1
  jmp .L756
  .L755:
  call rt_trap_impossible
  .L756:
  .L754:
  jmp .L752
  .L751:
  cmp qword ptr [rbp-48], 3
  jne .L757
  .L751x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-144], rax
  cmp qword ptr [rbp-144], 0
  jne .L759
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov rdx, [rbp-136]
  mov rax, [rdx+16]
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-168], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaListFuel
  .L759:
  cmp qword ptr [rbp-144], 1
  jne .L761
  .L759x:
  mov rdx, [rbp-136]
  mov rax, [rdx+8]
  mov rdx, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-208], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaListFuel
  .L761:
  call rt_trap_impossible
  .L762:
  .L760:
  jmp .L758
  .L757:
  cmp qword ptr [rbp-48], 1
  jne .L763
  .L757x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-272], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-280]
  mov rsi, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, rax
  mov qword ptr [rbp-296], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaValueFuel
  test rax, rax
  je .L765
  mov rax, 1
  jmp .L766
  .L765:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-304]
  mov rsi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaCloFuel
  .L766:
  jmp .L764
  .L763:
  cmp qword ptr [rbp-48], 2
  jne .L767
  .L763x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-344], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-352]
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaCloFuel
  .L767:
  cmp qword ptr [rbp-48], 6
  jne .L769
  .L767x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-384], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-392]
  mov rsi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaListFuel
  .L769:
  cmp qword ptr [rbp-48], 14
  jne .L771
  .L769x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L772
  .L771:
  cmp qword ptr [rbp-48], 5
  jne .L773
  .L771x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-432], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-440]
  mov rsi, [rbp-448]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaValueFuel
  test rax, rax
  je .L775
  mov rax, 1
  jmp .L776
  .L775:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-32], rax
  jmp .L748
  .L776:
  jmp .L774
  .L773:
  cmp qword ptr [rbp-48], 7
  jne .L777
  .L773x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-472], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-480]
  mov rsi, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, rax
  mov qword ptr [rbp-496], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaValueFuel
  test rax, rax
  je .L779
  mov rax, 1
  jmp .L780
  .L779:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-504]
  mov rsi, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaCaseAltsFuel
  .L780:
  jmp .L778
  .L777:
  cmp qword ptr [rbp-48], 8
  jne .L781
  .L777x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-32], rax
  jmp .L748
  .L781:
  cmp qword ptr [rbp-48], 12
  jne .L783
  .L781x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-568], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-584], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-592]
  mov rsi, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, rax
  mov qword ptr [rbp-608], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaValueFuel
  test rax, rax
  je .L785
  mov rax, 1
  jmp .L786x
  .L785:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-616]
  mov rsi, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rdx, rax
  mov qword ptr [rbp-632], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaCloFuel
  .L786:
  test rax, rax
  je .L787
  .L786x:
  mov rax, 1
  jmp .L788
  .L787:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-656], rax
  mov rdi, [rbp-640]
  mov rsi, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaCloFuel
  .L788:
  jmp .L784
  .L783:
  cmp qword ptr [rbp-48], 0
  jne .L789
  .L783x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L790
  .L789:
  cmp qword ptr [rbp-48], 9
  jne .L791
  .L789x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L792
  .L791:
  cmp qword ptr [rbp-48], 10
  jne .L793
  .L791x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L794
  .L793:
  cmp qword ptr [rbp-48], 11
  jne .L795
  .L793x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L796
  .L795:
  cmp qword ptr [rbp-48], 13
  jne .L797
  .L795x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L798
  .L797:
  call rt_trap_impossible
  .L798:
  .L796:
  .L794:
  .L792:
  .L790:
  .L784:
  .L782:
  .L778:
  .L774:
  .L772:
  .L770:
  .L768:
  .L764:
  .L758:
  .L752:
  .L750:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaListFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaListFuel:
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
  mov qword ptr [rbp-32], rdx
  .L799:
  test rbx, rbx
  jg .L800
  .L799x:
  mov rax, 1
  jmp .L801
  .L800:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L802
  mov rax, 0
  jmp .L803
  .L802:
  cmp qword ptr [rbp-48], 1
  jne .L804
  .L802x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaValueFuel
  test rax, rax
  je .L806
  mov rax, 1
  jmp .L807
  .L806:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L799
  .L807:
  jmp .L805
  .L804:
  call rt_trap_impossible
  .L805:
  .L803:
  .L801:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaCaseAltsFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaCaseAltsFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L808:
  test rbx, rbx
  jg .L809
  .L808x:
  mov rax, 1
  jmp .L810
  .L809:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L811
  mov rax, 0
  jmp .L812
  .L811:
  cmp qword ptr [rbp-48], 1
  jne .L813
  .L811x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaCloFuel
  test rax, rax
  je .L815
  mov rax, 1
  jmp .L816
  .L815:
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L808
  .L816:
  jmp .L814
  .L813:
  call rt_trap_impossible
  .L814:
  .L812:
  .L810:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaCloFuel
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaCloFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L817:
  test rbx, rbx
  jg .L818
  .L817x:
  mov rax, 1
  jmp .L819
  .L818:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rdx, rax
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaListFuel
  test rax, rax
  je .L820
  mov rax, 1
  jmp .L821
  .L820:
  mov rax, rbx
  sub rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termHasUnsolvedMetaFuel
  .L821:
  .L819:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaValue
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaValue:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L822:
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaScanBound]
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_hasUnsolvedMetaValueFuel
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_solsList
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_solsList:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L823:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderPair
vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderPair:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderPair
.globl vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderOfPair
vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderOfPair:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_binderOfPair
.globl vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaAt
vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaAt:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_metaAt
.globl vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termGlobalNameAt
vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termGlobalNameAt:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termGlobalNameAt
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermPlain_x36_s17
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermPlain_x36_s17:
  push rbp
  mov rbp, rsp
  sub rsp, 528
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-480], 0
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L824:
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termGlobalNameAt
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L825
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L826
  .L825:
  cmp qword ptr [rbp-48], 1
  jne .L827
  .L825x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L828
  .L827:
  cmp qword ptr [rbp-48], 2
  jne .L829
  .L827x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L830
  .L829:
  cmp qword ptr [rbp-48], 3
  jne .L831
  .L829x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L832
  .L831:
  cmp qword ptr [rbp-48], 12
  jne .L833
  .L831x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L834
  .L833:
  cmp qword ptr [rbp-48], 13
  jne .L835
  .L833x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L836
  .L835:
  cmp qword ptr [rbp-48], 16
  jne .L837
  .L835x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L838
  .L837:
  cmp qword ptr [rbp-48], 14
  jne .L839
  .L837x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L840
  .L839:
  cmp qword ptr [rbp-48], 18
  jne .L841
  .L839x:
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L842
  .L841:
  cmp qword ptr [rbp-48], 4
  jne .L843
  .L841x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, [rbp-168]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermPlain_x36_s17
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-24], rax
  jmp .L824
  .L843:
  cmp qword ptr [rbp-48], 5
  jne .L845
  .L843x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-24], rax
  jmp .L824
  .L845:
  cmp qword ptr [rbp-48], 6
  jne .L847
  .L845x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+32]
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, [rbp-224]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermPlain_x36_s17
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-24], rax
  jmp .L824
  .L847:
  cmp qword ptr [rbp-48], 7
  jne .L849
  .L847x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-264], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termGlobalNameAt_2]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rsi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermArgs
  .L849:
  cmp qword ptr [rbp-48], 8
  jne .L851
  .L849x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-304], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termGlobalNameAt_2]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rsi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermArgs
  .L851:
  cmp qword ptr [rbp-48], 17
  jne .L853
  .L851x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-344], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termGlobalNameAt_2]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermArgs
  .L853:
  cmp qword ptr [rbp-48], 9
  jne .L855
  .L853x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-384], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termGlobalNameAt_2]
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, [rbp-376]
  mov qword ptr [rbp-376], 0
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermPlain_x36_s17
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rsi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermAlts
  .L855:
  cmp qword ptr [rbp-48], 10
  jne .L857
  .L855x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-24], rax
  jmp .L824
  .L857:
  cmp qword ptr [rbp-48], 11
  jne .L859
  .L857x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, [rbp-456]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermPlain_x36_s17
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-24], rax
  jmp .L824
  .L859:
  cmp qword ptr [rbp-48], 15
  jne .L861
  .L859x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, [rbp-496]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermPlain_x36_s17
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-520]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_foldTermPlain_x36_s17
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-24], rax
  jmp .L824
  .L861:
  call rt_trap_impossible
  .L862:
  .L860:
  .L858:
  .L856:
  .L854:
  .L852:
  .L850:
  .L848:
  .L846:
  .L844:
  .L842:
  .L840:
  .L838:
  .L836:
  .L834:
  .L832:
  .L830:
  .L828:
  .L826:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_freeVarAt
vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_freeVarAt:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_freeVarAt
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped_x36_s18
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped_x36_s18:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L863:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_freeVarAt
  test rax, rax
  je .L864
  mov rax, 1
  jmp .L865
  .L864:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_freeVarAt_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedKids
  .L865:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_negativeVarAt
vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_negativeVarAt:
  mov rdi, rsi
  mov rsi, rdx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_negativeVarAt
.globl vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped_x36_s19
vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScoped_x36_s19:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L866:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_negativeVarAt
  test rax, rax
  je .L867
  mov rax, 1
  jmp .L868
  .L867:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Core_x46_Term_x46_negativeVarAt_2]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_termAnyScopedKids
  .L868:
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
