.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 0
  .ascii ""
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 2
  jne .L1
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rax, [rbp-40]
  jmp .L2
  .L1:
  cmp rbx, 1
  jne .L3
  .L1x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rax, [rbp-72]
  jmp .L4
  .L3:
  test rbx, rbx
  jne .L5
  .L3x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rax, [rbp-96]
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
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefType
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefType:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L7:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 2
  jne .L8
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rax, [rbp-48]
  jmp .L9
  .L8:
  cmp rbx, 1
  jne .L10
  .L8x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rax, [rbp-80]
  jmp .L11
  .L10:
  test rbx, rbx
  jne .L12
  .L10x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rax, [rbp-104]
  jmp .L13
  .L12:
  call rt_trap_impossible
  .L13:
  .L11:
  .L9:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefBody
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefBody:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L14:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 2
  jne .L15
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L16
  .L15:
  cmp rbx, 1
  jne .L17
  .L15x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L18
  .L17:
  test rbx, rbx
  jne .L19
  .L17x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rax, [rbp-128]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L20
  .L19:
  call rt_trap_impossible
  .L20:
  .L18:
  .L16:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefHasBody
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefHasBody:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L21:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 2
  jne .L22
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rax, 1
  jmp .L23
  .L22:
  cmp rbx, 1
  jne .L24
  .L22x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rax, 0
  jmp .L25
  .L24:
  test rbx, rbx
  jne .L26
  .L24x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rax, 1
  jmp .L27
  .L26:
  call rt_trap_impossible
  .L27:
  .L25:
  .L23:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefExtern
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefExtern:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L28:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 2
  jne .L29
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L30
  .L29:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L30:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefSpan
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefSpan:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L31:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 2
  jne .L32
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  jmp .L33
  .L32:
  cmp rbx, 1
  jne .L34
  .L32x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  jmp .L35
  .L34:
  test rbx, rbx
  jne .L36
  .L34x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  jmp .L37
  .L36:
  call rt_trap_impossible
  .L37:
  .L35:
  .L33:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_flattenTaggedApp
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_flattenTaggedApp:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L38:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 2
  jne .L39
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
  jmp .L40
  .L39:
  cmp qword ptr [rbp-32], 6
  jne .L41
  .L39x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov qword ptr [rbp-96], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_flattenTaggedApp
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L43
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L44
  .L43:
  cmp qword ptr [rbp-136], 1
  jne .L45
  .L43x:
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rsi, rax
  mov qword ptr [rbp-256], 0
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-288], 0
  jmp .L46
  .L45:
  call rt_trap_impossible
  .L46:
  .L44:
  jmp .L42
  .L41:
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  .L42:
  .L40:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_instFamilyOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_instFamilyOf:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L47:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+40]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_flattenTaggedApp
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L48
  lea rax, [rip + .Llit_0]
  jmp .L49
  .L48:
  cmp qword ptr [rbp-56], 1
  jne .L50
  .L48x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rax, [rbp-80]
  jmp .L51
  .L50:
  call rt_trap_impossible
  .L51:
  .L49:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_instStoreEmpty
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_instStoreEmpty:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  call rt_alloc16
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-24], rdx
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-72]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_instStorePush
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_instStorePush:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L52:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_instFamilyOf
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-40], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, [rbp-56]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L53
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  jmp .L54
  .L53:
  cmp qword ptr [rbp-88], 0
  jne .L55
  .L53x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L56
  .L55:
  call rt_trap_impossible
  .L56:
  .L54:
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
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
  mov rax, rdx
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-176], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-184], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-216], rax
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-232], rdx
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
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-192]
  mov rdx, [rbp-200]
  mov rcx, [rbp-256]
  mov r8, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_csEmpty
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_csEmpty:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Base_x46_Container_x46_Queue_x46_empty]
  mov qword ptr [rbp-16], rax
  mov rax, 0
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-64], rax
  mov rax, 0
  sub rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, 0
  sub rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, 0
  mov qword ptr [rbp-88], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-96]
  mov qword ptr [rdx], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutNext
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutNext:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L57:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 192
  call rt_alloc_fast
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+48]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+64]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+72]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+80]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+88]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+96]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+104]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+112]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+120]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+128]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+136]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+144]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+152]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+160]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+168]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+176]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+184]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutClausesTbl
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutClausesTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L58:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 192
  call rt_alloc_fast
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+48]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+64]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+72]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+80]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+88]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+96]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+104]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+112]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+128]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+136]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+144]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+152]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+160]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+168]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+176]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+184]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDefs
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDefs:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L59:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rdx, [rbp-24]
  mov rax, [rdx+80]
  mov rdx, [rbp-24]
  mov rax, [rdx+88]
  mov rdx, [rbp-24]
  mov rax, [rdx+96]
  mov rdx, [rbp-24]
  mov rax, [rdx+104]
  mov rdx, [rbp-24]
  mov rax, [rdx+112]
  mov rdx, [rbp-24]
  mov rax, [rdx+120]
  mov rdx, [rbp-24]
  mov rax, [rdx+128]
  mov rdx, [rbp-24]
  mov rax, [rdx+136]
  mov rdx, [rbp-24]
  mov rax, [rdx+144]
  mov rdx, [rbp-24]
  mov rax, [rdx+152]
  mov rdx, [rbp-24]
  mov rax, [rdx+160]
  mov rdx, [rbp-24]
  mov rax, [rdx+168]
  mov rdx, [rbp-24]
  mov rax, [rdx+176]
  mov rdx, [rbp-24]
  mov rax, [rdx+184]
  mov rax, [rbp-48]
  mov qword ptr [rbp-224], rax
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_reverseOnto
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutGlobalsTbl
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutGlobalsTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L60:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 192
  call rt_alloc_fast
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+48]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+64]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+72]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+80]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+96]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+104]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+112]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+120]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+128]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+136]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+144]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+152]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+160]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+168]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+176]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+184]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSetGlobalsComplete
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSetGlobalsComplete:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L61:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 192
  call rt_alloc_fast
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+48]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+64]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+72]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+80]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+88]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+96]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+104]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+120]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+128]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+136]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+144]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+152]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+160]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+168]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+176]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+184]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecInstList
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecInstList:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L62:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rdx, [rbp-24]
  mov rax, [rdx+80]
  mov rdx, [rbp-24]
  mov rax, [rdx+88]
  mov rdx, [rbp-24]
  mov rax, [rdx+96]
  mov rdx, [rbp-24]
  mov rax, [rdx+104]
  mov rdx, [rbp-24]
  mov rax, [rdx+112]
  mov rdx, [rbp-24]
  mov rax, [rdx+120]
  mov rdx, [rbp-24]
  mov rax, [rdx+128]
  mov rdx, [rbp-24]
  mov rax, [rdx+136]
  mov rdx, [rbp-24]
  mov rax, [rdx+144]
  mov rdx, [rbp-24]
  mov rax, [rdx+152]
  mov rdx, [rbp-24]
  mov rax, [rdx+160]
  mov rdx, [rbp-24]
  mov rax, [rdx+168]
  mov rdx, [rbp-24]
  mov rax, [rdx+176]
  mov rdx, [rbp-24]
  mov rax, [rdx+184]
  mov rax, [rbp-88]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecInstsFamily
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecInstsFamily:
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L63:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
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
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+64]
  mov rdx, [rbp-32]
  mov rax, [rdx+72]
  mov rdx, [rbp-32]
  mov rax, [rdx+80]
  mov rdx, [rbp-32]
  mov rax, [rdx+88]
  mov rdx, [rbp-32]
  mov rax, [rdx+96]
  mov rdx, [rbp-32]
  mov rax, [rdx+104]
  mov rdx, [rbp-32]
  mov rax, [rdx+112]
  mov rdx, [rbp-32]
  mov rax, [rdx+120]
  mov rdx, [rbp-32]
  mov rax, [rdx+128]
  mov rdx, [rbp-32]
  mov rax, [rdx+136]
  mov rdx, [rbp-32]
  mov rax, [rdx+144]
  mov rdx, [rbp-32]
  mov rax, [rdx+152]
  mov rdx, [rbp-32]
  mov rax, [rdx+160]
  mov rdx, [rbp-32]
  mov rax, [rdx+168]
  mov rdx, [rbp-32]
  mov rax, [rdx+176]
  mov rdx, [rbp-32]
  mov rax, [rdx+184]
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-232], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-232]
  mov rsi, [rbp-240]
  mov rdx, [rbp-248]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_lookup
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  cmp qword ptr [rbp-280], 1
  jne .L64
  mov rdx, [rbp-272]
  mov rax, [rdx+8]
  jmp .L65
  .L64:
  cmp qword ptr [rbp-280], 0
  jne .L66
  .L64x:
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L67
  .L66:
  call rt_trap_impossible
  .L67:
  .L65:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_bucketCount
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_bucketCount:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  .L68:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L69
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
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  mov qword ptr [rbp-80], 0
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-88], rax
  mov rdi, rax
  mov qword ptr [rbp-88], 0
  call rt_nat_from_int
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_bucketCount
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L69:
  cmp qword ptr [rbp-32], 0
  jne .L71
  .L69x:
  mov rax, 0
  jmp .L72
  .L71:
  call rt_trap_impossible
  .L72:
  .L70:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_instNamesEq
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_instNamesEq:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L73:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L74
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
  jne .L76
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
  call rt_str_eq
  test rax, rax
  je .L78
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-24], rax
  jmp .L73
  .L78:
  mov rax, 0
  .L79:
  jmp .L77
  .L76:
  cmp qword ptr [rbp-72], 0
  jne .L80
  .L76x:
  mov rax, 0
  jmp .L81
  .L80:
  call rt_trap_impossible
  .L81:
  .L77:
  jmp .L75
  .L74:
  cmp qword ptr [rbp-40], 0
  jne .L82
  .L74x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L84
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov rax, 0
  jmp .L85
  .L84:
  cmp qword ptr [rbp-104], 0
  jne .L86
  .L84x:
  mov rax, 1
  jmp .L87
  .L86:
  call rt_trap_impossible
  .L87:
  .L85:
  jmp .L83
  .L82:
  call rt_trap_impossible
  .L83:
  .L75:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_hasInstKey
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_hasInstKey:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L88:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L89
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
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L91
  mov rax, 1
  jmp .L92
  .L91:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L88
  .L92:
  jmp .L90
  .L89:
  cmp qword ptr [rbp-40], 0
  jne .L93
  .L89x:
  mov rax, 0
  jmp .L94
  .L93:
  call rt_trap_impossible
  .L94:
  .L90:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_hasInstSym
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_hasInstSym:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L95:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L96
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
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L98
  mov rax, 1
  jmp .L99
  .L98:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L95
  .L99:
  jmp .L97
  .L96:
  cmp qword ptr [rbp-40], 0
  jne .L100
  .L96x:
  mov rax, 0
  jmp .L101
  .L100:
  call rt_trap_impossible
  .L101:
  .L97:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecEmpty
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecEmpty:
  push rbp
  mov rbp, rsp
  sub rsp, 528
  mov qword ptr [rbp-8], 0
  mov rax, 0
  mov qword ptr [rbp-16], rax
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-32], rdx
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-64], rdx
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-72], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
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
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-120], rdx
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-136], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_instStoreEmpty]
  mov qword ptr [rbp-144], rax
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-160], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_csEmpty]
  mov qword ptr [rbp-168], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-176], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-184], rax
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-184]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-208], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-216], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-224], rax
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-224]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-248], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov qword ptr [rbp-256], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov qword ptr [rbp-264], rax
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-256]
  mov rsi, [rbp-264]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-288], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov qword ptr [rbp-296], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov qword ptr [rbp-304], rax
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-296]
  mov rsi, [rbp-304]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-328], rax
  mov rax, 0
  mov qword ptr [rbp-336], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-344], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-352], rax
  call rt_alloc16
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-344]
  mov rsi, [rbp-352]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-376], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-384], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-392], rax
  call rt_alloc16
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-384]
  mov rsi, [rbp-392]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-416], rax
  call rt_alloc16
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-432], rdx
  mov rax, 0
  mov qword ptr [rbp-440], rax
  call rt_alloc16
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-456], rdx
  call rt_alloc16
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-472], rdx
  call rt_alloc16
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-488], rdx
  call rt_alloc16
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-504], rdx
  call rt_alloc16
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-520], rdx
  mov rdi, 192
  call rt_alloc_fast
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-16]
  mov rdx, [rbp-528]
  mov qword ptr [rdx], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+48], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+56], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+64], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+72], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+80], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+88], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+96], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+104], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+112], rax
  mov rax, [rbp-376]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+120], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+128], rax
  mov rax, [rbp-432]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+136], rax
  mov rax, [rbp-440]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+144], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+152], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+160], rax
  mov rax, [rbp-488]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+168], rax
  mov rax, [rbp-504]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+176], rax
  mov rax, [rbp-520]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+184], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_prefixUntilId
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_prefixUntilId:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L102:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L103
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
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  cmp rax, [rbp-16]
  jne .L105
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L106
  .L105:
  mov rax, [rbp-72]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_prefixUntilId
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L106:
  jmp .L104
  .L103:
  cmp qword ptr [rbp-40], 0
  jne .L107
  .L103x:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  jmp .L108
  .L107:
  call rt_trap_impossible
  .L108:
  .L104:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_explicitPiArity
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_explicitPiArity:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rdi
  .L109:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 4
  jne .L110
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-48]
  test rax, rax
  je .L112
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rax
  jmp .L109
  .L112:
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov qword ptr [rbp-72], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_explicitPiArity
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_add
  .L110:
  mov rax, 0
  .L111:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_anyNonVarArg
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_anyNonVarArg:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L114:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L115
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
  jne .L117
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L114
  .L117:
  mov rax, 1
  .L118:
  jmp .L116
  .L115:
  cmp qword ptr [rbp-32], 0
  jne .L119
  .L115x:
  mov rax, 0
  jmp .L120
  .L119:
  call rt_trap_impossible
  .L120:
  .L116:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutMetaSpans
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutMetaSpans:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L121:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 192
  call rt_alloc_fast
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+48]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+64]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+72]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+80]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+88]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+96]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+104]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+112]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+120]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+128]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+136]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+144]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+160]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+168]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+176]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+184]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutUseSpans
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutUseSpans:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L122:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 192
  call rt_alloc_fast
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+48]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+64]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+72]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+80]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+88]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+96]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+104]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+112]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+120]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+128]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+136]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+144]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+152]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+168]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+176]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+184]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxDepth
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxDepth:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L123:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxBind
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxBind:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L124:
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
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-96], rax
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-112], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-128], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-144], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-176], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-200], rdx
  mov rax, [rbp-144]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-232], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-72]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-280], rdx
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxBindValue
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxBindValue:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L125:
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
  mov rdx, [rbp-40]
  mov rbx, [rdx+24]
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov qword ptr [rbp-96], rbx
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-112], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rbx
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-128], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-144], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  mov rdi, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteFuelBound]
  mov rsi, rbx
  mov rdx, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_quoteFuel
  mov qword ptr [rbp-160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-176], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-200], rdx
  mov rax, [rbp-144]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-232], rdx
  mov rax, [rbp-64]
  mov qword ptr [rbp-240], rax
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-280], rdx
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxLookupAt
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxLookupAt:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov rbx, rdx
  .L126:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L127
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
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-16]
  call rt_str_eq
  test rax, rax
  je .L129
  mov rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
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
  jmp .L130
  .L129:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-24], rax
  add rbx, 1
  jmp .L126
  .L130:
  jmp .L128
  .L127:
  cmp qword ptr [rbp-48], 0
  jne .L131
  .L127x:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L132
  .L131:
  call rt_trap_impossible
  .L132:
  .L128:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxLookup
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxLookup:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L133:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxLookupAt
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxEnvAt
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxEnvAt:
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L134:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L135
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
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov r11, [rbp-24]
  sub rax, r11
  sub rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-120], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rsi, [rbp-168]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxEnvAt
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L136
  .L135:
  cmp qword ptr [rbp-48], 0
  jne .L137
  .L135x:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-200], 0
  jmp .L138
  .L137:
  call rt_trap_impossible
  .L138:
  .L136:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxEnv
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxEnv:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L139:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineLookup
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineLookup:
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
  .L140:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L141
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
  mov rax, [rbp-72]
  cmp rax, rbx
  jne .L143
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
  jmp .L144
  .L143:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L140
  .L144:
  jmp .L142
  .L141:
  cmp qword ptr [rbp-40], 0
  jne .L145
  .L141x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-104], 0
  jmp .L146
  .L145:
  call rt_trap_impossible
  .L146:
  .L142:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineAlt
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineAlt:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineAlt
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineValue
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineValue:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 1088
  mov qword ptr [rbp-8], 0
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
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov r12, rsi
  mov qword ptr [rbp-32], rdx
  .L147:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L148
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L149
  .L148:
  test r12, r12
  jg .L150
  .L148x:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L151
  .L150:
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 3
  jne .L152
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L154
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineValue_3]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-120]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L156
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-136]
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov r11, [rdi]
  call r11
  jmp .L157
  .L156:
  mov rax, [rbp-136]
  push rax
  mov rax, [rbp-128]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-120]
  call rt_apply
  add rsp, 16
  .L157:
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rsi, rax
  mov qword ptr [rbp-152], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineLookup
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L158
  mov rdx, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-192], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rsi, [rbp-200]
  mov rdx, rax
  mov qword ptr [rbp-208], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineValue
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_applySpine
  .L158:
  cmp qword ptr [rbp-176], 0
  jne .L160
  .L158x:
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-248], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-272], 0
  jmp .L161
  .L160:
  call rt_trap_impossible
  .L161:
  .L159:
  jmp .L155
  .L154:
  cmp qword ptr [rbp-88], 1
  jne .L162
  .L154x:
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rbp-296], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineValue_3]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-312], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-304]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L164
  mov rsi, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov rdi, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov r11, [rdi]
  call r11
  jmp .L165
  .L164:
  mov rax, [rbp-320]
  push rax
  mov rax, [rbp-312]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-304]
  call rt_apply
  add rsp, 16
  .L165:
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rsi, rax
  mov qword ptr [rbp-336], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-368], 0
  jmp .L163
  .L162:
  call rt_trap_impossible
  .L163:
  .L155:
  jmp .L153
  .L152:
  cmp rbx, 6
  jne .L166
  .L152x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-376], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rbp-392], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineValue_3]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-408], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-400]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L168
  mov rsi, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rdx, [rbp-416]
  mov rdi, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov r11, [rdi]
  call r11
  jmp .L169
  .L168:
  mov rax, [rbp-416]
  push rax
  mov rax, [rbp-408]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-400]
  call rt_apply
  add rsp, 16
  .L169:
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rsi, rax
  mov qword ptr [rbp-432], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-448], 0
  jmp .L167
  .L166:
  cmp rbx, 5
  jne .L170
  .L166x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-472], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rsi, [rbp-480]
  mov rdx, rax
  mov qword ptr [rbp-488], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineValue
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-504], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rsi, [rbp-512]
  mov rdx, rax
  mov qword ptr [rbp-520], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineValue
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-536], 0
  jmp .L171
  .L170:
  cmp rbx, 7
  jne .L172
  .L170x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-544], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-552], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-560], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rsi, [rbp-568]
  mov rdx, rax
  mov qword ptr [rbp-576], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineValue
  mov qword ptr [rbp-584], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineAlt_3]
  mov qword ptr [rbp-592], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-600], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-592]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L174
  mov rsi, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-608]
  mov rdi, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov r11, [rdi]
  call r11
  jmp .L175
  .L174:
  mov rax, [rbp-608]
  push rax
  mov rax, [rbp-600]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-592]
  call rt_apply
  add rsp, 16
  .L175:
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov rsi, rax
  mov qword ptr [rbp-624], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rdx, [rbp-640]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-640], 0
  jmp .L173
  .L172:
  cmp rbx, 8
  jne .L176
  .L172x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-648], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-656], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov qword ptr [rbp-664], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov qword ptr [rbp-672], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+40]
  mov qword ptr [rbp-680], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-688], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-704], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-720], rax
  mov rdi, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rsi, [rbp-712]
  mov rdx, rax
  mov qword ptr [rbp-720], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineValue
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-744], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-752], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-760], rax
  sub rsp, 8
  mov rax, [rbp-760]
  push rax
  mov rdi, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov rsi, [rbp-696]
  mov rdx, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rcx, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov r8, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov r9, [rbp-752]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineProj
  add rsp, 16
  jmp .L177
  .L176:
  cmp rbx, 12
  jne .L178
  .L176x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-768], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov qword ptr [rbp-776], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-792], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-808], rax
  mov rdi, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rsi, [rbp-800]
  mov rdx, rax
  mov qword ptr [rbp-808], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineValue
  mov qword ptr [rbp-816], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-824], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-832], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rsi, [rbp-832]
  mov rdx, rax
  mov qword ptr [rbp-840], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineValue
  mov qword ptr [rbp-848], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-856], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov qword ptr [rbp-872], rax
  mov rdi, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rsi, [rbp-864]
  mov rdx, rax
  mov qword ptr [rbp-872], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineValue
  mov qword ptr [rbp-880], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-816]
  mov qword ptr [rbp-816], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov rdx, [rbp-888]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-888], 0
  jmp .L179
  .L178:
  cmp rbx, 4
  jne .L180
  .L178x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-896], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-904], rax
  mov rax, [rbp-896]
  mov qword ptr [rbp-912], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineValue_3]
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-928], rax
  mov rax, r12
  sub rax, 1
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-920]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L182
  mov rsi, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rdx, [rbp-936]
  mov rdi, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov r11, [rdi]
  call r11
  jmp .L183
  .L182:
  mov rax, [rbp-936]
  push rax
  mov rax, [rbp-928]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-920]
  call rt_apply
  add rsp, 16
  .L183:
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov qword ptr [rbp-952], rax
  mov rdi, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rsi, rax
  mov qword ptr [rbp-952], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-960], rax
  call rt_alloc32
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-912]
  mov rdx, [rbp-968]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov rdx, [rbp-968]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-968], 0
  jmp .L181
  .L180:
  test rbx, rbx
  jne .L184
  .L180x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L185
  .L184:
  cmp rbx, 1
  jne .L186
  .L184x:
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
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L187
  .L186:
  cmp rbx, 2
  jne .L188
  .L186x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+24]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L189
  .L188:
  cmp rbx, 9
  jne .L190
  .L188x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L191
  .L190:
  cmp rbx, 14
  jne .L192
  .L190x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L193
  .L192:
  cmp rbx, 10
  jne .L194
  .L192x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L195
  .L194:
  cmp rbx, 11
  jne .L196
  .L194x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L197
  .L196:
  cmp rbx, 13
  jne .L198
  .L196x:
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L199
  .L198:
  call rt_trap_impossible
  .L199:
  .L197:
  .L195:
  .L193:
  .L191:
  .L189:
  .L187:
  .L185:
  .L181:
  .L179:
  .L177:
  .L173:
  .L171:
  .L167:
  .L153:
  .L151:
  .L149:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineAlt
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineAlt:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L200:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineValue_3]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-112]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L201
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, [rbp-128]
  mov rdi, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov r11, [rdi]
  call r11
  jmp .L202
  .L201:
  mov rax, [rbp-128]
  push rax
  mov rax, [rbp-120]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-112]
  call rt_apply
  add rsp, 16
  .L202:
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov qword ptr [rbp-144], 0
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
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
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineProj
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineProj:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov rbx, r9
  mov rax, [rbp+32]
  mov qword ptr [rbp-64], rax
  .L203:
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 6
  jne .L204
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdi, rbx
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_argAt
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-112], rax
  cmp qword ptr [rbp-112], 1
  jne .L206
  mov rdx, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-24]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineValue
  .L206:
  cmp qword ptr [rbp-112], 0
  jne .L208
  .L206x:
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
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
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-168], rax
  mov qword ptr [rbp-176], rbx
  mov rax, [rbp-64]
  mov qword ptr [rbp-184], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-192]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-192]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov qword ptr [rbp-192], 0
  jmp .L209
  .L208:
  call rt_trap_impossible
  .L209:
  .L207:
  jmp .L205
  .L204:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-216], rax
  mov qword ptr [rbp-224], rbx
  mov rax, [rbp-64]
  mov qword ptr [rbp-232], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+24], rax
  mov rax, rbx
  mov rdx, [rbp-240]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  .L205:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxRefine
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctxRefine:
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L210:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdi, [rbp-56]
  mov rsi, [rbp-24]
  call vuna_Base_x46_Data_x46_List_x46_append
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-80]
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L211
  mov rax, [rbp-48]
  jmp .L212
  .L211:
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineValue_3]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-144], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_defaultFuel]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-136]
  mov rax, [rax+8]
  cmp rax, 2
  jne .L213
  mov rsi, [rbp-144]
  mov rdx, [rbp-152]
  mov rdi, [rbp-136]
  mov r11, [rdi]
  call r11
  jmp .L214
  .L213:
  mov rax, [rbp-152]
  push rax
  mov rax, [rbp-144]
  push rax
  mov rdx, rsp
  mov rsi, 2
  mov rdi, [rbp-136]
  call rt_apply
  add rsp, 16
  .L214:
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  .L212:
  mov qword ptr [rbp-176], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_evalCtx
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_evalCtx:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L215:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_varTypeValue
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_varTypeValue:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L216:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-72], rdx
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_mapTermScoped
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_eval
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_emptyCtx
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_emptyCtx:
  push rbp
  mov rbp, rsp
  sub rsp, 96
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
  mov rax, 0
  mov qword ptr [rbp-64], rax
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-80], rdx
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_errAt
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_errAt:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L217:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_rawAt
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutDefTbl
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutDefTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L218:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 192
  call rt_alloc_fast
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+48]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+64]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+72]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+88]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+96]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+104]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+112]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+120]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+128]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+136]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+144]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+152]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+160]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+168]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+176]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+184]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorName:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L219:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorFamily
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorFamily:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L220:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorTelescope
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorTelescope:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L221:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rax, [rbp-48]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorType
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorType:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L222:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rax, [rbp-56]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_anyCtorIndexed
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_anyCtorIndexed:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  .L223:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L224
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
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  mov rdx, [rbp-56]
  mov rax, [rdx+24]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+32]
  mov rax, [rbp-88]
  mov qword ptr [rbp-104], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Core_x46_Term_x46_resultSpine
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_anyNonVarArg
  test rax, rax
  je .L226
  mov rax, 1
  jmp .L227
  .L226:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L223
  .L227:
  jmp .L225
  .L224:
  cmp qword ptr [rbp-32], 0
  jne .L228
  .L224x:
  mov rax, 0
  jmp .L229
  .L228:
  call rt_trap_impossible
  .L229:
  .L225:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtFieldName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtFieldName:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L230:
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
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataName:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L231:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_memDataNameIn
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_memDataNameIn:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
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
  .L232:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L233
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
  je .L235
  mov rax, 1
  jmp .L236
  .L235:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L232
  .L236:
  jmp .L234
  .L233:
  cmp qword ptr [rbp-40], 0
  jne .L237
  .L233x:
  mov rax, 0
  jmp .L238
  .L237:
  call rt_trap_impossible
  .L238:
  .L234:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataCtors
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataCtors:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L239:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rax, [rbp-48]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctorFamilyEntryOf_lam241
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctorFamilyEntryOf_lam241:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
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
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov rax, [rdx+16]
  mov rdx, [rbp-80]
  mov rax, [rdx+24]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-80]
  mov rax, [rdx+32]
  mov rax, [rbp-112]
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_explicitPiArity
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctorFamilyEntryOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctorFamilyEntryOf:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L240:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
  mov rdx, [rbp-112]
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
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
  mov rax, [rbp-136]
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_anyCtorIndexed
  xor rax, 1
  mov qword ptr [rbp-200], rax
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctorFamilyEntryOf_lam241_1]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov rdx, [rbp-216]
  mov rax, [rdx+16]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-216]
  mov rax, [rdx+24]
  mov rdx, [rbp-216]
  mov rax, [rdx+32]
  mov rdx, [rbp-216]
  mov rax, [rdx+40]
  mov rdx, [rbp-216]
  mov rax, [rdx+48]
  mov rdx, [rbp-216]
  mov rax, [rdx+56]
  mov rdx, [rbp-216]
  mov rax, [rdx+64]
  mov rax, [rbp-240]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-208]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-312]
  mov qword ptr [rdx], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-320], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-328]
  mov qword ptr [rdx], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dataCtorPairs_lam243
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dataCtorPairs_lam243:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-56], 0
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
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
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
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dataCtorPairs
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dataCtorPairs:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L242:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dataCtorPairs_lam243_1]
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
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov rdx, [rbp-32]
  mov rax, [rdx+48]
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov rdx, [rbp-32]
  mov rax, [rdx+64]
  mov rax, [rbp-56]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dataCtorPairs
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dataCtorPairs:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dataCtorPairs
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctorTblOfDatas
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctorTblOfDatas:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L244:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-24], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dataCtorPairs_1]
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
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-80], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-88], rax
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_fromList
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, [rbp-72]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_insertAll
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataKind
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataKind:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L245:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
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
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rax, [rbp-56]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataLinear
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataLinear:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L246:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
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
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rax, [rbp-72]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataFields
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataFields:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L247:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rax, [rbp-88]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataIsRecord
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataIsRecord:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L248:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtClassName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtClassName:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L249:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtInstName
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtInstName:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L250:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtInstSym
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtInstSym:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L251:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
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
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_allBucketsMatch_lam255
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_allBucketsMatch_lam255:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-48], 0
  mov rax, [rdi+16]
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rsi
  mov rdi, rsi
  mov qword ptr [rbp-24], 0
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_instFamilyOf
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_allBucketsMatch
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_allBucketsMatch:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L252:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L253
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
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtInstSym_1]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-104], rax
  lea rax, [rip + vuna_static_vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtInstSym_1]
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  lea rax, [rip + vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_allBucketsMatch_lam255]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-128], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_filter
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_map
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_instNamesEq
  test rax, rax
  je .L256
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L252
  .L256:
  mov rax, 0
  .L257:
  jmp .L254
  .L253:
  cmp qword ptr [rbp-40], 0
  jne .L258
  .L253x:
  mov rax, 1
  jmp .L259
  .L258:
  call rt_trap_impossible
  .L259:
  .L254:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecInstsAudit
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecInstsAudit:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L260:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rdx, [rbp-24]
  mov rax, [rdx+80]
  mov rdx, [rbp-24]
  mov rax, [rdx+88]
  mov rdx, [rbp-24]
  mov rax, [rdx+96]
  mov rdx, [rbp-24]
  mov rax, [rdx+104]
  mov rdx, [rbp-24]
  mov rax, [rdx+112]
  mov rdx, [rbp-24]
  mov rax, [rdx+120]
  mov rdx, [rbp-24]
  mov rax, [rdx+128]
  mov rdx, [rbp-24]
  mov rax, [rdx+136]
  mov rdx, [rbp-24]
  mov rax, [rdx+144]
  mov rdx, [rbp-24]
  mov rax, [rdx+152]
  mov rdx, [rbp-24]
  mov rax, [rdx+160]
  mov rdx, [rbp-24]
  mov rax, [rdx+168]
  mov rdx, [rbp-24]
  mov rax, [rdx+176]
  mov rdx, [rbp-24]
  mov rax, [rdx+184]
  mov rax, [rbp-88]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  mov rdi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_toList
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-240]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_bucketCount
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-256]
  call vuna_Base_x46_Data_x46_List_x46_lengthInt
  mov qword ptr [rbp-272], rax
  mov rdi, rax
  call rt_nat_from_int
  mov qword ptr [rbp-280], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-264]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L261
  mov rdi, [rbp-256]
  mov rsi, [rbp-240]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_allBucketsMatch
  .L261:
  mov rax, 0
  .L262:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtInstKey
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtInstKey:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L263:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rax, [rbp-48]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecNext
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecNext:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L264:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rdx, [rbp-24]
  mov rax, [rdx+80]
  mov rdx, [rbp-24]
  mov rax, [rdx+88]
  mov rdx, [rbp-24]
  mov rax, [rdx+96]
  mov rdx, [rbp-24]
  mov rax, [rdx+104]
  mov rdx, [rbp-24]
  mov rax, [rdx+112]
  mov rdx, [rbp-24]
  mov rax, [rdx+120]
  mov rdx, [rbp-24]
  mov rax, [rdx+128]
  mov rdx, [rbp-24]
  mov rax, [rdx+136]
  mov rdx, [rbp-24]
  mov rax, [rdx+144]
  mov rdx, [rbp-24]
  mov rax, [rdx+152]
  mov rdx, [rbp-24]
  mov rax, [rdx+160]
  mov rdx, [rbp-24]
  mov rax, [rdx+168]
  mov rdx, [rbp-24]
  mov rax, [rdx+176]
  mov rdx, [rbp-24]
  mov rax, [rdx+184]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSols
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSols:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L265:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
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
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rdx, [rbp-24]
  mov rax, [rdx+80]
  mov rdx, [rbp-24]
  mov rax, [rdx+88]
  mov rdx, [rbp-24]
  mov rax, [rdx+96]
  mov rdx, [rbp-24]
  mov rax, [rdx+104]
  mov rdx, [rbp-24]
  mov rax, [rdx+112]
  mov rdx, [rbp-24]
  mov rax, [rdx+120]
  mov rdx, [rbp-24]
  mov rax, [rdx+128]
  mov rdx, [rbp-24]
  mov rax, [rdx+136]
  mov rdx, [rbp-24]
  mov rax, [rdx+144]
  mov rdx, [rbp-24]
  mov rax, [rdx+152]
  mov rdx, [rbp-24]
  mov rax, [rdx+160]
  mov rdx, [rbp-24]
  mov rax, [rdx+168]
  mov rdx, [rbp-24]
  mov rax, [rdx+176]
  mov rdx, [rbp-24]
  mov rax, [rdx+184]
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDatas
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDatas:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L266:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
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
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rdx, [rbp-24]
  mov rax, [rdx+80]
  mov rdx, [rbp-24]
  mov rax, [rdx+88]
  mov rdx, [rbp-24]
  mov rax, [rdx+96]
  mov rdx, [rbp-24]
  mov rax, [rdx+104]
  mov rdx, [rbp-24]
  mov rax, [rdx+112]
  mov rdx, [rbp-24]
  mov rax, [rdx+120]
  mov rdx, [rbp-24]
  mov rax, [rdx+128]
  mov rdx, [rbp-24]
  mov rax, [rdx+136]
  mov rdx, [rbp-24]
  mov rax, [rdx+144]
  mov rdx, [rbp-24]
  mov rax, [rdx+152]
  mov rdx, [rbp-24]
  mov rax, [rdx+160]
  mov rdx, [rbp-24]
  mov rax, [rdx+168]
  mov rdx, [rbp-24]
  mov rax, [rdx+176]
  mov rdx, [rbp-24]
  mov rax, [rdx+184]
  mov rax, [rbp-56]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecGoals
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecGoals:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L267:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rdx, [rbp-24]
  mov rax, [rdx+80]
  mov rdx, [rbp-24]
  mov rax, [rdx+88]
  mov rdx, [rbp-24]
  mov rax, [rdx+96]
  mov rdx, [rbp-24]
  mov rax, [rdx+104]
  mov rdx, [rbp-24]
  mov rax, [rdx+112]
  mov rdx, [rbp-24]
  mov rax, [rdx+120]
  mov rdx, [rbp-24]
  mov rax, [rdx+128]
  mov rdx, [rbp-24]
  mov rax, [rdx+136]
  mov rdx, [rbp-24]
  mov rax, [rdx+144]
  mov rdx, [rbp-24]
  mov rax, [rdx+152]
  mov rdx, [rbp-24]
  mov rax, [rdx+160]
  mov rdx, [rbp-24]
  mov rax, [rdx+168]
  mov rdx, [rbp-24]
  mov rax, [rdx+176]
  mov rdx, [rbp-24]
  mov rax, [rdx+184]
  mov rax, [rbp-80]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddGoal
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddGoal:
  push rbp
  mov rbp, rsp
  sub rsp, 480
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L268:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 192
  call rt_alloc_fast
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov rdx, [rbp-96]
  mov rax, [rdx+16]
  mov rdx, [rbp-96]
  mov rax, [rdx+24]
  mov rdx, [rbp-96]
  mov rax, [rdx+32]
  mov rdx, [rbp-96]
  mov rax, [rdx+40]
  mov rdx, [rbp-96]
  mov rax, [rdx+48]
  mov qword ptr [rbp-152], rax
  mov rdx, [rbp-96]
  mov rax, [rdx+56]
  mov rdx, [rbp-96]
  mov rax, [rdx+64]
  mov rdx, [rbp-96]
  mov rax, [rdx+72]
  mov rdx, [rbp-96]
  mov rax, [rdx+80]
  mov rdx, [rbp-96]
  mov rax, [rdx+88]
  mov rdx, [rbp-96]
  mov rax, [rdx+96]
  mov rdx, [rbp-96]
  mov rax, [rdx+104]
  mov rdx, [rbp-96]
  mov rax, [rdx+112]
  mov rdx, [rbp-96]
  mov rax, [rdx+120]
  mov rdx, [rbp-96]
  mov rax, [rdx+128]
  mov rdx, [rbp-96]
  mov rax, [rdx+136]
  mov rdx, [rbp-96]
  mov rax, [rdx+144]
  mov rdx, [rbp-96]
  mov rax, [rdx+152]
  mov rdx, [rbp-96]
  mov rax, [rdx+160]
  mov rdx, [rbp-96]
  mov rax, [rdx+168]
  mov rdx, [rbp-96]
  mov rax, [rdx+176]
  mov rdx, [rbp-96]
  mov rax, [rdx+184]
  mov rax, [rbp-152]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-304], rax
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-320], rdx
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-296]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov rdx, [rbp-40]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+64]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+72]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+80]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+88]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+96]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+104]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+112]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+120]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+128]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+136]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+144]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+152]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+160]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+168]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+176]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+184]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddInst
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddInst:
  push rbp
  mov rbp, rsp
  sub rsp, 688
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L269:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rdx, [rbp-48]
  mov rax, [rdx+16]
  mov rdx, [rbp-48]
  mov rax, [rdx+24]
  mov rdx, [rbp-48]
  mov rax, [rdx+32]
  mov rdx, [rbp-48]
  mov rax, [rdx+40]
  mov rdx, [rbp-48]
  mov rax, [rdx+48]
  mov rdx, [rbp-48]
  mov rax, [rdx+56]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-48]
  mov rax, [rdx+64]
  mov rdx, [rbp-48]
  mov rax, [rdx+72]
  mov rdx, [rbp-48]
  mov rax, [rdx+80]
  mov rdx, [rbp-48]
  mov rax, [rdx+88]
  mov rdx, [rbp-48]
  mov rax, [rdx+96]
  mov rdx, [rbp-48]
  mov rax, [rdx+104]
  mov rdx, [rbp-48]
  mov rax, [rdx+112]
  mov rdx, [rbp-48]
  mov rax, [rdx+120]
  mov rdx, [rbp-48]
  mov rax, [rdx+128]
  mov rdx, [rbp-48]
  mov rax, [rdx+136]
  mov rdx, [rbp-48]
  mov rax, [rdx+144]
  mov rdx, [rbp-48]
  mov rax, [rdx+152]
  mov rdx, [rbp-48]
  mov rax, [rdx+160]
  mov rdx, [rbp-48]
  mov rax, [rdx+168]
  mov rdx, [rbp-48]
  mov rax, [rdx+176]
  mov rdx, [rbp-48]
  mov rax, [rdx+184]
  mov rax, [rbp-112]
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_hasInstKey
  test rax, rax
  je .L270
  mov rax, [rbp-16]
  jmp .L271
  .L270:
  mov rax, [rbp-16]
  mov qword ptr [rbp-264], rax
  mov rdi, 192
  call rt_alloc_fast
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-264]
  mov rax, [rdx]
  mov rdx, [rbp-272]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-264]
  mov rax, [rdx+8]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-264]
  mov rax, [rdx+16]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-264]
  mov rax, [rdx+24]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-264]
  mov rax, [rdx+32]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-264]
  mov rax, [rdx+40]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-264]
  mov rax, [rdx+48]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-16]
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-336]
  mov rax, [rdx+8]
  mov rdx, [rbp-336]
  mov rax, [rdx+16]
  mov rdx, [rbp-336]
  mov rax, [rdx+24]
  mov rdx, [rbp-336]
  mov rax, [rdx+32]
  mov rdx, [rbp-336]
  mov rax, [rdx+40]
  mov rdx, [rbp-336]
  mov rax, [rdx+48]
  mov rdx, [rbp-336]
  mov rax, [rdx+56]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-336]
  mov rax, [rdx+64]
  mov rdx, [rbp-336]
  mov rax, [rdx+72]
  mov rdx, [rbp-336]
  mov rax, [rdx+80]
  mov rdx, [rbp-336]
  mov rax, [rdx+88]
  mov rdx, [rbp-336]
  mov rax, [rdx+96]
  mov rdx, [rbp-336]
  mov rax, [rdx+104]
  mov rdx, [rbp-336]
  mov rax, [rdx+112]
  mov rdx, [rbp-336]
  mov rax, [rdx+120]
  mov rdx, [rbp-336]
  mov rax, [rdx+128]
  mov rdx, [rbp-336]
  mov rax, [rdx+136]
  mov rdx, [rbp-336]
  mov rax, [rdx+144]
  mov rdx, [rbp-336]
  mov rax, [rdx+152]
  mov rdx, [rbp-336]
  mov rax, [rdx+160]
  mov rdx, [rbp-336]
  mov rax, [rdx+168]
  mov rdx, [rbp-336]
  mov rax, [rdx+176]
  mov rdx, [rbp-336]
  mov rax, [rdx+184]
  mov rax, [rbp-400]
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-536]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_instStorePush
  mov rdx, [rbp-272]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-264]
  mov rax, [rdx+64]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-264]
  mov rax, [rdx+72]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-264]
  mov rax, [rdx+80]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-264]
  mov rax, [rdx+88]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-264]
  mov rax, [rdx+96]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-264]
  mov rax, [rdx+104]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-264]
  mov rax, [rdx+112]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-264]
  mov rax, [rdx+120]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-264]
  mov rax, [rdx+128]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-264]
  mov rax, [rdx+136]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-264]
  mov rax, [rdx+144]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-264]
  mov rax, [rdx+152]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-264]
  mov rax, [rdx+160]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-264]
  mov rax, [rdx+168]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-264]
  mov rax, [rdx+176]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-264]
  mov rax, [rdx+184]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-272]
  .L271:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecClasses
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecClasses:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L272:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rdx, [rbp-24]
  mov rax, [rdx+80]
  mov rdx, [rbp-24]
  mov rax, [rdx+88]
  mov rdx, [rbp-24]
  mov rax, [rdx+96]
  mov rdx, [rbp-24]
  mov rax, [rdx+104]
  mov rdx, [rbp-24]
  mov rax, [rdx+112]
  mov rdx, [rbp-24]
  mov rax, [rdx+120]
  mov rdx, [rbp-24]
  mov rax, [rdx+128]
  mov rdx, [rbp-24]
  mov rax, [rdx+136]
  mov rdx, [rbp-24]
  mov rax, [rdx+144]
  mov rdx, [rbp-24]
  mov rax, [rdx+152]
  mov rdx, [rbp-24]
  mov rax, [rdx+160]
  mov rdx, [rbp-24]
  mov rax, [rdx+168]
  mov rdx, [rbp-24]
  mov rax, [rdx+176]
  mov rdx, [rbp-24]
  mov rax, [rdx+184]
  mov rax, [rbp-96]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddClass
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddClass:
  push rbp
  mov rbp, rsp
  sub rsp, 480
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L273:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 192
  call rt_alloc_fast
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+48]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-16]
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-112]
  mov rax, [rdx+8]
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
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-112]
  mov rax, [rdx+72]
  mov rdx, [rbp-112]
  mov rax, [rdx+80]
  mov rdx, [rbp-112]
  mov rax, [rdx+88]
  mov rdx, [rbp-112]
  mov rax, [rdx+96]
  mov rdx, [rbp-112]
  mov rax, [rdx+104]
  mov rdx, [rbp-112]
  mov rax, [rdx+112]
  mov rdx, [rbp-112]
  mov rax, [rdx+120]
  mov rdx, [rbp-112]
  mov rax, [rdx+128]
  mov rdx, [rbp-112]
  mov rax, [rdx+136]
  mov rdx, [rbp-112]
  mov rax, [rdx+144]
  mov rdx, [rbp-112]
  mov rax, [rdx+152]
  mov rdx, [rbp-112]
  mov rax, [rdx+160]
  mov rdx, [rbp-112]
  mov rax, [rdx+168]
  mov rdx, [rbp-112]
  mov rax, [rdx+176]
  mov rdx, [rbp-112]
  mov rax, [rdx+184]
  mov rax, [rbp-184]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-320], rax
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-336], rdx
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-312]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov rdx, [rbp-40]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+72]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+80]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+88]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+96]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+104]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+112]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+120]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+128]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+136]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+144]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+152]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+160]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+168]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+176]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+184]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPendingList
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPendingList:
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L274:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+80]
  mov rdx, [rbp-24]
  mov rax, [rdx+88]
  mov rdx, [rbp-24]
  mov rax, [rdx+96]
  mov rdx, [rbp-24]
  mov rax, [rdx+104]
  mov rdx, [rbp-24]
  mov rax, [rdx+112]
  mov rdx, [rbp-24]
  mov rax, [rdx+120]
  mov rdx, [rbp-24]
  mov rax, [rdx+128]
  mov rdx, [rbp-24]
  mov rax, [rdx+136]
  mov rdx, [rbp-24]
  mov rax, [rdx+144]
  mov rdx, [rbp-24]
  mov rax, [rdx+152]
  mov rdx, [rbp-24]
  mov rax, [rdx+160]
  mov rdx, [rbp-24]
  mov rax, [rdx+168]
  mov rdx, [rbp-24]
  mov rax, [rdx+176]
  mov rdx, [rbp-24]
  mov rax, [rdx+184]
  mov rax, [rbp-104]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov rdx, [rbp-224]
  mov rax, [rdx+16]
  mov rdx, [rbp-224]
  mov rax, [rdx+24]
  mov rdx, [rbp-224]
  mov rax, [rdx+32]
  mov rdx, [rbp-224]
  mov rax, [rdx+40]
  mov rax, [rbp-232]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-280]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-280]
  mov rax, [rdx+16]
  mov rax, [rbp-288]
  mov qword ptr [rbp-312], rax
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-312]
  mov rsi, rax
  call vuna_Base_x46_Container_x46_Queue_x46_revOnto
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-344], rax
  call rt_alloc16
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-344]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_reverseOnto
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-336]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_Queue_x46_revOnto
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPendingCount
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPendingCount:
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L275:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+80]
  mov rdx, [rbp-24]
  mov rax, [rdx+88]
  mov rdx, [rbp-24]
  mov rax, [rdx+96]
  mov rdx, [rbp-24]
  mov rax, [rdx+104]
  mov rdx, [rbp-24]
  mov rax, [rdx+112]
  mov rdx, [rbp-24]
  mov rax, [rdx+120]
  mov rdx, [rbp-24]
  mov rax, [rdx+128]
  mov rdx, [rbp-24]
  mov rax, [rdx+136]
  mov rdx, [rbp-24]
  mov rax, [rdx+144]
  mov rdx, [rbp-24]
  mov rax, [rdx+152]
  mov rdx, [rbp-24]
  mov rax, [rdx+160]
  mov rdx, [rbp-24]
  mov rax, [rdx+168]
  mov rdx, [rbp-24]
  mov rax, [rdx+176]
  mov rdx, [rbp-24]
  mov rax, [rdx+184]
  mov rax, [rbp-104]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov rdx, [rbp-224]
  mov rax, [rdx+16]
  mov rdx, [rbp-224]
  mov rax, [rdx+24]
  mov rdx, [rbp-224]
  mov rax, [rdx+32]
  mov rdx, [rbp-224]
  mov rax, [rdx+40]
  mov rax, [rbp-232]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-280]
  mov rax, [rdx+8]
  mov rdx, [rbp-280]
  mov rax, [rdx+16]
  mov r11, 0
  cmp rax, r11
  cmovl rax, r11
  mov qword ptr [rbp-312], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_nat_to_int
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecNextConstraintId
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecNextConstraintId:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L276:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+80]
  mov rdx, [rbp-24]
  mov rax, [rdx+88]
  mov rdx, [rbp-24]
  mov rax, [rdx+96]
  mov rdx, [rbp-24]
  mov rax, [rdx+104]
  mov rdx, [rbp-24]
  mov rax, [rdx+112]
  mov rdx, [rbp-24]
  mov rax, [rdx+120]
  mov rdx, [rbp-24]
  mov rax, [rdx+128]
  mov rdx, [rbp-24]
  mov rax, [rdx+136]
  mov rdx, [rbp-24]
  mov rax, [rdx+144]
  mov rdx, [rbp-24]
  mov rax, [rdx+152]
  mov rdx, [rbp-24]
  mov rax, [rdx+160]
  mov rdx, [rbp-24]
  mov rax, [rdx+168]
  mov rdx, [rbp-24]
  mov rax, [rdx+176]
  mov rdx, [rbp-24]
  mov rax, [rdx+184]
  mov rax, [rbp-104]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-224]
  mov rax, [rdx+16]
  mov rdx, [rbp-224]
  mov rax, [rdx+24]
  mov rdx, [rbp-224]
  mov rax, [rdx+32]
  mov rdx, [rbp-224]
  mov rax, [rdx+40]
  mov rax, [rbp-240]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPopPending
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPopPending:
  push rbp
  mov rbp, rsp
  sub rsp, 640
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L277:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+80]
  mov rdx, [rbp-24]
  mov rax, [rdx+88]
  mov rdx, [rbp-24]
  mov rax, [rdx+96]
  mov rdx, [rbp-24]
  mov rax, [rdx+104]
  mov rdx, [rbp-24]
  mov rax, [rdx+112]
  mov rdx, [rbp-24]
  mov rax, [rdx+120]
  mov rdx, [rbp-24]
  mov rax, [rdx+128]
  mov rdx, [rbp-24]
  mov rax, [rdx+136]
  mov rdx, [rbp-24]
  mov rax, [rdx+144]
  mov rdx, [rbp-24]
  mov rax, [rdx+152]
  mov rdx, [rbp-24]
  mov rax, [rdx+160]
  mov rdx, [rbp-24]
  mov rax, [rdx+168]
  mov rdx, [rbp-24]
  mov rax, [rdx+176]
  mov rdx, [rbp-24]
  mov rax, [rdx+184]
  mov rax, [rbp-104]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-224]
  mov rax, [rdx+16]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-224]
  mov rax, [rdx+24]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-224]
  mov rax, [rdx+32]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-224]
  mov rax, [rdx+40]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-232]
  call vuna_Base_x46_Container_x46_Queue_x46_pop
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  cmp qword ptr [rbp-296], 1
  jne .L278
  mov rdx, [rbp-288]
  mov rax, [rdx+8]
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-312]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-344], rax
  mov rdi, 192
  call rt_alloc_fast
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-352], rax
  mov rdx, [rbp-344]
  mov rax, [rdx]
  mov rdx, [rbp-352]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-344]
  mov rax, [rdx+8]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-344]
  mov rax, [rdx+16]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-344]
  mov rax, [rdx+24]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-344]
  mov rax, [rdx+32]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-344]
  mov rax, [rdx+40]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-344]
  mov rax, [rdx+48]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-344]
  mov rax, [rdx+56]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-344]
  mov rax, [rdx+64]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-328]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-472], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-432]
  mov rdx, [rbp-480]
  mov qword ptr [rdx], rax
  mov rax, [rbp-440]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov rdx, [rbp-352]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-344]
  mov rax, [rdx+80]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-344]
  mov rax, [rdx+88]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-344]
  mov rax, [rdx+96]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-344]
  mov rax, [rdx+104]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-344]
  mov rax, [rdx+112]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-344]
  mov rax, [rdx+120]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-344]
  mov rax, [rdx+128]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-344]
  mov rax, [rdx+136]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-344]
  mov rax, [rdx+144]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-344]
  mov rax, [rdx+152]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-344]
  mov rax, [rdx+160]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-344]
  mov rax, [rdx+168]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-344]
  mov rax, [rdx+176]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-344]
  mov rax, [rdx+184]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-352]
  mov qword ptr [rbp-608], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-616]
  mov qword ptr [rdx], rax
  mov rax, [rbp-608]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-624], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-624]
  mov rdx, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L279
  .L278:
  cmp qword ptr [rbp-296], 0
  jne .L280
  .L278x:
  call rt_alloc16
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L281
  .L280:
  call rt_trap_impossible
  .L281:
  .L279:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPushPending
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPushPending:
  push rbp
  mov rbp, rsp
  sub rsp, 640
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L282:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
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
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov rdx, [rbp-32]
  mov rax, [rdx+64]
  mov rdx, [rbp-32]
  mov rax, [rdx+72]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+80]
  mov rdx, [rbp-32]
  mov rax, [rdx+88]
  mov rdx, [rbp-32]
  mov rax, [rdx+96]
  mov rdx, [rbp-32]
  mov rax, [rdx+104]
  mov rdx, [rbp-32]
  mov rax, [rdx+112]
  mov rdx, [rbp-32]
  mov rax, [rdx+120]
  mov rdx, [rbp-32]
  mov rax, [rdx+128]
  mov rdx, [rbp-32]
  mov rax, [rdx+136]
  mov rdx, [rbp-32]
  mov rax, [rdx+144]
  mov rdx, [rbp-32]
  mov rax, [rdx+152]
  mov rdx, [rbp-32]
  mov rax, [rdx+160]
  mov rdx, [rbp-32]
  mov rax, [rdx+168]
  mov rdx, [rbp-32]
  mov rax, [rdx+176]
  mov rdx, [rbp-32]
  mov rax, [rdx+184]
  mov rax, [rbp-112]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-232]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-232]
  mov rax, [rdx+16]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-232]
  mov rax, [rdx+24]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-232]
  mov rax, [rdx+32]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-232]
  mov rax, [rdx+40]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-288], rax
  mov rdi, 192
  call rt_alloc_fast
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-288]
  mov rax, [rdx]
  mov rdx, [rbp-296]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+8]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+16]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+24]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+32]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+40]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+48]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+56]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+64]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-240]
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-376]
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-376]
  mov rax, [rdx+16]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-440], rdx
  mov rax, [rbp-400]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-448], rax
  call rt_alloc32
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-408]
  mov rdx, [rbp-456]
  mov qword ptr [rdx], rax
  mov rax, [rbp-440]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-456]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-464], rdx
  mov rax, [rbp-248]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-488], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-504], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-512]
  mov qword ptr [rdx], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-488]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-504]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov rdx, [rbp-296]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+80]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+88]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+96]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+104]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+112]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+120]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+128]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+136]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+144]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+152]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+160]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+168]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+176]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+184]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-296]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutPending
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutPending:
  push rbp
  mov rbp, rsp
  sub rsp, 592
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L283:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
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
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov rdx, [rbp-32]
  mov rax, [rdx+64]
  mov rdx, [rbp-32]
  mov rax, [rdx+72]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+80]
  mov rdx, [rbp-32]
  mov rax, [rdx+88]
  mov rdx, [rbp-32]
  mov rax, [rdx+96]
  mov rdx, [rbp-32]
  mov rax, [rdx+104]
  mov rdx, [rbp-32]
  mov rax, [rdx+112]
  mov rdx, [rbp-32]
  mov rax, [rdx+120]
  mov rdx, [rbp-32]
  mov rax, [rdx+128]
  mov rdx, [rbp-32]
  mov rax, [rdx+136]
  mov rdx, [rbp-32]
  mov rax, [rdx+144]
  mov rdx, [rbp-32]
  mov rax, [rdx+152]
  mov rdx, [rbp-32]
  mov rax, [rdx+160]
  mov rdx, [rbp-32]
  mov rax, [rdx+168]
  mov rdx, [rbp-32]
  mov rax, [rdx+176]
  mov rdx, [rbp-32]
  mov rax, [rdx+184]
  mov rax, [rbp-112]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-232]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-232]
  mov rax, [rdx+16]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-232]
  mov rax, [rdx+24]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-232]
  mov rax, [rdx+32]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-232]
  mov rax, [rdx+40]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-288], rax
  mov rdi, 192
  call rt_alloc_fast
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-288]
  mov rax, [rdx]
  mov rdx, [rbp-296]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+8]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+16]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+24]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+32]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+40]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+48]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+56]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+64]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-24]
  mov qword ptr [rbp-376], rax
  call rt_alloc16
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-392], rdx
  mov rdi, 0
  mov rsi, [rbp-24]
  call vuna_Base_x46_Container_x46_Queue_x46_lenIntGo
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-376]
  mov rdx, [rbp-408]
  mov qword ptr [rdx], rax
  mov rax, [rbp-392]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-416], rdx
  mov rax, [rbp-248]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-456], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-464]
  mov qword ptr [rdx], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-440]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov rdx, [rbp-296]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+80]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+88]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+96]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+104]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+112]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+120]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+128]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+136]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+144]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+152]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+160]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+168]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+176]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+184]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-296]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddConstraint
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddConstraint:
  push rbp
  mov rbp, rsp
  sub rsp, 720
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  mov qword ptr [rbp-56], r9
  .L284:
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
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
  mov rdx, [rbp-64]
  mov rax, [rdx+72]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-64]
  mov rax, [rdx+80]
  mov rdx, [rbp-64]
  mov rax, [rdx+88]
  mov rdx, [rbp-64]
  mov rax, [rdx+96]
  mov rdx, [rbp-64]
  mov rax, [rdx+104]
  mov rdx, [rbp-64]
  mov rax, [rdx+112]
  mov rdx, [rbp-64]
  mov rax, [rdx+120]
  mov rdx, [rbp-64]
  mov rax, [rdx+128]
  mov rdx, [rbp-64]
  mov rax, [rdx+136]
  mov rdx, [rbp-64]
  mov rax, [rdx+144]
  mov rdx, [rbp-64]
  mov rax, [rdx+152]
  mov rdx, [rbp-64]
  mov rax, [rdx+160]
  mov rdx, [rbp-64]
  mov rax, [rdx+168]
  mov rdx, [rbp-64]
  mov rax, [rdx+176]
  mov rdx, [rbp-64]
  mov rax, [rdx+184]
  mov rax, [rbp-144]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-264]
  mov rax, [rdx+8]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-264]
  mov rax, [rdx+16]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-264]
  mov rax, [rdx+24]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-264]
  mov rax, [rdx+32]
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-264]
  mov rax, [rdx+40]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-320], rax
  mov rdi, 192
  call rt_alloc_fast
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-320]
  mov rax, [rdx]
  mov rdx, [rbp-328]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-320]
  mov rax, [rdx+8]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-320]
  mov rax, [rdx+16]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-320]
  mov rax, [rdx+24]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-320]
  mov rax, [rdx+32]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-320]
  mov rax, [rdx+40]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-320]
  mov rax, [rdx+48]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-320]
  mov rax, [rdx+56]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-320]
  mov rax, [rdx+64]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-272]
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-408]
  mov rax, [rdx+8]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-408]
  mov rax, [rdx+16]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-488], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-496]
  mov qword ptr [rdx], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-472]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-488]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+40], rax
  mov qword ptr [rbp-504], rdx
  mov rax, [rbp-424]
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-504]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-528], rdx
  mov rax, [rbp-432]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-536], rax
  call rt_alloc32
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-440]
  mov rdx, [rbp-544]
  mov qword ptr [rdx], rax
  mov rax, [rbp-528]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-536]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-552], rdx
  mov rax, [rbp-280]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-304]
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-592], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-600], rax
  mov rax, [rbp-552]
  mov rdx, [rbp-600]
  mov qword ptr [rdx], rax
  mov rax, [rbp-560]
  mov rdx, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-568]
  mov rdx, [rbp-600]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-576]
  mov rdx, [rbp-600]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-584]
  mov rdx, [rbp-600]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-592]
  mov rdx, [rbp-600]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov rdx, [rbp-328]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-320]
  mov rax, [rdx+80]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-320]
  mov rax, [rdx+88]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-320]
  mov rax, [rdx+96]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-320]
  mov rax, [rdx+104]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-320]
  mov rax, [rdx+112]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-320]
  mov rax, [rdx+120]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-320]
  mov rax, [rdx+128]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-320]
  mov rax, [rdx+136]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-320]
  mov rax, [rdx+144]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-320]
  mov rax, [rdx+152]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-320]
  mov rax, [rdx+160]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-320]
  mov rax, [rdx+168]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-320]
  mov rax, [rdx+176]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-320]
  mov rax, [rdx+184]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-328]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecTriedAt
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecTriedAt:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L285:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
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
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov rdx, [rbp-32]
  mov rax, [rdx+64]
  mov rdx, [rbp-32]
  mov rax, [rdx+72]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+80]
  mov rdx, [rbp-32]
  mov rax, [rdx+88]
  mov rdx, [rbp-32]
  mov rax, [rdx+96]
  mov rdx, [rbp-32]
  mov rax, [rdx+104]
  mov rdx, [rbp-32]
  mov rax, [rdx+112]
  mov rdx, [rbp-32]
  mov rax, [rdx+120]
  mov rdx, [rbp-32]
  mov rax, [rdx+128]
  mov rdx, [rbp-32]
  mov rax, [rdx+136]
  mov rdx, [rbp-32]
  mov rax, [rdx+144]
  mov rdx, [rbp-32]
  mov rax, [rdx+152]
  mov rdx, [rbp-32]
  mov rax, [rdx+160]
  mov rdx, [rbp-32]
  mov rax, [rdx+168]
  mov rdx, [rbp-32]
  mov rax, [rdx+176]
  mov rdx, [rbp-32]
  mov rax, [rdx+184]
  mov rax, [rbp-112]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-232]
  mov rax, [rdx+8]
  mov rdx, [rbp-232]
  mov rax, [rdx+16]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-232]
  mov rax, [rdx+24]
  mov rdx, [rbp-232]
  mov rax, [rdx+32]
  mov rdx, [rbp-232]
  mov rax, [rdx+40]
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov rdx, [rbp-24]
  mov rcx, [rbp-256]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Container_x46_HashMap_x46_lookup
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecRecordTried
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecRecordTried:
  push rbp
  mov rbp, rsp
  sub rsp, 560
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L286:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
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
  mov rdx, [rbp-40]
  mov rax, [rdx+56]
  mov rdx, [rbp-40]
  mov rax, [rdx+64]
  mov rdx, [rbp-40]
  mov rax, [rdx+72]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+80]
  mov rdx, [rbp-40]
  mov rax, [rdx+88]
  mov rdx, [rbp-40]
  mov rax, [rdx+96]
  mov rdx, [rbp-40]
  mov rax, [rdx+104]
  mov rdx, [rbp-40]
  mov rax, [rdx+112]
  mov rdx, [rbp-40]
  mov rax, [rdx+120]
  mov rdx, [rbp-40]
  mov rax, [rdx+128]
  mov rdx, [rbp-40]
  mov rax, [rdx+136]
  mov rdx, [rbp-40]
  mov rax, [rdx+144]
  mov rdx, [rbp-40]
  mov rax, [rdx+152]
  mov rdx, [rbp-40]
  mov rax, [rdx+160]
  mov rdx, [rbp-40]
  mov rax, [rdx+168]
  mov rdx, [rbp-40]
  mov rax, [rdx+176]
  mov rdx, [rbp-40]
  mov rax, [rdx+184]
  mov rax, [rbp-120]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-240]
  mov rax, [rdx+16]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-240]
  mov rax, [rdx+24]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-240]
  mov rax, [rdx+32]
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-240]
  mov rax, [rdx+40]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-296], rax
  mov rdi, 192
  call rt_alloc_fast
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-296]
  mov rax, [rdx]
  mov rdx, [rbp-304]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+8]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+16]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+24]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+32]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+40]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+48]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+56]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+64]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-248]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-392], rax
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov rsi, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov rdx, [rbp-24]
  mov rcx, [rbp-32]
  mov r8, [rbp-264]
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-280]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-424], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-432]
  mov qword ptr [rdx], rax
  mov rax, [rbp-392]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-408]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov rdx, [rbp-304]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+80]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+88]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+96]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+104]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+112]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+120]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+128]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+136]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+144]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+152]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+160]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+168]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+176]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+184]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-304]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutCtorIndexComplete
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutCtorIndexComplete:
  push rbp
  mov rbp, rsp
  sub rsp, 544
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L287:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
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
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov rdx, [rbp-32]
  mov rax, [rdx+64]
  mov rdx, [rbp-32]
  mov rax, [rdx+72]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+80]
  mov rdx, [rbp-32]
  mov rax, [rdx+88]
  mov rdx, [rbp-32]
  mov rax, [rdx+96]
  mov rdx, [rbp-32]
  mov rax, [rdx+104]
  mov rdx, [rbp-32]
  mov rax, [rdx+112]
  mov rdx, [rbp-32]
  mov rax, [rdx+120]
  mov rdx, [rbp-32]
  mov rax, [rdx+128]
  mov rdx, [rbp-32]
  mov rax, [rdx+136]
  mov rdx, [rbp-32]
  mov rax, [rdx+144]
  mov rdx, [rbp-32]
  mov rax, [rdx+152]
  mov rdx, [rbp-32]
  mov rax, [rdx+160]
  mov rdx, [rbp-32]
  mov rax, [rdx+168]
  mov rdx, [rbp-32]
  mov rax, [rdx+176]
  mov rdx, [rbp-32]
  mov rax, [rdx+184]
  mov rax, [rbp-112]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-232]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-232]
  mov rax, [rdx+16]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-232]
  mov rax, [rdx+24]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-232]
  mov rax, [rdx+32]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-232]
  mov rax, [rdx+40]
  mov rax, [rbp-16]
  mov qword ptr [rbp-288], rax
  mov rdi, 192
  call rt_alloc_fast
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-288]
  mov rax, [rdx]
  mov rdx, [rbp-296]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+8]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+16]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+24]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+32]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+40]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+48]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+56]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+64]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-240]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-256]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-408], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-416], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-376]
  mov rdx, [rbp-424]
  mov qword ptr [rdx], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-392]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-408]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov rdx, [rbp-296]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+80]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+88]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+96]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+104]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+112]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+120]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+128]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+136]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+144]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+152]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+160]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+168]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+176]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+184]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-296]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutCtorTbl
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutCtorTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L288:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 192
  call rt_alloc_fast
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+48]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+64]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+72]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+80]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+88]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+96]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+104]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+112]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+120]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+136]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+144]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+152]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+160]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+168]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+176]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+184]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov qword ptr [rbp-240], rax
  mov rax, 1
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutCtorIndexComplete
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDefTbl
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDefTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L289:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rdx, [rbp-24]
  mov rax, [rdx+80]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+88]
  mov rdx, [rbp-24]
  mov rax, [rdx+96]
  mov rdx, [rbp-24]
  mov rax, [rdx+104]
  mov rdx, [rbp-24]
  mov rax, [rdx+112]
  mov rdx, [rbp-24]
  mov rax, [rdx+120]
  mov rdx, [rbp-24]
  mov rax, [rdx+128]
  mov rdx, [rbp-24]
  mov rax, [rdx+136]
  mov rdx, [rbp-24]
  mov rax, [rdx+144]
  mov rdx, [rbp-24]
  mov rax, [rdx+152]
  mov rdx, [rbp-24]
  mov rax, [rdx+160]
  mov rdx, [rbp-24]
  mov rax, [rdx+168]
  mov rdx, [rbp-24]
  mov rax, [rdx+176]
  mov rdx, [rbp-24]
  mov rax, [rdx+184]
  mov rax, [rbp-112]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddDef
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddDef:
  push rbp
  mov rbp, rsp
  sub rsp, 1200
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L290:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov rdx, [rbp-64]
  mov rax, [rdx+16]
  mov rdx, [rbp-64]
  mov rax, [rdx+24]
  mov qword ptr [rbp-96], rax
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
  mov rdx, [rbp-64]
  mov rax, [rdx+72]
  mov rdx, [rbp-64]
  mov rax, [rdx+80]
  mov rdx, [rbp-64]
  mov rax, [rdx+88]
  mov rdx, [rbp-64]
  mov rax, [rdx+96]
  mov rdx, [rbp-64]
  mov rax, [rdx+104]
  mov rdx, [rbp-64]
  mov rax, [rdx+112]
  mov rdx, [rbp-64]
  mov rax, [rdx+120]
  mov rdx, [rbp-64]
  mov rax, [rdx+128]
  mov rdx, [rbp-64]
  mov rax, [rdx+136]
  mov rdx, [rbp-64]
  mov rax, [rdx+144]
  mov rdx, [rbp-64]
  mov rax, [rdx+152]
  mov rdx, [rbp-64]
  mov rax, [rdx+160]
  mov rdx, [rbp-64]
  mov rax, [rdx+168]
  mov rdx, [rbp-64]
  mov rax, [rdx+176]
  mov rdx, [rbp-64]
  mov rax, [rdx+184]
  mov rax, [rbp-96]
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_memDataNameIn
  test rax, rax
  je .L291
  mov rax, [rbp-16]
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-272]
  mov rax, [rdx+8]
  mov rdx, [rbp-272]
  mov rax, [rdx+16]
  mov rdx, [rbp-272]
  mov rax, [rdx+24]
  mov rdx, [rbp-272]
  mov rax, [rdx+32]
  mov rdx, [rbp-272]
  mov rax, [rdx+40]
  mov rdx, [rbp-272]
  mov rax, [rdx+48]
  mov rdx, [rbp-272]
  mov rax, [rdx+56]
  mov rdx, [rbp-272]
  mov rax, [rdx+64]
  mov rdx, [rbp-272]
  mov rax, [rdx+72]
  mov rdx, [rbp-272]
  mov rax, [rdx+80]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-272]
  mov rax, [rdx+88]
  mov rdx, [rbp-272]
  mov rax, [rdx+96]
  mov rdx, [rbp-272]
  mov rax, [rdx+104]
  mov rdx, [rbp-272]
  mov rax, [rdx+112]
  mov rdx, [rbp-272]
  mov rax, [rdx+120]
  mov rdx, [rbp-272]
  mov rax, [rdx+128]
  mov rdx, [rbp-272]
  mov rax, [rdx+136]
  mov rdx, [rbp-272]
  mov rax, [rdx+144]
  mov rdx, [rbp-272]
  mov rax, [rdx+152]
  mov rdx, [rbp-272]
  mov rax, [rdx+160]
  mov rdx, [rbp-272]
  mov rax, [rdx+168]
  mov rdx, [rbp-272]
  mov rax, [rdx+176]
  mov rdx, [rbp-272]
  mov rax, [rdx+184]
  mov rax, [rbp-360]
  jmp .L292
  .L291:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-472], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-496], rax
  mov rdx, [rbp-488]
  mov rax, [rdx+8]
  mov rax, [rbp-496]
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-520]
  mov rax, [rdx+8]
  mov qword ptr [rbp-544], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-552]
  mov rax, [rdx+8]
  mov rdx, [rbp-552]
  mov rax, [rdx+16]
  mov rdx, [rbp-552]
  mov rax, [rdx+24]
  mov rdx, [rbp-552]
  mov rax, [rdx+32]
  mov rdx, [rbp-552]
  mov rax, [rdx+40]
  mov rdx, [rbp-552]
  mov rax, [rdx+48]
  mov rdx, [rbp-552]
  mov rax, [rdx+56]
  mov rdx, [rbp-552]
  mov rax, [rdx+64]
  mov rdx, [rbp-552]
  mov rax, [rdx+72]
  mov rdx, [rbp-552]
  mov rax, [rdx+80]
  mov qword ptr [rbp-640], rax
  mov rdx, [rbp-552]
  mov rax, [rdx+88]
  mov rdx, [rbp-552]
  mov rax, [rdx+96]
  mov rdx, [rbp-552]
  mov rax, [rdx+104]
  mov rdx, [rbp-552]
  mov rax, [rdx+112]
  mov rdx, [rbp-552]
  mov rax, [rdx+120]
  mov rdx, [rbp-552]
  mov rax, [rdx+128]
  mov rdx, [rbp-552]
  mov rax, [rdx+136]
  mov rdx, [rbp-552]
  mov rax, [rdx+144]
  mov rdx, [rbp-552]
  mov rax, [rdx+152]
  mov rdx, [rbp-552]
  mov rax, [rdx+160]
  mov rdx, [rbp-552]
  mov rax, [rdx+168]
  mov rdx, [rbp-552]
  mov rax, [rdx+176]
  mov rdx, [rbp-552]
  mov rax, [rdx+184]
  mov rax, [rbp-640]
  mov qword ptr [rbp-752], rax
  mov rdi, [rbp-472]
  mov rsi, [rbp-480]
  mov rdx, [rbp-512]
  mov rcx, [rbp-544]
  mov r8, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  .L292:
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-768], rax
  mov rdi, 192
  call rt_alloc_fast
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-776], rax
  mov rdx, [rbp-768]
  mov rax, [rdx]
  mov rdx, [rbp-776]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-768]
  mov rax, [rdx+8]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-24]
  mov qword ptr [rbp-800], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-808]
  mov rax, [rdx+8]
  mov rdx, [rbp-808]
  mov rax, [rdx+16]
  mov qword ptr [rbp-832], rax
  mov rdx, [rbp-808]
  mov rax, [rdx+24]
  mov rdx, [rbp-808]
  mov rax, [rdx+32]
  mov rdx, [rbp-808]
  mov rax, [rdx+40]
  mov rdx, [rbp-808]
  mov rax, [rdx+48]
  mov rdx, [rbp-808]
  mov rax, [rdx+56]
  mov rdx, [rbp-808]
  mov rax, [rdx+64]
  mov rdx, [rbp-808]
  mov rax, [rdx+72]
  mov rdx, [rbp-808]
  mov rax, [rdx+80]
  mov rdx, [rbp-808]
  mov rax, [rdx+88]
  mov rdx, [rbp-808]
  mov rax, [rdx+96]
  mov rdx, [rbp-808]
  mov rax, [rdx+104]
  mov rdx, [rbp-808]
  mov rax, [rdx+112]
  mov rdx, [rbp-808]
  mov rax, [rdx+120]
  mov rdx, [rbp-808]
  mov rax, [rdx+128]
  mov rdx, [rbp-808]
  mov rax, [rdx+136]
  mov rdx, [rbp-808]
  mov rax, [rdx+144]
  mov rdx, [rbp-808]
  mov rax, [rdx+152]
  mov rdx, [rbp-808]
  mov rax, [rdx+160]
  mov rdx, [rbp-808]
  mov rax, [rdx+168]
  mov rdx, [rbp-808]
  mov rax, [rdx+176]
  mov rdx, [rbp-808]
  mov rax, [rdx+184]
  mov rax, [rbp-832]
  mov qword ptr [rbp-1008], rax
  call rt_alloc32
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-800]
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1008]
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rdx, [rbp-776]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-768]
  mov rax, [rdx+24]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-768]
  mov rax, [rdx+32]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-768]
  mov rax, [rdx+40]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-768]
  mov rax, [rdx+48]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-768]
  mov rax, [rdx+56]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-768]
  mov rax, [rdx+64]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-768]
  mov rax, [rdx+72]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-760]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-768]
  mov rax, [rdx+88]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-768]
  mov rax, [rdx+96]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-768]
  mov rax, [rdx+104]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-768]
  mov rax, [rdx+112]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-768]
  mov rax, [rdx+120]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-768]
  mov rax, [rdx+128]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-768]
  mov rax, [rdx+136]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-768]
  mov rax, [rdx+144]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-768]
  mov rax, [rdx+152]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-768]
  mov rax, [rdx+160]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-768]
  mov rax, [rdx+168]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-768]
  mov rax, [rdx+176]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-768]
  mov rax, [rdx+184]
  mov rdx, [rbp-776]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-776]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecRemoveDefTbl
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecRemoveDefTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 480
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L293:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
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
  mov rax, [rdx+80]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+88]
  mov rdx, [rbp-56]
  mov rax, [rdx+96]
  mov rdx, [rbp-56]
  mov rax, [rdx+104]
  mov rdx, [rbp-56]
  mov rax, [rdx+112]
  mov rdx, [rbp-56]
  mov rax, [rdx+120]
  mov rdx, [rbp-56]
  mov rax, [rdx+128]
  mov rdx, [rbp-56]
  mov rax, [rdx+136]
  mov rdx, [rbp-56]
  mov rax, [rdx+144]
  mov rdx, [rbp-56]
  mov rax, [rdx+152]
  mov rdx, [rbp-56]
  mov rax, [rdx+160]
  mov rdx, [rbp-56]
  mov rax, [rdx+168]
  mov rdx, [rbp-56]
  mov rax, [rdx+176]
  mov rdx, [rbp-56]
  mov rax, [rdx+184]
  mov rax, [rbp-144]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_remove
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-272], rax
  mov rdi, 192
  call rt_alloc_fast
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-280], rax
  mov rdx, [rbp-272]
  mov rax, [rdx]
  mov rdx, [rbp-280]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-272]
  mov rax, [rdx+8]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-272]
  mov rax, [rdx+16]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-272]
  mov rax, [rdx+24]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-272]
  mov rax, [rdx+32]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-272]
  mov rax, [rdx+40]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-272]
  mov rax, [rdx+48]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-272]
  mov rax, [rdx+56]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-272]
  mov rax, [rdx+64]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-272]
  mov rax, [rdx+72]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-264]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-272]
  mov rax, [rdx+88]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-272]
  mov rax, [rdx+96]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-272]
  mov rax, [rdx+104]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-272]
  mov rax, [rdx+112]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-272]
  mov rax, [rdx+120]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-272]
  mov rax, [rdx+128]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-272]
  mov rax, [rdx+136]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-272]
  mov rax, [rdx+144]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-272]
  mov rax, [rdx+152]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-272]
  mov rax, [rdx+160]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-272]
  mov rax, [rdx+168]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-272]
  mov rax, [rdx+176]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-272]
  mov rax, [rdx+184]
  mov rdx, [rbp-280]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-280]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecGlobalsTbl
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecGlobalsTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L294:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rdx, [rbp-24]
  mov rax, [rdx+80]
  mov rdx, [rbp-24]
  mov rax, [rdx+88]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+96]
  mov rdx, [rbp-24]
  mov rax, [rdx+104]
  mov rdx, [rbp-24]
  mov rax, [rdx+112]
  mov rdx, [rbp-24]
  mov rax, [rdx+120]
  mov rdx, [rbp-24]
  mov rax, [rdx+128]
  mov rdx, [rbp-24]
  mov rax, [rdx+136]
  mov rdx, [rbp-24]
  mov rax, [rdx+144]
  mov rdx, [rbp-24]
  mov rax, [rdx+152]
  mov rdx, [rbp-24]
  mov rax, [rdx+160]
  mov rdx, [rbp-24]
  mov rax, [rdx+168]
  mov rdx, [rbp-24]
  mov rax, [rdx+176]
  mov rdx, [rbp-24]
  mov rax, [rdx+184]
  mov rax, [rbp-120]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolTbl
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L295:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rdx, [rbp-24]
  mov rax, [rdx+80]
  mov rdx, [rbp-24]
  mov rax, [rdx+88]
  mov rdx, [rbp-24]
  mov rax, [rdx+96]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+104]
  mov rdx, [rbp-24]
  mov rax, [rdx+112]
  mov rdx, [rbp-24]
  mov rax, [rdx+120]
  mov rdx, [rbp-24]
  mov rax, [rdx+128]
  mov rdx, [rbp-24]
  mov rax, [rdx+136]
  mov rdx, [rbp-24]
  mov rax, [rdx+144]
  mov rdx, [rbp-24]
  mov rax, [rdx+152]
  mov rdx, [rbp-24]
  mov rax, [rdx+160]
  mov rdx, [rbp-24]
  mov rax, [rdx+168]
  mov rdx, [rbp-24]
  mov rax, [rdx+176]
  mov rdx, [rbp-24]
  mov rax, [rdx+184]
  mov rax, [rbp-128]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutSols
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutSols:
  push rbp
  mov rbp, rsp
  sub rsp, 736
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L296:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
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
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov rdx, [rbp-32]
  mov rax, [rdx+64]
  mov rdx, [rbp-32]
  mov rax, [rdx+72]
  mov rdx, [rbp-32]
  mov rax, [rdx+80]
  mov rdx, [rbp-32]
  mov rax, [rdx+88]
  mov rdx, [rbp-32]
  mov rax, [rdx+96]
  mov rdx, [rbp-32]
  mov rax, [rdx+104]
  mov rdx, [rbp-32]
  mov rax, [rdx+112]
  mov rdx, [rbp-32]
  mov rax, [rdx+120]
  mov rdx, [rbp-32]
  mov rax, [rdx+128]
  mov rdx, [rbp-32]
  mov rax, [rdx+136]
  mov rdx, [rbp-32]
  mov rax, [rdx+144]
  mov rdx, [rbp-32]
  mov rax, [rdx+152]
  mov rdx, [rbp-32]
  mov rax, [rdx+160]
  mov rdx, [rbp-32]
  mov rax, [rdx+168]
  mov rdx, [rbp-32]
  mov rax, [rdx+176]
  mov rdx, [rbp-32]
  mov rax, [rdx+184]
  mov rax, [rbp-48]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 1
  jne .L297
  mov rdx, [rbp-232]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-232]
  mov rax, [rdx+16]
  mov rax, [rbp-248]
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-272], rax
  mov rdx, [rbp-264]
  mov rax, [rdx+8]
  mov rdi, [rbp-272]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_prefixUntilId
  jmp .L298
  .L297:
  cmp qword ptr [rbp-240], 0
  jne .L299
  .L297x:
  mov rax, [rbp-24]
  jmp .L300
  .L299:
  call rt_trap_impossible
  .L300:
  .L298:
  mov qword ptr [rbp-288], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov qword ptr [rbp-296], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-320]
  mov rax, [rdx+8]
  mov rdx, [rbp-320]
  mov rax, [rdx+16]
  mov rdx, [rbp-320]
  mov rax, [rdx+24]
  mov rdx, [rbp-320]
  mov rax, [rdx+32]
  mov rdx, [rbp-320]
  mov rax, [rdx+40]
  mov rdx, [rbp-320]
  mov rax, [rdx+48]
  mov rdx, [rbp-320]
  mov rax, [rdx+56]
  mov rdx, [rbp-320]
  mov rax, [rdx+64]
  mov rdx, [rbp-320]
  mov rax, [rdx+72]
  mov rdx, [rbp-320]
  mov rax, [rdx+80]
  mov rdx, [rbp-320]
  mov rax, [rdx+88]
  mov rdx, [rbp-320]
  mov rax, [rdx+96]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-320]
  mov rax, [rdx+104]
  mov rdx, [rbp-320]
  mov rax, [rdx+112]
  mov rdx, [rbp-320]
  mov rax, [rdx+120]
  mov rdx, [rbp-320]
  mov rax, [rdx+128]
  mov rdx, [rbp-320]
  mov rax, [rdx+136]
  mov rdx, [rbp-320]
  mov rax, [rdx+144]
  mov rdx, [rbp-320]
  mov rax, [rdx+152]
  mov rdx, [rbp-320]
  mov rax, [rdx+160]
  mov rdx, [rbp-320]
  mov rax, [rdx+168]
  mov rdx, [rbp-320]
  mov rax, [rdx+176]
  mov rdx, [rbp-320]
  mov rax, [rdx+184]
  mov rax, [rbp-424]
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-296]
  mov rsi, [rbp-304]
  mov rdx, [rbp-312]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insertAll
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-536], rax
  mov rdi, 192
  call rt_alloc_fast
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-544], rax
  mov rdx, [rbp-536]
  mov rax, [rdx]
  mov rdx, [rbp-544]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-24]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-536]
  mov rax, [rdx+16]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-536]
  mov rax, [rdx+24]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-536]
  mov rax, [rdx+32]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-536]
  mov rax, [rdx+40]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-536]
  mov rax, [rdx+48]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-536]
  mov rax, [rdx+56]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-536]
  mov rax, [rdx+64]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-536]
  mov rax, [rdx+72]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-536]
  mov rax, [rdx+80]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-536]
  mov rax, [rdx+88]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-528]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-536]
  mov rax, [rdx+104]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-536]
  mov rax, [rdx+112]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-536]
  mov rax, [rdx+120]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-536]
  mov rax, [rdx+128]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-536]
  mov rax, [rdx+136]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-536]
  mov rax, [rdx+144]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-536]
  mov rax, [rdx+152]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-536]
  mov rax, [rdx+160]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-536]
  mov rax, [rdx+168]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-536]
  mov rax, [rdx+176]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-536]
  mov rax, [rdx+184]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-544]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolsCountOf
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolsCountOf:
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L301:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rdx, [rbp-24]
  mov rax, [rdx+80]
  mov rdx, [rbp-24]
  mov rax, [rdx+88]
  mov rdx, [rbp-24]
  mov rax, [rdx+96]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+104]
  mov rdx, [rbp-24]
  mov rax, [rdx+112]
  mov rdx, [rbp-24]
  mov rax, [rdx+120]
  mov rdx, [rbp-24]
  mov rax, [rdx+128]
  mov rdx, [rbp-24]
  mov rax, [rdx+136]
  mov rdx, [rbp-24]
  mov rax, [rdx+144]
  mov rdx, [rbp-24]
  mov rax, [rdx+152]
  mov rdx, [rbp-24]
  mov rax, [rdx+160]
  mov rdx, [rbp-24]
  mov rax, [rdx+168]
  mov rdx, [rbp-24]
  mov rax, [rdx+176]
  mov rdx, [rbp-24]
  mov rax, [rdx+184]
  mov rax, [rbp-128]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 1
  jne .L302
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov rdx, [rbp-224]
  mov rax, [rdx+16]
  mov r11, 0
  cmp rax, r11
  cmovl rax, r11
  jmp .L303
  .L302:
  cmp qword ptr [rbp-232], 0
  jne .L304
  .L302x:
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov rdx, [rbp-224]
  mov rax, [rdx+16]
  mov r11, 0
  cmp rax, r11
  cmovl rax, r11
  jmp .L305
  .L304:
  call rt_trap_impossible
  .L305:
  .L303:
  mov qword ptr [rbp-272], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_nat_to_int
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutPassMarker
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecPutPassMarker:
  push rbp
  mov rbp, rsp
  sub rsp, 800
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L306:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+80]
  mov rdx, [rbp-24]
  mov rax, [rdx+88]
  mov rdx, [rbp-24]
  mov rax, [rdx+96]
  mov rdx, [rbp-24]
  mov rax, [rdx+104]
  mov rdx, [rbp-24]
  mov rax, [rdx+112]
  mov rdx, [rbp-24]
  mov rax, [rdx+120]
  mov rdx, [rbp-24]
  mov rax, [rdx+128]
  mov rdx, [rbp-24]
  mov rax, [rdx+136]
  mov rdx, [rbp-24]
  mov rax, [rdx+144]
  mov rdx, [rbp-24]
  mov rax, [rdx+152]
  mov rdx, [rbp-24]
  mov rax, [rdx+160]
  mov rdx, [rbp-24]
  mov rax, [rdx+168]
  mov rdx, [rbp-24]
  mov rax, [rdx+176]
  mov rdx, [rbp-24]
  mov rax, [rdx+184]
  mov rax, [rbp-104]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-224]
  mov rax, [rdx+16]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-224]
  mov rax, [rdx+24]
  mov rdx, [rbp-224]
  mov rax, [rdx+32]
  mov rdx, [rbp-224]
  mov rax, [rdx+40]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-280], rax
  mov rdi, 192
  call rt_alloc_fast
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-280]
  mov rax, [rdx]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-280]
  mov rax, [rdx+8]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-280]
  mov rax, [rdx+16]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-280]
  mov rax, [rdx+24]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-280]
  mov rax, [rdx+32]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-280]
  mov rax, [rdx+40]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-280]
  mov rax, [rdx+48]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-280]
  mov rax, [rdx+56]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-280]
  mov rax, [rdx+64]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-232]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-392], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-400]
  mov rax, [rdx+8]
  mov rdx, [rbp-400]
  mov rax, [rdx+16]
  mov rdx, [rbp-400]
  mov rax, [rdx+24]
  mov rdx, [rbp-400]
  mov rax, [rdx+32]
  mov rdx, [rbp-400]
  mov rax, [rdx+40]
  mov rdx, [rbp-400]
  mov rax, [rdx+48]
  mov rdx, [rbp-400]
  mov rax, [rdx+56]
  mov rdx, [rbp-400]
  mov rax, [rdx+64]
  mov rdx, [rbp-400]
  mov rax, [rdx+72]
  mov rdx, [rbp-400]
  mov rax, [rdx+80]
  mov rdx, [rbp-400]
  mov rax, [rdx+88]
  mov rdx, [rbp-400]
  mov rax, [rdx+96]
  mov qword ptr [rbp-504], rax
  mov rdx, [rbp-400]
  mov rax, [rdx+104]
  mov rdx, [rbp-400]
  mov rax, [rdx+112]
  mov rdx, [rbp-400]
  mov rax, [rdx+120]
  mov rdx, [rbp-400]
  mov rax, [rdx+128]
  mov rdx, [rbp-400]
  mov rax, [rdx+136]
  mov rdx, [rbp-400]
  mov rax, [rdx+144]
  mov rdx, [rbp-400]
  mov rax, [rdx+152]
  mov rdx, [rbp-400]
  mov rax, [rdx+160]
  mov rdx, [rbp-400]
  mov rax, [rdx+168]
  mov rdx, [rbp-400]
  mov rax, [rdx+176]
  mov rdx, [rbp-400]
  mov rax, [rdx+184]
  mov rax, [rbp-504]
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-608], rax
  cmp qword ptr [rbp-608], 1
  jne .L307
  mov rdx, [rbp-600]
  mov rax, [rdx+8]
  mov rdx, [rbp-600]
  mov rax, [rdx+16]
  mov r11, 0
  cmp rax, r11
  cmovl rax, r11
  jmp .L308
  .L307:
  cmp qword ptr [rbp-608], 0
  jne .L309
  .L307x:
  mov rdx, [rbp-600]
  mov rax, [rdx+8]
  mov rdx, [rbp-600]
  mov rax, [rdx+16]
  mov r11, 0
  cmp rax, r11
  cmovl rax, r11
  jmp .L310
  .L309:
  call rt_trap_impossible
  .L310:
  .L308:
  mov qword ptr [rbp-648], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-656], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-664], rax
  mov rdi, 48
  call rt_alloc_fast
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-672]
  mov qword ptr [rdx], rax
  mov rax, [rbp-376]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-392]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-656]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-664]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+40], rax
  mov rax, rdx
  mov rdx, [rbp-288]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-280]
  mov rax, [rdx+80]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-280]
  mov rax, [rdx+88]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-280]
  mov rax, [rdx+96]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-280]
  mov rax, [rdx+104]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-280]
  mov rax, [rdx+112]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-280]
  mov rax, [rdx+120]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-280]
  mov rax, [rdx+128]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-280]
  mov rax, [rdx+136]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-280]
  mov rax, [rdx+144]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-280]
  mov rax, [rdx+152]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-280]
  mov rax, [rdx+160]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-280]
  mov rax, [rdx+168]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-280]
  mov rax, [rdx+176]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-280]
  mov rax, [rdx+184]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-288]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDictPassIdle
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDictPassIdle:
  push rbp
  mov rbp, rsp
  sub rsp, 544
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L311:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+80]
  mov rdx, [rbp-24]
  mov rax, [rdx+88]
  mov rdx, [rbp-24]
  mov rax, [rdx+96]
  mov rdx, [rbp-24]
  mov rax, [rdx+104]
  mov rdx, [rbp-24]
  mov rax, [rdx+112]
  mov rdx, [rbp-24]
  mov rax, [rdx+120]
  mov rdx, [rbp-24]
  mov rax, [rdx+128]
  mov rdx, [rbp-24]
  mov rax, [rdx+136]
  mov rdx, [rbp-24]
  mov rax, [rdx+144]
  mov rdx, [rbp-24]
  mov rax, [rdx+152]
  mov rdx, [rbp-24]
  mov rax, [rdx+160]
  mov rdx, [rbp-24]
  mov rax, [rdx+168]
  mov rdx, [rbp-24]
  mov rax, [rdx+176]
  mov rdx, [rbp-24]
  mov rax, [rdx+184]
  mov rax, [rbp-104]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-224]
  mov rax, [rdx+16]
  mov rdx, [rbp-224]
  mov rax, [rdx+24]
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-224]
  mov rax, [rdx+32]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-224]
  mov rax, [rdx+40]
  mov rax, [rbp-256]
  cmp rax, [rbp-240]
  jne .L312
  mov rax, [rbp-264]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-288]
  mov rax, [rdx+8]
  mov rdx, [rbp-288]
  mov rax, [rdx+16]
  mov rdx, [rbp-288]
  mov rax, [rdx+24]
  mov rdx, [rbp-288]
  mov rax, [rdx+32]
  mov rdx, [rbp-288]
  mov rax, [rdx+40]
  mov rdx, [rbp-288]
  mov rax, [rdx+48]
  mov rdx, [rbp-288]
  mov rax, [rdx+56]
  mov rdx, [rbp-288]
  mov rax, [rdx+64]
  mov rdx, [rbp-288]
  mov rax, [rdx+72]
  mov rdx, [rbp-288]
  mov rax, [rdx+80]
  mov rdx, [rbp-288]
  mov rax, [rdx+88]
  mov rdx, [rbp-288]
  mov rax, [rdx+96]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-288]
  mov rax, [rdx+104]
  mov rdx, [rbp-288]
  mov rax, [rdx+112]
  mov rdx, [rbp-288]
  mov rax, [rdx+120]
  mov rdx, [rbp-288]
  mov rax, [rdx+128]
  mov rdx, [rbp-288]
  mov rax, [rdx+136]
  mov rdx, [rbp-288]
  mov rax, [rdx+144]
  mov rdx, [rbp-288]
  mov rax, [rdx+152]
  mov rdx, [rbp-288]
  mov rax, [rdx+160]
  mov rdx, [rbp-288]
  mov rax, [rdx+168]
  mov rdx, [rbp-288]
  mov rax, [rdx+176]
  mov rdx, [rbp-288]
  mov rax, [rdx+184]
  mov rax, [rbp-392]
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-496], rax
  cmp qword ptr [rbp-496], 1
  jne .L314
  mov rdx, [rbp-488]
  mov rax, [rdx+8]
  mov rdx, [rbp-488]
  mov rax, [rdx+16]
  mov r11, 0
  cmp rax, r11
  cmovl rax, r11
  jmp .L315
  .L314:
  cmp qword ptr [rbp-496], 0
  jne .L316
  .L314x:
  mov rdx, [rbp-488]
  mov rax, [rdx+8]
  mov rdx, [rbp-488]
  mov rax, [rdx+16]
  mov r11, 0
  cmp rax, r11
  cmovl rax, r11
  jmp .L317
  .L316:
  call rt_trap_impossible
  .L317:
  .L315:
  mov qword ptr [rbp-536], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-280]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_eq_int
  .L312:
  mov rax, 0
  .L313:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDepthTbl
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecDepthTbl:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L318:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rdx, [rbp-24]
  mov rax, [rdx+80]
  mov rdx, [rbp-24]
  mov rax, [rdx+88]
  mov rdx, [rbp-24]
  mov rax, [rdx+96]
  mov rdx, [rbp-24]
  mov rax, [rdx+104]
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+112]
  mov rdx, [rbp-24]
  mov rax, [rdx+120]
  mov rdx, [rbp-24]
  mov rax, [rdx+128]
  mov rdx, [rbp-24]
  mov rax, [rdx+136]
  mov rdx, [rbp-24]
  mov rax, [rdx+144]
  mov rdx, [rbp-24]
  mov rax, [rdx+152]
  mov rdx, [rbp-24]
  mov rax, [rdx+160]
  mov rdx, [rbp-24]
  mov rax, [rdx+168]
  mov rdx, [rbp-24]
  mov rax, [rdx+176]
  mov rdx, [rbp-24]
  mov rax, [rdx+184]
  mov rax, [rbp-136]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolsP
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecSolsP:
  push rbp
  mov rbp, rsp
  sub rsp, 656
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L319:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rdx, [rbp-24]
  mov rax, [rdx+80]
  mov rdx, [rbp-24]
  mov rax, [rdx+88]
  mov rdx, [rbp-24]
  mov rax, [rdx+96]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+104]
  mov rdx, [rbp-24]
  mov rax, [rdx+112]
  mov rdx, [rbp-24]
  mov rax, [rdx+120]
  mov rdx, [rbp-24]
  mov rax, [rdx+128]
  mov rdx, [rbp-24]
  mov rax, [rdx+136]
  mov rdx, [rbp-24]
  mov rax, [rdx+144]
  mov rdx, [rbp-24]
  mov rax, [rdx+152]
  mov rdx, [rbp-24]
  mov rax, [rdx+160]
  mov rdx, [rbp-24]
  mov rax, [rdx+168]
  mov rdx, [rbp-24]
  mov rax, [rdx+176]
  mov rdx, [rbp-24]
  mov rax, [rdx+184]
  mov rax, [rbp-128]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-232]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-232]
  mov rax, [rdx+16]
  mov rdx, [rbp-232]
  mov rax, [rdx+24]
  mov rdx, [rbp-232]
  mov rax, [rdx+32]
  mov rdx, [rbp-232]
  mov rax, [rdx+40]
  mov rdx, [rbp-232]
  mov rax, [rdx+48]
  mov rdx, [rbp-232]
  mov rax, [rdx+56]
  mov rdx, [rbp-232]
  mov rax, [rdx+64]
  mov rdx, [rbp-232]
  mov rax, [rdx+72]
  mov rdx, [rbp-232]
  mov rax, [rdx+80]
  mov rdx, [rbp-232]
  mov rax, [rdx+88]
  mov rdx, [rbp-232]
  mov rax, [rdx+96]
  mov rdx, [rbp-232]
  mov rax, [rdx+104]
  mov rdx, [rbp-232]
  mov rax, [rdx+112]
  mov rdx, [rbp-232]
  mov rax, [rdx+120]
  mov rdx, [rbp-232]
  mov rax, [rdx+128]
  mov rdx, [rbp-232]
  mov rax, [rdx+136]
  mov rdx, [rbp-232]
  mov rax, [rdx+144]
  mov rdx, [rbp-232]
  mov rax, [rdx+152]
  mov rdx, [rbp-232]
  mov rax, [rdx+160]
  mov rdx, [rbp-232]
  mov rax, [rdx+168]
  mov rdx, [rbp-232]
  mov rax, [rdx+176]
  mov rdx, [rbp-232]
  mov rax, [rdx+184]
  mov rax, [rbp-248]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-440]
  mov rax, [rdx+8]
  mov rdx, [rbp-440]
  mov rax, [rdx+16]
  mov rdx, [rbp-440]
  mov rax, [rdx+24]
  mov rdx, [rbp-440]
  mov rax, [rdx+32]
  mov rdx, [rbp-440]
  mov rax, [rdx+40]
  mov rdx, [rbp-440]
  mov rax, [rdx+48]
  mov rdx, [rbp-440]
  mov rax, [rdx+56]
  mov rdx, [rbp-440]
  mov rax, [rdx+64]
  mov rdx, [rbp-440]
  mov rax, [rdx+72]
  mov rdx, [rbp-440]
  mov rax, [rdx+80]
  mov rdx, [rbp-440]
  mov rax, [rdx+88]
  mov rdx, [rbp-440]
  mov rax, [rdx+96]
  mov rdx, [rbp-440]
  mov rax, [rdx+104]
  mov qword ptr [rbp-552], rax
  mov rdx, [rbp-440]
  mov rax, [rdx+112]
  mov rdx, [rbp-440]
  mov rax, [rdx+120]
  mov rdx, [rbp-440]
  mov rax, [rdx+128]
  mov rdx, [rbp-440]
  mov rax, [rdx+136]
  mov rdx, [rbp-440]
  mov rax, [rdx+144]
  mov rdx, [rbp-440]
  mov rax, [rdx+152]
  mov rdx, [rbp-440]
  mov rax, [rdx+160]
  mov rdx, [rbp-440]
  mov rax, [rdx+168]
  mov rdx, [rbp-440]
  mov rax, [rdx+176]
  mov rdx, [rbp-440]
  mov rax, [rdx+184]
  mov rax, [rbp-552]
  mov qword ptr [rbp-640], rax
  call rt_alloc32
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-648]
  mov qword ptr [rdx], rax
  mov rax, [rbp-432]
  mov rdx, [rbp-648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-640]
  mov rdx, [rbp-648]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_newMeta
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_newMeta:
  push rbp
  mov rbp, rsp
  sub rsp, 992
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L320:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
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
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov rdx, [rbp-32]
  mov rax, [rdx+64]
  mov rdx, [rbp-32]
  mov rax, [rdx+72]
  mov rdx, [rbp-32]
  mov rax, [rdx+80]
  mov rdx, [rbp-32]
  mov rax, [rdx+88]
  mov rdx, [rbp-32]
  mov rax, [rdx+96]
  mov rdx, [rbp-32]
  mov rax, [rdx+104]
  mov rdx, [rbp-32]
  mov rax, [rdx+112]
  mov rdx, [rbp-32]
  mov rax, [rdx+120]
  mov rdx, [rbp-32]
  mov rax, [rdx+128]
  mov rdx, [rbp-32]
  mov rax, [rdx+136]
  mov rdx, [rbp-32]
  mov rax, [rdx+144]
  mov rdx, [rbp-32]
  mov rax, [rdx+152]
  mov rdx, [rbp-32]
  mov rax, [rdx+160]
  mov rdx, [rbp-32]
  mov rax, [rdx+168]
  mov rdx, [rbp-32]
  mov rax, [rdx+176]
  mov rdx, [rbp-32]
  mov rax, [rdx+184]
  mov rax, [rbp-40]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-248], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Int]
  mov qword ptr [rbp-256], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_Int]
  mov qword ptr [rbp-264], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-288]
  mov rax, [rdx+8]
  mov rdx, [rbp-288]
  mov rax, [rdx+16]
  mov rdx, [rbp-288]
  mov rax, [rdx+24]
  mov rdx, [rbp-288]
  mov rax, [rdx+32]
  mov rdx, [rbp-288]
  mov rax, [rdx+40]
  mov rdx, [rbp-288]
  mov rax, [rdx+48]
  mov rdx, [rbp-288]
  mov rax, [rdx+56]
  mov rdx, [rbp-288]
  mov rax, [rdx+64]
  mov rdx, [rbp-288]
  mov rax, [rdx+72]
  mov rdx, [rbp-288]
  mov rax, [rdx+80]
  mov rdx, [rbp-288]
  mov rax, [rdx+88]
  mov rdx, [rbp-288]
  mov rax, [rdx+96]
  mov rdx, [rbp-288]
  mov rax, [rdx+104]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-288]
  mov rax, [rdx+112]
  mov rdx, [rbp-288]
  mov rax, [rdx+120]
  mov rdx, [rbp-288]
  mov rax, [rdx+128]
  mov rdx, [rbp-288]
  mov rax, [rdx+136]
  mov rdx, [rbp-288]
  mov rax, [rdx+144]
  mov rdx, [rbp-288]
  mov rax, [rdx+152]
  mov rdx, [rbp-288]
  mov rax, [rdx+160]
  mov rdx, [rbp-288]
  mov rax, [rdx+168]
  mov rdx, [rbp-288]
  mov rax, [rdx+176]
  mov rdx, [rbp-288]
  mov rax, [rdx+184]
  mov rax, [rbp-400]
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-256]
  mov rsi, [rbp-264]
  mov rdx, [rbp-272]
  mov rcx, [rbp-280]
  mov r8, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insert
  mov qword ptr [rbp-496], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-504]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-520], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-528], rax
  mov rdi, 192
  call rt_alloc_fast
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-232]
  add rax, 1
  shl rax, 1
  sar rax, 1
  mov rdx, [rbp-536]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-528]
  mov rax, [rdx+8]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-528]
  mov rax, [rdx+16]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-528]
  mov rax, [rdx+24]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-528]
  mov rax, [rdx+32]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-232]
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-248]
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
  mov rax, [rbp-24]
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-616]
  mov rax, [rdx+8]
  mov rdx, [rbp-616]
  mov rax, [rdx+16]
  mov rdx, [rbp-616]
  mov rax, [rdx+24]
  mov rdx, [rbp-616]
  mov rax, [rdx+32]
  mov rdx, [rbp-616]
  mov rax, [rdx+40]
  mov qword ptr [rbp-664], rax
  mov rdx, [rbp-616]
  mov rax, [rdx+48]
  mov rdx, [rbp-616]
  mov rax, [rdx+56]
  mov rdx, [rbp-616]
  mov rax, [rdx+64]
  mov rdx, [rbp-616]
  mov rax, [rdx+72]
  mov rdx, [rbp-616]
  mov rax, [rdx+80]
  mov rdx, [rbp-616]
  mov rax, [rdx+88]
  mov rdx, [rbp-616]
  mov rax, [rdx+96]
  mov rdx, [rbp-616]
  mov rax, [rdx+104]
  mov rdx, [rbp-616]
  mov rax, [rdx+112]
  mov rdx, [rbp-616]
  mov rax, [rdx+120]
  mov rdx, [rbp-616]
  mov rax, [rdx+128]
  mov rdx, [rbp-616]
  mov rax, [rdx+136]
  mov rdx, [rbp-616]
  mov rax, [rdx+144]
  mov rdx, [rbp-616]
  mov rax, [rdx+152]
  mov rdx, [rbp-616]
  mov rax, [rdx+160]
  mov rdx, [rbp-616]
  mov rax, [rdx+168]
  mov rdx, [rbp-616]
  mov rax, [rdx+176]
  mov rdx, [rbp-616]
  mov rax, [rdx+184]
  mov rax, [rbp-664]
  mov qword ptr [rbp-816], rax
  call rt_alloc32
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-608]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-816]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rdx, [rbp-536]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-528]
  mov rax, [rdx+48]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-528]
  mov rax, [rdx+56]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-528]
  mov rax, [rdx+64]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-528]
  mov rax, [rdx+72]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-528]
  mov rax, [rdx+80]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-528]
  mov rax, [rdx+88]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-528]
  mov rax, [rdx+96]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-496]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-528]
  mov rax, [rdx+112]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-528]
  mov rax, [rdx+120]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-528]
  mov rax, [rdx+128]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-528]
  mov rax, [rdx+136]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-528]
  mov rax, [rdx+144]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-528]
  mov rax, [rdx+152]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-528]
  mov rax, [rdx+160]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-528]
  mov rax, [rdx+168]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-528]
  mov rax, [rdx+176]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-528]
  mov rax, [rdx+184]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-536]
  mov qword ptr [rbp-984], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-992], rax
  mov rax, [rbp-520]
  mov rdx, [rbp-992]
  mov qword ptr [rdx], rax
  mov rax, [rbp-984]
  mov rdx, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_forceVal:
  push rbp
  mov rbp, rsp
  sub rsp, 896
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L321:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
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
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov rdx, [rbp-32]
  mov rax, [rdx+64]
  mov rdx, [rbp-32]
  mov rax, [rdx+72]
  mov rdx, [rbp-32]
  mov rax, [rdx+80]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+88]
  mov rdx, [rbp-32]
  mov rax, [rdx+96]
  mov rdx, [rbp-32]
  mov rax, [rdx+104]
  mov rdx, [rbp-32]
  mov rax, [rdx+112]
  mov rdx, [rbp-32]
  mov rax, [rdx+120]
  mov rdx, [rbp-32]
  mov rax, [rdx+128]
  mov rdx, [rbp-32]
  mov rax, [rdx+136]
  mov rdx, [rbp-32]
  mov rax, [rdx+144]
  mov rdx, [rbp-32]
  mov rax, [rdx+152]
  mov rdx, [rbp-32]
  mov rax, [rdx+160]
  mov rdx, [rbp-32]
  mov rax, [rdx+168]
  mov rdx, [rbp-32]
  mov rax, [rdx+176]
  mov rdx, [rbp-32]
  mov rax, [rdx+184]
  mov rax, [rbp-120]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov rdx, [rbp-240]
  mov rax, [rdx+16]
  mov rdx, [rbp-240]
  mov rax, [rdx+24]
  mov rdx, [rbp-240]
  mov rax, [rdx+32]
  mov rdx, [rbp-240]
  mov rax, [rdx+40]
  mov rdx, [rbp-240]
  mov rax, [rdx+48]
  mov rdx, [rbp-240]
  mov rax, [rdx+56]
  mov rdx, [rbp-240]
  mov rax, [rdx+64]
  mov rdx, [rbp-240]
  mov rax, [rdx+72]
  mov rdx, [rbp-240]
  mov rax, [rdx+80]
  mov rdx, [rbp-240]
  mov rax, [rdx+88]
  mov rdx, [rbp-240]
  mov rax, [rdx+96]
  mov qword ptr [rbp-344], rax
  mov rdx, [rbp-240]
  mov rax, [rdx+104]
  mov rdx, [rbp-240]
  mov rax, [rdx+112]
  mov rdx, [rbp-240]
  mov rax, [rdx+120]
  mov rdx, [rbp-240]
  mov rax, [rdx+128]
  mov rdx, [rbp-240]
  mov rax, [rdx+136]
  mov rdx, [rbp-240]
  mov rax, [rdx+144]
  mov rdx, [rbp-240]
  mov rax, [rdx+152]
  mov rdx, [rbp-240]
  mov rax, [rdx+160]
  mov rdx, [rbp-240]
  mov rax, [rdx+168]
  mov rdx, [rbp-240]
  mov rax, [rdx+176]
  mov rdx, [rbp-240]
  mov rax, [rdx+184]
  mov rax, [rbp-344]
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-448]
  mov rax, [rdx+8]
  mov qword ptr [rbp-464], rax
  mov rdx, [rbp-448]
  mov rax, [rdx+16]
  mov rdx, [rbp-448]
  mov rax, [rdx+24]
  mov rdx, [rbp-448]
  mov rax, [rdx+32]
  mov rdx, [rbp-448]
  mov rax, [rdx+40]
  mov rdx, [rbp-448]
  mov rax, [rdx+48]
  mov rdx, [rbp-448]
  mov rax, [rdx+56]
  mov rdx, [rbp-448]
  mov rax, [rdx+64]
  mov rdx, [rbp-448]
  mov rax, [rdx+72]
  mov rdx, [rbp-448]
  mov rax, [rdx+80]
  mov rdx, [rbp-448]
  mov rax, [rdx+88]
  mov rdx, [rbp-448]
  mov rax, [rdx+96]
  mov rdx, [rbp-448]
  mov rax, [rdx+104]
  mov rdx, [rbp-448]
  mov rax, [rdx+112]
  mov rdx, [rbp-448]
  mov rax, [rdx+120]
  mov rdx, [rbp-448]
  mov rax, [rdx+128]
  mov rdx, [rbp-448]
  mov rax, [rdx+136]
  mov rdx, [rbp-448]
  mov rax, [rdx+144]
  mov rdx, [rbp-448]
  mov rax, [rdx+152]
  mov rdx, [rbp-448]
  mov rax, [rdx+160]
  mov rdx, [rbp-448]
  mov rax, [rdx+168]
  mov rdx, [rbp-448]
  mov rax, [rdx+176]
  mov rdx, [rbp-448]
  mov rax, [rdx+184]
  mov rax, [rbp-464]
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-656]
  mov rax, [rdx+8]
  mov rdx, [rbp-656]
  mov rax, [rdx+16]
  mov rdx, [rbp-656]
  mov rax, [rdx+24]
  mov rdx, [rbp-656]
  mov rax, [rdx+32]
  mov rdx, [rbp-656]
  mov rax, [rdx+40]
  mov rdx, [rbp-656]
  mov rax, [rdx+48]
  mov rdx, [rbp-656]
  mov rax, [rdx+56]
  mov rdx, [rbp-656]
  mov rax, [rdx+64]
  mov rdx, [rbp-656]
  mov rax, [rdx+72]
  mov rdx, [rbp-656]
  mov rax, [rdx+80]
  mov rdx, [rbp-656]
  mov rax, [rdx+88]
  mov rdx, [rbp-656]
  mov rax, [rdx+96]
  mov rdx, [rbp-656]
  mov rax, [rdx+104]
  mov qword ptr [rbp-768], rax
  mov rdx, [rbp-656]
  mov rax, [rdx+112]
  mov rdx, [rbp-656]
  mov rax, [rdx+120]
  mov rdx, [rbp-656]
  mov rax, [rdx+128]
  mov rdx, [rbp-656]
  mov rax, [rdx+136]
  mov rdx, [rbp-656]
  mov rax, [rdx+144]
  mov rdx, [rbp-656]
  mov rax, [rdx+152]
  mov rdx, [rbp-656]
  mov rax, [rdx+160]
  mov rdx, [rbp-656]
  mov rax, [rdx+168]
  mov rdx, [rbp-656]
  mov rax, [rdx+176]
  mov rdx, [rbp-656]
  mov rax, [rdx+184]
  mov rax, [rbp-768]
  mov qword ptr [rbp-856], rax
  call rt_alloc32
  mov qword ptr [rbp-864], rax
  mov rax, [rbp-440]
  mov rdx, [rbp-864]
  mov qword ptr [rdx], rax
  mov rax, [rbp-648]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-856]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-872], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Core_x46_Term_x46_defaultFuel]
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-888], rax
  mov rdi, [rbp-232]
  mov rsi, [rbp-872]
  mov rdx, [rbp-880]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Core_x46_Eval_x46_force
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecCtorFamily
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecCtorFamily:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L322:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rdx, [rbp-24]
  mov rax, [rdx+80]
  mov rdx, [rbp-24]
  mov rax, [rdx+88]
  mov rdx, [rbp-24]
  mov rax, [rdx+96]
  mov rdx, [rbp-24]
  mov rax, [rdx+104]
  mov rdx, [rbp-24]
  mov rax, [rdx+112]
  mov rdx, [rbp-24]
  mov rax, [rdx+120]
  mov rdx, [rbp-24]
  mov rax, [rdx+128]
  mov rdx, [rbp-24]
  mov rax, [rdx+136]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+144]
  mov rdx, [rbp-24]
  mov rax, [rdx+152]
  mov rdx, [rbp-24]
  mov rax, [rdx+160]
  mov rdx, [rbp-24]
  mov rax, [rdx+168]
  mov rdx, [rbp-24]
  mov rax, [rdx+176]
  mov rdx, [rbp-24]
  mov rax, [rdx+184]
  mov rax, [rbp-168]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecHasLinear
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecHasLinear:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L323:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rdx, [rbp-24]
  mov rax, [rdx+80]
  mov rdx, [rbp-24]
  mov rax, [rdx+88]
  mov rdx, [rbp-24]
  mov rax, [rdx+96]
  mov rdx, [rbp-24]
  mov rax, [rdx+104]
  mov rdx, [rbp-24]
  mov rax, [rdx+112]
  mov rdx, [rbp-24]
  mov rax, [rdx+120]
  mov rdx, [rbp-24]
  mov rax, [rdx+128]
  mov rdx, [rbp-24]
  mov rax, [rdx+136]
  mov rdx, [rbp-24]
  mov rax, [rdx+144]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+152]
  mov rdx, [rbp-24]
  mov rax, [rdx+160]
  mov rdx, [rbp-24]
  mov rax, [rdx+168]
  mov rdx, [rbp-24]
  mov rax, [rdx+176]
  mov rdx, [rbp-24]
  mov rax, [rdx+184]
  mov rax, [rbp-176]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddData
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddData:
  push rbp
  mov rbp, rsp
  sub rsp, 1632
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L324:
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-32], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dataCtorPairs
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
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
  mov rax, [rdx+80]
  mov rdx, [rbp-56]
  mov rax, [rdx+88]
  mov rdx, [rbp-56]
  mov rax, [rdx+96]
  mov rdx, [rbp-56]
  mov rax, [rdx+104]
  mov rdx, [rbp-56]
  mov rax, [rdx+112]
  mov rdx, [rbp-56]
  mov rax, [rdx+120]
  mov rdx, [rbp-56]
  mov rax, [rdx+128]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-56]
  mov rax, [rdx+136]
  mov rdx, [rbp-56]
  mov rax, [rdx+144]
  mov rdx, [rbp-56]
  mov rax, [rdx+152]
  mov rdx, [rbp-56]
  mov rax, [rdx+160]
  mov rdx, [rbp-56]
  mov rax, [rdx+168]
  mov rdx, [rbp-56]
  mov rax, [rdx+176]
  mov rdx, [rbp-56]
  mov rax, [rdx+184]
  mov rax, [rbp-192]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, [rbp-48]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insertAll
  mov qword ptr [rbp-264], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_String]
  mov qword ptr [rbp-272], rax
  mov rax, [rip + rt_caf_Eq_3a1097edcb32d251_String]
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-288]
  mov rax, [rdx+8]
  mov rdx, [rbp-288]
  mov rax, [rdx+16]
  mov rdx, [rbp-288]
  mov rax, [rdx+24]
  mov rdx, [rbp-288]
  mov rax, [rdx+32]
  mov rdx, [rbp-288]
  mov rax, [rdx+40]
  mov rdx, [rbp-288]
  mov rax, [rdx+48]
  mov rdx, [rbp-288]
  mov rax, [rdx+56]
  mov rdx, [rbp-288]
  mov rax, [rdx+64]
  mov rax, [rbp-296]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-384]
  mov qword ptr [rdx], rax
  mov rax, [rbp-376]
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-392], rdx
  call rt_alloc16
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-408], rdx
  call rt_alloc32
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-408]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-424], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-432]
  mov rax, [rdx+8]
  mov rdx, [rbp-432]
  mov rax, [rdx+16]
  mov rdx, [rbp-432]
  mov rax, [rdx+24]
  mov rdx, [rbp-432]
  mov rax, [rdx+32]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-432]
  mov rax, [rdx+40]
  mov rdx, [rbp-432]
  mov rax, [rdx+48]
  mov rdx, [rbp-432]
  mov rax, [rdx+56]
  mov rdx, [rbp-432]
  mov rax, [rdx+64]
  mov rdx, [rbp-432]
  mov rax, [rdx+72]
  mov rdx, [rbp-432]
  mov rax, [rdx+80]
  mov rdx, [rbp-432]
  mov rax, [rdx+88]
  mov rdx, [rbp-432]
  mov rax, [rdx+96]
  mov rdx, [rbp-432]
  mov rax, [rdx+104]
  mov rdx, [rbp-432]
  mov rax, [rdx+112]
  mov rdx, [rbp-432]
  mov rax, [rdx+120]
  mov rdx, [rbp-432]
  mov rax, [rdx+128]
  mov rdx, [rbp-432]
  mov rax, [rdx+136]
  mov rdx, [rbp-432]
  mov rax, [rdx+144]
  mov rdx, [rbp-432]
  mov rax, [rdx+152]
  mov rdx, [rbp-432]
  mov rax, [rdx+160]
  mov rdx, [rbp-432]
  mov rax, [rdx+168]
  mov rdx, [rbp-432]
  mov rax, [rdx+176]
  mov rdx, [rbp-432]
  mov rax, [rdx+184]
  mov rax, [rbp-472]
  mov qword ptr [rbp-632], rax
  mov rdi, [rbp-272]
  mov rsi, [rbp-280]
  mov rdx, [rbp-424]
  mov rcx, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_insertAll
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-648], rax
  mov rdi, 192
  call rt_alloc_fast
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-656], rax
  mov rdx, [rbp-648]
  mov rax, [rdx]
  mov rdx, [rbp-656]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-648]
  mov rax, [rdx+8]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-648]
  mov rax, [rdx+16]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-16]
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-688]
  mov rax, [rdx+8]
  mov rdx, [rbp-688]
  mov rax, [rdx+16]
  mov rdx, [rbp-688]
  mov rax, [rdx+24]
  mov qword ptr [rbp-720], rax
  mov rdx, [rbp-688]
  mov rax, [rdx+32]
  mov rdx, [rbp-688]
  mov rax, [rdx+40]
  mov rdx, [rbp-688]
  mov rax, [rdx+48]
  mov rdx, [rbp-688]
  mov rax, [rdx+56]
  mov rdx, [rbp-688]
  mov rax, [rdx+64]
  mov rdx, [rbp-688]
  mov rax, [rdx+72]
  mov rdx, [rbp-688]
  mov rax, [rdx+80]
  mov rdx, [rbp-688]
  mov rax, [rdx+88]
  mov rdx, [rbp-688]
  mov rax, [rdx+96]
  mov rdx, [rbp-688]
  mov rax, [rdx+104]
  mov rdx, [rbp-688]
  mov rax, [rdx+112]
  mov rdx, [rbp-688]
  mov rax, [rdx+120]
  mov rdx, [rbp-688]
  mov rax, [rdx+128]
  mov rdx, [rbp-688]
  mov rax, [rdx+136]
  mov rdx, [rbp-688]
  mov rax, [rdx+144]
  mov rdx, [rbp-688]
  mov rax, [rdx+152]
  mov rdx, [rbp-688]
  mov rax, [rdx+160]
  mov rdx, [rbp-688]
  mov rax, [rdx+168]
  mov rdx, [rbp-688]
  mov rax, [rdx+176]
  mov rdx, [rbp-688]
  mov rax, [rdx+184]
  mov rax, [rbp-720]
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-896], rax
  call rt_alloc16
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-912], rdx
  call rt_alloc32
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-896]
  mov rdx, [rbp-920]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-912]
  mov rdx, [rbp-920]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-928], rax
  mov rdi, [rbp-888]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov rdx, [rbp-656]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-640]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-648]
  mov rax, [rdx+40]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-648]
  mov rax, [rdx+48]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-648]
  mov rax, [rdx+56]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-648]
  mov rax, [rdx+64]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-648]
  mov rax, [rdx+72]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-648]
  mov rax, [rdx+80]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-648]
  mov rax, [rdx+88]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-648]
  mov rax, [rdx+96]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-648]
  mov rax, [rdx+104]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-648]
  mov rax, [rdx+112]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-648]
  mov rax, [rdx+120]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-264]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-16]
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-1048]
  mov rax, [rdx+8]
  mov rdx, [rbp-1048]
  mov rax, [rdx+16]
  mov rdx, [rbp-1048]
  mov rax, [rdx+24]
  mov rdx, [rbp-1048]
  mov rax, [rdx+32]
  mov rdx, [rbp-1048]
  mov rax, [rdx+40]
  mov rdx, [rbp-1048]
  mov rax, [rdx+48]
  mov rdx, [rbp-1048]
  mov rax, [rdx+56]
  mov rdx, [rbp-1048]
  mov rax, [rdx+64]
  mov rdx, [rbp-1048]
  mov rax, [rdx+72]
  mov rdx, [rbp-1048]
  mov rax, [rdx+80]
  mov rdx, [rbp-1048]
  mov rax, [rdx+88]
  mov rdx, [rbp-1048]
  mov rax, [rdx+96]
  mov rdx, [rbp-1048]
  mov rax, [rdx+104]
  mov rdx, [rbp-1048]
  mov rax, [rdx+112]
  mov rdx, [rbp-1048]
  mov rax, [rdx+120]
  mov rdx, [rbp-1048]
  mov rax, [rdx+128]
  mov rdx, [rbp-1048]
  mov rax, [rdx+136]
  mov qword ptr [rbp-1192], rax
  mov rdx, [rbp-1048]
  mov rax, [rdx+144]
  mov rdx, [rbp-1048]
  mov rax, [rdx+152]
  mov rdx, [rbp-1048]
  mov rax, [rdx+160]
  mov rdx, [rbp-1048]
  mov rax, [rdx+168]
  mov rdx, [rbp-1048]
  mov rax, [rdx+176]
  mov rdx, [rbp-1048]
  mov rax, [rdx+184]
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1248], rax
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ctorFamilyEntryOf
  mov qword ptr [rbp-1256], rax
  call rt_alloc16
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-1272], rdx
  call rt_alloc32
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1256]
  mov rdx, [rbp-1280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1272]
  mov rdx, [rbp-1280]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1288], rax
  mov rdi, [rbp-1248]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov rdx, [rbp-656]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-24]
  mov qword ptr [rbp-1304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-1304]
  mov rax, [rdx+8]
  mov rdx, [rbp-1304]
  mov rax, [rdx+16]
  mov rdx, [rbp-1304]
  mov rax, [rdx+24]
  mov rdx, [rbp-1304]
  mov rax, [rdx+32]
  mov rdx, [rbp-1304]
  mov rax, [rdx+40]
  mov qword ptr [rbp-1352], rax
  mov rdx, [rbp-1304]
  mov rax, [rdx+48]
  mov rdx, [rbp-1304]
  mov rax, [rdx+56]
  mov rdx, [rbp-1304]
  mov rax, [rdx+64]
  mov rax, [rbp-1352]
  test rax, rax
  je .L325
  mov rax, 1
  jmp .L326
  .L325:
  mov rax, [rbp-16]
  mov qword ptr [rbp-1384], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-1384]
  mov rax, [rdx+8]
  mov rdx, [rbp-1384]
  mov rax, [rdx+16]
  mov rdx, [rbp-1384]
  mov rax, [rdx+24]
  mov rdx, [rbp-1384]
  mov rax, [rdx+32]
  mov rdx, [rbp-1384]
  mov rax, [rdx+40]
  mov rdx, [rbp-1384]
  mov rax, [rdx+48]
  mov rdx, [rbp-1384]
  mov rax, [rdx+56]
  mov rdx, [rbp-1384]
  mov rax, [rdx+64]
  mov rdx, [rbp-1384]
  mov rax, [rdx+72]
  mov rdx, [rbp-1384]
  mov rax, [rdx+80]
  mov rdx, [rbp-1384]
  mov rax, [rdx+88]
  mov rdx, [rbp-1384]
  mov rax, [rdx+96]
  mov rdx, [rbp-1384]
  mov rax, [rdx+104]
  mov rdx, [rbp-1384]
  mov rax, [rdx+112]
  mov rdx, [rbp-1384]
  mov rax, [rdx+120]
  mov rdx, [rbp-1384]
  mov rax, [rdx+128]
  mov rdx, [rbp-1384]
  mov rax, [rdx+136]
  mov rdx, [rbp-1384]
  mov rax, [rdx+144]
  mov qword ptr [rbp-1536], rax
  mov rdx, [rbp-1384]
  mov rax, [rdx+152]
  mov rdx, [rbp-1384]
  mov rax, [rdx+160]
  mov rdx, [rbp-1384]
  mov rax, [rdx+168]
  mov rdx, [rbp-1384]
  mov rax, [rdx+176]
  mov rdx, [rbp-1384]
  mov rax, [rdx+184]
  mov rax, [rbp-1536]
  .L326:
  mov rdx, [rbp-656]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-648]
  mov rax, [rdx+152]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-648]
  mov rax, [rdx+160]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-648]
  mov rax, [rdx+168]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-648]
  mov rax, [rdx+176]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-648]
  mov rax, [rdx+184]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-656]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecMetaSpans
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecMetaSpans:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L327:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rdx, [rbp-24]
  mov rax, [rdx+80]
  mov rdx, [rbp-24]
  mov rax, [rdx+88]
  mov rdx, [rbp-24]
  mov rax, [rdx+96]
  mov rdx, [rbp-24]
  mov rax, [rdx+104]
  mov rdx, [rbp-24]
  mov rax, [rdx+112]
  mov rdx, [rbp-24]
  mov rax, [rdx+120]
  mov rdx, [rbp-24]
  mov rax, [rdx+128]
  mov rdx, [rbp-24]
  mov rax, [rdx+136]
  mov rdx, [rbp-24]
  mov rax, [rdx+144]
  mov rdx, [rbp-24]
  mov rax, [rdx+152]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+160]
  mov rdx, [rbp-24]
  mov rax, [rdx+168]
  mov rdx, [rbp-24]
  mov rax, [rdx+176]
  mov rdx, [rbp-24]
  mov rax, [rdx+184]
  mov rax, [rbp-184]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecUseSpans
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecUseSpans:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L328:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rdx, [rbp-24]
  mov rax, [rdx+80]
  mov rdx, [rbp-24]
  mov rax, [rdx+88]
  mov rdx, [rbp-24]
  mov rax, [rdx+96]
  mov rdx, [rbp-24]
  mov rax, [rdx+104]
  mov rdx, [rbp-24]
  mov rax, [rdx+112]
  mov rdx, [rbp-24]
  mov rax, [rdx+120]
  mov rdx, [rbp-24]
  mov rax, [rdx+128]
  mov rdx, [rbp-24]
  mov rax, [rdx+136]
  mov rdx, [rbp-24]
  mov rax, [rdx+144]
  mov rdx, [rbp-24]
  mov rax, [rdx+152]
  mov rdx, [rbp-24]
  mov rax, [rdx+160]
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+168]
  mov rdx, [rbp-24]
  mov rax, [rdx+176]
  mov rdx, [rbp-24]
  mov rax, [rdx+184]
  mov rax, [rbp-192]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecWarnings
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecWarnings:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L329:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rdx, [rbp-24]
  mov rax, [rdx+80]
  mov rdx, [rbp-24]
  mov rax, [rdx+88]
  mov rdx, [rbp-24]
  mov rax, [rdx+96]
  mov rdx, [rbp-24]
  mov rax, [rdx+104]
  mov rdx, [rbp-24]
  mov rax, [rdx+112]
  mov rdx, [rbp-24]
  mov rax, [rdx+120]
  mov rdx, [rbp-24]
  mov rax, [rdx+128]
  mov rdx, [rbp-24]
  mov rax, [rdx+136]
  mov rdx, [rbp-24]
  mov rax, [rdx+144]
  mov rdx, [rbp-24]
  mov rax, [rdx+152]
  mov rdx, [rbp-24]
  mov rax, [rdx+160]
  mov rdx, [rbp-24]
  mov rax, [rdx+168]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+176]
  mov rdx, [rbp-24]
  mov rax, [rdx+184]
  mov rax, [rbp-200]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddWarning
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddWarning:
  push rbp
  mov rbp, rsp
  sub rsp, 480
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L330:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 192
  call rt_alloc_fast
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+48]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+64]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+72]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+80]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+88]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+96]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+104]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+112]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+120]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+128]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+136]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+144]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+152]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+160]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-16]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov rdx, [rbp-216]
  mov rax, [rdx+16]
  mov rdx, [rbp-216]
  mov rax, [rdx+24]
  mov rdx, [rbp-216]
  mov rax, [rdx+32]
  mov rdx, [rbp-216]
  mov rax, [rdx+40]
  mov rdx, [rbp-216]
  mov rax, [rdx+48]
  mov rdx, [rbp-216]
  mov rax, [rdx+56]
  mov rdx, [rbp-216]
  mov rax, [rdx+64]
  mov rdx, [rbp-216]
  mov rax, [rdx+72]
  mov rdx, [rbp-216]
  mov rax, [rdx+80]
  mov rdx, [rbp-216]
  mov rax, [rdx+88]
  mov rdx, [rbp-216]
  mov rax, [rdx+96]
  mov rdx, [rbp-216]
  mov rax, [rdx+104]
  mov rdx, [rbp-216]
  mov rax, [rdx+112]
  mov rdx, [rbp-216]
  mov rax, [rdx+120]
  mov rdx, [rbp-216]
  mov rax, [rdx+128]
  mov rdx, [rbp-216]
  mov rax, [rdx+136]
  mov rdx, [rbp-216]
  mov rax, [rdx+144]
  mov rdx, [rbp-216]
  mov rax, [rdx+152]
  mov rdx, [rbp-216]
  mov rax, [rdx+160]
  mov rdx, [rbp-216]
  mov rax, [rdx+168]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-216]
  mov rax, [rdx+176]
  mov rdx, [rbp-216]
  mov rax, [rdx+184]
  mov rax, [rbp-392]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-424], rax
  call rt_alloc16
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-440], rdx
  call rt_alloc32
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-424]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-440]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-416]
  mov rsi, rax
  call vuna_Base_x46_Data_x46_List_x46_append
  mov rdx, [rbp-40]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+176]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+184]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecCounters
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecCounters:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L331:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rdx, [rbp-24]
  mov rax, [rdx+80]
  mov rdx, [rbp-24]
  mov rax, [rdx+88]
  mov rdx, [rbp-24]
  mov rax, [rdx+96]
  mov rdx, [rbp-24]
  mov rax, [rdx+104]
  mov rdx, [rbp-24]
  mov rax, [rdx+112]
  mov rdx, [rbp-24]
  mov rax, [rdx+120]
  mov rdx, [rbp-24]
  mov rax, [rdx+128]
  mov rdx, [rbp-24]
  mov rax, [rdx+136]
  mov rdx, [rbp-24]
  mov rax, [rdx+144]
  mov rdx, [rbp-24]
  mov rax, [rdx+152]
  mov rdx, [rbp-24]
  mov rax, [rdx+160]
  mov rdx, [rbp-24]
  mov rax, [rdx+168]
  mov rdx, [rbp-24]
  mov rax, [rdx+176]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+184]
  mov rax, [rbp-208]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecBump
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecBump:
  push rbp
  mov rbp, rsp
  sub rsp, 464
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L332:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 192
  call rt_alloc_fast
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+48]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+64]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+72]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+80]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+88]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+96]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+104]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+112]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+120]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+128]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+136]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+144]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+152]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+160]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+168]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-24]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-232]
  mov rax, [rdx+8]
  mov rdx, [rbp-232]
  mov rax, [rdx+16]
  mov rdx, [rbp-232]
  mov rax, [rdx+24]
  mov rdx, [rbp-232]
  mov rax, [rdx+32]
  mov rdx, [rbp-232]
  mov rax, [rdx+40]
  mov rdx, [rbp-232]
  mov rax, [rdx+48]
  mov rdx, [rbp-232]
  mov rax, [rdx+56]
  mov rdx, [rbp-232]
  mov rax, [rdx+64]
  mov rdx, [rbp-232]
  mov rax, [rdx+72]
  mov rdx, [rbp-232]
  mov rax, [rdx+80]
  mov rdx, [rbp-232]
  mov rax, [rdx+88]
  mov rdx, [rbp-232]
  mov rax, [rdx+96]
  mov rdx, [rbp-232]
  mov rax, [rdx+104]
  mov rdx, [rbp-232]
  mov rax, [rdx+112]
  mov rdx, [rbp-232]
  mov rax, [rdx+120]
  mov rdx, [rbp-232]
  mov rax, [rdx+128]
  mov rdx, [rbp-232]
  mov rax, [rdx+136]
  mov rdx, [rbp-232]
  mov rax, [rdx+144]
  mov rdx, [rbp-232]
  mov rax, [rdx+152]
  mov rdx, [rbp-232]
  mov rax, [rdx+160]
  mov rdx, [rbp-232]
  mov rax, [rdx+168]
  mov rdx, [rbp-232]
  mov rax, [rdx+176]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-232]
  mov rax, [rdx+184]
  mov rax, [rbp-416]
  mov qword ptr [rbp-432], rax
  call rt_alloc32
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rdx, [rbp-40]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+184]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecErrors
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecErrors:
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L333:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rdx, [rbp-24]
  mov rax, [rdx+80]
  mov rdx, [rbp-24]
  mov rax, [rdx+88]
  mov rdx, [rbp-24]
  mov rax, [rdx+96]
  mov rdx, [rbp-24]
  mov rax, [rdx+104]
  mov rdx, [rbp-24]
  mov rax, [rdx+112]
  mov rdx, [rbp-24]
  mov rax, [rdx+120]
  mov rdx, [rbp-24]
  mov rax, [rdx+128]
  mov rdx, [rbp-24]
  mov rax, [rdx+136]
  mov rdx, [rbp-24]
  mov rax, [rdx+144]
  mov rdx, [rbp-24]
  mov rax, [rdx+152]
  mov rdx, [rbp-24]
  mov rax, [rdx+160]
  mov rdx, [rbp-24]
  mov rax, [rdx+168]
  mov rdx, [rbp-24]
  mov rax, [rdx+176]
  mov rdx, [rbp-24]
  mov rax, [rdx+184]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddError
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_ecAddError:
  push rbp
  mov rbp, rsp
  sub rsp, 464
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L334:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdi, 192
  call rt_alloc_fast
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-32]
  mov rax, [rdx]
  mov rdx, [rbp-40]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+40]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+48]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+56]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+64]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+72]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+80]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+88]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+96]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+104]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+112]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+120]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+128]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+136]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+136], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+144]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+144], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+152]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+152], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+160]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+160], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+168]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+168], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rax, [rdx+176]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+176], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-24]
  mov qword ptr [rbp-232], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov rdx, [rbp-240]
  mov rax, [rdx+16]
  mov rdx, [rbp-240]
  mov rax, [rdx+24]
  mov rdx, [rbp-240]
  mov rax, [rdx+32]
  mov rdx, [rbp-240]
  mov rax, [rdx+40]
  mov rdx, [rbp-240]
  mov rax, [rdx+48]
  mov rdx, [rbp-240]
  mov rax, [rdx+56]
  mov rdx, [rbp-240]
  mov rax, [rdx+64]
  mov rdx, [rbp-240]
  mov rax, [rdx+72]
  mov rdx, [rbp-240]
  mov rax, [rdx+80]
  mov rdx, [rbp-240]
  mov rax, [rdx+88]
  mov rdx, [rbp-240]
  mov rax, [rdx+96]
  mov rdx, [rbp-240]
  mov rax, [rdx+104]
  mov rdx, [rbp-240]
  mov rax, [rdx+112]
  mov rdx, [rbp-240]
  mov rax, [rdx+120]
  mov rdx, [rbp-240]
  mov rax, [rdx+128]
  mov rdx, [rbp-240]
  mov rax, [rdx+136]
  mov rdx, [rbp-240]
  mov rax, [rdx+144]
  mov rdx, [rbp-240]
  mov rax, [rdx+152]
  mov rdx, [rbp-240]
  mov rax, [rdx+160]
  mov rdx, [rbp-240]
  mov rax, [rdx+168]
  mov rdx, [rbp-240]
  mov rax, [rdx+176]
  mov rdx, [rbp-240]
  mov rax, [rdx+184]
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-440]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rdx, [rbp-40]
  mov qword ptr [rdx+184], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgDatas
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgDatas:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L335:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rax, [rbp-32]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgDefs
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgDefs:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L336:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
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
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgGoals
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgGoals:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L337:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rax, [rbp-48]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgSols
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgSols:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L338:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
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
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rax, [rbp-56]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgGlobals
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgGlobals:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L339:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rax, [rbp-64]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgInsts
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgInsts:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L340:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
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
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rax, [rbp-72]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgClasses
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgClasses:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L341:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rax, [rbp-80]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgWarnings
vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtProgWarnings:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L342:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rdx, [rbp-24]
  mov rax, [rdx+32]
  mov rdx, [rbp-24]
  mov rax, [rdx+40]
  mov rdx, [rbp-24]
  mov rax, [rdx+48]
  mov rdx, [rbp-24]
  mov rax, [rdx+56]
  mov rdx, [rbp-24]
  mov rax, [rdx+64]
  mov rdx, [rbp-24]
  mov rax, [rdx+72]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorType
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorType:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorType
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineValue
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineValue:
  mov rdi, rsi
  mov rsi, rdx
  mov rdx, rcx
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_refineValue
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtFieldName
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtFieldName:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtFieldName
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtInstKey
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtInstKey:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtInstKey
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataName
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataName:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDataName
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorName
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorName:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtCtorName
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtDefName
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtInstSym
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtInstSym:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtInstSym
.globl vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtClassName
vuna_gv_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtClassName:
  mov rdi, rsi
  jmp vuna_Vuna_x46_Compiler_x46_Elab_x46_Types_x46_dtClassName
.section .note.GNU-stack,"",@progbits
