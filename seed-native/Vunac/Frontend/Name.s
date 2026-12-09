.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 9
  .ascii "vuna-base"
.Llit_1:
  .quad 4
  .ascii "core"
.Llit_2:
  .quad 10
  .ascii "vunac-base"
.Llit_3:
  .quad 5
  .ascii "vunac"
.Llit_4:
  .quad 8
  .ascii "vuna-obs"
.Llit_5:
  .quad 4
  .ascii "Type"
.Llit_6:
  .quad 2
  .ascii "->"
.Llit_7:
  .quad 1
  .ascii "_"
.section .text
.globl vuna_Vunac_x46_Frontend_x46_Name_x46_firstPartyPackages
vuna_Vunac_x46_Frontend_x46_Name_x46_firstPartyPackages:
  mov rax, 1304
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-72], rdx
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-88], rdx
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-120], rdx
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Name_x46_isFirstPartyPackage
vuna_Vunac_x46_Frontend_x46_Name_x46_isFirstPartyPackage:
  mov rax, 1305
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  mov rdi, [rbp-16]
  mov rsi, [rip + rt_caf_Vunac_x46_Frontend_x46_Name_x46_firstPartyPackages]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_memName
.globl vuna_Vunac_x46_Frontend_x46_Name_x46_allowsInternalNames
vuna_Vunac_x46_Frontend_x46_Name_x46_allowsInternalNames:
  mov rax, 1306
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L1:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Frontend_x46_Name_x46_isFirstPartyPackage
.globl vuna_Vunac_x46_Frontend_x46_Name_x46_isMemberConstraintExpr
vuna_Vunac_x46_Frontend_x46_Name_x46_isMemberConstraintExpr:
  mov rax, 1307
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L2:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L3
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+24]
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 0
  jne .L5
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-80]
  mov rsi, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_effMemberFamilyName]
  call rt_str_eq
  test rax, rax
  je .L7
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-104], rax
  mov rax, 3
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L9
  mov rax, 1
  jmp .L10
  .L9:
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-128], rax
  mov rax, 2
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_eq_int
  .L10:
  jmp .L8
  .L7:
  mov rax, 0
  .L8:
  jmp .L6
  .L5:
  mov rax, 0
  .L6:
  jmp .L4
  .L3:
  mov rax, 0
  .L4:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Name_x46_lastDotAtStr
vuna_Vunac_x46_Frontend_x46_Name_x46_lastDotAtStr:
  mov rax, 1308
  mov [rip + rt_alloc_owner], rax
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov rbx, rsi
  mov r13, rdx
  mov r12, rcx
  .L11:
  jmp .L13
  .L12:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov r11, rbx
  mov r10, [rax]
  test r11, r11
  jl .L14
  cmp r11, r10
  jge .L14
  movzx rax, byte ptr [rax+r11+8]
  jmp .L15
  .L14:
  mov rax, -1
  .L15:
  mov qword ptr [rbp-64], rax
  mov rax, 46
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L16
  mov rax, rbx
  jmp .L17
  .L16:
  mov rax, r12
  .L17:
  mov r12, rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rbx, rax
  .L13:
  cmp rbx, r13
  jl .L12
  .L13x:
  mov rax, r12
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vunac_x46_Frontend_x46_Name_x46_splitGlobalKey
vuna_Vunac_x46_Frontend_x46_Name_x46_splitGlobalKey:
  mov rax, 1309
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L18:
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, 0
  mov rdx, rax
  mov rcx, -1
  call vuna_Vunac_x46_Frontend_x46_Name_x46_lastDotAtStr
  mov qword ptr [rbp-32], rax
  test rax, rax
  jge .L19
  lea rax, [rip + rt_zero_ctor]
  jmp .L20
  .L19:
  mov rdi, 0
  mov rsi, [rbp-32]
  mov rdx, [rbp-16]
  call rt_str_substring
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov r11, [rbp-32]
  add r11, 1
  sub rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  call rt_str_substring
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-88], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L20:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Name_x46_typeFormNameTypes
vuna_Vunac_x46_Frontend_x46_Name_x46_typeFormNameTypes:
  mov rax, 1310
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-48], rdx
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Name_x46_dtBuiltinNames
vuna_Vunac_x46_Frontend_x46_Name_x46_dtBuiltinNames:
  mov rax, 1311
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Vunac_x46_Frontend_x46_Name_x46_typeFormNameTypes]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_Intrinsics_x46_builtinIntrinsicNames]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_append
.globl vuna_Vunac_x46_Frontend_x46_Name_x46_isLowerName
vuna_Vunac_x46_Frontend_x46_Name_x46_isLowerName:
  mov rax, 1312
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L21:
  mov rax, [rbp-16]
  mov rax, [rax]
  mov qword ptr [rbp-24], rax
  mov rax, 0
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L22
  mov rax, 0
  jmp .L23
  .L22:
  mov rax, [rbp-16]
  mov r11, 0
  mov r10, [rax]
  test r11, r11
  jl .L24
  cmp r11, r10
  jge .L24
  movzx rax, byte ptr [rax+r11+8]
  jmp .L25
  .L24:
  mov rax, -1
  .L25:
  mov qword ptr [rbp-40], rax
  cmp rax, 97
  jl .L26
  xor rax, rax
  mov r11, [rbp-40]
  cmp r11, 122
  setle al
  jmp .L27
  .L26:
  mov rax, 0
  .L27:
  .L23:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Frontend_x46_Name_x46_isLowerVarName
vuna_Vunac_x46_Frontend_x46_Name_x46_isLowerVarName:
  mov rax, 1313
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L28:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Frontend_x46_Name_x46_isLowerName
  test rax, rax
  je .L29
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_Loc_x46_containsDot
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46_not
  .L29:
  mov rax, 0
  .L30:
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
