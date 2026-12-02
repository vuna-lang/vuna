.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 5
  .ascii "Base."
.Llit_1:
  .quad 5
  .ascii "Vuna."
.Llit_2:
  .quad 6
  .ascii "Base_d"
.Llit_3:
  .quad 6
  .ascii "Vuna_d"
.Llit_4:
  .quad 3
  .ascii "Obs"
.Llit_5:
  .quad 4
  .ascii "Obs."
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Name_x46_isCompilerModulePrefix
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Name_x46_isCompilerModulePrefix:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  test rax, rax
  je .L1
  mov rax, 1
  jmp .L2x
  .L1:
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  .L2:
  test rax, rax
  je .L3
  .L2x:
  mov rax, 1
  jmp .L4x
  .L3:
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  .L4:
  test rax, rax
  je .L5
  .L4x:
  mov rax, 1
  jmp .L6x
  .L5:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  call vuna_Base_x46_Data_x46_String_x46_startsWith
  .L6:
  test rax, rax
  je .L7
  .L6x:
  mov rax, 1
  jmp .L8x
  .L7:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  call rt_str_eq
  .L8:
  test rax, rax
  je .L9
  .L8x:
  mov rax, 1
  jmp .L10
  .L9:
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_String_x46_startsWith
  .L10:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Name_x46_isMemberConstraintExpr
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Name_x46_isMemberConstraintExpr:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L11:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L12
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
  jne .L14
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdi, [rbp-80]
  mov rsi, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Intrinsics_x46_effMemberFamilyName]
  call rt_str_eq
  test rax, rax
  je .L16
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-96]
  call rt_nat_from_int
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-104]
  call rt_nat_to_int
  mov qword ptr [rbp-112], rax
  mov rax, 3
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  call rt_eq_int
  test rax, rax
  je .L18
  mov rax, 1
  jmp .L19
  .L18:
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-128]
  call rt_nat_from_int
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-136]
  call rt_nat_to_int
  mov qword ptr [rbp-144], rax
  mov rax, 2
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, [rbp-152]
  mov rsp, rbp
  pop rbp
  jmp rt_eq_int
  .L19:
  jmp .L17
  .L16:
  mov rax, 0
  .L17:
  jmp .L15
  .L14:
  mov rax, 0
  .L15:
  jmp .L13
  .L12:
  mov rax, 0
  .L13:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Name_x46_lastDotAt
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Name_x46_lastDotAt:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], 0
  mov r12, rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  .L20:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L21
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, r12
  add rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-56]
  cmp rax, 46
  jne .L23
  mov rax, r12
  jmp .L24
  .L23:
  mov rax, rbx
  .L24:
  mov rbx, rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov r12, rax
  jmp .L20
  .L21:
  cmp qword ptr [rbp-48], 0
  jne .L25
  .L21x:
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  jmp .L26
  .L25:
  call rt_trap_impossible
  .L26:
  .L22:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Name_x46_splitGlobalKey
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Name_x46_splitGlobalKey:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L27:
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-24], rax
  mov rdi, 0
  mov rsi, [rbp-24]
  mov rdx, -1
  call vuna_Vuna_x46_Compiler_x46_Frontend_x46_Name_x46_lastDotAt
  mov qword ptr [rbp-32], rax
  test rax, rax
  jge .L28
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx], 0
  mov rax, [rbp-40]
  jmp .L29
  .L28:
  mov rdi, [rbp-32]
  mov rsi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_take
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-48]
  call rt_strPack
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  call vuna_Base_x46_Data_x46_List_x46_drop
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-80]
  call rt_strPack
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  .L29:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Name_x46_isLowerName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Name_x46_isLowerName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L30:
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L31
  mov rax, 0
  jmp .L32
  .L31:
  cmp qword ptr [rbp-32], 1
  jne .L33
  .L31x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  cmp rax, 97
  jl .L35
  xor rax, rax
  mov r11, [rbp-40]
  cmp r11, 122
  setle al
  jmp .L36
  .L35:
  mov rax, 0
  .L36:
  jmp .L34
  .L33:
  call rt_trap_impossible
  .L34:
  .L32:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Frontend_x46_Name_x46_isLowerVarName
vuna_Vuna_x46_Compiler_x46_Frontend_x46_Name_x46_isLowerVarName:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L37:
  mov rdi, [rbp-16]
  call rt_strUnpack
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L38
  mov rax, 0
  jmp .L44
  .L38:
  cmp qword ptr [rbp-32], 1
  jne .L40
  .L38x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  cmp rax, 97
  jl .L42
  xor rax, rax
  mov r11, [rbp-40]
  cmp r11, 122
  setle al
  jmp .L43
  .L42:
  mov rax, 0
  .L43:
  jmp .L41
  .L40:
  call rt_trap_impossible
  .L41:
  .L39:
  test rax, rax
  je .L44
  .L39x:
  mov rax, 46
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rcx, [rbp-80]
  mov r8, [rbp-88]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Source_x46_scanFor
  xor rax, 1
  jmp .L45
  .L44:
  mov rax, 0
  .L45:
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
